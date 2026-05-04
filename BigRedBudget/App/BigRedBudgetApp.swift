import SwiftUI

@main
struct BigRedBudgetApp: App {
    @State private var session = AppSession()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(session)
                .preferredColorScheme(.light)
                .tint(BRBColor.cornellRed)
        }
    }
}

struct RootView: View {
    @Environment(AppSession.self) private var session
    @State private var bootDone: Bool = false

    var body: some View {
        ZStack {
            BRBColor.background.ignoresSafeArea()

            if !bootDone {
                SplashView()
                    .transition(.opacity)
            } else {
                switch session.route {
                case .accountPicker:
                    AccountPickerView()
                        .transition(.opacity.combined(with: .move(edge: .leading)))
                case .connecting:
                    ConnectingView()
                        .transition(.opacity)
                case .dashboard:
                    DashboardView()
                        .transition(.opacity.combined(with: .move(edge: .trailing)))
                }
            }
        }
        .animation(.easeInOut(duration: 0.4), value: session.route)
        .task {
            try? await Task.sleep(for: .milliseconds(900))
            withAnimation(.easeInOut(duration: 0.45)) {
                bootDone = true
            }
        }
    }
}

struct SplashView: View {
    @State private var markScale: CGFloat = 0.5
    @State private var markOpacity: Double = 0
    @State private var textOpacity: Double = 0

    var body: some View {
        ZStack {
            BRBColor.background.ignoresSafeArea()
            VStack(spacing: BRBSpacing.md) {
                Spacer()
                BrandMark(size: 56)
                    .scaleEffect(markScale)
                    .opacity(markOpacity)
                Text("Big Red Budget")
                    .font(.system(size: 24, weight: .semibold, design: .serif))
                    .foregroundStyle(BRBColor.inkPrimary)
                    .tracking(-0.3)
                    .opacity(textOpacity)
                Spacer()
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.55, dampingFraction: 0.72)) {
                markScale = 1.0
                markOpacity = 1.0
            }
            withAnimation(.easeOut(duration: 0.45).delay(0.15)) {
                textOpacity = 1.0
            }
        }
    }
}
