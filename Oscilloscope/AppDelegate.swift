import AppKit
import QuartzCore

@main
@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
    static func main() {
        let app = NSApplication.shared
        let delegate = AppDelegate()
        app.delegate = delegate
        app.setActivationPolicy(.accessory)
        withExtendedLifetime(delegate) { app.run() }
    }

    var settings = Settings.load()
    private var hasUnsavedOpacity = false
    private(set) lazy var panel = SpectrumPanel(settings: settings)
    private lazy var item = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
    private let capture = AudioCapture()
    private var link: CADisplayLink?
    private var reconnect: DispatchWorkItem?
    private var lastFrame: CFTimeInterval = 0
    private var idleFor: Double = 0
    private var idle = false
    private var sleeping = false
    private var started = false
    private var receivedPCM = false
    private var receivedSignal = false
    private var firstDraw = false
    private(set) var paused = false
    private(set) var hidden = false
    private var captureError: CaptureError?
    private(set) lazy var strings = Strings(.resolve(settings.language))

    func applicationDidFinishLaunching(_ notification: Notification) {
        updateLanguage()
        item.menu = makeMenu()
        panel.spectrum.menu = makeMenu()
        panel.spectrum.onDragEnd = { [weak self] in self?.finishDrag() }
        panel.spectrum.onClick = { [weak self] in self?.togglePause() }
        panel.orderFrontRegardless()
        link = panel.spectrum.displayLink(target: self, selector: #selector(tick(_:)))
        link?.isPaused = true
        setFrameRate(idle: false)
        link?.add(to: .main, forMode: .common)

        let nc = NotificationCenter.default
        nc.addObserver(self, selector: #selector(languageDidChange),
                       name: NSLocale.currentLocaleDidChangeNotification, object: nil)
        nc.addObserver(self, selector: #selector(screensChanged),
                       name: NSApplication.didChangeScreenParametersNotification, object: nil)
        nc.addObserver(self, selector: #selector(screenChanged),
                       name: NSWindow.didChangeScreenNotification, object: panel)
        let workspace = NSWorkspace.shared.notificationCenter
        workspace.addObserver(self, selector: #selector(sleep), name: NSWorkspace.willSleepNotification, object: nil)
        workspace.addObserver(self, selector: #selector(wake), name: NSWorkspace.didWakeNotification, object: nil)
        report("窗口已显示 \(panel.frame)，屏幕最高 \(panel.screen?.maximumFramesPerSecond ?? 0) Hz")
        scheduleStart(after: 0.15)
    }

    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        if hidden { toggleVisibility() }
        return true
    }

    func applicationWillTerminate(_ notification: Notification) {
        saveOpacityIfNeeded()
        link?.invalidate()
        link = nil
        stop()
        NotificationCenter.default.removeObserver(self)
        NSWorkspace.shared.notificationCenter.removeObserver(self)
    }

    func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool { true }

    private func report(_ message: String) {
        // Launch diagnostics include state transitions only. No samples, app names or audio files.
        FileHandle.standardError.write(Data(("[Oscilloscope] " + message + "\n").utf8))
    }

    private var shouldRun: Bool { !paused && !hidden && !sleeping }

    private func scheduleStart(after delay: Double) {
        reconnect?.cancel()
        guard shouldRun else { return }
        let job = DispatchWorkItem { [weak self] in self?.start() }
        reconnect = job
        DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: job)
    }

    private func start() {
        stop()
        guard shouldRun else { return }
        captureError = nil
        let analyzer = panel.spectrum.analyzer
        analyzer.reset()
        panel.spectrum.needsDisplay = true
        receivedPCM = false
        receivedSignal = false
        firstDraw = false
        report("正在启动系统音频采集")
        do {
            try capture.start(onSamples: { [analyzer] l, r, frames, rate in
                analyzer.push(l, r, frames, rate)
            }, onDeviceChange: { [weak self] in self?.scheduleStart(after: 0.35) })
            started = true
            lastFrame = 0
            idleFor = 0
            setFrameRate(idle: false)
            link?.isPaused = false
            report("Core Audio 已启动，\(analyzer.size) 点 FFT，\(analyzer.bandCount) 个偏移对数频段")
        } catch {
            captureError = error as? CaptureError ?? CaptureError(reason: .unknownError, code: -1)
            report(status)
        }
        updateIcon()
    }

    private func stop() {
        reconnect?.cancel()
        reconnect = nil
        link?.isPaused = true
        capture.stop()
        started = false
    }

    @objc private func sleep() {
        sleeping = true
        stop()
    }

    @objc private func wake() {
        sleeping = false
        scheduleStart(after: 0.6)
    }

    func retry() {
        if hidden { hidden = false; panel.orderFrontRegardless() }
        paused = false
        scheduleStart(after: 0.05)
    }

    func togglePause() {
        paused.toggle()
        if paused { stop() } else { scheduleStart(after: 0) }
        updateIcon()
    }

    func toggleVisibility() {
        hidden.toggle()
        if hidden {
            stop()
            panel.orderOut(nil)
        } else {
            panel.orderFrontRegardless()
            scheduleStart(after: 0)
        }
        updateIcon()
    }

    func chooseLanguage(_ choice: AppLanguage?) {
        settings.language = choice
        settings.save()
        updateLanguage()
    }

    @objc func languageDidChange() {
        if settings.language == nil && strings.language != AppLanguage.resolve(nil) {
            updateLanguage()
        }
    }

    private func updateLanguage() {
        strings = Strings(.resolve(settings.language))
        item.button?.toolTip = "Oscilloscope · " + strings[.desktop]
        panel.spectrum.setAccessibilityLabel(strings[.spectrum])
        updateIcon()
    }

    private func updateIcon() {
        let symbol: String
        if hidden { symbol = "eye.slash" }
        else if paused { symbol = "pause.circle" }
        else if captureError != nil { symbol = "waveform.badge.exclamationmark" }
        else { symbol = "waveform" }
        item.button?.image = NSImage(systemSymbolName: symbol, accessibilityDescription: strings[.desktop])
            ?? NSImage(systemSymbolName: "waveform", accessibilityDescription: strings[.desktop])
    }

    var status: String {
        if hidden { return strings[.hidden] }
        if paused { return strings[.paused] }
        if let captureError { return captureError.text(in: strings) }
        if !started { return strings[.connecting] }
        if !receivedPCM { return strings[.waiting] }
        return strings[idle || !receivedSignal ? .quiet : .playing]
    }

    @objc private func screenChanged() { setFrameRate(idle: idle) }

    @objc private func screensChanged() {
        panel.position(at: panel.frame.origin)
        screenChanged()
    }

    private func setFrameRate(idle: Bool) {
        self.idle = idle
        let maximum = Float(max(1, min(120, panel.screen?.maximumFramesPerSecond ?? 60)))
        // At 48 kHz a 1024-sample window lasts only 21 ms. A 30 Hz idle
        // poll can skip the first percussive hit after silence entirely.
        let target = idle ? min(maximum, 60) : maximum
        link?.preferredFrameRateRange = CAFrameRateRange(minimum: min(target, 60), maximum: target,
                                                         preferred: target)
    }

    @objc private func tick(_ sender: CADisplayLink) {
        let time = sender.timestamp
        let dt = lastFrame == 0 ? 1.0 / 120 : min(max(time - lastFrame, 0), 0.25)
        lastFrame = time
        let analyzer = panel.spectrum.analyzer
        analyzer.advance(dt: dt)
        if !receivedPCM && analyzer.hasSamples {
            receivedPCM = true
            report("已收到系统音频 PCM")
        }
        if !receivedSignal && analyzer.hasSignal {
            receivedSignal = true
            report("已收到非静音信号")
        }
        let active = analyzer.peaks.contains { $0 > 0 }
        if active && !firstDraw {
            firstDraw = true
            report("已计算有效频谱，开始绘制")
        }
        if active || !idle { panel.spectrum.needsDisplay = true }
        idleFor = active ? 0 : idleFor + dt
        if idle && active { setFrameRate(idle: false) }
        if !idle && idleFor > 1 { setFrameRate(idle: true) }
    }

    func setOpacity(_ value: Int, preview: Bool = false) {
        guard Settings.opacityRange.contains(value) else { return }
        if settings.opacity != value {
            settings.opacity = value
            panel.spectrum.opacity = value
            hasUnsavedOpacity = true
        }
        if !preview { saveOpacityIfNeeded() }
    }

    func saveOpacityIfNeeded() {
        guard hasUnsavedOpacity else { return }
        settings.save()
        hasUnsavedOpacity = false
    }

    func applySettings() {
        panel.apply(settings)
        settings.origin = panel.frame.origin
        settings.save()
    }

    private func finishDrag() {
        panel.position(at: panel.frame.origin)
        settings.origin = panel.frame.origin
        settings.save()
    }

    func resetPosition() {
        panel.position(at: nil)
        settings.origin = panel.frame.origin
        settings.save()
    }
}
