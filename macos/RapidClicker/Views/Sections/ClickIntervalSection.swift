import SwiftUI

struct ClickIntervalSection: View {
    @Bindable var vm: ClickerViewModel

    private var randomOffsetIntBinding: Binding<Int> {
        Binding(
            get: { Int(vm.randomOffsetValue.rounded()) },
            set: { vm.randomOffsetValue = Double($0) }
        )
    }

    var body: some View {
        Section("Click interval") {
            NumberStepperRow("Hours", value: $vm.hours, range: 0...9999)
            NumberStepperRow("Minutes", value: $vm.minutes, range: 0...59)
            NumberStepperRow("Seconds", value: $vm.seconds, range: 0...59)
            NumberStepperRow(
                "Milliseconds",
                value: $vm.milliseconds,
                range: 0...999
            )

            Toggle("Random offset", isOn: $vm.useRandomOffset)

            NumberStepperRow(
                "Maximum offset (in ms)",
                accessibilityLabelOverride: "Maximum offset in milliseconds",
                value: randomOffsetIntBinding,
                range: 0...1000,
                step: 10
            )
            .padding(.leading, 20)
            .disabled(!vm.useRandomOffset)
        }
    }
}
