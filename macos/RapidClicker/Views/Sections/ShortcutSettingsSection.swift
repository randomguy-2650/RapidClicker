import KeyboardShortcuts
import SwiftUI

extension KeyboardShortcuts.Name {
    static let toggleClicking = Self(
        "toggleClicking",
        initial: .init(.c, modifiers: [.control, .option])
    )
}

struct ShortcutSettingsSection: View {
    var body: some View {
        Section("Shortcuts") {
            LabeledContent("Toggle autoclicker") {
                KeyboardShortcuts.Recorder(for: .toggleClicking)
                    .frame(height: 19) // Dirty height alignment fix
            }
        }
    }
}
