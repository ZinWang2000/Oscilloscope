import Accelerate
import Darwin

enum SpectrumInterpolation: String, Codable, CaseIterable {
    case off, linear, highPrecision
}

/// One audio producer calls push. All other methods run on the display thread.
final class SpectrumAnalyzer {
    static let fftSizes = [512, 1024, 2048, 4096, 8192]
    static let defaultSize = 4096
    static let bandCounts = [32, 48, 64, 84, 96, 128, 160]
    static let defaultBandCount = 84
    private static let capacity = fftSizes.max()!
    private static let padding = 4
    private static let fftCapacity = capacity * padding
    private(set) var size = 0
    private(set) var bandCount = 0
    private(set) var interpolation: SpectrumInterpolation = .highPrecision
    private(set) var levels = [Float]()
    private(set) var peaks = [Float]()
    private(set) var hasSamples = false
    private(set) var hasSignal = false
    var gainDB: Float = 0

    private final class Window {
        let pcm = UnsafeMutablePointer<Float>.allocate(capacity: 2 * capacity)
        var rate: Double = 0
        var signalSeen = false

        init() { pcm.initialize(repeating: 0, count: 2 * capacity) }
        deinit { pcm.deallocate() }
    }

    private let history = Window()
    private let slots = [Window(), Window(), Window()]
    private let mailbox = UnsafeMutablePointer<SpectrumMailbox>.allocate(capacity: 1)
    private var writer: UInt32 = 0
    private var reader: UInt32 = 2

    private let fft: FFTSetup
    private var hann = [Float]()
    private var normalization: Float = 0
    private var real = [Float](repeating: 0, count: fftCapacity)
    private var imag = [Float](repeating: 0, count: fftCapacity)
    private var power = [Float](repeating: 0, count: fftCapacity)
    private struct Weight {
        let bin: Int
        let powerWeight: Float
    }
    private var weights = [[Weight]]()
    private var interpolatedWeights = [[Weight]]()
    private var narrowRanges = [Range<Int>]()
    private var bandPower = [Float]()
    private var interpolatedPower = [Float]()
    private var rate: Double = 0
    private var db = [Float]()
    private var age = [Double]()
    private var sincePCM: Double = 0

    init() {
        // A radix-2 setup also supports smaller transforms.
        let maxLogSize = vDSP_Length(Self.fftCapacity.trailingZeroBitCount)
        guard let setup = vDSP_create_fftsetup(maxLogSize, FFTRadix(kFFTRadix2)) else {
            preconditionFailure("Cannot initialize the FFT")
        }
        fft = setup
        mailbox.initialize(to: .init())
        SpectrumMailboxReset(mailbox)
        configure(size: Self.defaultSize)
    }

    deinit {
        vDSP_destroy_fftsetup(fft)
        mailbox.deinitialize(count: 1)
        mailbox.deallocate()
    }

    /// Changes only consumer-owned data. The producer keeps publishing full
    /// snapshots, so choosing a longer FFT does not require restarting Core Audio.
    func configure(size: Int, bandCount: Int = SpectrumAnalyzer.defaultBandCount,
                   interpolation: SpectrumInterpolation = .highPrecision) {
        guard Self.fftSizes.contains(size), Self.bandCounts.contains(bandCount) else { return }
        let gridChanged = size != self.size || bandCount != self.bandCount
        guard gridChanged || interpolation != self.interpolation else { return }
        self.interpolation = interpolation
        rate = 0
        if !gridChanged {
            // Switching interpolation must not interrupt wide bars or their peak holds.
            if hasActiveFrame {
                analyze(slots[Int(reader)])
                for range in narrowRanges {
                    for i in range {
                        levels[i] = Self.visibleLevel(targetLevel(i))
                        peaks[i] = levels[i]
                        age[i] = 0
                    }
                }
            }
            return
        }
        if size != self.size {
            self.size = size
            hann = vDSP.window(ofType: Float.self, usingSequence: .hanningDenormalized,
                               count: size, isHalfWindow: false)
            normalization = 1 / (Float(size) * vDSP.sumOfSquares(hann))
        }
        self.bandCount = bandCount
        weights = [[Weight]](repeating: [], count: bandCount)
        interpolatedWeights = [[Weight]](repeating: [], count: bandCount)
        bandPower = [Float](repeating: 0, count: bandCount)
        interpolatedPower = [Float](repeating: 0, count: bandCount)
        levels = [Float](repeating: 0, count: bandCount)
        peaks = [Float](repeating: 0, count: bandCount)
        age = [Double](repeating: 0, count: bandCount)
        db = [Float](repeating: -120, count: bandCount)
        // Recalculate the held frame when the user changes settings while paused.
        if hasActiveFrame {
            analyze(slots[Int(reader)])
            for i in levels.indices {
                levels[i] = Self.visibleLevel(targetLevel(i))
                peaks[i] = levels[i]
            }
        }
    }

