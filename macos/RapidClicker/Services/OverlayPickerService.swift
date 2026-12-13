import ApplicationServices
import CoreGraphics
import Foundation

@MainActor
protocol OverlayPickerServiceProtocol: AnyObject {
    var onCancel: (() -> Void)? { get set }

    func startPicking(
        onPick: @escaping (Int, Int) -> Void,
        onMouseMove: @escaping (Int, Int) -> Void
    )
    func stopPicking()
}

@MainActor
final class OverlayPickerService: OverlayPickerServiceProtocol {
    private var eventTap: CFMachPort?
    private var runLoopSource: CFRunLoopSource?

    private var onPickCallback: ((Int, Int) -> Void)?
    private var onMouseMoveCallback: ((Int, Int) -> Void)?

    var onCancel: (() -> Void)?

    func startPicking(
        onPick: @escaping (Int, Int) -> Void,
        onMouseMove: @escaping (Int, Int) -> Void
    ) {
        stopPicking()

        self.onPickCallback = onPick
        self.onMouseMoveCallback = onMouseMove

        let mask: CGEventMask =
            (1 << CGEventType.mouseMoved.rawValue)
            | (1 << CGEventType.leftMouseDown.rawValue)
            | (1 << CGEventType.keyDown.rawValue)

        let userInfo = Unmanaged.passUnretained(self).toOpaque()

        guard
            let tap = CGEvent.tapCreate(
                tap: .cgSessionEventTap,
                place: .headInsertEventTap,
                options: .defaultTap,
                eventsOfInterest: mask,
                callback: { _, type, event, userInfo in
                    guard let userInfo else {
                        return Unmanaged.passUnretained(event)
                    }

                    let service = Unmanaged<OverlayPickerService>.fromOpaque(
                        userInfo
                    ).takeUnretainedValue()

                    return service.handleEvent(type: type, event: event)
                },
                userInfo: userInfo
            )
        else {
            return
        }

        self.eventTap = tap

        let source = CFMachPortCreateRunLoopSource(kCFAllocatorDefault, tap, 0)

        self.runLoopSource = source

        CFRunLoopAddSource(CFRunLoopGetMain(), source, .commonModes)

        CGEvent.tapEnable(tap: tap, enable: true)
    }

    func stopPicking() {
        if let tap = eventTap {
            CGEvent.tapEnable(tap: tap, enable: false)

            if let source = runLoopSource {
                CFRunLoopRemoveSource(CFRunLoopGetMain(), source, .commonModes)
            }

            CFMachPortInvalidate(tap)
        }

        eventTap = nil
        runLoopSource = nil
        onPickCallback = nil
        onMouseMoveCallback = nil
    }

    private func handleEvent(
        type: CGEventType,
        event: CGEvent
    ) -> Unmanaged<
        CGEvent
    >? {
        if type == .tapDisabledByTimeout || type == .tapDisabledByUserInput {
            if let tap = eventTap {
                CGEvent.tapEnable(tap: tap, enable: true)
            }

            return Unmanaged.passUnretained(event)
        }

        let loc = CGEvent(source: nil)?.location ?? event.location
        let x = Int(loc.x.rounded())
        let y = Int(loc.y.rounded())

        switch type {
        case .mouseMoved:
            onMouseMoveCallback?(x, y)

            return Unmanaged.passUnretained(event)

        case .leftMouseDown:
            let pick = onPickCallback

            stopPicking()

            pick?(x, y)

            return nil

        case .keyDown:
            let keyCode = event.getIntegerValueField(.keyboardEventKeycode)

            if keyCode == 53 { // Escape (VK_ESCAPE)
                let cancel = onCancel

                stopPicking()

                cancel?()

                return nil
            } else if keyCode == 36 || keyCode == 76 { // Return / Enter (VK_RETURN)
                let pick = onPickCallback

                stopPicking()

                pick?(x, y)

                return nil
            }

            return Unmanaged.passUnretained(event)

        default:
            return Unmanaged.passUnretained(event)
        }
    }
}
