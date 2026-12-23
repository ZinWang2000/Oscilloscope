import AppKit

/// Verifies the real AppKit window without starting the audio capture or showing a panel.
@main
@MainActor
struct PanelTests {
    static func testSettings() throws {
        func decode(_ json: String) throws -> Settings {
            try JSONDecoder().decode(Settings.self, from: Data(json.utf8))
        }

        let defaults = Settings()
        precondition(defaults.fftSize == 4096 && defaults.barCount == 84)
        let saved = try decode(#"{"origin":[123,456],"locked":true,"passThrough":true,"floating":false,"showPeaks":false,"scale":150,"palette":3,"gain":6}"#)
        precondition(saved.origin == CGPoint(x: 123, y: 456) && saved.locked && saved.passThrough)
        precondition(!saved.floating && !saved.showPeaks && saved.scale == 150 && saved.palette == 3 && saved.gain == 6)
        precondition(saved.fftSize == 4096 && saved.barCount == 84)
        precondition(saved.language == nil)
        precondition(defaults.interpolation == .highPrecision && saved.interpolation == .highPrecision)
        let previous = try decode(#"{"fftSize":2048,"barCount":160,"opacity":37}"#)
        precondition(previous.interpolation == .highPrecision && previous.fftSize == 2048)
        precondition(previous.barCount == 160 && previous.opacity == 37)
        for invalid in [#""unknown""#, "null", "1", "true", "[]"] {
            let fallback = try decode(#"{"interpolation":\#(invalid),"fftSize":1024,"barCount":96,"opacity":80}"#)
            precondition(fallback.interpolation == .highPrecision && fallback.fftSize == 1024)
            precondition(fallback.barCount == 96 && fallback.opacity == 80)
        }
        for mode in SpectrumInterpolation.allCases {
            var selection = previous
            selection.interpolation = mode
            let restored = try JSONDecoder().decode(Settings.self, from: JSONEncoder().encode(selection))
            precondition(restored.interpolation == mode && restored.opacity == previous.opacity)
            precondition(restored.fftSize == previous.fftSize && restored.barCount == previous.barCount)
        }
        precondition(defaults.opacity == 100 && saved.opacity == 100)
        for invalid in ["9", "101", "50.5", "null", #""60""#, "false"] {
            let fallback = try decode(#"{"opacity":\#(invalid),"gain":6,"locked":true}"#)
            precondition(fallback.opacity == 100 && fallback.gain == 6 && fallback.locked)
        }
        for percent in 10...100 {
            var selection = saved
            selection.opacity = percent
            let restored = try JSONDecoder().decode(Settings.self, from: JSONEncoder().encode(selection))
            precondition(restored.opacity == percent && restored.origin == saved.origin && restored.passThrough)
        }
        let unknown = try decode(#"{"language":"unknown","barCount":96,"locked":true}"#)
        precondition(unknown.language == nil && unknown.barCount == 96 && unknown.locked)
        var localized = saved
        for choice in AppLanguage.allCases {
            localized.language = choice
            let restored = try JSONDecoder().decode(Settings.self, from: JSONEncoder().encode(localized))
            precondition(restored.language == choice && restored.origin == saved.origin)
            precondition(restored.scale == saved.scale && restored.locked && restored.passThrough)
        }

        // The old original mode used 4096 points and 84 bars regardless of its inactive menu selections.
        let legacy = try decode(#"{"original":true,"fftSize":512,"fastOriginalResponse":false,"frequencyScale":"linear","barCount":160,"compensation":"aWeighted","palette":4}"#)
        precondition(legacy.fftSize == 4096 && legacy.barCount == 84 && legacy.palette == 4)
        let active = try decode(#"{"original":false,"fftSize":1024,"frequencyScale":"linear","barCount":128}"#)
        precondition(active.fftSize == 1024 && active.barCount == 128)
        let current = try decode(#"{"fftSize":2048}"#)
        precondition(current.fftSize == 2048 && current.barCount == 84)
        for invalid in ["3", "null", #""2048""#, "false", "[]"] {
            let fallback = try decode(#"{"fftSize":\#(invalid),"barCount":96,"palette":4}"#)
            precondition(fallback.fftSize == 4096 && fallback.barCount == 96 && fallback.palette == 4)
        }
        for invalid in ["0", "80", "161", "null", #""128""#, "false", "[]"] {
            let fallback = try decode(#"{"fftSize":8192,"barCount":\#(invalid),"palette":4}"#)
            precondition(fallback.fftSize == 8192 && fallback.barCount == 84 && fallback.palette == 4)
        }

        let removed = ["original", "fastOriginalResponse", "frequencyScale", "compensation"]
        for size in SpectrumAnalyzer.fftSizes {
            for count in SpectrumAnalyzer.bandCounts {
                var selection = saved
                selection.fftSize = size
                selection.barCount = count
                let data = try JSONEncoder().encode(selection)
                let json = try JSONSerialization.jsonObject(with: data) as! [String: Any]
                precondition(removed.allSatisfy { json[$0] == nil })
                let restored = try JSONDecoder().decode(Settings.self, from: data)
                precondition(restored.fftSize == size && restored.barCount == count)
                precondition(restored.scale == 150 && restored.palette == 3)
                precondition(restored.origin == saved.origin && restored.locked && restored.passThrough)
                precondition(!restored.floating && !restored.showPeaks && restored.gain == 6)
            }
        }
        print("Passed FFT size, bar count and interpolation migration, persistence and independent fallback")
    }

    static func testOpacity() {
        var config = Settings()
        let panel = SpectrumPanel(settings: config)
        let view = panel.spectrum
        let bitmap = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: Int(view.bounds.width * 2),
            pixelsHigh: Int(view.bounds.height * 2), bitsPerSample: 8, samplesPerPixel: 4,
            hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
        bitmap.size = view.bounds.size
        NSGraphicsContext.saveGraphicsState()
        defer { NSGraphicsContext.restoreGraphicsState() }
        NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: bitmap)

        // Scan through a bar without assuming an exact height or peak position.
        let x = bitmap.pixelsWide / (2 * view.analyzer.bandCount)
        let alphaStep: CGFloat = 1 / 255
        for pass in [false, true] {
            config.passThrough = pass
            for percent in [100, 10, 37, 80] {
                config.opacity = percent
                panel.apply(config)
                precondition(panel.alphaValue == 1 && panel.ignoresMouseEvents == pass)
                view.draw(view.bounds)
                let alpha = (0..<bitmap.pixelsHigh).map { bitmap.colorAt(x: x, y: $0)!.alphaComponent }
                let background = alpha.min()!
                precondition(abs(background - (pass ? 0 : alphaStep)) < alphaStep / 2)
                let strokes = alpha.split { $0 <= 2 * alphaStep }
                precondition(strokes.count == 2)
                for stroke in strokes {
                    // Allow for the one-step hit surface and rounding to 8-bit alpha.
                    precondition(abs(stroke.max()! - CGFloat(percent) / 100) <= 2 * alphaStep)
                }
            }
        }
        print("Passed opacity persistence, bar and peak rendering, and click-through hit surface")
    }

    static func main() throws {
        _ = NSApplication.shared
        try testSettings()
        testOpacity()
        var config = Settings()
        let panel = SpectrumPanel(settings: config)
        precondition(!panel.isOpaque && !panel.hasShadow && !panel.canBecomeKey)
        precondition(panel.isMovable && !panel.ignoresMouseEvents)
        precondition(panel.frame.size == NSSize(width: 420, height: 88))
        let originalFrame = panel.frame
        precondition(panel.spectrum.analyzer.size == 4096 && panel.spectrum.analyzer.bandCount == 84)
        precondition(panel.spectrum.analyzer.interpolation == .highPrecision)
        precondition(SpectrumAnalyzer.fftSizes == [512, 1024, 2048, 4096, 8192])
        precondition(SpectrumAnalyzer.bandCounts == [32, 48, 64, 84, 96, 128, 160])
        for size in SpectrumAnalyzer.fftSizes {
            config.fftSize = size
            for count in SpectrumAnalyzer.bandCounts {
                config.barCount = count
                for mode in SpectrumInterpolation.allCases {
                    config.interpolation = mode
                    panel.apply(config)
                    let analyzer = panel.spectrum.analyzer
                    precondition(analyzer.interpolation == mode)
                    precondition(analyzer.size == size && analyzer.bandCount == count)
                    precondition(analyzer.levels.count == count && analyzer.peaks.count == count)
                    precondition(panel.frame == originalFrame)
                }
            }
        }
        print("Passed all FFT size, bar count and interpolation combinations with a stable panel frame")
        for lock in [true, false] {
            for pass in [true, false] {
                config.locked = lock
                config.passThrough = pass
                panel.apply(config)
                precondition(panel.isMovable == !lock)
                precondition(panel.ignoresMouseEvents == pass)
            }
        }
        for index in Palette.all.indices {
            config.palette = index
            panel.apply(config)
            precondition(panel.spectrum.palette == index)
            precondition(Palette.all[index].swatch.isValid)
        }
        config.floating = false
        config.showPeaks = false
        panel.apply(config)
        precondition(panel.level.rawValue < NSWindow.Level.normal.rawValue)
        precondition(!panel.spectrum.showPeaks)
        config.floating = true
        for size in Settings.sizes {
            config.scale = size
            panel.apply(config)
            precondition(panel.frame.size == config.size && panel.level == .floating)
            precondition(panel.spectrum.analyzer.size == config.fftSize && panel.spectrum.analyzer.bandCount == config.barCount)
        }
        panel.position(at: CGPoint(x: -999_999, y: -999_999))
        precondition(NSScreen.screens.contains { $0.visibleFrame.intersects(panel.frame) })
        print("Passed panel levels, lock, pass-through, palettes, sizes and display recovery")
    }
}
