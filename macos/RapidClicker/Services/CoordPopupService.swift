import AppKit
import SwiftUI

@MainActor
final class CoordPopupService {
    private var panel: NSPanel?
    private var hostingView: NSHostingView<CoordPopupView>?

    let viewModel = CoordPopupViewModel()

    var isOpen: Bool {
        get { panel?.isVisible ?? false }
        set {
            if newValue {
                ensurePanel()
                resizePanelToFit()

                panel?.orderFrontRegardless()
            } else {
                panel?.orderOut(nil)
            }
        }
    }

    init() {
        ensurePanel()
    }

    private func ensurePanel() {
        guard panel == nil else {
            return
        }

        let view = NSHostingView(rootView: CoordPopupView(viewModel: viewModel))
        let initialSize = view.fittingSize

        view.frame = NSRect(origin: .zero, size: initialSize)

        let p = NSPanel(
            contentRect: NSRect(origin: .zero, size: initialSize),
            styleMask: [.borderless, .nonactivatingPanel],
            backing: .buffered,
            defer: false
        )

        p.contentView = view
        p.isOpaque = false
        p.backgroundColor = .clear
        p.hasShadow = true
        p.level = .screenSaver
        p.ignoresMouseEvents = true
        p.canHide = false
        p.collectionBehavior = [
            .canJoinAllSpaces, .fullScreenAuxiliary, .ignoresCycle,
        ]
        p.isExcludedFromWindowsMenu = true

        self.hostingView = view
        self.panel = p
    }

    private func resizePanelToFit() {
        guard let panel, let hostingView else {
            return
        }

        let size = hostingView.fittingSize

        hostingView.frame = NSRect(origin: .zero, size: size)
        panel.setContentSize(size)
    }

    func updateCoordinates(_ x: Int, _ y: Int) {
        viewModel.x = x
        viewModel.y = y

        resizePanelToFit()
    }

    func setPositionFromScreenPoint(
        _ screenX: Int,
        _ screenY: Int,
        _ offsetRight: Int = 16,
        _ offsetDown: Int = 16
    ) {
        ensurePanel()

        guard let panel, let screen = NSScreen.main else {
            return
        }

        let popupSize = panel.frame.size
        let screenFrame = screen.frame
        let cursorX = CGFloat(screenX)
        let cursorYTopLeft = CGFloat(screenY)
        let rightOffset = CGFloat(offsetRight)
        let downOffset = CGFloat(offsetDown)

        var targetX = cursorX + rightOffset
        var targetYTopLeft = cursorYTopLeft + downOffset

        if targetX + popupSize.width > screenFrame.maxX {
            targetX = cursorX - popupSize.width - rightOffset
        }

        if targetYTopLeft + popupSize.height > screenFrame.height {
            targetYTopLeft = cursorYTopLeft - popupSize.height - downOffset
        }

        let cocoaBottomY =
            screenFrame.height - targetYTopLeft - popupSize.height

        panel.setFrameOrigin(NSPoint(x: targetX, y: cocoaBottomY))
    }
}
