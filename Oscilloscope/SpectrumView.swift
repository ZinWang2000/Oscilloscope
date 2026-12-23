import AppKit

/// Coordinates start at the bottom left. The same baseline is used for every band.
final class SpectrumView: NSView {
    let analyzer = SpectrumAnalyzer()
    var palette = 0 {
        didSet {
            if oldValue != palette { gradient = Palette.all[palette].gradient }
            needsDisplay = true
        }
    }
    var showPeaks = true { didSet { needsDisplay = true } }
    var opacity = 100 {
        didSet { if opacity != oldValue { needsDisplay = true } }
    }
    var onDragEnd: (() -> Void)?
    var onClick: (() -> Void)?
    private var gradient = Palette.all[0].gradient
    private var dragStart: (mouse: CGPoint, origin: CGPoint)?
    private var moved = false

    override var isOpaque: Bool { false }
    override func acceptsFirstMouse(for event: NSEvent?) -> Bool { true }

    override func mouseDown(with event: NSEvent) {
        guard let window else { return }
        dragStart = (NSEvent.mouseLocation, window.frame.origin)
        moved = false
    }

    override func mouseDragged(with event: NSEvent) {
        guard let start = dragStart, let window, window.isMovable else { return }
        let cursor = NSEvent.mouseLocation
        let delta = CGPoint(x: cursor.x - start.mouse.x, y: cursor.y - start.mouse.y)
        guard moved || hypot(delta.x, delta.y) >= 3 else { return }
        moved = true
        window.setFrameOrigin(CGPoint(x: start.origin.x + delta.x, y: start.origin.y + delta.y))
    }

    override func mouseUp(with event: NSEvent) {
        guard dragStart != nil else { return }
        dragStart = nil
        if moved { onDragEnd?() } else { onClick?() }
    }

    override func draw(_ dirtyRect: NSRect) {
        guard let context = NSGraphicsContext.current?.cgContext else { return }
        context.clear(dirtyRect)
        // A near-zero alpha hit surface also allows dragging between the bars.
        if window?.ignoresMouseEvents == false {
            context.setFillColor(gray: 0.5, alpha: 1.0 / 255.0)
            context.fill(bounds)
        }
        let bands = analyzer.bandCount
        let step = bounds.width / CGFloat(bands)
        let scale = bounds.height / 88
        let bar = step * 0.6
        let capWidth = step * 0.76
        let cap = min(1.65 * scale, capWidth * 0.48)
        let base = 2 * scale
        let space = showPeaks ? (1.8 * scale + cap) : 0
        let range = max(0, bounds.height - 2 * base - bar - space)
        let path = CGMutablePath()
        for i in 0..<bands {
            let x = (CGFloat(i) + 0.5) * step
            let height = bar + range * CGFloat(analyzer.levels[i])
            let rect = CGRect(x: x - bar / 2, y: base, width: bar, height: height)
            path.addRoundedRect(in: rect, cornerWidth: bar / 2, cornerHeight: bar / 2)
            if showPeaks {
                let y = base + bar + range * CGFloat(analyzer.peaks[i]) + 1.8 * scale
                let line = CGRect(x: x - capWidth / 2, y: y, width: capWidth, height: cap)
                path.addRoundedRect(in: line, cornerWidth: cap / 2, cornerHeight: cap / 2)
            }
        }
        context.saveGState()
        context.addPath(path)
        context.clip()
        // Fade the bars and peak markers together, leaving the drag surface intact.
        context.setAlpha(CGFloat(opacity) / 100)
        gradient.draw(in: bounds, angle: 0)
        context.restoreGState()
    }
}

final class SpectrumPanel: NSPanel {
    let spectrum = SpectrumView()
    override var canBecomeKey: Bool { false }
    override var canBecomeMain: Bool { false }

    init(settings: Settings) {
        super.init(contentRect: CGRect(origin: .zero, size: settings.size),
                   styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false)
        title = "Oscilloscope"
        isReleasedWhenClosed = false
        isOpaque = false
        backgroundColor = .clear
        hasShadow = false
        hidesOnDeactivate = false
        animationBehavior = .none
        isRestorable = false
        collectionBehavior = [.canJoinAllSpaces, .stationary, .fullScreenAuxiliary, .ignoresCycle]
        spectrum.wantsLayer = true
        spectrum.layerContentsRedrawPolicy = .onSetNeedsDisplay
        contentView = spectrum
        apply(settings)
        position(at: settings.origin)
    }

    func apply(_ settings: Settings) {
        isMovable = !settings.locked
        ignoresMouseEvents = settings.passThrough
        let desiredLevel: NSWindow.Level = settings.floating ? .floating :
            .init(rawValue: Int(CGWindowLevelForKey(.desktopIconWindow)) + 1)
        if level != desiredLevel { level = desiredLevel }
        spectrum.showPeaks = settings.showPeaks
        spectrum.opacity = settings.opacity
        spectrum.palette = settings.palette
        spectrum.analyzer.gainDB = Float(settings.gain)
        spectrum.analyzer.configure(size: settings.fftSize, bandCount: settings.barCount,
                                    interpolation: settings.interpolation)
        spectrum.needsDisplay = true
        if frame.size != settings.size {
            let anchor = CGPoint(x: frame.midX - settings.size.width / 2, y: frame.minY)
            setContentSize(settings.size)
            position(at: anchor)
        }
    }

    func position(at saved: CGPoint?) {
        let size = frame.size
        let proposed = CGRect(origin: saved ?? .zero, size: size)
        let best = NSScreen.screens.max { lhs, rhs in
            func area(_ screen: NSScreen) -> CGFloat {
                let intersection = screen.visibleFrame.intersection(proposed)
                return intersection.width * intersection.height
            }
            return area(lhs) < area(rhs)
        }
        let destination = saved != nil && best?.visibleFrame.intersects(proposed) == true ? best : NSScreen.main
        guard let available = destination?.visibleFrame else { return }
        let fallback = CGPoint(x: available.midX - size.width / 2, y: available.minY + 30)
        let origin = available.intersects(proposed) ? (saved ?? fallback) : fallback
        setFrameOrigin(NSPoint(x: round(max(available.minX, min(origin.x, available.maxX - size.width))),
                               y: round(max(available.minY, min(origin.y, available.maxY - size.height)))))
    }
}
