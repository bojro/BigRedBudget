import SwiftUI

struct BalanceCard: View {
    let balance: Decimal
    let daysRemaining: Int

    var body: some View {
        HStack(spacing: BRBSpacing.md) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Balance")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(BRBColor.inkSecondary)
                Text(formatted(balance))
                    .font(.system(size: 28, weight: .semibold, design: .serif))
                    .foregroundStyle(BRBColor.inkPrimary)
                    .tracking(-0.4)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 2) {
                Text("Days left")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(BRBColor.inkSecondary)
                Text("\(daysRemaining)")
                    .font(.system(size: 28, weight: .semibold, design: .serif))
                    .foregroundStyle(BRBColor.inkPrimary)
                    .tracking(-0.4)
            }
        }
        .padding(BRBSpacing.lg)
        .frame(maxWidth: .infinity)
        .background(BRBColor.surface)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    private func formatted(_ value: Decimal) -> String {
        let f = NumberFormatter()
        f.numberStyle = .currency
        f.currencyCode = "USD"
        f.maximumFractionDigits = 2
        f.minimumFractionDigits = 2
        return f.string(from: value as NSDecimalNumber) ?? "$0.00"
    }
}
