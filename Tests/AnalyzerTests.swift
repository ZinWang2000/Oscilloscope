import Darwin
import Dispatch

/// Standalone test executable. No audio devices, permission prompts or test framework.
@main
struct AnalyzerTests {
    static let silence = [Float](repeating: 0, count: 4096)
    static let sizes = [512, 1024, 2048, 4096, 8192]
    static let counts = [32, 48, 64, 84, 96, 128, 160]

    static func tone(_ hz: Double, rate: Double = 48_000, size: Int = 4096) -> [Float] {
        (0..<size).map { Float(0.25 * sin(2 * .pi * hz * Double($0) / rate)) }
    }

    static func checkDisplay(_ analyzer: SpectrumAnalyzer, count: Int) {
        precondition(analyzer.levels.count == count && analyzer.peaks.count == count)
        for (level, peak) in zip(analyzer.levels, analyzer.peaks) {
            precondition(0 <= level && level <= peak && peak <= 1)
        }
    }

    static func testConfigurations() {
        let analyzer = SpectrumAnalyzer()
        precondition(SpectrumAnalyzer.fftSizes == sizes && analyzer.size == 4096)
        precondition(SpectrumAnalyzer.bandCounts == counts && analyzer.bandCount == 84)
        for size in sizes {
            analyzer.configure(size: size)
            precondition(analyzer.size == size && analyzer.bandCount == 84)
            for rate in [32_000.0, 44_100, 48_000, 96_000, 192_000] {
                let high = min(20_000, rate / 2)
                var previous = 0
                let original = (0...84).map { i -> Double in
                    let hz = 220 * pow((high + 200) / 220, Double(i) / 84) - 200
                    previous = max(previous + 1, Int((hz * 4096 / rate).rounded()))
                    return (Double(previous) - 0.5) * Double(size) / 4096
                }
                // A broadband impulse should reach every bar, even with fewer
                // than 84 in-range FFT bins. Increase gain above the display floor.
                var impulse = [Float](repeating: 0, count: size)
                impulse[size / 2] = 1
                analyzer.gainDB = 24
                for count in counts {
                    analyzer.configure(size: size, bandCount: count)
                    let edges = analyzer.bandEdges(rate: rate)
                    precondition(edges.count == count + 1)
                    precondition(zip(edges, edges.dropFirst()).allSatisfy { $0 < $1 })
                    for i in 0...count where (i * 84).isMultiple(of: count) {
                        precondition(edges[i] == original[i * 84 / count])
                    }
                    analyzer.push(impulse, impulse, size, rate)
                    analyzer.advance(dt: 2)
                    checkDisplay(analyzer, count: count)
                    precondition(analyzer.levels.allSatisfy { $0 > 0 },
                                 "Empty band at \(size) points, \(count) bars, \(rate) Hz")
                }
                analyzer.gainDB = 0
            }

            analyzer.configure(size: size, bandCount: 84)
            for (hz, band) in [(80.0, 4), (160, 9), (1000, 31), (4000, 54), (8000, 67)] {
                let signal = tone(hz, size: size)
                analyzer.push(signal, signal, signal.count, 48_000)
                analyzer.advance(dt: 2)
                let peak = analyzer.levels.firstIndex(of: analyzer.levels.max()!)!
                precondition(peak == band, "FFT \(size), \(hz) Hz, peak \(peak)")
            }
            // A bin-aligned sine spreads across exactly three Hann bins.
            // Splitting power among narrow bars must not duplicate it.
            let sine = tone(281.25, size: size)
            analyzer.push(sine, sine, size, 48_000)
            analyzer.advance(dt: 2)
            let reference = analyzer.levels
            for count in counts {
                analyzer.configure(size: size, bandCount: count)
                var total: Float = 0
                for level in analyzer.levels where level > 0 {
                    total += powf(10, (level * 50 - 59) / 10)
                }
                precondition(abs(total - 0.25 * 0.25) < 0.00001)
            }
            analyzer.configure(size: size, bandCount: 84)
            precondition(analyzer.levels == reference)
        }
        print("Passed 35 combinations at five sample rates, original boundaries and power conservation")
    }

