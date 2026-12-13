import AppKit
import SwiftUI

extension FocusedValues {
    @Entry var isCompactView: Binding<Bool>?
}

struct ClickerView: View {
    @State private var vm = ClickerViewModel()
    @State private var isCompactView = false
    @State private var savedStandardTopLeft: NSPoint?
    @State private var didCenterOnLaunch = false

    private let screenEdgeMargin: CGFloat = 16

    var body: some View {
        Group {
            if isCompactView {
                ClickerFooterBar(vm: vm, isCompact: true)
                    .frame(width: 320)
                    .fixedSize(horizontal: false, vertical: true)
            } else {
                Form {
                    ClickIntervalSection(vm: vm)
                    ClickCoordinatesSection(vm: vm)
                    ClickOptionsSection(vm: vm)
                    ShortcutSettingsSection()
                }
                .formStyle(.grouped)
                .allowsHitTesting(!vm.isClicking)
                .focusSection()
                .bottomActionBar {
                    ClickerFooterBar(vm: vm, isCompact: false)
                        .focusSection()
                }
                .frame(width: 480, height: 384)
            }
        }
        .focusedSceneValue(\.isCompactView, $isCompactView)
        .focusedSceneValue(vm)
        .toolbar {
            ToolbarItem(placement: .automatic) {
                Button {
                    if !isCompactView, let window = mainWindow {
                        savedStandardTopLeft = NSPoint(
                            x: window.frame.minX,
                            y: window.frame.maxY
                        )
                    }
                    isCompactView.toggle()
                } label: {
                    Label {
                        Text(
                            isCompactView
                                ? "Return to standard view"
                                : "Switch to compact view"
                        )
                    } icon: {
                        Image(
                            systemName: isCompactView ? "pip.exit" : "pip.enter"
                        )
                    }
                }
                .help(
                    isCompactView
                        ? "Return to standard view" : "Switch to compact view"
                )
            }

            if !isCompactView {
                if #available(macOS 26.0, *) {
                    ToolbarSpacer(.fixed)
                }

                ToolbarItem(placement: .automatic) {
                    SettingsLink {
                        Label("Settings", systemImage: "gearshape")
                    }
                    .help("Settings")
                }
            }
        }
        .onChange(of: isCompactView) { _, compact in
            if compact, savedStandardTopLeft == nil, let window = mainWindow {
                savedStandardTopLeft = NSPoint(
                    x: window.frame.minX,
                    y: window.frame.maxY
                )
            }

            DispatchQueue.main.async {
                DispatchQueue.main.async {
                    repositionWindow(isCompact: compact)
                }
            }
        }
        .onAppear {
            for window in NSApplication.shared.windows

            where !(window is NSPanel) {
                window.level = .floating
                window.toolbar?.allowsUserCustomization = false
            }

            if !didCenterOnLaunch {
                didCenterOnLaunch = true

                DispatchQueue.main.async {
                    mainWindow?.center()
                }
            }

            vm.requestHideWindow = {
                NSApplication.shared.hide(nil)
            }

            vm.requestShowWindow = {
                NSApplication.shared.unhide(nil)
                NSApplication.shared.activate()

                for window in NSApplication.shared.windows

                where !(window is NSPanel) {
                    window.level = .floating
                    window.makeKeyAndOrderFront(nil)
                }
            }
        }
    }

    private var mainWindow: NSWindow? {
        NSApplication.shared.windows.first {
            !($0 is NSPanel) && $0.identifier?.rawValue == "main"
        }
            ?? NSApplication.shared.windows.first {
                !($0 is NSPanel)
            }
    }

    private func repositionWindow(isCompact: Bool) {
        guard let window = mainWindow else {
            return
        }

        if isCompact {
            let visibleFrame =
                (window.screen ?? NSScreen.main)?.visibleFrame
                ?? NSRect(x: 0, y: 0, width: 1280, height: 800)
            let topRight = NSPoint(
                x: visibleFrame.maxX - window.frame.width - screenEdgeMargin,
                y: visibleFrame.maxY - screenEdgeMargin
            )

            window.setFrameTopLeftPoint(topRight)
        } else if let topLeft = savedStandardTopLeft {
            window.setFrameTopLeftPoint(topLeft)

            savedStandardTopLeft = nil
        }
    }
}

private extension View {
    @ViewBuilder
    func bottomActionBar<Content: View>(
        @ViewBuilder content: () -> Content
    ) -> some View {
        if #available(macOS 26.0, *) {
            self
                .scrollEdgeEffectStyle(.soft, for: .bottom)
                .safeAreaBar(edge: .bottom, spacing: 0, content: content)
        } else {
            self.safeAreaInset(edge: .bottom, spacing: 0, content: content)
        }
    }
}

#Preview {
    ClickerView()
}
