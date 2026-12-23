import AppKit

struct Palette {
    let name: Message
    let colors: [NSColor]

    init(_ name: Message, _ rgb: [Int]) {
        self.name = name
        colors = rgb.map {
            NSColor(srgbRed: CGFloat($0 >> 16) / 255,
                    green: CGFloat(($0 >> 8) & 255) / 255,
                    blue: CGFloat($0 & 255) / 255, alpha: 1)
        }
    }

    var gradient: NSGradient { NSGradient(colors: colors)! }

    var swatch: NSImage {
        let gradient = self.gradient
        return NSImage(size: NSSize(width: 36, height: 13), flipped: false) { rect in
            let path = NSBezierPath(roundedRect: rect.insetBy(dx: 0.5, dy: 0.5), xRadius: 4, yRadius: 4)
            gradient.draw(in: path, angle: 0)
            NSColor.labelColor.withAlphaComponent(0.15).setStroke()
            path.lineWidth = 0.75
            path.stroke()
            return true
        }
    }

    static let all = [
        Palette(.aurora, [0x54efbf, 0x57c8ff, 0xaf94ff]),
        Palette(.sunset, [0xffd56e, 0xff874b, 0xff517f, 0xbd67fa]),
        Palette(.tropical, [0xe1ff67, 0x66f19a, 0x17dfd7, 0x38baff]),
        Palette(.ocean, [0x1ce9f5, 0x008bff, 0x4954ed, 0x8e67ff]),
        Palette(.sakura, [0xff90b8, 0xffc8dc, 0xc9acff, 0x83dbff]),
        Palette(.neon, [0x00ecff, 0x4764ff, 0xc346ff, 0xff4394]),
        Palette(.amber, [0xff8546, 0xffcc55, 0xfff3c4, 0xf5a653]),
        Palette(.rose, [0xff5369, 0xff7ec9, 0xc87dff, 0x815dff]),
        Palette(.mint, [0x00d599, 0x8dffd8, 0xe4ffff, 0x64ddff]),
        Palette(.rainbow, [0xff5a71, 0xffac48, 0xffed69, 0x63f59d, 0x4bdcff, 0x8e88ff, 0xef7cff]),
        Palette(.moon, [0xd8eaff, 0xffffff, 0xe8e2ff]),
        Palette(.graphite, [0x1d2534, 0x566176, 0x25283b])
    ]
}

struct Settings: Codable {
    var language: AppLanguage?
    var locked = false
    var passThrough = false
    var floating = true
    var showPeaks = true
    var palette = 0
    var scale = 100
    var opacity = 100
    var gain = 0
    var origin: CGPoint?
    var fftSize = SpectrumAnalyzer.defaultSize
    var barCount = SpectrumAnalyzer.defaultBandCount
    var interpolation: SpectrumInterpolation = .highPrecision

    // Original mode in the old dual-mode build ignored both stored selections.
    private enum LegacyKey: String, CodingKey { case original }

    static let sizes = [70, 85, 100, 125, 150, 200]
    static let opacityRange = 10...100
    static let opacityPresets = [20, 40, 60, 80, 100]
    static let gains = [-12, -6, 0, 6, 12, 18, 24]
    private static let key = "desktopSpectrum.v1"

    init() {}

    // Decode new options independently so old installations keep their desktop settings.
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        language = try? c.decode(AppLanguage.self, forKey: .language)
        locked = try c.decodeIfPresent(Bool.self, forKey: .locked) ?? locked
        passThrough = try c.decodeIfPresent(Bool.self, forKey: .passThrough) ?? passThrough
        floating = try c.decodeIfPresent(Bool.self, forKey: .floating) ?? floating
        showPeaks = try c.decodeIfPresent(Bool.self, forKey: .showPeaks) ?? showPeaks
        origin = try c.decodeIfPresent(CGPoint.self, forKey: .origin)
        if let i = try? c.decode(Int.self, forKey: .palette), Palette.all.indices.contains(i) { palette = i }
        if let i = try? c.decode(Int.self, forKey: .scale), Self.sizes.contains(i) { scale = i }
        if let i = try? c.decode(Int.self, forKey: .opacity), Self.opacityRange.contains(i) { opacity = i }
        if let i = try? c.decode(Int.self, forKey: .gain), Self.gains.contains(i) { gain = i }
        if let mode = try? c.decode(SpectrumInterpolation.self, forKey: .interpolation) { interpolation = mode }
        let legacy = try decoder.container(keyedBy: LegacyKey.self)
        let usingOriginal = (try? legacy.decode(Bool.self, forKey: .original)) ?? false
        if !usingOriginal {
            if let i = try? c.decode(Int.self, forKey: .fftSize), SpectrumAnalyzer.fftSizes.contains(i) { fftSize = i }
            if let i = try? c.decode(Int.self, forKey: .barCount), SpectrumAnalyzer.bandCounts.contains(i) { barCount = i }
        }
    }

    static func load() -> Settings {
        guard let data = UserDefaults.standard.data(forKey: key) else { return Settings() }
        return (try? JSONDecoder().decode(Settings.self, from: data)) ?? Settings()
    }

    func save() {
        if let data = try? JSONEncoder().encode(self) { UserDefaults.standard.set(data, forKey: Self.key) }
    }

    var size: NSSize {
        let ratio = CGFloat(scale) / 100
        return NSSize(width: round(420 * ratio), height: round(88 * ratio))
    }
}
