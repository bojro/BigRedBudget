import Foundation

/// Pure detection. Returns the single most relevant alert for the current state, or nil.
/// Priority order: acceleration > daily breach > underspend > reinforcement.
enum AlertEngine {

    static func evaluate(
        state: DailyState,
        transactions: [Transaction],
        today: Date
    ) -> BRBAlert? {
        if let a = detectAcceleration(state: state) { return a }
        if let a = detectDailyBreach(state: state, transactions: transactions, today: today) { return a }
        if let a = detectUnderspend(state: state) { return a }
        if let a = detectReinforcement(state: state) { return a }
        return nil
    }

    // MARK: - Acceleration
    /// Recent 7-day average is materially higher than the rolling daily allowance.
    private static func detectAcceleration(state: DailyState) -> BRBAlert? {
        guard state.pacing == .behind else { return nil }
        let recent = (state.recentDailyAvg as NSDecimalNumber).doubleValue
        let allowance = (state.dailyAllowance as NSDecimalNumber).doubleValue
        guard allowance > 0, recent > allowance * 1.5 else { return nil }
        let trim = max(1, Int((recent - allowance).rounded()))
        return BRBAlert(
            kind: .acceleration,
            title: "Spending picked up",
            body: "Last 7 days averaged $\(format(recent)) — your pace is $\(format(allowance)).",
            suggestion: "Want to ease back to about $\(Int(allowance.rounded()))/day? Trim ~$\(trim)/day."
        )
    }

    // MARK: - Daily breach
    /// Today's spend has already crossed the safe-to-spend ceiling.
    private static func detectDailyBreach(state: DailyState, transactions: [Transaction], today: Date) -> BRBAlert? {
        let cal = Calendar.current
        let todaySpend = transactions
            .filter { cal.isDate($0.date, inSameDayAs: today) }
            .reduce(Decimal(0)) { $0 + $1.amount }
        guard todaySpend > state.safeToSpend, state.safeToSpend > 0 else { return nil }
        let over = (todaySpend - state.safeToSpend as NSDecimalNumber).doubleValue
        return BRBAlert(
            kind: .dailyBreach,
            title: "Today's a heavy day",
            body: "You're $\(format(over)) over today's safe-to-spend.",
            suggestion: "No drama — just maybe call it a wrap on BRBs for today."
        )
    }

    // MARK: - Underspend
    /// User is materially ahead of pace and could comfortably spend more.
    private static func detectUnderspend(state: DailyState) -> BRBAlert? {
        guard state.pacing == .ahead else { return nil }
        let recent = (state.recentDailyAvg as NSDecimalNumber).doubleValue
        let allowance = (state.dailyAllowance as NSDecimalNumber).doubleValue
        guard allowance > 0, recent < allowance * 0.6 else { return nil }
        return BRBAlert(
            kind: .underspend,
            title: "You've got room",
            body: "Your pace gives you $\(format(allowance))/day — you're using about $\(format(recent)).",
            suggestion: "Treat yourself a little. Unused BRBs expire May 25."
        )
    }

    // MARK: - Reinforcement
    /// On track — quiet positive note. Rate-limited heavily by caller.
    private static func detectReinforcement(state: DailyState) -> BRBAlert? {
        guard state.pacing == .onTrack else { return nil }
        return BRBAlert(
            kind: .reinforcement,
            title: "Right on track",
            body: "You're cruising. Nothing to do here.",
            suggestion: nil
        )
    }

    // MARK: - Helpers
    private static func format(_ value: Double) -> String {
        String(format: "%.2f", value)
    }
}
