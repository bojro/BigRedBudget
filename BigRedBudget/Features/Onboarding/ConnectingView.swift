import SwiftUI

struct ConnectingView: View {
    @Environment(AppSession.self) private var session

    @State private var ringRotation: Double = 0
    @State private var nameOpacity: Double = 0
    @State private var subOpacity: Double = 0

    var body: some View {
        ZStack {
            BRBColor.background.ignoresSafeArea()

            VStack(spacing: BRBSpacing.lg) {
                Spacer()

                ZStack {
                    Circle()
                        .stroke(BRBColor.divider, lineWidth: 3)
                        .frame(width: 84, height: 84)
                    Circle()
                        .trim(from: 0, to: 0.28)
                        .stroke(BRBColor.cornellRed,
                                style: StrokeStyle(lineWidth: 3, lineCap: .round))
                        .frame(width: 84, height: 84)
                        .rotationEffect(.degrees(ringRotation))
                    if let persona = session.connectingPersona {
                        Text(persona.avatarInitial)
                            .font(.system(size: 30, weight: .bold))
                            .foregroundStyle(BRBColor.cornellRed)
                    }
                }

                VStack(spacing: 4) {
                    Text("Connecting to Cornell")
                        .font(.system(size: 18, weight: .semibold, design: .serif))
                        .foregroundStyle(BRBColor.inkPrimary)
                        .opacity(nameOpacity)
                    Text(connectingSubtitle)
                        .font(.system(size: 13))
                        .foregroundStyle(BRBColor.inkSecondary)
                        .opacity(subOpacity)
                }

                Spacer()
            }
        }
        .onAppear {
            withAnimation(.linear(duration: 0.9).repeatForever(autoreverses: false)) {
                ringRotation = 360
            }
            withAnimation(.easeOut(duration: 0.4).delay(0.05)) { nameOpacity = 1 }
            withAnimation(.easeOut(duration: 0.4).delay(0.25)) { subOpacity = 1 }
        }
    }

    private var connectingSubtitle: String {
        guard let persona = session.connectingPersona else { return "Hang tight…" }
        return "Pulling \(persona.name)'s BRB activity"
    }
}
