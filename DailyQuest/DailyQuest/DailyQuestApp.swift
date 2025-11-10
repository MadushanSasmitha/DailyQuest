//
//  DailyQuestApp.swift
//  DailyQuest
//
//  Created by IM Student on 2025-11-10.
//

import SwiftUI
import CoreData

@main
struct DailyQuestApp: App {
    private let persistence = PersistenceController.shared
    @StateObject private var gameVM: GameViewModel
    @StateObject private var taskVM: TaskViewModel
    @StateObject private var authVM = AuthViewModel()

    init() {
        let context = persistence.context
        let game = GameViewModel(context: context)
        _gameVM = StateObject(wrappedValue: game)
        _taskVM = StateObject(wrappedValue: TaskViewModel(context: context, game: game))
        GameCenterManager.shared.authenticateLocalPlayer()
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(\.managedObjectContext, persistence.context)
                .environmentObject(gameVM)
                .environmentObject(taskVM)
                .environmentObject(authVM)
        }
    }
}
