import Foundation

struct SemesterPlan: Codable, Hashable {
    let startDate: Date
    let endDate: Date
    let totalBRB: Decimal

    var totalDays: Int {
        max(1, Calendar.current.dateComponents([.day], from: startDate, to: endDate).day ?? 1)
    }

    func daysElapsed(asOf today: Date) -> Int {
        let clamped = min(max(today, startDate), endDate)
        return max(0, Calendar.current.dateComponents([.day], from: startDate, to: clamped).day ?? 0)
    }

    func daysRemaining(asOf today: Date) -> Int {
        max(1, totalDays - daysElapsed(asOf: today))
    }

    /// Spring 2026 semester. $400 BRB matches Cornell's Unlimited / House meal plans
    /// (required for all first-year and West Campus students). BRBs expire May 25, 2026.
    static let spring2026 = SemesterPlan(
        startDate: DateComponents(calendar: .current, year: 2026, month: 1, day: 21).date!,
        endDate: DateComponents(calendar: .current, year: 2026, month: 5, day: 12).date!,
        totalBRB: 400
    )
}
