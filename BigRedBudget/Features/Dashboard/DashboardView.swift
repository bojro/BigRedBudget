import SwiftUI

struct DashboardView: View {
    @Environment(AppSession.self) private var session

    @State private var headerOpacity: Double = 0
    @State private var heroAppeared: Bool = false
    @State private var pillScale: CGFloat = 0.85
    @State private var pillOpacity: Double = 0
    @State private var cardsOffset: CGFloat = 24
    @State private var cardsOpacity: Double = 0
    @State private var bannerOffset: CGFloat = -60
    @State private var bannerOpacity: Double = 0
    @State private var alertExpanded: Bool = false
    @State private var showDecision: Bool = false
    @State private var showDemoSheet: Bool = false
    @State private var fabOpacity: Double = 0

    var body: some View {
        let state = session.dailyState

        ZStack(alignment: .bottomTrailing) {
            scrollContent(state: state)
            floatingControls
                .padding(.trailing, BRBSpacing.xl)
                .padding(.bottom, BRBSpacing.xl)
                .opacity(fabOpacity)
        }
        .background(BRBColor.background.ignoresSafeArea())
        .fullScreenCover(isPresented: $showDecision) {
            DecisionView()
                .environment(session)
        }
        .sheet(isPresented: $showDemoSheet) {
            DemoControlsSheet()
                .environment(session)
        }
        .onAppear {
            runEntranceAnimation()
            if session.screenshotShowDecision {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    showDecision = true
                }
            } else if session.screenshotShowDemo {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    showDemoSheet = true
                }
            }
        }
    }

    private var floatingControls: some View {
        VStack(alignment: .trailing, spacing: 10) {
            DemoPill {
                Haptics.light()
                showDemoSheet = true
            }
            QuickCheckButton {
                Haptics.medium()
                showDecision = true
            }
        }
    }

    private func scrollContent(state: DailyState) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                topBar
                    .opacity(headerOpacity)

                if let alert = session.activeAlert {
                    AlertBanner(
                        alert: alert,
                        expanded: $alertExpanded,
                        onDismiss: { session.dismissActiveAlert() }
                    )
                    .padding(.horizontal, BRBSpacing.xl)
                    .padding(.top, BRBSpacing.md)
                    .offset(y: bannerOffset)
                    .opacity(bannerOpacity)
                    .transition(.move(edge: .top).combined(with: .opacity))
                }

                Spacer().frame(height: session.activeAlert != nil ? BRBSpacing.xl : BRBSpacing.xxl)

                Text(session.greeting)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(BRBColor.inkSecondary)
                    .tracking(0.2)
                    .padding(.horizontal, BRBSpacing.xl)
                    .opacity(headerOpacity)

                Spacer().frame(height: 6)

                Text("Safe to spend today")
                    .font(.system(size: 22, weight: .semibold, design: .serif))
                    .foregroundStyle(BRBColor.inkPrimary)
                    .tracking(-0.3)
                    .padding(.horizontal, BRBSpacing.xl)
                    .opacity(headerOpacity)

                Spacer().frame(height: BRBSpacing.sm)

                if heroAppeared {
                    HeroNumber(value: state.safeToSpend, prefix: "$")
                        .padding(.horizontal, BRBSpacing.xl)
                        .transition(.opacity)
                }

                Spacer().frame(height: BRBSpacing.lg)

                HStack(spacing: BRBSpacing.sm) {
                    PacingPill(pacing: state.pacing)
                        .scaleEffect(pillScale)
                        .opacity(pillOpacity)
                    Text(verdictCopy(for: state))
                        .font(.system(size: 15))
                        .foregroundStyle(BRBColor.inkSecondary)
                        .opacity(pillOpacity)
                }
                .padding(.horizontal, BRBSpacing.xl)

                Text("or about \(weeklyAmount(for: state)) this week")
                    .font(.system(size: 13))
                    .foregroundStyle(BRBColor.inkTertiary)
                    .padding(.horizontal, BRBSpacing.xl)
                    .padding(.top, 6)
                    .opacity(pillOpacity)

                Spacer().frame(height: BRBSpacing.xl)

                // Cards stack
                VStack(spacing: BRBSpacing.md) {
                    BalanceCard(
                        balance: state.balance,
                        daysRemaining: state.daysRemaining
                    )

                    ForecastCard(
                        state: state,
                        semesterEnd: session.plan.endDate
                    )

                    if !session.transactions.isEmpty {
                        RecentActivityCard(
                            transactions: session.transactions,
                            today: session.today
                        )
                    }
                }
                .padding(.horizontal, BRBSpacing.xl)
                .offset(y: cardsOffset)
                .opacity(cardsOpacity)

                Spacer().frame(height: BRBSpacing.xxxl)
            }
        }
        .refreshable {
            await session.simulateRefresh()
        }
    }

    private var topBar: some View {
        HStack {
            Wordmark(size: 17)
            Spacer()
            Button {
                Haptics.light()
                session.signOut()
            } label: {
                ProfileBadge(initial: session.currentPersona?.avatarInitial ?? "?")
            }
            .buttonStyle(PressableStyle())
        }
        .padding(.horizontal, BRBSpacing.xl)
        .padding(.top, BRBSpacing.md)
    }

    private func runEntranceAnimation() {
        withAnimation(.easeOut(duration: 0.4)) {
            headerOpacity = 1
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.18) {
            heroAppeared = true
            Haptics.light()
        }
        withAnimation(BRBMotion.pillAppear) {
            pillScale = 1.0
            pillOpacity = 1.0
        }
        withAnimation(.spring(response: 0.65, dampingFraction: 0.86).delay(0.45)) {
            cardsOffset = 0
            cardsOpacity = 1
        }
        withAnimation(.spring(response: 0.55, dampingFraction: 0.82).delay(0.7)) {
            bannerOffset = 0
            bannerOpacity = 1
        }
        withAnimation(.easeOut(duration: 0.4).delay(0.85)) {
            fabOpacity = 1
        }
    }

    private func weeklyAmount(for state: DailyState) -> String {
        let weekly = (state.dailyAllowance as NSDecimalNumber).doubleValue * 7
        return "$\(Int(weekly.rounded()))"
    }

    private func verdictCopy(for state: DailyState) -> String {
        switch state.pacing {
        case .ahead:
            return "You've got room — enjoy."
        case .onTrack:
            return "You're cruising. All good."
        case .behind:
            return "Heads up — pace is high."
        }
    }
}

