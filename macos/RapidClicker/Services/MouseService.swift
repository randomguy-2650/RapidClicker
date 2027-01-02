import AppKit
import ApplicationServices
import CoreGraphics
import Foundation

@MainActor
protocol MouseServiceProtocol {
    func ensureAccessibilityPermission(prompt: Bool) -> Bool
    func moveMouse(_ x: Int, _ y: Int)
    func performClick(_ button: String, _ type: String)
    func getCursorPosition() -> (x: Int, y: Int)
}

@MainActor
final class MouseService: MouseServiceProtocol {
    func ensureAccessibilityPermission(prompt: Bool = true) -> Bool {
        let options =
            [
                kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String:
                    prompt
            ] as CFDictionary

        let isTrusted = AXIsProcessTrustedWithOptions(options)

        if !isTrusted && prompt {
            let version = ProcessInfo.processInfo.operatingSystemVersion
            let isMacOS27_3OrLater =
                (version.majorVersion > 27)
                || (version.majorVersion == 27 && version.minorVersion >= 3)

            if isMacOS27_3OrLater {
                showPermissionAlert()
            }
        }

        return isTrusted
    }

    func moveMouse(_ x: Int, _ y: Int) {
        let point = CGPoint(x: CGFloat(x), y: CGFloat(y))

        CGWarpMouseCursorPosition(point)
        CGAssociateMouseAndMouseCursorPosition(1)
    }

    func getCursorPosition() -> (x: Int, y: Int) {
        let p = CGEvent(source: nil)?.location ?? .zero

        return (Int(p.x.rounded()), Int(p.y.rounded()))
    }

    func performClick(_ button: String, _ type: String) {
        let (cgButton, down, up): (CGMouseButton, CGEventType, CGEventType) =
            switch button {
            case "Right": (.right, .rightMouseDown, .rightMouseUp)
            case "Middle": (.center, .otherMouseDown, .otherMouseUp)
            default: (.left, .leftMouseDown, .leftMouseUp)
            }

        let count = (type == "Double") ? 2 : 1
        let location = CGEvent(source: nil)?.location ?? .zero

        for i in 0..<count {
            sendMouseInput(
                button: cgButton,
                eventType: down,
                location: location,
                clickState: Int64(i + 1)
            )
            sendMouseInput(
                button: cgButton,
                eventType: up,
                location: location,
                clickState: Int64(i + 1)
            )

            if type == "Double" && i == 0 {
                Thread.sleep(forTimeInterval: 0.05)
            }
        }
    }

    private func showPermissionAlert() {
        let alert = NSAlert()

        alert.alertStyle = .informational
        alert.messageText = String(
            localized: "Allow RapidClicker to control your Mac"
        )
        alert.informativeText = String(
            localized:
                "RapidClicker needs permission to simulate clicks.\n\nIn System Settings > Privacy & Security > System & App Protection Override, click + at the bottom, pick RapidClicker under Recently Requested, click Override System Protections, then click OK on each item and Allow System & App Protection Override."
        )

        let openButton = alert.addButton(
            withTitle: String(localized: "Open System Settings")
        )

        openButton.target = self
        openButton.action = #selector(openSystemSettingsClicked)

        alert.addButton(withTitle: String(localized: "Cancel"))

        let pollTimer = Timer(timeInterval: 0.5, repeats: true) { _ in
            if AXIsProcessTrusted() {
                NSApp.abortModal()
            }
        }

        RunLoop.main.add(pollTimer, forMode: .modalPanel)

        defer {
            pollTimer.invalidate()
        }

        NSApp.activate()

        _ = alert.runModal()
    }

    @objc private func openSystemSettingsClicked() {
        if let url = URL(
            string:
                "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"
        ) {
            NSWorkspace.shared.open(url)
        }
    }

    private func sendMouseInput(
        button: CGMouseButton,
        eventType: CGEventType,
        location: CGPoint,
        clickState: Int64
    ) {
        guard
            let event = CGEvent(
                mouseEventSource: nil,
                mouseType: eventType,
                mouseCursorPosition: location,
                mouseButton: button
            )
        else {
            return
        }

        event.setIntegerValueField(.mouseEventClickState, value: clickState)
        event.post(tap: .cghidEventTap)
    }
}
