import SwiftUI

struct Card<Content: View>: View {
    var padding: CGFloat = BRBSpacing.lg
    var background: Color = BRBColor.surface
    @ViewBuilder var content: () -> Content

    var body: some View {
        content()
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(background)
            .clipShape(RoundedRectangle(cornerRadius: BRBRadius.card, style: .continuous))
    }
}

/// Hinge-style hairline separator on warm cream.
struct Hairline: View {
    var body: some View {
        Rectangle()
            .fill(BRBColor.divider)
            .frame(height: 0.5)
    }
}

struct MetaLabel: View {
    let text: String
    var body: some View {
        Text(text.uppercased())
            .font(BRBFont.metaLabel)
            .tracking(0.8)
            .foregroundStyle(BRBColor.inkSecondary)
    }
}

struct PacingPill: View {
    let pacing: Pacing

    var body: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(pacing.color)
                .frame(width: 7, height: 7)
            Text(pacing.label)
                .font(.system(size: 13, weight: .medium))
                .foregroundStyle(BRBColor.inkPrimary)
        }
        .padding(.horizontal, 11)
        .padding(.vertical, 7)
        .background(
            Capsule().fill(pacing.softColor)
        )
    }
}

struct HeroNumber: View {
    let value: Decimal
    let prefix: String
    var animate: Bool = true

    @State private var displayed: Double = 0

    private var target: Double { (value as NSDecimalNumber).doubleValue }

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 2) {
            Text(prefix)
                .font(.system(size: 36, weight: .semibold))
                .foregroundStyle(BRBColor.inkSecondary)
                .baselineOffset(18)
            Text(formatted)
                .font(BRBFont.hero())
                .foregroundStyle(BRBColor.inkPrimary)
                .contentTransition(.numericText(value: displayed))
                .monospacedDigit()
        }
        .onAppear {
            guard animate else { displayed = target; return }
            displayed = 0
            withAnimation(BRBMotion.heroCountUp) {
                displayed = target
            }
        }
        .onChange(of: target) { _, newValue in
            withAnimation(BRBMotion.snappy) { displayed = newValue }
        }
    }

    private var formatted: String {
        let intPart = Int(displayed.rounded(.down))
        return "\(intPart)"
    }
}

struct PrimaryButton: View {
    let title: String
    var isLoading: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: {
            Haptics.medium()
            action()
        }) {
            ZStack {
                if isLoading {
                    ProgressView()
                        .tint(.white)
                } else {
                    Text(title)
                        .font(BRBFont.headline)
                        .foregroundStyle(.white)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(BRBColor.cornellRed)
            .clipShape(RoundedRectangle(cornerRadius: BRBRadius.button, style: .continuous))
        }
        .buttonStyle(PressableStyle())
        .disabled(isLoading)
    }
}

struct SecondaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: {
            Haptics.light()
            action()
        }) {
            Text(title)
                .font(BRBFont.headline)
                .foregroundStyle(BRBColor.inkPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(BRBColor.surface)
                .clipShape(RoundedRectangle(cornerRadius: BRBRadius.button, style: .continuous))
        }
        .buttonStyle(PressableStyle())
    }
}

struct PressableStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .opacity(configuration.isPressed ? 0.92 : 1.0)
            .animation(BRBMotion.snappy, value: configuration.isPressed)
    }
}

/// Hinge-inspired wordmark: serif text with a small mark.
struct Wordmark: View {
    var size: CGFloat = 22
    var monochrome: Bool = false

    var body: some View {
        HStack(spacing: 6) {
            BrandMark(size: size * 0.85, color: monochrome ? BRBColor.inkPrimary : BRBColor.cornellRed)
            Text("Big Red Budget")
                .font(.system(size: size, weight: .semibold, design: .serif))
                .foregroundStyle(BRBColor.inkPrimary)
                .tracking(-0.3)
        }
    }
}

/// A simple flame/dollar-feel mark — circle with an inset dollar stroke.
struct BrandMark: View {
    var size: CGFloat = 20
    var color: Color = BRBColor.cornellRed

    var body: some View {
        ZStack {
            Circle().fill(color)
            Text("$")
                .font(.system(size: size * 0.62, weight: .bold, design: .serif))
                .foregroundStyle(.white)
                .offset(y: -0.5)
        }
        .frame(width: size, height: size)
    }
}