    /// Only bounded sample work and an atomic exchange on the real-time path.
    func push(_ left: UnsafePointer<Float>, _ right: UnsafePointer<Float>,
              _ frames: Int, _ sampleRate: Double) {
        guard frames > 0, sampleRate.isFinite, sampleRate > 0 else { return }
        let n = Self.capacity
        let take = min(frames, n)
        let keep = n - take
        let dst = slots[Int(writer)]
        let pcm = history.pcm
        if history.rate != sampleRate {
            pcm.update(repeating: 0, count: 2 * n)
            history.rate = sampleRate
        }
        if keep > 0 {
            memmove(pcm, pcm + take, keep * MemoryLayout<Float>.stride)
            memmove(pcm + n, pcm + n + take, keep * MemoryLayout<Float>.stride)
        }
        (pcm + keep).update(from: left + (frames - take), count: take)
        (pcm + n + keep).update(from: right + (frames - take), count: take)
        // Remember a short sound even when the display skips its entire window.
        if !history.signalSeen {
            var l: Float = 0, r: Float = 0
            vDSP_maxmgv(left, 1, &l, vDSP_Length(frames))
            vDSP_maxmgv(right, 1, &r, vDSP_Length(frames))
            history.signalSeen = (l.isFinite && l > 1e-6) || (r.isFinite && r > 1e-6)
        }
        dst.pcm.update(from: pcm, count: 2 * n)
        dst.rate = sampleRate
        dst.signalSeen = history.signalSeen
        writer = SpectrumPublish(mailbox, writer)
    }

    /// Call only after the capture callback has stopped.
    func reset() {
        SpectrumMailboxReset(mailbox)
        writer = 0
        reader = 2
        history.rate = 0
        history.signalSeen = false
        history.pcm.update(repeating: 0, count: 2 * Self.capacity)
        for slot in slots { slot.pcm.update(repeating: 0, count: 2 * Self.capacity) }
        sincePCM = 0
        hasSamples = false
        hasSignal = false
        for i in levels.indices {
            levels[i] = 0
            peaks[i] = 0
            age[i] = 0
            db[i] = -120
        }
    }

    private var hasActiveFrame: Bool {
        hasSamples && sincePCM < 0.100
    }

    /// Elapsed time is in seconds, independent of the display refresh rate.
    func advance(dt: Double) {
        let elapsed = max(0, dt)
        let next = SpectrumReceive(mailbox, reader)
        if next != reader {
            reader = next
            hasSamples = true
            hasSignal = slots[Int(reader)].signalSeen
            sincePCM = 0
            analyze(slots[Int(reader)])
        } else {
            sincePCM += elapsed
        }

        let active = hasActiveFrame
        let attack = Float(1 - exp(-elapsed / 0.006))
        let release = Float(1 - exp(-elapsed / 0.090))
        for i in levels.indices {
            let target = active ? targetLevel(i) : 0
            let blend = target > levels[i] ? attack : release
            let value = levels[i] + (target - levels[i]) * blend
            levels[i] = Self.visibleLevel(value)

            if levels[i] >= peaks[i] {
                peaks[i] = levels[i]
                age[i] = 0
            } else {
                let previous = min(age[i], 0.970)
                age[i] = previous + elapsed
                let drop = Self.fall(age[i]) - Self.fall(previous)
                peaks[i] = max(levels[i], peaks[i] - Float(drop))
            }
        }
    }

