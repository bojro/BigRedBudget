import SwiftUI

/// The pre-purchase fast path. Stripped to one number.
struct DecisionView: View {
    @Environment(AppSession.self) private var session
    @Environment(\.dismiss) private var dismiss

    @State private var labelOpacity: Double = 0
    @State private var heroAppeared: Bool = false
    @State private var pillOpacity: Double = 0
    @State private var contentScale: CGFloat = 0.96

    var body: some View {
        let state = session.dailyState

        ZStack {
            BRBColor.background.ignoresSafeArea()

            VStack(spacing: BRBSpacing.lg) {
                Spacer()

                Text("Safe to spend today")
                    .font(.system(size: 17, weight: .medium))
                    .foregroundStyle(BRBColor.inkSecondary)
                    .opacity(labelOpacity)

                if heroAppeared {
                    HeroNumber(value: state.safeToSpend, prefix: "$")
                        .scaleEffect(1.2)
                        .transition(.opacity)
                }

                PacingPill(pacing: state.pacing)
                    .opacity(pillOpacity)
                    .padding(.top, BRBSpacing.sm)

                Text("or about \(weeklyAmount(for: state)) this week")
                    .font(.system(size: 15))
                    .foregroundStyle(BRBColor.inkSecondary)
                    .opacity(pillOpacity)
                    .padding(.top, BRBSpacing.xs)

                Spacer()

                Text("Tap anywhere to close")
                    .font(.system(size: 12))
                    .foregroundStyle(BRBColor.inkTertiary)
                    .opacity(labelOpacity)
                    .padding(.bottom, BRBSpacing.xxl)
            }
            .scaleEffect(contentScale)
        }
        .contentShape(Rectangle())
        .onTapGesture {
            Haptics.light()
            dismiss()
        }
        .onAppear { runAnimation() }
    }

    /// Weekly framing reduces the anxiety of small daily numbers.
    /// Uses dailyAllowance * 7 (steady pacing figure) rather than safeToSpend * 7.
    private func weeklyAmount(for state: DailyState) -> String {
        let weekly = (state.dailyAllowance as NSDecimalNumber).doubleValue * 7
        return "$\(Int(weekly.rounded()))"
    }

    private func runAnimation() {
        Haptics.medium()
        withAnimation(.easeOut(duration: 0.35)) {
            labelOpacity = 1
            contentScale = 1.0
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            heroAppeared = true
            Haptics.light()
        }
        withAnimation(.spring(response: 0.5, dampingFraction: 0.78).delay(0.45)) {
            pillOpacity = 1
        }
    }
}

#Preview {
    let session = AppSession()
    session.signIn(as: .emma)
    return DecisionView()
        .environment(session)
}
