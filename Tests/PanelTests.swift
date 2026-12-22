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
        print("Passed FFT size and bar count migration, persistence and independent fallback")
    }

    static func main() throws {
        _ = NSApplication.shared
        try testSettings()
        var config = Settings()
        let panel = SpectrumPanel(settings: config)
        precondition(!panel.isOpaque && !panel.hasShadow && !panel.canBecomeKey)
        precondition(panel.isMovable && !panel.ignoresMouseEvents)
        precondition(panel.frame.size == NSSize(width: 420, height: 88))
        let originalFrame = panel.frame
        precondition(panel.spectrum.analyzer.size == 4096 && panel.spectrum.analyzer.bandCount == 84)
        precondition(SpectrumAnalyzer.fftSizes == [512, 1024, 2048, 4096, 8192])
        precondition(SpectrumAnalyzer.bandCounts == [32, 48, 64, 84, 96, 128, 160])
        for size in SpectrumAnalyzer.fftSizes {
            config.fftSize = size
            for count in SpectrumAnalyzer.bandCounts {
                config.barCount = count
                panel.apply(config)
                let analyzer = panel.spectrum.analyzer
                precondition(analyzer.size == size && analyzer.bandCount == count)
                precondition(analyzer.levels.count == count && analyzer.peaks.count == count)
                precondition(panel.frame == originalFrame)
            }
        }
        print("Passed all 35 FFT size and bar count combinations with a stable panel frame")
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
