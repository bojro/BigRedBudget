import SwiftUI

enum Pacing: String, Codable, Hashable {
    case ahead
    case onTrack
    case behind

    var label: String {
        switch self {
        case .ahead: return "Ahead of pace"
        case .onTrack: return "On track"
        case .behind: return "Behind pace"
        }
    }

    var color: Color {
        switch self {
        case .ahead, .onTrack: return BRBColor.pacingGreen
        case .behind: return BRBColor.pacingRed
        }
    }

    var softColor: Color {
        switch self {
        case .ahead, .onTrack: return BRBColor.pacingGreenSoft
        case .behind: return BRBColor.pacingRedSoft
        }
    }
}
