import SwiftUI

struct CoordPopupView: View {
    var viewModel: CoordPopupViewModel

    var body: some View {
        Grid(alignment: .leading, horizontalSpacing: 16, verticalSpacing: 4) {
            GridRow {
                Text(verbatim: "X")
                    .foregroundStyle(.secondary)
                Text(verbatim: "\(viewModel.x)")
                    .fontWeight(.medium)
                    .foregroundStyle(.primary)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }

            GridRow {
                Text(verbatim: "Y")
                    .foregroundStyle(.secondary)
                Text(verbatim: "\(viewModel.y)")
                    .fontWeight(.medium)
                    .foregroundStyle(.primary)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .font(.callout.monospacedDigit())
        .frame(minWidth: 68)
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .fixedSize()
        .adaptiveGlassCard(cornerRadius: 14)
    }
}

extension View {
    @ViewBuilder
    func adaptiveGlassCard(cornerRadius: CGFloat = 14) -> some View {
        if #available(macOS 26.0, *) {
            self.glassEffect(
                .regular,
                in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
            )
        } else {
            self
                .background(
                    .regularMaterial,
                    in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                        .strokeBorder(.separator, lineWidth: 0.5)
                )
        }
    }
}

#Preview {
    CoordPopupView(viewModel: CoordPopupViewModel())
        .padding()
}
