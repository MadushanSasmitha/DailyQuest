// RootView.swift
// DailyQuest

import SwiftUI

struct RootView: View {
    @EnvironmentObject var auth: AuthViewModel

    var body: some View {
        Group {
            if !auth.hasCompletedOnboarding {
                OnboardingView()
            } else if !auth.isAuthenticated {
                AuthView()
            } else {
                ContentView()
            }
        }
        .animation(.easeInOut, value: auth.hasCompletedOnboarding)
        .animation(.easeInOut, value: auth.isAuthenticated)
    }
}

#Preview {
    let persistence = PersistenceController.inMemory()
    let context = persistence.context
    let game = GameViewModel(context: context)
    let task = TaskViewModel(context: context, game: game)
    let auth = AuthViewModel()
    return RootView()
        .environment(\.managedObjectContext, context)
        .environmentObject(game)
        .environmentObject(task)
        .environmentObject(auth)
}