    static func testHeldFrame() {
        let analyzer = SpectrumAnalyzer()
        let samples = tone(6000, size: 7680) + silence.prefix(512)
        analyzer.push(samples, samples, samples.count, 48_000)
        analyzer.advance(dt: 1)
        let saved = analyzer.levels
        for size in sizes {
            for count in counts {
                analyzer.configure(size: size, bandCount: count)
                let fresh = SpectrumAnalyzer()
                fresh.configure(size: size, bandCount: count)
                fresh.push(samples, samples, samples.count, 48_000)
                fresh.advance(dt: 2)
                precondition(analyzer.levels == fresh.levels && analyzer.peaks == analyzer.levels)
                if size == 512 { precondition(analyzer.levels.allSatisfy { $0 == 0 }) }
                if size == 8192 { precondition(analyzer.levels.max()! > 0.8) }
            }
        }
        analyzer.configure(size: 4096)
        analyzer.configure(size: 1536)
        analyzer.configure(size: 512, bandCount: 0)
        precondition(analyzer.size == 4096 && analyzer.bandCount == 84 && analyzer.levels == saved)
    }

    static func testInterpolationScope() {
        let analyzer = SpectrumAnalyzer()
        precondition(analyzer.interpolation == .highPrecision)
        analyzer.gainDB = 24
        for size in sizes {
            // Two impulses give a non-flat spectrum with every narrow bar visible.
            var samples = [Float](repeating: 0, count: size)
            samples[size / 2] = 1
            samples[size / 2 + size / 8] = 0.375
            for count in counts {
                for rate in [32_000.0, 44_100, 48_000, 96_000, 192_000] {
                    func measure(_ mode: SpectrumInterpolation) -> [Float] {
                        analyzer.reset()
                        analyzer.configure(size: size, bandCount: count, interpolation: mode)
                        analyzer.push(samples, samples, size, rate)
                        analyzer.advance(dt: 2)
                        checkDisplay(analyzer, count: count)
                        return analyzer.levels
                    }
                    let reference = measure(.off)
                    let edges = analyzer.bandEdges(rate: rate)
                    for mode in [SpectrumInterpolation.linear, .highPrecision] {
                        let result = measure(mode)
                        precondition(analyzer.bandEdges(rate: rate) == edges)
                        var before: Float = 0, after: Float = 0
                        for i in 0...count {
                            if i < count && edges[i + 1] - edges[i] < 1 - 1e-9 {
                                precondition(result[i] > 0 && result[i] < 1)
                                before += powf(10, reference[i] * 5)
                                after += powf(10, result[i] * 5)
                            } else {
                                // Check each run independently, including any run after a wide bar.
                                precondition(abs(before - after) <= before * 0.00001)
                                before = 0
                                after = 0
                                if i < count { precondition(result[i] == reference[i]) }
                            }
                        }
                    }
                }
            }
        }
        print("Passed interpolation scope, one-bin boundaries and narrow-region power conservation")
    }

    static func testBassInterpolation() {
        let analyzer = SpectrumAnalyzer()
        func select(_ mode: SpectrumInterpolation) {
            analyzer.configure(size: 2048, bandCount: 160, interpolation: mode)
        }
        for hz in [40.0, 50.0] {
            analyzer.reset()
            select(.off)
            let bass = tone(hz, size: 2048).map { $0 * 0.2 }
            analyzer.push(bass, bass, bass.count, 48_000)
            analyzer.advance(dt: 2)
            let original = analyzer.levels
            precondition(original[3] == original[4] && original[4] == original[5])
            // Redraw the held frame without waiting for any more audio.
            select(.linear)
            let linear = analyzer.levels
            precondition(linear[4] > linear[3] && linear[4] > linear[5])
            select(.highPrecision)
            let precise = analyzer.levels
            precondition(precise.firstIndex(of: precise.max()!) == (hz == 40 ? 3 : 5))
            select(.off)
            precondition(analyzer.levels == original)
        }

        // A mid-release wide bar must keep both its level and its peak across switches.
        let high = tone(6000, size: 2048)
        analyzer.push(high, high, high.count, 48_000)
        analyzer.advance(dt: 2)
        analyzer.push(silence, silence, 2048, 48_000)
        analyzer.advance(dt: 0.040)
        let levels = analyzer.levels, peaks = analyzer.peaks
        let i = peaks.firstIndex(of: peaks.max()!)!
        precondition(peaks[i] > levels[i] && levels[i] > 0)
        for mode in [SpectrumInterpolation.linear, .highPrecision, .off] {
            select(mode)
            precondition(analyzer.levels[i] == levels[i] && analyzer.peaks[i] == peaks[i])
        }
        print("Passed bass localization, held-frame mode changes and uninterrupted wide peaks")
    }