private struct QuickCheckButton: View {
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: "bolt.fill")
                    .font(.system(size: 14, weight: .semibold))
                Text("Quick check")
                    .font(.system(size: 15, weight: .semibold))
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 18)
            .padding(.vertical, 14)
            .background(BRBColor.cornellRed)
            .clipShape(Capsule())
            .shadow(color: BRBColor.cornellRed.opacity(0.25), radius: 16, x: 0, y: 6)
        }
        .buttonStyle(PressableStyle())
    }
}

private struct DemoPill: View {
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: "slider.horizontal.3")
                    .font(.system(size: 11, weight: .semibold))
                Text("Demo")
                    .font(.system(size: 12, weight: .semibold))
            }
            .foregroundStyle(BRBColor.inkSecondary)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(BRBColor.surface)
            .overlay(Capsule().stroke(BRBColor.divider, lineWidth: 1))
            .clipShape(Capsule())
        }
        .buttonStyle(PressableStyle())
    }
}

private struct ProfileBadge: View {
    let initial: String
    var body: some View {
        ZStack {
            Circle().fill(BRBColor.surface)
            Circle().stroke(BRBColor.divider, lineWidth: 1)
            Text(initial)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(BRBColor.inkPrimary)
        }
        .frame(width: 34, height: 34)
    }
}

#Preview {
    let session = AppSession()
    session.signIn(as: .emma)
    return DashboardView()
        .environment(session)
}
