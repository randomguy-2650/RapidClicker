import SwiftUI

struct ClickCoordinatesSection: View {
    @Bindable var vm: ClickerViewModel

    var body: some View {
        Section("Click coordinates") {
            FullWidthSegmentedPicker(
                options: [
                    String(localized: "Current cursor position"),
                    String(localized: "Custom coordinates"),
                ],
                selection: $vm.coordModeIndex
            )
            .accessibilityLabel("Click position")

            NumberStepperRow("X coordinate", value: $vm.xCoord, range: 0...9999)
                .disabled(!vm.isCustomCoords)

            NumberStepperRow("Y coordinate", value: $vm.yCoord, range: 0...9999)
                .disabled(!vm.isCustomCoords)

            HStack(spacing: 8) {
                Spacer()

                Button(action: vm.teleport) {
                    Label(
                        "Teleport cursor",
                        systemImage: "cursorarrow.motionlines"
                    )
                }

                Button(action: vm.startPicking) {
                    Label("Pick coordinates…", systemImage: "scope")
                }
            }
            .disabled(!vm.isCustomCoords)
        }
    }
}
