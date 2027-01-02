import AppKit
import KeyboardShortcuts
import SwiftUI

final class AppDelegate: NSObject, NSApplicationDelegate {
    private var menuObserver: NSObjectProtocol?
    private var defaultsObserver: NSObjectProtocol?

    func applicationDidFinishLaunching(_ notification: Notification) {
        menuObserver = NotificationCenter.default.addObserver(
            forName: NSMenu.didAddItemNotification,
            object: nil,
            queue: .main
        ) { _ in
            Self.updateClickerMenu()
        }

        defaultsObserver = NotificationCenter.default.addObserver(
            forName: UserDefaults.didChangeNotification,
            object: nil,
            queue: .main
        ) { _ in
            Self.updateClickerMenu()
        }

        DispatchQueue.main.async {
            Self.updateClickerMenu()

            for window in NSApp.windows
            where window.identifier?.rawValue == "main" {
                window.collectionBehavior.remove([.transient, .ignoresCycle])
                window.collectionBehavior.insert(.managed)
            }
        }
    }

    func applicationShouldTerminateAfterLastWindowClosed(
        _ sender: NSApplication
    ) -> Bool {
        true
    }

    private static func updateClickerMenu() {
        guard let mainMenu = NSApp.mainMenu else { return }

        let clickerTitle = String(localized: "Clicker")

        guard
            let clickerIndex = mainMenu.items.firstIndex(where: {
                $0.title == clickerTitle
            })
        else {
            return
        }

        let clickerItem = mainMenu.items[clickerIndex]

        if let editIndex = mainMenu.items.firstIndex(where: { item in
            item.submenu?.items.contains(where: {
                $0.action == NSSelectorFromString("copy:")
            }) ?? false
        }),
            clickerIndex != editIndex + 1
        {
            mainMenu.removeItem(clickerItem)

            let targetIndex =
                editIndex < clickerIndex ? editIndex + 1 : editIndex

            mainMenu.insertItem(clickerItem, at: targetIndex)
        }

        clickerItem.submenu?.items.first?.setShortcut(for: .toggleClicking)
    }
}

@main
struct RapidClickerApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

    @AppStorage("AppAppearance") private var appearance: AppAppearance = .auto

    var body: some Scene {
        Window(Text(verbatim: "RapidClicker"), id: "main") {
            ClickerView()
                .preferredColorScheme(appearance.colorScheme)
        }
        .windowResizability(.contentSize)
        .commands {
            ClickerCommands()
            CompactViewCommands()
            HelpCommands()
        }

        Settings {
            SettingsView()
        }
    }
}

struct ClickerCommands: Commands {
    @FocusedValue(ClickerViewModel.self) private var vm

    var body: some Commands {
        CommandMenu("Clicker") {
            Button(
                (vm?.isClicking ?? false) ? "Stop Clicking" : "Start Clicking"
            ) {
                vm?.toggleClicking()
            }
            .disabled(vm == nil)

            Divider()

            Picker(
                "Mouse Button",
                selection: Binding(
                    get: { vm?.mouseButtonIndex ?? 0 },
                    set: { vm?.mouseButtonIndex = $0 }
                )
            ) {
                Text("Left").tag(0)
                Text("Right").tag(1)
                Text("Middle").tag(2)
            }
            .pickerStyle(.inline)
            .disabled(vm == nil || (vm?.isClicking ?? false))

            Picker(
                "Click Type",
                selection: Binding(
                    get: { vm?.clickTypeIndex ?? 0 },
                    set: { vm?.clickTypeIndex = $0 }
                )
            ) {
                Text("Single").tag(0)
                Text("Double").tag(1)
            }
            .pickerStyle(.inline)
            .disabled(vm == nil || (vm?.isClicking ?? false))

            Divider()

            Button("Pick Coordinates…") {
                vm?.startPicking()
            }
            .disabled(
                vm == nil || (vm?.isClicking ?? false)
                    || !(vm?.isCustomCoords ?? false)
            )

            Button("Teleport Cursor") {
                vm?.teleport()
            }
            .disabled(
                vm == nil || (vm?.isClicking ?? false)
                    || !(vm?.isCustomCoords ?? false)
            )
        }
    }
}

struct CompactViewCommands: Commands {
    @FocusedBinding(\.isCompactView) private var isCompactView

    var body: some Commands {
        CommandGroup(after: .toolbar) {
            Button(
                (isCompactView ?? false)
                    ? "Return to Standard View"
                    : "Switch to Compact View"
            ) {
                isCompactView?.toggle()
            }
            .keyboardShortcut("m", modifiers: [.shift, .command])
            .disabled(isCompactView == nil)
        }
    }
}

struct HelpCommands: Commands {
    var body: some Commands {
        CommandGroup(replacing: .help) {
            Link(
                "GitHub Repository",
                destination: URL(
                    string:
                        "https://github.com/randomguy-2650/RapidClicker"
                )!
            )

            Link(
                "Report an Issue on GitHub",
                destination: URL(
                    string:
                        "https://github.com/randomguy-2650/RapidClicker/issues/new/choose"
                )!
            )
        }
    }
}
