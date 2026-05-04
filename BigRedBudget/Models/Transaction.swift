import Foundation

struct Transaction: Identifiable, Codable, Hashable {
    let id: UUID
    let date: Date
    let amount: Decimal
    let venue: String

    init(id: UUID = UUID(), date: Date, amount: Decimal, venue: String) {
        self.id = id
        self.date = date
        self.amount = amount
        self.venue = venue
    }
}

/// Cornell Dining locations that accept BRB. Sourced from scl.cornell.edu.
/// Categories matter for amount realism: cafés ~$3–8, markets ~$3–12, full meals ~$14.95 (RPCC, dining halls).
enum CornellVenue: String, CaseIterable {
    case terrace = "Terrace"                    // Statler Hotel, light meals
    case trillium = "Trillium"                  // Kennedy Hall, full meals
    case okenshields = "Okenshields"            // dining hall (BRB when out of swipes)
    case rpccMarketplace = "RPCC Marketplace"   // North Campus dining hall, $14.95 swipe
    case libeCafe = "Libe Café"                 // Olin Library café
    case macs = "Mac's Café"                    // Statler, café
    case bearNecessities = "Bear Necessities"   // RPCC convenience store
    case greenDragon = "Green Dragon"           // Sibley Hall café
    case temple = "Temple of Zeus"              // Klarman Hall café
    case marthas = "Martha's Café"              // MVR, café
    case goldies = "Goldie's Café"              // PSB, café

    /// Realistic spend ranges per visit, in dollars. BRB receipts cluster around:
    ///   - Dining halls: a $14.95 all-you-care-to-eat swipe (only when out of meal swipes).
    ///   - Bear Necessities (RPCC): gas-station-style retail — drinks $2–4, snacks $1–4,
    ///     sandwiches/sushi/grill $7–13. Where most North Campus BRB actually goes.
    ///   - Cafés: lattes, muffins, sandwiches — $3–9.
    var amountRange: ClosedRange<Double> {
        switch self {
        case .rpccMarketplace, .okenshields, .trillium:
            return 14.95...14.95
        case .bearNecessities:
            return 1.75...12.50
        default:
            return 3.00...9.00
        }
    }

    var isCafe: Bool {
        switch self {
        case .libeCafe, .macs, .greenDragon, .temple, .marthas, .goldies, .terrace: return true
        default: return false
        }
    }
}
