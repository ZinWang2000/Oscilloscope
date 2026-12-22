import Accelerate
import Darwin

/// One audio producer calls push. All other methods run on the display thread.
final class SpectrumAnalyzer {
    static let fftSizes = [512, 1024, 2048, 4096, 8192]
    static let defaultSize = 4096
    static let bandCounts = [32, 48, 64, 84, 96, 128, 160]
    static let defaultBandCount = 84
    private static let capacity = fftSizes.max()!
    private(set) var size = 0
    private(set) var bandCount = 0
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
    private var real = [Float](repeating: 0, count: capacity)
    private var imag = [Float](repeating: 0, count: capacity)
    private var power = [Float](repeating: 0, count: capacity)
    private struct Weight {
        let bin: Int
        let powerWeight: Float
    }
    private var weights = [[Weight]]()
    private var rate: Double = 0
    private var db = [Float]()
    private var age = [Double]()
    private var sincePCM: Double = 0

    init() {
        // A radix-2 setup also supports smaller transforms.
        let maxLogSize = vDSP_Length(Self.capacity.trailingZeroBitCount)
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
    func configure(size: Int, bandCount: Int = SpectrumAnalyzer.defaultBandCount) {
        guard Self.fftSizes.contains(size), Self.bandCounts.contains(bandCount),
              size != self.size || bandCount != self.bandCount else { return }
        if size != self.size {
            self.size = size
            hann = vDSP.window(ofType: Float.self, usingSequence: .hanningDenormalized,
                               count: size, isHalfWindow: false)
            normalization = 1 / (Float(size) * vDSP.sumOfSquares(hann))
        }
        self.bandCount = bandCount
        rate = 0
        weights = [[Weight]](repeating: [], count: bandCount)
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
        // Split each actual bin's power by coverage, never counting it twice.
        // At 4096 points and 84 bars each overlap is one. For coarse FFTs extend
        // the first positive bin to the lower edge without including DC.
        let firstStart = min(edges[0], 0.5)
        for i in weights.indices {
            let lower = edges[i], upper = edges[i + 1]
            let first = max(1, Int(floor(lower + 0.5)))
            // Include bin 1 even for a whole band below half a bin.
            let limit = min(size / 2, max(2, Int(ceil(upper + 0.5))))
            weights[i].removeAll(keepingCapacity: true)
            guard first < limit else { continue }
            for bin in first..<limit {
                let start = bin == 1 ? firstStart : Double(bin) - 0.5
                let end = Double(bin) + 0.5
                let overlap = min(upper, end) - max(lower, start)
                guard overlap > 0 else { continue }
                weights[i].append(Weight(bin: bin, powerWeight: Float(overlap / (end - start))))
            }
        }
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
        // One complex transform carries L in the real part and R in the imaginary
        // part. Adding the powers of mirrored bins cancels the cross terms.
        vDSP_vmul(left, 1, hann, 1, &real, 1, length)
        vDSP_vmul(right, 1, hann, 1, &imag, 1, length)
        real.withUnsafeMutableBufferPointer { r in
            imag.withUnsafeMutableBufferPointer { i in
                var z = DSPSplitComplex(realp: r.baseAddress!, imagp: i.baseAddress!)
                vDSP_fft_zip(fft, &z, 1, vDSP_Length(n.trailingZeroBitCount), FFTDirection(FFT_FORWARD))
                vDSP_zvmags(&z, 1, &power, 1, length)
            }
        }
        for i in db.indices {
            var sum: Float = 0
            for weight in weights[i] {
                let k = weight.bin
                sum += weight.powerWeight * (power[k] + power[n - k])
            }
            db[i] = sum.isFinite ? 10 * log10f(max(1e-12, sum * normalization)) : -120
        }
    }
}
