import SwiftUI

struct AccountPickerView: View {
    @Environment(AppSession.self) private var session

    @State private var headerOpacity: Double = 0
    @State private var rowOffset: CGFloat = 16
    @State private var rowOpacity: Double = 0

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Top bar
            HStack {
                Wordmark(size: 19)
                Spacer()
            }
            .padding(.horizontal, BRBSpacing.xl)
            .padding(.top, BRBSpacing.md)
            .opacity(headerOpacity)

            Spacer().frame(height: 56)

            // Headline
            VStack(alignment: .leading, spacing: 6) {
                Text("Who's spending?")
                    .font(.system(size: 32, weight: .bold, design: .serif))
                    .foregroundStyle(BRBColor.inkPrimary)
                    .tracking(-0.4)
                Text("Choose a demo account.")
                    .font(.system(size: 15))
                    .foregroundStyle(BRBColor.inkSecondary)
            }
            .padding(.horizontal, BRBSpacing.xl)
            .opacity(headerOpacity)

            Spacer().frame(height: BRBSpacing.xl)

            // Persona list (Hinge-style: white card containing rows + hairlines)
            VStack(spacing: 0) {
                ForEach(Array(Persona.all.enumerated()), id: \.element.id) { index, persona in
                    if index > 0 {
                        Hairline().padding(.leading, 88)
                    }
                    PersonaRow(persona: persona) {
                        Haptics.medium()
                        Task { await session.beginSignIn(as: persona) }
                    }
                }
            }
            .background(BRBColor.surface)
            .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
            .padding(.horizontal, BRBSpacing.xl)
            .offset(y: rowOffset)
            .opacity(rowOpacity)

            Spacer()

            Text("Local demo · no real Cornell login")
                .font(.system(size: 12))
                .foregroundStyle(BRBColor.inkTertiary)
                .frame(maxWidth: .infinity)
                .padding(.bottom, BRBSpacing.xl)
                .opacity(headerOpacity)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(BRBColor.background.ignoresSafeArea())
        .onAppear {
            withAnimation(.easeOut(duration: 0.45)) {
                headerOpacity = 1
            }
            withAnimation(.spring(response: 0.55, dampingFraction: 0.86).delay(0.18)) {
                rowOffset = 0
                rowOpacity = 1
            }
        }
    }
}

private struct PersonaRow: View {
    let persona: Persona
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Avatar(initial: persona.avatarInitial)
                VStack(alignment: .leading, spacing: 2) {
                    Text(persona.name)
                        .font(.system(size: 19, weight: .semibold))
                        .foregroundStyle(BRBColor.inkPrimary)
                    Text("\(persona.year) · \(persona.blurb)")
                        .font(.system(size: 13))
                        .foregroundStyle(BRBColor.inkSecondary)
                        .lineLimit(1)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(BRBColor.inkTertiary)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
        }
        .buttonStyle(PressableStyle())
    }
}

private struct Avatar: View {
    let initial: String
    var body: some View {
        ZStack {
            Circle().fill(BRBColor.cornellRed)
            Text(initial)
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(.white)
        }
        .frame(width: 48, height: 48)
    }
}

#Preview {
    AccountPickerView()
        .environment(AppSession())
}
