import SwiftUI

struct NumberStepperRow: View {
    let title: LocalizedStringKey

    var accessibilityLabelOverride: LocalizedStringKey? = nil

    @Binding var value: Int

    let range: ClosedRange<Int>

    var step: Int = 1

    @State private var text: String

    @FocusState private var isFocused: Bool

    private var effectiveLabel: LocalizedStringKey {
        accessibilityLabelOverride ?? title
    }

    init(
        _ title: LocalizedStringKey,
        accessibilityLabelOverride: LocalizedStringKey? = nil,
        value: Binding<Int>,
        range: ClosedRange<Int>,
        step: Int = 1
    ) {
        self.title = title
        self.accessibilityLabelOverride = accessibilityLabelOverride
        self._value = value
        self.range = range
        self.step = step

        let clamped = min(
            max(value.wrappedValue, range.lowerBound),

            range.upperBound
        )

        self._text = State(initialValue: String(clamped))
    }

    var body: some View {
        LabeledContent(title) {
            HStack(spacing: 4) {
                TextField(effectiveLabel, text: $text)
                    .labelsHidden()
                    .textFieldStyle(.roundedBorder)
                    .multilineTextAlignment(.trailing)
                    .frame(width: 72)
                    .focused($isFocused)
                    .onChange(of: text) { _, newText in
                        handleTextChange(newText)
                    }
                    .onChange(of: isFocused) { _, focused in
                        if !focused {
                            commitAndFormat()
                        }
                    }
                    .onSubmit {
                        commitAndFormat()
                    }
                    .onChange(of: value) { _, newValue in
                        let clamped = min(
                            max(newValue, range.lowerBound),
                            range.upperBound
                        )

                        if clamped != newValue {
                            value = clamped
                        }

                        if !isFocused {
                            text = String(clamped)
                        }
                    }
                    .accessibilityValue(Text(verbatim: "\(value)"))
                    .accessibilityAdjustableAction { direction in
                        switch direction {
                        case .increment:
                            setValue(value + step)
                        case .decrement:
                            setValue(value - step)
                        @unknown default:
                            break
                        }
                    }
                    .onKeyPress(.upArrow) {
                        setValue(value + step)

                        return .handled
                    }
                    .onKeyPress(.downArrow) {
                        setValue(value - step)

                        return .handled
                    }

                Stepper(
                    effectiveLabel,
                    value: Binding(
                        get: { value },
                        set: { newValue in
                            isFocused = false
                            setValue(newValue)
                        }
                    ),
                    in: range,
                    step: step
                )
                .labelsHidden()
                .focusable(false)
                .accessibilityHidden(true)
            }
            .frame(height: 19) // Dirty height alignment fix
        }
    }

    private func handleTextChange(_ raw: String) {
        let digitsOnly = raw.filter(\.isNumber)

        if digitsOnly.isEmpty {
            if raw != "" {
                text = ""
            }

            value = range.lowerBound

            return
        }

        let parsed = Int(digitsOnly) ?? range.upperBound
        let clamped = min(max(parsed, range.lowerBound), range.upperBound)

        value = clamped

        let normalized = String(clamped)

        if text != normalized {
            text = normalized
        }
    }

    private func commitAndFormat() {
        let digitsOnly = text.filter(\.isNumber)
        let parsed =
            digitsOnly.isEmpty
            ? range.lowerBound : (Int(digitsOnly) ?? range.upperBound)

        setValue(parsed)
    }

    private func setValue(_ newValue: Int) {
        let clamped = min(max(newValue, range.lowerBound), range.upperBound)

        value = clamped
        text = String(clamped)
    }
}
