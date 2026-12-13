import SwiftUI

struct ClickOptionsSection: View {
    @Bindable var vm: ClickerViewModel

    var body: some View {
        Section("Click options") {
            Picker("Mouse button", selection: $vm.mouseButtonIndex) {
                Text("Left").tag(0)
                Text("Right").tag(1)
                Text("Middle").tag(2)
            }

            Picker("Click type", selection: $vm.clickTypeIndex) {
                Text("Single").tag(0)
                Text("Double").tag(1)
            }

            Picker("Click repeat", selection: $vm.clickRepeatIndex) {
                Text("Continuously").tag(0)
                Text("Custom count").tag(1)
            }
            .pickerStyle(.radioGroup)

            NumberStepperRow(
                "Custom repeat count",
                accessibilityLabelOverride: "Custom repeat count",
                value: $vm.repeatCount,
                range: 1...999999
            )
            .padding(.leading, 20)
            .disabled(!vm.isCustomRepeat)
        }
    }
}
