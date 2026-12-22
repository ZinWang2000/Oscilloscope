import AppKit

extension AppDelegate: NSMenuDelegate {
    private enum Command: Int {
        case pause, hide, fftSize, barCount, palette, size, gain, peaks
        case lock, passThrough, float, position, language, retry, privacy, quit
    }

    func makeMenu() -> NSMenu {
        let menu = NSMenu(title: "Oscilloscope")
        menu.autoenablesItems = false
        menu.delegate = self
        return menu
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
        case .fftSize: settings.fftSize = value
        case .barCount: settings.barCount = value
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
