import SwiftUI

struct ForecastCard: View {
    let state: DailyState
    let semesterEnd: Date

    var body: some View {
        VStack(alignment: .leading, spacing: BRBSpacing.sm) {
            HStack(spacing: 8) {
                Image(systemName: "wand.and.stars")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(BRBColor.cornellRed)
                Text("Forecast")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(BRBColor.inkSecondary)
                    .tracking(0.3)
            }

            Text(headline)
                .font(.system(size: 20, weight: .semibold, design: .serif))
                .foregroundStyle(BRBColor.inkPrimary)
                .tracking(-0.2)
                .fixedSize(horizontal: false, vertical: true)

            HStack(spacing: 6) {
                Text(suggestion)
                    .font(.system(size: 14))
                    .foregroundStyle(BRBColor.inkSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.top, 2)
        }
        .padding(BRBSpacing.lg)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(BRBColor.surface)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }

    private var headline: String {
        let depletion = state.projectedDepletion
        let endsBeforeSemester = depletion < semesterEnd
        let phrase = depletionPhrase(depletion)

        switch (state.pacing, endsBeforeSemester) {
        case (.behind, true):
            return "BRBs run out \(phrase) — before finals."
        case (.behind, false):
            return "You'll just squeak through. \(phrase.capitalizedFirst)."
        case (.ahead, _):
            return "You'll finish the semester with money to spare."
        case (.onTrack, _):
            return "You're tracking right to the end of the semester."
        }
    }

    private var suggestion: String {
        let hedge = state.confidence.copyHedge
        switch state.pacing {
        case .behind:
            let target = (max(0, state.recentDailyAvg - state.dailyAllowance) as NSDecimalNumber).doubleValue
            let cents = max(1, Int(target.rounded()))
            return "Trim about $\(cents)/day to make it. \(hedge.capitalizedFirst)."
        case .ahead:
            return "Treat yourself a little — you've earned the slack. \(hedge.capitalizedFirst)."
        case .onTrack:
            return "Keep doing what you're doing. \(hedge.capitalizedFirst)."
        }
    }

    /// Confidence-aware date language. Low confidence → vague. High → exact.
    private func depletionPhrase(_ date: Date) -> String {
        let cal = Calendar.current
        let f = DateFormatter()
        f.dateFormat = "MMMM d"
        switch state.confidence {
        case .high:
            return "around \(f.string(from: date))"
        case .medium:
            f.dateFormat = "MMM d"
            // Round to the nearest week to avoid false precision.
            let rounded = cal.date(byAdding: .day, value: -((cal.component(.weekday, from: date) - 1)), to: date) ?? date
            return "the week of \(f.string(from: rounded))"
        case .low:
            f.dateFormat = "MMMM"
            let part = monthPart(for: date)
            return "\(part) \(f.string(from: date))"
        }
    }

    private func monthPart(for date: Date) -> String {
        let day = Calendar.current.component(.day, from: date)
        switch day {
        case 1...10: return "early"
        case 11...20: return "mid"
        default: return "late"
        }
    }
}

private extension String {
    var capitalizedFirst: String {
        prefix(1).uppercased() + dropFirst()
    }
}
