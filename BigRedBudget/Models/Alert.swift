import Foundation

struct BRBAlert: Identifiable, Hashable {
    let id: UUID
    let kind: Kind
    let firedAt: Date
    let title: String
    let body: String
    let suggestion: String?

    init(id: UUID = UUID(), kind: Kind, firedAt: Date = .now, title: String, body: String, suggestion: String? = nil) {
        self.id = id
        self.kind = kind
        self.firedAt = firedAt
        self.title = title
        self.body = body
        self.suggestion = suggestion
    }

    enum Kind: String, Hashable {
        case acceleration
        case dailyBreach
        case reinforcement
        case underspend
    }
}