    private func targetLevel(_ band: Int) -> Float {
        min(1, max(0, (db[band] + gainDB + 59) / 50))
    }

    private static func visibleLevel(_ value: Float) -> Float {
        value < 0.0001 ? 0 : value
    }

    private static func fall(_ seconds: Double) -> Double {
        let t = max(0, seconds - 0.120) / 0.850
        return t * (0.4 + 0.6 * t)
    }

    /// Band boundaries expressed in bins of the selected FFT.
    func bandEdges(rate: Double) -> [Double] {
        let high = min(rate / 2, 20_000)
        // Apply the one-bin minimum only on the original 84-bar, 4096-point
        // grid. Enforcing it again at high bar counts would shift the bass.
        let columns = Self.defaultBandCount
        let reference = Self.defaultSize
        let binsPerHz = Double(reference) / rate
        let ratio = Double(size) / Double(reference)
        var previous = 0
        let anchors = (0...columns).map { i -> Double in
            let hz = 220 * pow((high + 200) / 220, Double(i) / Double(columns)) - 200
            let bin = Int((hz * binsPerHz).rounded())
            previous = min(reference / 2, max(previous + 1, bin))
            // A boundary before bin k lies halfway between k-1 and k.
            return (Double(previous) - 0.5) * ratio
        }
        guard bandCount != columns else { return anchors }

        // Interpolate boundaries, not displayed heights. Shared horizontal
        // positions keep exactly the same frequency at every density.
        return (0...bandCount).map { i in
            let position = Double(i * columns) / Double(bandCount)
            let left = Int(position)
            if left == columns { return anchors[columns] }
            return anchors[left] + (anchors[left + 1] - anchors[left]) * (position - Double(left))
        }
    }

    private func configureBands(rate: Double) {
        self.rate = rate
        let edges = bandEdges(rate: rate)
        narrowRanges.removeAll(keepingCapacity: true)
        let factor = interpolation == .highPrecision ? Self.padding : 1
        let scale = Double(factor)
        // Fractional bar positions can round an exactly one-bin width slightly
        // below one. This tolerance is much smaller than any grid subdivision.
        let oneBin = 1.0 - 1e-9
        var start = 0
        for i in 0..<bandCount {
            let lower = edges[i], upper = edges[i + 1]
            weights[i] = coverageWeights(lower, upper, length: size, firstStart: min(edges[0], 0.5))
            guard upper - lower < oneBin else {
                if start < i { narrowRanges.append(start..<i) }
                start = i + 1
                continue
            }
            guard interpolation != .off else { continue }
            if (upper - lower) * scale < oneBin {
                // Very short windows can still have sub-bin bars after padding.
                interpolatedWeights[i] = linearWeights(lower * scale, upper * scale, length: size * factor)
            } else {
                interpolatedWeights[i] = coverageWeights(lower * scale, upper * scale, length: size * factor,
                                                        firstStart: min(edges[0] * scale, 0.5))
            }
        }
        if start < bandCount { narrowRanges.append(start..<bandCount) }
    }

    // Split each bin's power by coverage. Extend the first positive bin to
    // the lower edge for coarse FFTs, without including DC.
    private func coverageWeights(_ lower: Double, _ upper: Double, length: Int,
                                 firstStart: Double) -> [Weight] {
        let first = max(1, Int(floor(lower + 0.5)))
        let limit = min(length / 2, max(2, Int(ceil(upper + 0.5))))
        var weights = [Weight]()
        guard first < limit else { return weights }
        for bin in first..<limit {
            let start = bin == 1 ? firstStart : Double(bin) - 0.5
            let end = Double(bin) + 0.5
            let overlap = min(upper, end) - max(lower, start)
            guard overlap > 0 else { continue }
            weights.append(Weight(bin: bin, powerWeight: Float(overlap / (end - start))))
        }
        return weights
    }

