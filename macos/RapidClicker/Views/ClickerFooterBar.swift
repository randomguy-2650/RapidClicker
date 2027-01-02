import SwiftUI

struct ClickerFooterBar: View {
    @Bindable var vm: ClickerViewModel
    var isCompact: Bool = false

    var body: some View {
        HStack(spacing: 8) {
            Button {
                Task {
                    await vm.startClickingAsync()
                }
            } label: {
                Label("Start", systemImage: "play.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.extraLarge)
            .buttonBorderShape(.roundedRectangle(radius: 8))
            .disabled(vm.isClicking)

            Button(action: vm.stopClicking) {
                Label("Stop", systemImage: "stop.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            .controlSize(.extraLarge)
            .buttonBorderShape(.roundedRectangle(radius: 8))
            .disabled(vm.isNotClicking)
        }
        .padding(isCompact ? 0 : 12)
        .footerGlassBackground(isEnabled: !isCompact)
        .padding(.horizontal, 20)
        .padding(.top, isCompact ? 20 : 0)
        .padding(.bottom, 20)
    }
}

extension View {
    @ViewBuilder
    fileprivate func footerGlassBackground(isEnabled: Bool) -> some View {
        if isEnabled {
            if #available(macOS 26.0, *) {
                self.glassEffect(
                    .regular,
                    in: ConcentricRectangle(
                        corners: .concentric(minimum: 12),
                        isUniform: true
                    )
                )
            } else {
                self
                    .background(
                        .regularMaterial,
                        in: RoundedRectangle(
                            cornerRadius: 12,
                            style: .continuous
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .strokeBorder(.separator, lineWidth: 0.5)
                    )
            }
        } else {
            self
        }
    }
}