    static func testLiveChanges() {
        let analyzer = SpectrumAnalyzer()
        let signal = tone(6000, size: 256)
        let ready = DispatchSemaphore(value: 0)
        let stop = DispatchSemaphore(value: 0)
        let producer = DispatchGroup()
        DispatchQueue.global().async(group: producer) {
            analyzer.push(signal, signal, signal.count, 48_000)
            ready.signal()
            while stop.wait(timeout: .now()) == .timedOut {
                analyzer.push(signal, signal, signal.count, 48_000)
            }
        }
        ready.wait()
        for i in 0..<100 {
            let count = counts[i % counts.count]
            let modes = SpectrumInterpolation.allCases
            analyzer.configure(size: sizes[i % sizes.count], bandCount: count, interpolation: modes[i % modes.count])
            analyzer.advance(dt: 1 / 120)
            checkDisplay(analyzer, count: count)
        }
        stop.signal()
        producer.wait()
        analyzer.configure(size: 4096)
        let toneAfterSwitch = tone(6000)
        analyzer.push(toneAfterSwitch, toneAfterSwitch, toneAfterSwitch.count, 48_000)
        analyzer.advance(dt: 2)
        precondition(analyzer.hasSignal && analyzer.levels[62] > 0.9)
        print("Passed live FFT changes during PCM delivery")
    }

    static func testDefaultBands() {
        let analyzer = SpectrumAnalyzer()
        // Regression values for the first build's non-overlapping FFT bins.
        // On 96 kHz devices the one-bin minimum shifts the lowest bands.
        for (rate, bassBand) in [(44_100.0, 4), (96_000.0, 2), (48_000.0, 4)] {
            for (hz, band) in [(1000.0, 31), (8000, 67), (80, bassBand)] {
                let samples = tone(hz, rate: rate, size: 4096).map { $0 * 0.4 }
                analyzer.push(samples, samples, samples.count, rate)
                analyzer.advance(dt: 2)
                checkDisplay(analyzer, count: 84)
                precondition(analyzer.levels.firstIndex(of: analyzer.levels.max()!) == band,
                             "Original mode, \(rate) Hz, tone \(hz) Hz")
            }
        }
        // 80 Hz, amplitude 0.1 at 48 kHz, held steady.
        precondition(abs(analyzer.levels[4] - 0.771412) < 0.0001)
        precondition(analyzer.levels.filter { $0 > 0.5 }.count == 2)

        let bass = tone(80, size: 4096).map { $0 * 0.4 }
        let treble = tone(8000, size: 4096).map { $0 * 0.4 }
        let pair = zip(bass, treble).map(+)
        analyzer.push(pair, pair, pair.count, 48_000)
        analyzer.advance(dt: 2)
        let original = analyzer.levels
        precondition(abs(original[4] - 0.771412) < 0.0001 && abs(original[67] - 0.78) < 0.0001)

        analyzer.configure(size: 1024)
        analyzer.configure(size: 4096)
        precondition(analyzer.levels == original)

        analyzer.reset()
        analyzer.push(bass, bass, bass.count, 48_000)
        analyzer.advance(dt: 0.006)
        let first = analyzer.levels[4]
        precondition(abs(first - 0.771412 * (1 - expf(-1))) < 0.0001)
        analyzer.advance(dt: 0.075)
        let held = analyzer.levels[4]
        precondition(held > first && analyzer.peaks[4] == held)
        analyzer.advance(dt: 0.090)
        precondition(abs(analyzer.levels[4] - held * expf(-1)) < 0.0001)
        precondition(analyzer.peaks[4] == held)
        print("Passed original band positions, bass width, dual tone and fast response")
    }