    // Integrate the line between adjacent power samples over the bar. Outside
    // the positive-frequency bins, hold the nearest value instead of using DC.
    private func linearWeights(_ lower: Double, _ upper: Double, length: Int) -> [Weight] {
        var weights = [Weight]()
        for bin in Int(floor(lower))..<Int(ceil(upper)) {
            let a = max(lower - Double(bin), 0)
            let b = min(upper - Double(bin), 1)
            let right = (b - a) * (a + b) / 2
            let last = length / 2 - 1
            weights.append(Weight(bin: max(1, min(bin, last)), powerWeight: Float(b - a - right)))
            weights.append(Weight(bin: min(bin + 1, last), powerWeight: Float(right)))
        }
        return weights
    }

    private func analyze(_ frame: Window) {
        let n = size
        let length = vDSP_Length(n)
        if frame.rate != rate { configureBands(rate: frame.rate) }
        let left = frame.pcm + (Self.capacity - n)
        let right = left + Self.capacity
        var l: Float = 0, r: Float = 0
        vDSP_maxmgv(left, 1, &l, length)
        vDSP_maxmgv(right, 1, &r, length)
        guard l.isFinite, r.isFinite, max(l, r) > 0.000001 else {
            for i in db.indices { db[i] = -120 }
            return
        }
        transform(left, right, length: n)
        for i in weights.indices {
            bandPower[i] = measure(weights[i], length: n)
        }
        if interpolation != .off && !narrowRanges.isEmpty {
            let length = interpolation == .highPrecision ? n * Self.padding : n
            // Zero-padding samples the same Hann window at finer frequency steps.
            if length > n { transform(left, right, length: length) }
            interpolate(length: length)
        }
        for i in db.indices {
            let sum = bandPower[i]
            db[i] = sum.isFinite ? 10 * log10f(max(1e-12, sum * normalization)) : -120
        }
    }

    private func transform(_ left: UnsafePointer<Float>, _ right: UnsafePointer<Float>, length: Int) {
        // One complex transform carries L in the real part and R in the imaginary
        // part. Adding the powers of mirrored bins cancels the cross terms.
        vDSP_vmul(left, 1, hann, 1, &real, 1, vDSP_Length(size))
        vDSP_vmul(right, 1, hann, 1, &imag, 1, vDSP_Length(size))
        real.withUnsafeMutableBufferPointer { r in
            imag.withUnsafeMutableBufferPointer { i in
                var z = DSPSplitComplex(realp: r.baseAddress!, imagp: i.baseAddress!)
                if length > size {
                    vDSP_vclr(z.realp + size, 1, vDSP_Length(length - size))
                    vDSP_vclr(z.imagp + size, 1, vDSP_Length(length - size))
                }
                vDSP_fft_zip(fft, &z, 1, vDSP_Length(length.trailingZeroBitCount), FFTDirection(FFT_FORWARD))
                vDSP_zvmags(&z, 1, &power, 1, vDSP_Length(length))
            }
        }
    }

    private func measure(_ weights: [Weight], length: Int) -> Float {
        var sum: Float = 0
        for weight in weights {
            let k = weight.bin
            sum += weight.powerWeight * (power[k] + power[length - k])
        }
        return sum
    }

    // Redistribute each contiguous narrow region's original power. This also
    // accounts for the denser FFT without moving energy across a wide bar.
    private func interpolate(length: Int) {
        for range in narrowRanges {
            var original: Float = 0, interpolated: Float = 0
            for i in range {
                original += bandPower[i]
                interpolatedPower[i] = measure(interpolatedWeights[i], length: length)
                interpolated += interpolatedPower[i]
            }
            guard interpolated > 0, interpolated.isFinite else { continue }
            let scale = original / interpolated
            for i in range { bandPower[i] = interpolatedPower[i] * scale }
        }
    }
}
