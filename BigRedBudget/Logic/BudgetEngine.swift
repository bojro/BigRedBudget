import Foundation

/// Pure functions. Given a plan + transactions + "today", compute everything else.
enum BudgetEngine {

    static func dailyState(
        plan: SemesterPlan,
        transactions: [Transaction],
        today: Date
    ) -> DailyState {
        let cal = Calendar.current
        let totalSpent = sum(transactions)
        let balance = max(0, plan.totalBRB - totalSpent)

        let daysRemaining = plan.daysRemaining(asOf: today)
        let dailyAllowance = balance / Decimal(daysRemaining)

        let recent7 = transactions.filter { isWithin(days: 7, of: today, date: $0.date) }
        let recentDaysCount = max(1, distinctDayCount(recent7))
        let recentAvg: Decimal = recent7.isEmpty
            ? 0
            : sum(recent7) / Decimal(recentDaysCount)

        let safeToday = computeSafeToSpend(
            dailyAllowance: dailyAllowance,
            recentAvg: recentAvg,
            balance: balance
        )

        let pacing = computePacing(
            totalBRB: plan.totalBRB,
            balance: balance,
            daysElapsed: plan.daysElapsed(asOf: today),
            totalDays: plan.totalDays
        )

        let recent14 = transactions.filter { isWithin(days: 14, of: today, date: $0.date) }
        let projectedDailyBurn = projectedBurn(recent: recent14, today: today, fallback: dailyAllowance)
        // Convert to Double for the division — Decimal arithmetic with NSDecimalNumber
        // truncation has produced 0 in edge cases. Double is reliable here and the
        // forecast date doesn't need exact-decimal precision.
        let burn = (projectedDailyBurn as NSDecimalNumber).doubleValue
        let bal = (balance as NSDecimalNumber).doubleValue
        let daysUntilZero: Int = burn > 0.01 ? max(0, Int((bal / burn).rounded(.down))) : daysRemaining
        let projectedDepletion = cal.date(byAdding: .day, value: daysUntilZero, to: today) ?? today

        let confidence: ForecastConfidence = {
            let span = distinctDayCount(transactions)
            if span >= 14 { return .high }
            if span >= 7 { return .medium }
            return .low
        }()

        return DailyState(
            date: today,
            balance: balance,
            safeToSpend: safeToday,
            dailyAllowance: dailyAllowance,
            recentDailyAvg: recentAvg,
            pacing: pacing,
            projectedDepletion: projectedDepletion,
            confidence: confidence,
            daysRemaining: daysRemaining
        )
    }

    // MARK: - §9.2 Safe to spend
    private static func computeSafeToSpend(
        dailyAllowance: Decimal,
        recentAvg: Decimal,
        balance: Decimal
    ) -> Decimal {
        let delta = dailyAllowance - recentAvg
        let raw = dailyAllowance + (delta * Decimal(0.5))
        let clamped = max(0, min(raw, balance))
        return roundedDown(clamped)
    }

    // MARK: - §9.3 Pacing
    private static func computePacing(
        totalBRB: Decimal,
        balance: Decimal,
        daysElapsed: Int,
        totalDays: Int
    ) -> Pacing {
        let elapsedFraction = Decimal(daysElapsed) / Decimal(max(1, totalDays))
        let expectedSpent = totalBRB * elapsedFraction
        let actualSpent = totalBRB - balance
        let band = expectedSpent * Decimal(0.10)
        let delta = actualSpent - expectedSpent
        if delta < -band { return .ahead }
        if delta > band { return .behind }
        return .onTrack
    }

    // MARK: - §9.4 Forecast
    private static func projectedBurn(recent: [Transaction], today: Date, fallback: Decimal) -> Decimal {
        guard !recent.isEmpty else { return fallback }
        let span = max(1, distinctDayCount(recent))
        return sum(recent) / Decimal(span)
    }

    // MARK: - Helpers
    private static func sum(_ txns: [Transaction]) -> Decimal {
        txns.reduce(Decimal(0)) { $0 + $1.amount }
    }

    private static func distinctDayCount(_ txns: [Transaction]) -> Int {
        let cal = Calendar.current
        let days = Set(txns.map { cal.startOfDay(for: $0.date) })
        return days.count
    }

    private static func isWithin(days: Int, of today: Date, date: Date) -> Bool {
        let cal = Calendar.current
        guard let earliest = cal.date(byAdding: .day, value: -days, to: cal.startOfDay(for: today)) else { return false }
        return date >= earliest && date <= today
    }

    private static func roundedDown(_ value: Decimal) -> Decimal {
        var v = value
        var result = Decimal()
        NSDecimalRound(&result, &v, 0, .down)
        return result
    }
}
