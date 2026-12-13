import Foundation
import KeyboardShortcuts
import Observation

@MainActor
@Observable
final class ClickerViewModel {
    // MARK: Window callbacks
    var requestHideWindow: (() -> Void)?
    var requestShowWindow: (() -> Void)?

    // MARK: Services
    private let _pickerService: any OverlayPickerServiceProtocol
    private let _coordPopupService: CoordPopupService
    private let _mouseService: any MouseServiceProtocol
    private let _defaults: UserDefaults

    private var _cts: Task<Void, Never>?

    init(
        mouseService: (any MouseServiceProtocol)? = nil,
        pickerService: (any OverlayPickerServiceProtocol)? = nil,
        coordPopupService: CoordPopupService? = nil,
        defaults: UserDefaults = .standard
    ) {
        self._mouseService = mouseService ?? MouseService()
        self._pickerService = pickerService ?? OverlayPickerService()
        self._coordPopupService = coordPopupService ?? CoordPopupService()
        self._defaults = defaults

        defaults.register(defaults: [
            "Hours": 0,
            "Minutes": 0,
            "Seconds": 0,
            "Milliseconds": 100,
            "UseRandomOffset": false,
            "RandomOffsetValue": 40.0,
            "XCoord": 0,
            "YCoord": 0,
            "CoordModeIndex": 0,
            "MouseButtonIndex": 0,
            "ClickTypeIndex": 0,
            "ClickRepeatIndex": 0,
            "RepeatCount": 10,
        ])

        self.hours = defaults.integer(forKey: "Hours")
        self.minutes = defaults.integer(forKey: "Minutes")
        self.seconds = defaults.integer(forKey: "Seconds")
        self.milliseconds = defaults.integer(forKey: "Milliseconds")
        self.useRandomOffset = defaults.bool(forKey: "UseRandomOffset")
        self.randomOffsetValue = defaults.double(forKey: "RandomOffsetValue")
        self.xCoord = defaults.integer(forKey: "XCoord")
        self.yCoord = defaults.integer(forKey: "YCoord")
        self.coordModeIndex = defaults.integer(forKey: "CoordModeIndex")
        self.mouseButtonIndex = defaults.integer(forKey: "MouseButtonIndex")
        self.clickTypeIndex = defaults.integer(forKey: "ClickTypeIndex")
        self.clickRepeatIndex = defaults.integer(forKey: "ClickRepeatIndex")
        self.repeatCount = defaults.integer(forKey: "RepeatCount")

        KeyboardShortcuts.onKeyUp(for: .toggleClicking) { [weak self] in
            Task { @MainActor in
                self?.toggleClicking()
            }
        }
    }

    // MARK: Observable properties
    var hours: Int = 0 {
        didSet { _defaults.set(hours, forKey: "Hours") }
    }
    var minutes: Int = 0 {
        didSet { _defaults.set(minutes, forKey: "Minutes") }
    }
    var seconds: Int = 0 {
        didSet { _defaults.set(seconds, forKey: "Seconds") }
    }
    var milliseconds: Int = 100 {
        didSet { _defaults.set(milliseconds, forKey: "Milliseconds") }
    }

    var useRandomOffset: Bool = false {
        didSet { _defaults.set(useRandomOffset, forKey: "UseRandomOffset") }
    }
    var randomOffsetValue: Double = 40 {
        didSet {
            guard !randomOffsetValue.isNaN && !randomOffsetValue.isInfinite else {
                return
            }

            _defaults.set(randomOffsetValue, forKey: "RandomOffsetValue")
        }
    }

    var xCoord: Int = 0 {
        didSet { _defaults.set(xCoord, forKey: "XCoord") }
    }
    var yCoord: Int = 0 {
        didSet { _defaults.set(yCoord, forKey: "YCoord") }
    }

