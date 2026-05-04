import Foundation

enum SeedData {
    /// Anchor "today" for the demo — March 5, 2026, ~6 weeks into Spring '26.
    static let demoToday: Date = DateComponents(
        calendar: .current, year: 2026, month: 3, day: 5, hour: 12
    ).date!

    /// ~6 weeks of plausible transactions per persona.
    /// - Emma: heavy spender, drifting behind pace. Eats out often, skips few days,
    ///   recent escalation from a stretch of weekend dining-hall hits.
    /// - Daniel: cautious upperclassman. Coffees and cheap snacks, skips many days,
    ///   rarely does a $14.95 dining hall swipe with BRB.
    static func transactions(for persona: Persona) -> [Transaction] {
        switch persona.id {
        case "emma": return generate(seed: 0xE111A, profile: .heavy)
        case "daniel": return generate(seed: 0xDA21E1, profile: .cautious)
        default: return []
        }
    }

    private enum Profile {
        case heavy, cautious

        var dailyTxnRange: ClosedRange<Int> {
            switch self {
            case .heavy: return 1...3
            case .cautious: return 0...2
            }
        }
        var weekendBoost: Double {
            switch self {
            case .heavy: return 1.5
            case .cautious: return 1.1
            }
        }
        var skipChance: Double {
            switch self {
            case .heavy: return 0.05
            case .cautious: return 0.30
            }
        }
        /// How likely is a transaction the $14.95 dining-hall swipe vs an à la carte purchase?
        /// Most BRB usage is à la carte (Bear Necessities, cafés), so keep this low.
        var fullMealChance: Double {
            switch self {
            case .heavy: return 0.12
            case .cautious: return 0.04
            }
        }
        /// Bear Necessities is the gas-station-style convenience store at RPCC.
        /// It dominates north-campus BRB usage. Heavy spenders hit it constantly.
        var convenienceChance: Double {
            switch self {
            case .heavy: return 0.55
            case .cautious: return 0.25
            }
        }
        /// Multiplier on the most recent 7 days — escalation for Emma, slowdown for Daniel.
        var recentMultiplier: Double {
            switch self {
            case .heavy: return 1.25
            case .cautious: return 0.85
            }
        }
    }

    private static func generate(seed: UInt64, profile: Profile) -> [Transaction] {
        var rng = SeededRNG(seed: seed)
        let cal = Calendar.current
        let semester = SemesterPlan.spring2026
        let today = demoToday
        var txns: [Transaction] = []

        var day = semester.startDate
        while day <= today {
            let weekday = cal.component(.weekday, from: day)
            let isWeekend = (weekday == 1 || weekday == 7)
            let daysFromToday = cal.dateComponents([.day], from: day, to: today).day ?? 0
            let isRecent = daysFromToday <= 7

            if Double.random(in: 0...1, using: &rng) >= profile.skipChance {
                let count = Int.random(in: profile.dailyTxnRange, using: &rng)
                for _ in 0..<count {
                    let roll = Double.random(in: 0...1, using: &rng)
                    let venue: CornellVenue
                    if roll < profile.fullMealChance {
                        venue = [.rpccMarketplace, .okenshields, .trillium].randomElement(using: &rng)!
                    } else if roll < profile.fullMealChance + profile.convenienceChance {
                        venue = .bearNecessities
                    } else {
                        venue = [.libeCafe, .macs, .greenDragon, .temple, .marthas, .goldies, .terrace].randomElement(using: &rng)!
                    }
                    var amount = Double.random(in: venue.amountRange, using: &rng)
                    if isWeekend { amount *= profile.weekendBoost }
                    if isRecent { amount *= profile.recentMultiplier }
                    amount = (amount * 100).rounded() / 100

                    let hour = Int.random(in: 8...21, using: &rng)
                    let minute = Int.random(in: 0...59, using: &rng)
                    let txnDate = cal.date(bySettingHour: hour, minute: minute, second: 0, of: day)!

                    txns.append(Transaction(date: txnDate, amount: Decimal(amount), venue: venue.rawValue))
                }
            }
            day = cal.date(byAdding: .day, value: 1, to: day)!
        }

        // Calibrate totals so the pacing story is unmistakable.
        // With $400 total and ~38% of semester elapsed, expected spend ~$152.
        // Emma lands at $215 (well behind). Daniel at $90 (well ahead).
        let target: Decimal = (profile.weekendBoost > 1.4) ? 215 : 90
        return calibrate(txns, towardTotal: target)
    }

    private static func calibrate(_ txns: [Transaction], towardTotal target: Decimal) -> [Transaction] {
        let total = txns.reduce(Decimal(0)) { $0 + $1.amount }
        guard total > 0 else { return txns }
        let scale = (target as NSDecimalNumber).doubleValue / (total as NSDecimalNumber).doubleValue
        return txns.map { txn in
            let scaled = (txn.amount as NSDecimalNumber).doubleValue * scale
            let rounded = (scaled * 100).rounded() / 100
            return Transaction(id: txn.id, date: txn.date, amount: Decimal(rounded), venue: txn.venue)
        }
    }
}

struct SeededRNG: RandomNumberGenerator {
    private var state: UInt64
    init(seed: UInt64) { state = seed == 0 ? 0xDEADBEEF : seed }
    mutating func next() -> UInt64 {
        state ^= state << 13
        state ^= state >> 7
        state ^= state << 17
        return state
    }
}
