import SwiftUI
import Observation

@Observable
final class AppSession {
    init() {
        let args = ProcessInfo.processInfo.arguments
        if args.contains("--persona-emma") || args.contains("--screenshot-decision") || args.contains("--screenshot-demo") {
            quickSignIn(.emma)
        } else if args.contains("--persona-daniel") {
            quickSignIn(.daniel)
        }
        if args.contains("--screenshot-decision") {
            self.screenshotShowDecision = true
        }
        if args.contains("--screenshot-demo") {
            self.screenshotShowDemo = true
        }
    }

    var screenshotShowDecision: Bool = false
    var screenshotShowDemo: Bool = false

    /// For screenshot capture: skip splash + picker + connecting beat.
    private func quickSignIn(_ persona: Persona) {
        self.currentPersona = persona
        self.allTransactions = SeedData.transactions(for: persona)
        recomputeAlert()
        self.route = .dashboard
    }

    var currentPersona: Persona?
    var today: Date = SeedData.demoToday {
        didSet { recomputeAlert() }
    }
    var plan: SemesterPlan = .spring2026
    private(set) var allTransactions: [Transaction] = []

    var route: Route = .accountPicker
    var activeAlert: BRBAlert?
    private var dismissedAlertKinds: Set<BRBAlert.Kind> = []
    var manualAlertOverride: BRBAlert?

    enum Route: Hashable {
        case accountPicker
        case connecting
        case dashboard
    }

    var connectingPersona: Persona?

    /// Transactions visible "as of" today. Lets us scrub backward/forward in the demo.
    var transactions: [Transaction] {
        allTransactions
            .filter { $0.date <= today }
            .sorted { $0.date > $1.date }
    }

    func signIn(as persona: Persona) {
        self.currentPersona = persona
        self.allTransactions = SeedData.transactions(for: persona)
        self.dismissedAlertKinds = []
        self.manualAlertOverride = nil
        recomputeAlert()
        withAnimation(.easeInOut(duration: 0.45)) {
            self.route = .dashboard
        }
    }

    /// Mock auth: brief "Connecting…" beat, then sign in. Per spec §5.1.
    @MainActor
    func beginSignIn(as persona: Persona) async {
        self.connectingPersona = persona
        withAnimation(.easeInOut(duration: 0.35)) {
            self.route = .connecting
        }
        try? await Task.sleep(for: .milliseconds(1100))
        Haptics.success()
        signIn(as: persona)
        self.connectingPersona = nil
    }

    func signOut() {
        withAnimation(.easeInOut(duration: 0.35)) {
            self.currentPersona = nil
            self.allTransactions = []
            self.activeAlert = nil
            self.manualAlertOverride = nil
            self.dismissedAlertKinds = []
            self.route = .accountPicker
        }
    }

    func switchPersona(to persona: Persona) {
        guard persona.id != currentPersona?.id else { return }
        self.currentPersona = persona
        self.allTransactions = SeedData.transactions(for: persona)
        self.dismissedAlertKinds = []
        self.manualAlertOverride = nil
        recomputeAlert()
    }

    func dismissActiveAlert() {
        guard let kind = activeAlert?.kind else { return }
        dismissedAlertKinds.insert(kind)
        manualAlertOverride = nil
        withAnimation(.spring(response: 0.4, dampingFraction: 0.86)) {
            activeAlert = nil
        }
    }

    func resetToday() {
        today = SeedData.demoToday
    }

    /// For demo: force a specific alert kind into view, bypassing rate-limit / dismissal.
    func fireSampleAlert(_ kind: BRBAlert.Kind) {
        manualAlertOverride = sampleAlert(kind)
        dismissedAlertKinds.remove(kind)
        recomputeAlert()
        Haptics.warning()
    }

    private func sampleAlert(_ kind: BRBAlert.Kind) -> BRBAlert {
        switch kind {
        case .acceleration:
            return BRBAlert(kind: .acceleration,
                            title: "Spending picked up",
                            body: "Last 7 days averaged $7.40 — your pace is $3.20.",
                            suggestion: "Try easing back to about $3/day. Trim ~$4/day.")
        case .dailyBreach:
            return BRBAlert(kind: .dailyBreach,
                            title: "Today's a heavy day",
                            body: "You're $5.20 over today's safe-to-spend.",
                            suggestion: "No drama — just call it a wrap on BRBs for today.")
        case .underspend:
            return BRBAlert(kind: .underspend,
                            title: "You've got room",
                            body: "Your pace gives you $4.80/day — you're using about $2.10.",
                            suggestion: "Treat yourself a little. Unused BRBs expire May 25.")
        case .reinforcement:
            return BRBAlert(kind: .reinforcement,
                            title: "Right on track",
                            body: "You're cruising. Nothing to do here.",
                            suggestion: nil)
        }
    }

    private func recomputeAlert() {
        if let manual = manualAlertOverride {
            self.activeAlert = manual
            return
        }
        let candidate = AlertEngine.evaluate(
            state: dailyState,
            transactions: transactions,
            today: today
        )
        if let candidate, !dismissedAlertKinds.contains(candidate.kind) {
            self.activeAlert = candidate
        } else {
            self.activeAlert = nil
        }
    }

    /// Simulated background sync. ~600ms delay, light haptic on completion.
    @MainActor
    func simulateRefresh() async {
        try? await Task.sleep(for: .milliseconds(650))
        recomputeAlert()
        Haptics.soft()
    }

    var dailyState: DailyState {
        BudgetEngine.dailyState(
            plan: plan,
            transactions: transactions,
            today: today
        )
    }

    var greeting: String {
        guard let persona = currentPersona else { return "Hey" }
        let hour = Calendar.current.component(.hour, from: today)
        let prefix: String
        switch hour {
        case 5..<12: prefix = "Morning"
        case 12..<17: prefix = "Hey"
        case 17..<22: prefix = "Evening"
        default: prefix = "Hey"
        }
        return "\(prefix), \(persona.name)"
    }
}
