import SwiftUI

struct AlertBanner: View {
    let alert: BRBAlert
    @Binding var expanded: Bool
    let onDismiss: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: alert.kind.iconName)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(alert.kind.tint)
                    .frame(width: 28, height: 28)
                    .background(alert.kind.softTint, in: Circle())

                VStack(alignment: .leading, spacing: 2) {
                    Text(alert.title)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(BRBColor.inkPrimary)
                    Text(alert.body)
                        .font(.system(size: 13))
                        .foregroundStyle(BRBColor.inkSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 8)

                Button {
                    Haptics.light()
                    onDismiss()
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(BRBColor.inkTertiary)
                        .frame(width: 24, height: 24)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, BRBSpacing.lg)
            .padding(.vertical, 14)

            if expanded, let suggestion = alert.suggestion {
                Hairline()
                Text(suggestion)
                    .font(.system(size: 14))
                    .foregroundStyle(BRBColor.inkPrimary)
                    .padding(.horizontal, BRBSpacing.lg)
                    .padding(.vertical, 12)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .background(BRBColor.surface)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(alert.kind.tint.opacity(0.18), lineWidth: 1)
        )
        .contentShape(Rectangle())
        .onTapGesture {
            guard alert.suggestion != nil else { return }
            Haptics.selection()
            withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
                expanded.toggle()
            }
        }
    }
}

extension BRBAlert.Kind {
    var iconName: String {
        switch self {
        case .acceleration: return "exclamationmark.triangle.fill"
        case .dailyBreach: return "bolt.fill"
        case .underspend: return "sparkles"
        case .reinforcement: return "checkmark"
        }
    }

    var tint: Color {
        switch self {
        case .acceleration, .dailyBreach: return BRBColor.cornellRed
        case .underspend: return BRBColor.pacingGreen
        case .reinforcement: return BRBColor.pacingGreen
        }
    }

    var softTint: Color {
        switch self {
        case .acceleration, .dailyBreach: return BRBColor.cornellRedSoft
        case .underspend, .reinforcement: return BRBColor.pacingGreenSoft
        }
    }
}
