//
//  ContentView.swift
//  DailyQuest
//
//  Created by IM Student on 2025-11-10.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            NavigationStack { TodayView() }
                .tabItem {
                    Label("Today", systemImage: "checklist")
                }

            NavigationStack { StatsView() }
                .tabItem {
                    Label("Stats", systemImage: "chart.bar")
                }

            NavigationStack { AvatarView() }
                .tabItem {
                    Label("Avatar", systemImage: "person.crop.square")
                }
        }
    }
}

#Preview {
    let persistence = PersistenceController.inMemory()
    let context = persistence.context
    let game = GameViewModel(context: context)
    let task = TaskViewModel(context: context, game: game)
    let auth = AuthViewModel()
    return ContentView()
        .environment(\.managedObjectContext, context)
        .environmentObject(game)
        .environmentObject(task)
        .environmentObject(auth)
}
