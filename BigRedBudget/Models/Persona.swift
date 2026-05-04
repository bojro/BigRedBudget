import Foundation

struct Persona: Identifiable, Hashable, Codable {
    let id: String
    let name: String
    let year: String
    let avatarInitial: String
    let blurb: String

    static let emma = Persona(
        id: "emma",
        name: "Emma",
        year: "First-year",
        avatarInitial: "E",
        blurb: "Spends fast, hopes for the best."
    )

    static let daniel = Persona(
        id: "daniel",
        name: "Daniel",
        year: "Senior",
        avatarInitial: "D",
        blurb: "Cautious. Maybe too cautious."
    )

    static let all: [Persona] = [.emma, .daniel]
}