    var coordModeIndex: Int = 0 {  // 0: Current cursor position, 1: Custom coordinates
        didSet { _defaults.set(coordModeIndex, forKey: "CoordModeIndex") }
    }
    var isCustomCoords: Bool { coordModeIndex == 1 }

    var mouseButtonIndex: Int = 0 {  // 0: Left, 1: Right, 2: Middle
        didSet { _defaults.set(mouseButtonIndex, forKey: "MouseButtonIndex") }
    }
    var clickTypeIndex: Int = 0 {  // 0: Single, 1: Double
        didSet { _defaults.set(clickTypeIndex, forKey: "ClickTypeIndex") }
    }

    var clickRepeatIndex: Int = 0 {  // 0: Continuously, 1: Custom count
        didSet { _defaults.set(clickRepeatIndex, forKey: "ClickRepeatIndex") }
    }
    var isCustomRepeat: Bool { clickRepeatIndex == 1 }

    var repeatCount: Int = 10 {
        didSet { _defaults.set(repeatCount, forKey: "RepeatCount") }
    }

    private(set) var isClicking: Bool = false

    var isNotClicking: Bool { !isClicking }

    // MARK: Commands
    func startClickingAsync() async {
        if isClicking {
            return
        }

        guard _mouseService.ensureAccessibilityPermission(prompt: true) else {
            return
        }

        isClicking = true

        let targetX = xCoord
        let targetY = yCoord
        let maxClicks = repeatCount

        var interval =
            ((hours * 3600) + (minutes * 60) + seconds) * 1000 + milliseconds

        if interval < 1 {
            interval = 1
        }

        let button: String =
            switch mouseButtonIndex {
            case 1: "Right"
            case 2: "Middle"
            default: "Left"
            }
        let type = clickTypeIndex == 1 ? "Double" : "Single"

        if coordModeIndex == 1 {
            _mouseService.moveMouse(targetX, targetY)
        }

        _cts = Task { [weak self] in
            guard let self else {
                return
            }

            defer { self.isClicking = false }

            var clicksPerformed = 0

            while !Task.isCancelled {
                if self.isCustomRepeat && clicksPerformed >= maxClicks {
                    break
                }

                if self.coordModeIndex == 1 {
                    self._mouseService.moveMouse(targetX, targetY)
                }

                self._mouseService.performClick(button, type)

                clicksPerformed += 1

                var currentInterval = interval

                if self.useRandomOffset && self.randomOffsetValue > 0 {
                    let offsetRange = Int(self.randomOffsetValue)
                    let jitter = Int.random(in: -offsetRange...offsetRange)

                    currentInterval = max(1, interval + jitter)
                }

                do {
                    try await Task.sleep(for: .milliseconds(currentInterval))
                } catch {
                    break
                }
            }
        }

        await _cts?.value
    }

    func startPicking() {
        guard _mouseService.ensureAccessibilityPermission(prompt: true) else {
            return
        }

        requestHideWindow?()

        _pickerService.onCancel = { [weak self] in
            self?._coordPopupService.isOpen = false
            self?.requestShowWindow?()
        }

        _pickerService.startPicking(
            onPick: { [weak self] x, y in
                guard let self else {
                    return
                }

                self.xCoord = x
                self.yCoord = y

                self._coordPopupService.isOpen = false
                self.requestShowWindow?()
            },
            onMouseMove: { [weak self] x, y in
                guard let self else {
                    return
                }

                self._coordPopupService.isOpen = true
                self._coordPopupService.updateCoordinates(x, y)
                self._coordPopupService.setPositionFromScreenPoint(x, y, 16, 16)
            }
        )
    }

    func stopClicking() {
        _cts?.cancel()
    }

    func toggleClicking() {
        if isClicking {
            stopClicking()
        } else {
            Task {
                await startClickingAsync()
            }
        }
    }

    func teleport() {
        guard _mouseService.ensureAccessibilityPermission(prompt: true) else {
            return
        }

        _mouseService.moveMouse(xCoord, yCoord)
    }
}