    static func testResponse() {
        let analyzer = SpectrumAnalyzer()
        for fps in [60, 120] {
            let step = 48_000 / fps
            let dt = 1 / Double(fps)
            var elapsed: [Int] = []
            for size in sizes {
                analyzer.configure(size: size)
                analyzer.reset()
                let signal = tone(2250, size: 24_000).map { $0 * 0.48 }
                var heights: [Float] = []
                signal.withUnsafeBufferPointer { buffer in
                    for offset in stride(from: 0, to: signal.count, by: step) {
                        let p = buffer.baseAddress! + offset
                        analyzer.push(p, p, step, 48_000)
                        analyzer.advance(dt: dt)
                        heights.append(analyzer.levels.max()!)
                    }
                }
                let steady = heights.last!
                precondition(steady > 0.7)
                let rise = heights.firstIndex { $0 >= steady * 0.9 }! + 1
                if size == 4096 { precondition(rise == fps / 20) }
                elapsed.append(rise)
            }
            precondition(elapsed == elapsed.sorted() && elapsed.first! < elapsed.last!)
            print("48 kHz at \(fps) fps, frames to 90% for 512 through 8192: \(elapsed)")
        }
    }

    static func main() {
        testDefaultBands()
        testConfigurations()
        testInterpolationScope()
        testBassInterpolation()
        testHeldFrame()
        testLiveChanges()
        testResponse()
        let analyzer = SpectrumAnalyzer()
        precondition(analyzer.size == 4096 && analyzer.bandCount == 84)
        analyzer.push(silence, silence, silence.count, 48_000)
        analyzer.advance(dt: 1)
        precondition(analyzer.hasSamples && !analyzer.hasSignal)
        precondition(analyzer.levels.allSatisfy { $0 == 0 })
        analyzer.push([0], [0.2], 1, 48_000)
        analyzer.push(silence, silence, silence.count, 48_000)
        analyzer.advance(dt: 1)
        precondition(analyzer.hasSignal && analyzer.levels.allSatisfy { $0 == 0 })

        let signal = tone(6000)
        let inverted = signal.map { -$0 }
        analyzer.push(signal, inverted, signal.count, 48_000)
        analyzer.advance(dt: 2)
        let fullScale = analyzer.levels[62]
        precondition(abs(fullScale * 50 - 59 - 20 * log10f(0.25)) < 0.001)
        analyzer.push(signal, silence, signal.count, 48_000)
        analyzer.advance(dt: 2)
        precondition(abs((fullScale - analyzer.levels[62]) * 50 - 3.0103) < 0.001)

        for fps in [60.0, 120.0] {
            analyzer.reset()
            precondition(!analyzer.hasSamples && !analyzer.hasSignal)
            analyzer.push(signal, signal, signal.count, 48_000)
            analyzer.advance(dt: 2)
            analyzer.push(silence, silence, silence.count, 48_000)
            for i in 1...Int(fps * 2) {
                analyzer.advance(dt: 1 / fps)
                let t = max(0, Double(i) / fps - 0.120) / 0.850
                let expected = max(analyzer.levels[62], fullScale - Float(t * (0.4 + 0.6 * t)))
                precondition(abs(analyzer.peaks[62] - expected) < 0.00001)
            }
            precondition(analyzer.peaks.allSatisfy { $0 == 0 })
        }

        // A stalled consumer can skip windows, but it must never see a torn one.
        analyzer.reset()
        let producer = DispatchGroup()
        producer.enter()
        DispatchQueue.global().async {
            for _ in 0..<10_000 {
                analyzer.push(signal, inverted, signal.count, 48_000)
                analyzer.push(silence, silence, silence.count, 48_000)
            }
            analyzer.push(signal, signal, signal.count, 48_000)
            producer.leave()
        }
        repeat {
            analyzer.advance(dt: 2)
            precondition(analyzer.levels[62] == 0 || abs(analyzer.levels[62] - fullScale) < 0.0001)
        } while producer.wait(timeout: .now()) == .timedOut
        analyzer.advance(dt: 1 / 120)
        for _ in 0..<240 { analyzer.advance(dt: 1 / 120) }
        precondition(analyzer.peaks.allSatisfy { $0 == 0 })
        print("Passed 4096-point FFT, original bands, stereo power, sample rates, peak timing, mailbox and signal loss")
    }
}
