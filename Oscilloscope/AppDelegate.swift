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
    private(set) var errorMessage: String?

    func applicationDidFinishLaunching(_ notification: Notification) {
        item.button?.toolTip = "Oscilloscope · 桌面频谱"
        updateIcon()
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
        errorMessage = nil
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
            errorMessage = error.localizedDescription
            report(error.localizedDescription)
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

    private func updateIcon() {
        let symbol: String
        if hidden { symbol = "eye.slash" }
        else if paused { symbol = "pause.circle" }
        else if errorMessage != nil { symbol = "waveform.badge.exclamationmark" }
        else { symbol = "waveform" }
        item.button?.image = NSImage(systemSymbolName: symbol, accessibilityDescription: "桌面频谱")
            ?? NSImage(systemSymbolName: "waveform", accessibilityDescription: "桌面频谱")
    }

    var status: String {
        if hidden { return "频谱已隐藏，采集已停止" }
        if paused { return "已暂停采集" }
        if let errorMessage { return errorMessage }
        if !started { return "正在连接系统音频…" }
        if !receivedPCM { return "等待系统音频输入" }
        return idle || !receivedSignal ? "等待声音 · 请播放音乐" : "正在显示系统音频"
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
