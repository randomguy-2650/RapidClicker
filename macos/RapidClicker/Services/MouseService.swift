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

        return AXIsProcessTrustedWithOptions(options)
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
