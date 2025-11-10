// OnboardingView.swift
// DailyQuest

import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var auth: AuthViewModel
    @State private var selection = 0

    var body: some View {
        VStack {
            TabView(selection: $selection) {
                OnboardingPageView(
                    title: "Welcome to DailyQuest",
                    subtitle: "A gamified habit tracker",
                    systemImage: "checkmark.seal")
                    .tag(0)
                OnboardingPageView(
                    title: "Track Your Tasks",
                    subtitle: "Create daily tasks and mark them done",
                    systemImage: "list.bullet.rectangle.portrait")
                    .tag(1)
                OnboardingPageView(
                    title: "Level Up",
                    subtitle: "Earn XP, build streaks, and level up",
                    systemImage: "gamecontroller.fill")
                    .tag(2)
            }
            .tabViewStyle(.page(indexDisplayMode: .always))

            Button(action: nextOrFinish) {
                Text(selection == 2 ? "Get Started" : "Next")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.accentColor)
                    .foregroundColor(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding(.horizontal)
            }
            .padding(.bottom)
        }
    }

    private func nextOrFinish() {
        if selection < 2 { selection += 1 } else { auth.completeOnboarding() }
    }
}

private struct OnboardingPageView: View {
    let title: String
    let subtitle: String
    let systemImage: String

    var body: some View {
        VStack(spacing: 16) {
            Spacer()
            Image(systemName: systemImage)
                .resizable()
                .scaledToFit()
                .frame(width: 140, height: 140)
                .foregroundColor(.purple)
            Text(title)
                .font(.title.bold())
            Text(subtitle)
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            Spacer()
        }
    }
}
