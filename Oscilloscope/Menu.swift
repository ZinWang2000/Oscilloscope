import AppKit

private extension SpectrumInterpolation {
    var label: Message {
        switch self {
        case .off: return .interpolationOff
        case .linear: return .interpolationLinear
        case .highPrecision: return .interpolationHighPrecision
        }
    }
}

extension AppDelegate: NSMenuDelegate {
    private enum Command: Int {
        case pause, hide, fftSize, barCount, interpolation, palette, size, opacity, gain, peaks
        case lock, passThrough, float, position, language, retry, privacy, quit
    }

    func makeMenu() -> NSMenu {
        let menu = NSMenu(title: "Oscilloscope")
        menu.autoenablesItems = false
        menu.delegate = self
        return menu
    }

    func menuDidClose(_ menu: NSMenu) {
        // Dragging can send dozens of values. Persist the final one once per menu session.
        saveOpacityIfNeeded()
    }

    func menuNeedsUpdate(_ menu: NSMenu) {
        languageDidChange()
        menu.removeAllItems()
        func add(_ label: String, _ command: Command, in parent: NSMenu? = nil, value: Int = 0,
                 checked: Bool = false, icon: String? = nil, enabled: Bool = true) -> NSMenuItem {
            let entry = NSMenuItem(title: label, action: #selector(selectCommand(_:)), keyEquivalent: "")
            entry.target = self
            entry.tag = command.rawValue
            entry.representedObject = value
            entry.state = checked ? .on : .off
            entry.isEnabled = enabled
            if let icon { entry.image = NSImage(systemSymbolName: icon, accessibilityDescription: nil) }
            (parent ?? menu).addItem(entry)
            return entry
        }
        func submenu(_ label: String, icon: String) -> NSMenu {
            let root = NSMenuItem(title: label, action: nil, keyEquivalent: "")
            root.image = NSImage(systemSymbolName: icon, accessibilityDescription: nil)
            let children = NSMenu(title: label)
            children.autoenablesItems = false
            root.submenu = children
            menu.addItem(root)
            return children
        }

        menu.addItem(.sectionHeader(title: "Oscilloscope"))
        menu.addItem(withTitle: status, action: nil, keyEquivalent: "").isEnabled = false
        menu.addItem(.separator())
        _ = add(strings[paused ? .resume : .pause], .pause, icon: paused ? "play" : "pause", enabled: !hidden)
        _ = add(strings[hidden ? .show : .hide], .hide, icon: hidden ? "eye" : "eye.slash")
        menu.addItem(.separator())

        let fft = submenu("\(strings[.fft]) · \(settings.fftSize)", icon: "waveform")
        for size in SpectrumAnalyzer.fftSizes {
            let hint: String
            switch size {
            case SpectrumAnalyzer.defaultSize: hint = " · " + strings[.standard]
            case 512: hint = " · " + strings[.fast]
            case 8192: hint = " · " + strings[.fine]
            default: hint = ""
            }
            _ = add(String(size) + hint, .fftSize, in: fft, value: size, checked: settings.fftSize == size)
        }
        let bars = submenu("\(strings[.bars]) · \(settings.barCount)", icon: "chart.bar.fill")
        for count in SpectrumAnalyzer.bandCounts {
            let hint = count == SpectrumAnalyzer.defaultBandCount ? " · " + strings[.standard] : ""
            _ = add(String(count) + hint, .barCount, in: bars, value: count, checked: settings.barCount == count)
        }
        let interpolation = submenu(strings[.interpolation], icon: "chart.xyaxis.line")
        for mode in SpectrumInterpolation.allCases {
            let option = add(strings[mode.label], .interpolation, in: interpolation, checked: settings.interpolation == mode)
            option.representedObject = mode
        }
        menu.addItem(.separator())

        let themes = submenu(strings[.colors], icon: "paintpalette")
        for (index, palette) in Palette.all.enumerated() {
            add(strings[palette.name], .palette, in: themes, value: index,
                checked: settings.palette == index).image = palette.swatch
        }
        let sizes = submenu(strings[.size], icon: "arrow.up.left.and.arrow.down.right")
        for size in Settings.sizes {
            _ = add("\(size)%", .size, in: sizes, value: size, checked: settings.scale == size)
        }
        let title = strings[.opacity]
        let opacity = submenu("\(title) · \(settings.opacity)%", icon: "circle.lefthalf.filled")
        let parent = menu.items.last
        let sliderItem = NSMenuItem()
        sliderItem.view = OpacityControl(value: settings.opacity, label: title) { [weak self, weak opacity, weak parent] value in
            self?.setOpacity(value, preview: true)
            parent?.title = "\(title) · \(value)%"
            for item in opacity?.items ?? [] where item.representedObject is Int {
                item.state = item.representedObject as? Int == value ? .on : .off
            }
        }
        opacity.addItem(sliderItem)
        opacity.addItem(.separator())
        for value in Settings.opacityPresets {
            let hint = value == 100 ? " · " + strings[.standard] : ""
            _ = add("\(value)%" + hint, .opacity, in: opacity, value: value, checked: settings.opacity == value)
        }
        let gains = submenu(strings[.gain], icon: "slider.horizontal.3")
        for gain in Settings.gains {
            let label = gain == 0 ? "0 dB · " + strings[.standard] : (gain > 0 ? "+" : "") + "\(gain) dB"
            _ = add(label, .gain, in: gains, value: gain, checked: settings.gain == gain)
        }
        _ = add(strings[.peaks], .peaks, checked: settings.showPeaks)
        menu.addItem(.separator())

        _ = add(strings[.lock], .lock, checked: settings.locked)
        add(strings[.pass], .passThrough, checked: settings.passThrough).toolTip = strings[.passHint]
        add(strings[.floating], .float, checked: settings.floating).toolTip = strings[.floatingHint]
        _ = add(strings[.center], .position, enabled: !settings.locked)
        menu.addItem(.separator())

        let languages = submenu(strings[.language] + " · " + strings.language.name, icon: "globe")
        _ = add(strings[.system], .language, in: languages, checked: settings.language == nil)
        languages.addItem(.separator())
        for language in AppLanguage.allCases {
            let option = add(language.name, .language, in: languages, checked: settings.language == language)
            option.representedObject = language.rawValue
        }
        menu.addItem(.separator())
        _ = add(strings[.retry], .retry, icon: "arrow.clockwise")
        _ = add(strings[.privacy], .privacy, icon: "hand.raised")
        menu.addItem(.separator())
        add(strings[.quit], .quit).keyEquivalent = "q"
    }

    @objc private func selectCommand(_ sender: NSMenuItem) {
        guard let command = Command(rawValue: sender.tag) else { return }
        let value = sender.representedObject as? Int ?? 0
        switch command {
        case .language:
            chooseLanguage((sender.representedObject as? String).flatMap(AppLanguage.init(rawValue:)))
            return
        case .pause: togglePause(); return
        case .hide: toggleVisibility(); return
        case .retry: retry(); return
        case .quit: NSApp.terminate(nil); return
        case .privacy:
            if let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_ScreenCapture") {
                NSWorkspace.shared.open(url)
            }
            return
        case .position: resetPosition(); return
        case .opacity: setOpacity(value); return
        case .fftSize: settings.fftSize = value
        case .barCount: settings.barCount = value
        case .interpolation:
            guard let mode = sender.representedObject as? SpectrumInterpolation else { return }
            settings.interpolation = mode
        case .palette: settings.palette = value
        case .size: settings.scale = value
        case .gain: settings.gain = value
        case .peaks: settings.showPeaks.toggle()
        case .lock: settings.locked.toggle()
        case .passThrough: settings.passThrough.toggle()
        case .float: settings.floating.toggle()
        }
        applySettings()
    }
}

