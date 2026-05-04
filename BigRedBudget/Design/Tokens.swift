import SwiftUI

enum BRBColor {
    // Warm Hinge-style palette
    static let background = Color(hex: 0xF4EFE8)        // warm cream canvas
    static let surface = Color(hex: 0xFFFFFF)           // elevated white (for tappable rows / sheets)
    static let surfaceMuted = Color(hex: 0xEDE7DC)      // subtle warm gray for secondary chips/pills
    static let inkPrimary = Color(hex: 0x141414)        // near-black
    static let inkSecondary = Color(hex: 0x7A7165)      // warm secondary gray
    static let inkTertiary = Color(hex: 0xA89F92)       // warm tertiary
    static let divider = Color(hex: 0xE3DCCF)           // hairline on cream

    static let cornellRed = Color(hex: 0xB31B1B)
    static let cornellRedDeep = Color(hex: 0x8C1414)
    static let cornellRedSoft = Color(hex: 0xF2DADA)    // tinted background for red moments

    static let pacingGreen = Color(hex: 0x2E7D5B)
    static let pacingGreenSoft = Color(hex: 0xE0EDE6)
    static let pacingAmber = Color(hex: 0xC77700)
    static let pacingRed = Color(hex: 0xB31B1B)
    static let pacingRedSoft = Color(hex: 0xF2DADA)
}

enum BRBFont {
    static func hero(_ size: CGFloat = 64) -> Font {
        .system(size: size, weight: .bold, design: .default).width(.compressed)
    }
    static let title = Font.system(size: 22, weight: .semibold)
    static let headline = Font.system(size: 17, weight: .semibold)
    static let body = Font.system(size: 17, weight: .regular)
    static let bodyEmphasized = Font.system(size: 17, weight: .medium)
    static let caption = Font.system(size: 13, weight: .medium)
    static let metaLabel = Font.system(size: 12, weight: .semibold)
}

enum BRBSpacing {
    static let xxs: CGFloat = 4
    static let xs: CGFloat = 8
    static let sm: CGFloat = 12
    static let md: CGFloat = 16
    static let lg: CGFloat = 20
    static let xl: CGFloat = 24
    static let xxl: CGFloat = 32
    static let xxxl: CGFloat = 48
}

enum BRBRadius {
    static let pill: CGFloat = 999
    static let card: CGFloat = 20
    static let button: CGFloat = 14
    static let small: CGFloat = 10
}

enum BRBMotion {
    static let snappy = Animation.spring(response: 0.32, dampingFraction: 0.86)
    static let smooth = Animation.easeOut(duration: 0.28)
    static let heroCountUp = Animation.easeOut(duration: 0.7)
    static let pillAppear = Animation.spring(response: 0.45, dampingFraction: 0.78).delay(0.3)
}

extension Color {
    init(hex: UInt32, alpha: Double = 1.0) {
        let r = Double((hex >> 16) & 0xFF) / 255.0
        let g = Double((hex >> 8) & 0xFF) / 255.0
        let b = Double(hex & 0xFF) / 255.0
        self.init(.sRGB, red: r, green: g, blue: b, opacity: alpha)
    }
}
