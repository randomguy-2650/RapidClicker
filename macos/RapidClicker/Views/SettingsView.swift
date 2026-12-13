import AppKit
import SwiftUI

enum AppAppearance: String, CaseIterable, Identifiable {
    case light = "Light"
    case dark = "Dark"
    case auto = "Auto"

    var id: Self { self }

    var colorScheme: ColorScheme? {
        switch self {
        case .light: .light
        case .dark: .dark
        case .auto: nil
        }
    }
}

struct SettingsView: View {
    @AppStorage("AppAppearance") private var appearance: AppAppearance = .auto

    private var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String
            ?? String(localized: "Unknown")
    }

    var body: some View {
        Form {
            Section {
                Picker("Appearance", selection: $appearance) {
                    ForEach(AppAppearance.allCases) { option in
                        Text(option.rawValue).tag(option)
                    }
                }
            }

            Section("About") {
                LabeledContent {
                    Text(appVersion)
                        .foregroundStyle(.secondary)
                        .textSelection(.enabled)
                } label: {
                    Text(verbatim: "RapidClicker")
                    Text("© 2026–present randomguy-2650 and his contributors")
                }

                Link(
                    destination: URL(
                        string: "https://github.com/randomguy-2650/RapidClicker"
                    )!
                ) {
                    LabeledContent("GitHub repository") {
                        Image(systemName: "arrow.up.right")
                            .flipsForRightToLeftLayoutDirection(true)
                            .foregroundStyle(.secondary)
                    }
                }

                Link(
                    destination: URL(
                        string:
                            "https://github.com/randomguy-2650/RapidClicker/issues/new/choose"
                    )!
                ) {
                    LabeledContent("Report an issue on GitHub") {
                        Image(systemName: "arrow.up.right")
                            .flipsForRightToLeftLayoutDirection(true)
                            .foregroundStyle(.secondary)
                    }
                }

                DisclosureGroup("Dependencies & references") {
                    Link(
                        destination: URL(
                            string:
                                "https://github.com/sindresorhus/KeyboardShortcuts"
                        )!
                    ) {
                        Text(verbatim: "KeyboardShortcuts")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 4)
                }

                DisclosureGroup("Legal") {
                    VStack(alignment: .leading, spacing: 8) {
                        Button("MIT License") {
                            openBundledDocument(
                                name: "LICENSE",
                                ext: "md",
                                fallbackURL:
                                    "https://github.com/randomguy-2650/RapidClicker/blob/main/LICENSE.md"
                            )
                        }
                        .buttonStyle(.link)

                        Button("Third‐party notices") {
                            openBundledDocument(
                                name: "THIRD-PARTY-NOTICES",
                                ext: "md",
                                fallbackURL:
                                    "https://github.com/randomguy-2650/RapidClicker/blob/main/THIRD-PARTY-NOTICES.md"
                            )
                        }
                        .buttonStyle(.link)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 4)
                }
            }
        }
        .formStyle(.grouped)
        .frame(width: 440, height: 350)
        .preferredColorScheme(appearance.colorScheme)
    }

    private func openBundledDocument(
        name: String,
        ext: String,
        fallbackURL: String
    ) {
        if let fileURL = Bundle.main.url(
            forResource: name,
            withExtension: ext
        ) {
            NSWorkspace.shared.open(fileURL)
        } else if let webURL = URL(string: fallbackURL) {
            NSWorkspace.shared.open(webURL)
        }
    }
}

#Preview {
    SettingsView()
}
