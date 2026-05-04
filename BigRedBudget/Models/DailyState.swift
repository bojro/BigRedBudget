import Foundation

struct DailyState: Hashable {
    let date: Date
    let balance: Decimal
    let safeToSpend: Decimal
    let dailyAllowance: Decimal
    let recentDailyAvg: Decimal
    let pacing: Pacing
    let projectedDepletion: Date
    let confidence: ForecastConfidence
    let daysRemaining: Int
}

enum ForecastConfidence: Hashable {
    case low      // < 7 days of data — speak in weeks
    case medium   // 7–13 days
    case high     // 14+ days

    var copyHedge: String {
        switch self {
        case .low: return "rough estimate"
        case .medium: return "based on the last week"
        case .high: return "based on your last two weeks"
        }
    }
}
