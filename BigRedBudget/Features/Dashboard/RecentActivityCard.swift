import SwiftUI

struct RecentActivityCard: View {
    let transactions: [Transaction]
    let today: Date
    var limit: Int = 8

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .firstTextBaseline) {
                Text("Recent")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(BRBColor.inkSecondary)
                    .tracking(0.3)
                Spacer()
                Text("\(transactions.count) this semester")
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(BRBColor.inkTertiary)
            }
            .padding(.horizontal, BRBSpacing.lg)
            .padding(.top, BRBSpacing.lg)
            .padding(.bottom, BRBSpacing.sm)

            VStack(spacing: 0) {
                ForEach(Array(transactions.prefix(limit).enumerated()), id: \.element.id) { index, txn in
                    if index > 0 { Hairline() }
                    ActivityRow(transaction: txn, today: today)
                }
            }
            .padding(.bottom, 4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(BRBColor.surface)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}

private struct ActivityRow: View {
    let transaction: Transaction
    let today: Date

    var body: some View {
        HStack(spacing: BRBSpacing.md) {
            VStack(alignment: .leading, spacing: 1) {
                Text(transaction.venue)
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(BRBColor.inkPrimary)
                Text(relativeDate)
                    .font(.system(size: 13))
                    .foregroundStyle(BRBColor.inkSecondary)
            }
            Spacer()
            Text("−" + amount)
                .font(.system(size: 17, weight: .semibold, design: .serif))
                .foregroundStyle(BRBColor.inkPrimary)
                .tracking(-0.2)
                .monospacedDigit()
        }
        .padding(.horizontal, BRBSpacing.lg)
        .padding(.vertical, 14)
    }

    private var amount: String {
        let f = NumberFormatter()
        f.numberStyle = .currency
        f.currencyCode = "USD"
        return f.string(from: transaction.amount as NSDecimalNumber) ?? "$0.00"
    }

    private var relativeDate: String {
        let cal = Calendar.current
        let day = cal.startOfDay(for: transaction.date)
        let now = cal.startOfDay(for: today)
        let diff = cal.dateComponents([.day], from: day, to: now).day ?? 0
        switch diff {
        case 0: return "Today · \(timeString)"
        case 1: return "Yesterday · \(timeString)"
        case 2...6: return "\(diff) days ago"
        default:
            let f = DateFormatter()
            f.dateFormat = "MMM d"
            return f.string(from: transaction.date)
        }
    }

    private var timeString: String {
        let f = DateFormatter()
        f.dateFormat = "h:mm a"
        return f.string(from: transaction.date)
    }
}