/// Fixed space for the percentage keeps the slider track still as the number changes.
private final class OpacityControl: NSView {
    private let percentage = NSTextField(labelWithString: "")
    private let onChange: (Int) -> Void

    init(value: Int, label: String, onChange: @escaping (Int) -> Void) {
        self.onChange = onChange
        super.init(frame: NSRect(x: 0, y: 0, width: 248, height: 38))
        let range = Settings.opacityRange
        let slider = NSSlider(value: Double(value), minValue: Double(range.lowerBound),
                              maxValue: Double(range.upperBound), target: self, action: #selector(changed(_:)))
        slider.frame = NSRect(x: 13, y: 8, width: 172, height: 22)
        slider.autoresizingMask = [.width]
        slider.isContinuous = true
        slider.setAccessibilityLabel(label)
        slider.setAccessibilityValueDescription("\(value)%")
        addSubview(slider)

        percentage.font = .monospacedDigitSystemFont(ofSize: 13, weight: .medium)
        percentage.alignment = .right
        percentage.stringValue = "\(value)%"
        percentage.frame = NSRect(x: 189, y: 10, width: 46, height: 18)
        percentage.autoresizingMask = [.minXMargin]
        percentage.setAccessibilityElement(false)
        addSubview(percentage)
    }

    required init?(coder: NSCoder) { nil }

    @objc private func changed(_ sender: NSSlider) {
        let value = Int(sender.doubleValue.rounded())
        let text = "\(value)%"
        guard text != percentage.stringValue else { return }
        percentage.stringValue = text
        sender.setAccessibilityValueDescription(text)
        onChange(value)
    }
}
