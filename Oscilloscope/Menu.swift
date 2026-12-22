import AppKit

extension AppDelegate: NSMenuDelegate {
    private enum Command: Int {
        case pause, hide, fftSize, barCount, palette, size, gain, peaks
        case lock, passThrough, float, position, retry, privacy, quit
    }

    func makeMenu() -> NSMenu {
        let menu = NSMenu(title: "Oscilloscope")
        menu.autoenablesItems = false
        menu.delegate = self
        return menu
    }

    func menuNeedsUpdate(_ menu: NSMenu) {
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
        _ = add(paused ? "继续采集" : "暂停采集", .pause, icon: paused ? "play" : "pause", enabled: !hidden)
        _ = add(hidden ? "显示频谱" : "隐藏频谱", .hide, icon: hidden ? "eye" : "eye.slash")
        menu.addItem(.separator())

        let fft = submenu("FFT 点数 · \(settings.fftSize)", icon: "waveform")
        for size in SpectrumAnalyzer.fftSizes {
            let hint: String
            switch size {
            case SpectrumAnalyzer.defaultSize: hint = "（默认）"
            case 512: hint = "（响应最快）"
            case 8192: hint = "（频率分辨率最高）"
            default: hint = ""
            }
            _ = add("\(size) 点" + hint, .fftSize, in: fft, value: size, checked: settings.fftSize == size)
        }
        let bars = submenu("频谱条数 · \(settings.barCount)", icon: "chart.bar.fill")
        for count in SpectrumAnalyzer.bandCounts {
            let hint = count == SpectrumAnalyzer.defaultBandCount ? "（默认）" : ""
            _ = add("\(count) 根" + hint, .barCount, in: bars, value: count, checked: settings.barCount == count)
        }
        menu.addItem(.separator())

        let themes = submenu("渐变配色", icon: "paintpalette")
        for (index, palette) in Palette.all.enumerated() {
            add(palette.name, .palette, in: themes, value: index,
                checked: settings.palette == index).image = palette.swatch
        }
        let sizes = submenu("显示大小", icon: "arrow.up.left.and.arrow.down.right")
        for size in Settings.sizes {
            _ = add("\(size)%", .size, in: sizes, value: size, checked: settings.scale == size)
        }
        let gains = submenu("频谱增益", icon: "slider.horizontal.3")
        for gain in Settings.gains {
            let label = gain == 0 ? "0 dB（默认）" : (gain > 0 ? "+" : "") + "\(gain) dB"
            _ = add(label, .gain, in: gains, value: gain, checked: settings.gain == gain)
        }
        _ = add("峰值横线", .peaks, checked: settings.showPeaks)
        menu.addItem(.separator())

        _ = add("位置锁定", .lock, checked: settings.locked)
        add("鼠标穿透", .passThrough, checked: settings.passThrough).toolTip = "点击将传递给下方窗口，可在菜单栏关闭"
        add("始终置顶", .float, checked: settings.floating).toolTip = "关闭后放在桌面层"
        _ = add("移到屏幕底部中央", .position, enabled: !settings.locked)
        menu.addItem(.separator())

        _ = add("重新连接音频", .retry, icon: "arrow.clockwise")
        _ = add("系统音频权限…", .privacy, icon: "hand.raised")
        menu.addItem(.separator())
        add("退出 Oscilloscope", .quit).keyEquivalent = "q"
    }

    @objc private func selectCommand(_ sender: NSMenuItem) {
        guard let command = Command(rawValue: sender.tag) else { return }
        let value = sender.representedObject as? Int ?? 0
        switch command {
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
