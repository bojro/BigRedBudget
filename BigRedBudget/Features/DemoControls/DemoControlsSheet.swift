import SwiftUI

struct DemoControlsSheet: View {
    @Environment(AppSession.self) private var session
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: BRBSpacing.xl) {
                header

                personaSection
                timeTravelSection
                alertSection
                resetSection

                Spacer().frame(height: BRBSpacing.xl)
            }
            .padding(.horizontal, BRBSpacing.xl)
            .padding(.top, BRBSpacing.lg)
        }
        .background(BRBColor.background.ignoresSafeArea())
        .presentationDragIndicator(.visible)
        .presentationDetents([.medium, .large])
    }

    // MARK: - Header
    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Demo controls")
                    .font(.system(size: 24, weight: .bold, design: .serif))
                    .foregroundStyle(BRBColor.inkPrimary)
                    .tracking(-0.3)
                Text("Drive the app for a presentation.")
                    .font(.system(size: 13))
                    .foregroundStyle(BRBColor.inkSecondary)
            }
            Spacer()
        }
    }

    // MARK: - Persona
    private var personaSection: some View {
        Section_("Persona") {
            VStack(spacing: 0) {
                ForEach(Array(Persona.all.enumerated()), id: \.element.id) { index, persona in
                    if index > 0 { Hairline() }
                    PersonaPickRow(
                        persona: persona,
                        selected: session.currentPersona?.id == persona.id
                    ) {
                        Haptics.selection()
                        session.switchPersona(to: persona)
                    }
                }
            }
            .background(BRBColor.surface)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
    }

    // MARK: - Time travel
    private var timeTravelSection: some View {
        Section_("Time travel") {
            VStack(alignment: .leading, spacing: BRBSpacing.md) {
                HStack {
                    Text(formatted(session.today))
                        .font(.system(size: 20, weight: .semibold, design: .serif))
                        .foregroundStyle(BRBColor.inkPrimary)
                    Spacer()
                    Button("Reset") {
                        Haptics.light()
                        session.resetToday()
                    }
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(BRBColor.cornellRed)
                }

                Slider(
                    value: Binding(
                        get: { todayValue },
                        set: { setTodayFromSlider($0) }
                    ),
                    in: 0...1
                )
                .tint(BRBColor.cornellRed)

                HStack {
                    Text(shortDate(session.plan.startDate))
                    Spacer()
                    Text(shortDate(session.plan.endDate))
                }
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(BRBColor.inkTertiary)
            }
            .padding(BRBSpacing.lg)
            .background(BRBColor.surface)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
    }

    private var todayValue: Double {
        let total = session.plan.endDate.timeIntervalSince(session.plan.startDate)
        let elapsed = session.today.timeIntervalSince(session.plan.startDate)
        return min(1, max(0, elapsed / total))
    }

    private func setTodayFromSlider(_ value: Double) {
        let total = session.plan.endDate.timeIntervalSince(session.plan.startDate)
        session.today = session.plan.startDate.addingTimeInterval(total * value)
    }

    // MARK: - Alerts
    private var alertSection: some View {
        Section_("Alerts") {
            VStack(spacing: 0) {
                ForEach(BRBAlert.Kind.allDemoCases, id: \.self) { kind in
                    if kind != BRBAlert.Kind.allDemoCases.first { Hairline() }
                    Button {
                        session.fireSampleAlert(kind)
                        dismiss()
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: kind.iconName)
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundStyle(kind.tint)
                                .frame(width: 28, height: 28)
                                .background(kind.softTint, in: Circle())
                            Text(kind.displayName)
                                .font(.system(size: 16, weight: .medium))
                                .foregroundStyle(BRBColor.inkPrimary)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundStyle(BRBColor.inkTertiary)
                        }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 14)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(PressableStyle())
                }
            }
            .background(BRBColor.surface)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
    }

    // MARK: - Reset
    private var resetSection: some View {
        Button {
            Haptics.medium()
            session.resetToday()
            session.dismissActiveAlert()
            session.manualAlertOverride = nil
            dismiss()
        } label: {
            Text("Reset everything")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(BRBColor.inkPrimary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(BRBColor.surface)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        }
        .buttonStyle(PressableStyle())
    }

    private func formatted(_ date: Date) -> String {
        let f = DateFormatter()
        f.dateFormat = "EEEE, MMM d"
        return f.string(from: date)
    }

    private func shortDate(_ date: Date) -> String {
        let f = DateFormatter()
        f.dateFormat = "MMM d"
        return f.string(from: date)
    }
}

private struct Section_<Content: View>: View {
    let title: String
    @ViewBuilder var content: () -> Content

    init(_ title: String, @ViewBuilder content: @escaping () -> Content) {
        self.title = title
        self.content = content
    }

    var body: some View {
        VStack(alignment: .leading, spacing: BRBSpacing.sm) {
            Text(title.uppercased())
                .font(.system(size: 11, weight: .semibold))
                .tracking(1.0)
                .foregroundStyle(BRBColor.inkSecondary)
                .padding(.leading, BRBSpacing.xs)
            content()
        }
    }
}

private struct PersonaPickRow: View {
    let persona: Persona
    let selected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                ZStack {
                    Circle().fill(BRBColor.cornellRed)
                    Text(persona.avatarInitial)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(.white)
                }
                .frame(width: 36, height: 36)

                VStack(alignment: .leading, spacing: 1) {
                    Text(persona.name)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(BRBColor.inkPrimary)
                    Text(persona.year)
                        .font(.system(size: 12))
                        .foregroundStyle(BRBColor.inkSecondary)
                }
                Spacer()
                if selected {
                    Image(systemName: "checkmark")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(BRBColor.cornellRed)
                }
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 14)
            .contentShape(Rectangle())
        }
        .buttonStyle(PressableStyle())
    }
}

extension BRBAlert.Kind {
    static var allDemoCases: [BRBAlert.Kind] {
        [.acceleration, .dailyBreach, .underspend, .reinforcement]
    }

    var displayName: String {
        switch self {
        case .acceleration: return "Spending picked up"
        case .dailyBreach: return "Today's a heavy day"
        case .underspend: return "You've got room"
        case .reinforcement: return "Right on track"
        }
    }
}
