// GameCenterManager.swift
// DailyQuest

import Foundation
import GameKit

final class GameCenterManager: NSObject {
    static let shared = GameCenterManager()

    private override init() { }

    func authenticateLocalPlayer() {
        GKLocalPlayer.local.authenticateHandler = { vc, error in
            if let vc = vc {
                // In a full app, present vc from root. For now assume system handles it.
                print("Game Center requires authentication UI: \(vc)")
            } else if let error = error {
                print("Game Center auth error: \(error)")
            } else {
                print("Game Center authenticated: \(GKLocalPlayer.local.isAuthenticated)")
            }
        }
    }

    func report(achievementID: String, percentComplete: Double) {
        guard GKLocalPlayer.local.isAuthenticated else { return }
        let achievement = GKAchievement(identifier: achievementID)
        achievement.percentComplete = percentComplete
        achievement.showsCompletionBanner = true
        GKAchievement.report([achievement]) { error in
            if let error = error { print("Achievement report error: \(error)") }
        }
    }

    // Note: If later presenting GKGameCenterViewController, handle dismissal via modern APIs
    // without adopting the deprecated GKGameCenterControllerDelegate on iOS 16+.
}
