// GameViewModel.swift
// DailyQuest

import Foundation
import CoreData
import Combine

final class GameViewModel: ObservableObject {
    @Published var level: Int = 1
    @Published var currentXP: Int = 0
    @Published var totalXP: Int = 0
    @Published var currentStreak: Int = 0
    @Published var longestStreak: Int = 0

    let xpPerTask = 10
    let xpPerLevel = 100

    private let context: NSManagedObjectContext
    private var progress: UserProgress!

    init(context: NSManagedObjectContext) {
        self.context = context
        loadProgress()
    }

    private func loadProgress() {
        let request = NSFetchRequest<UserProgress>(entityName: "UserProgress")
        request.fetchLimit = 1
        do {
            if let existing = try context.fetch(request).first {
                progress = existing
            } else {
                progress = UserProgress(entity: context.persistentStoreCoordinator!.managedObjectModel.entitiesByName["UserProgress"]!, insertInto: context)
                progress.id = UUID()
                progress.level = 1
                progress.currentXP = 0
                progress.totalXP = 0
                progress.currentStreak = 0
                progress.longestStreak = 0
                try context.save()
            }
            syncFromCoreData()
        } catch {
            print("Failed to load progress: \(error)")
        }
    }

    private func syncFromCoreData() {
        level = Int(progress.level)
        currentXP = Int(progress.currentXP)
        totalXP = Int(progress.totalXP)
        currentStreak = Int(progress.currentStreak)
        longestStreak = Int(progress.longestStreak)
    }

    func addXPForCompletedTask() {
        progress.currentXP += Int32(xpPerTask)
        progress.totalXP += Int64(xpPerTask)

        if progress.currentXP >= Int32(xpPerLevel) {
            progress.currentXP -= Int32(xpPerLevel)
            progress.level += 1
            reportLevelUpAchievement()
            NotificationCenter.default.post(name: .didLevelUp, object: nil)
        }
        save()
    }

    func markActivityForTodayCompletedIfNeeded() {
        // Simple streak logic: if at least one completion logged on a day, increase streak.
        // This method should be called when first task completes for the day.
        let calendar = Calendar.current
        let defaults = UserDefaults.standard
        let lastActiveKey = "lastActiveDate"
        let today = calendar.startOfDay(for: Date())
        let last = defaults.object(forKey: lastActiveKey) as? Date
        if last == nil || calendar.compare(today, to: last!, toGranularity: .day) == .orderedDescending {
            progress.currentStreak += 1
            if progress.currentStreak > progress.longestStreak {
                progress.longestStreak = progress.currentStreak
            }
            defaults.set(today, forKey: lastActiveKey)
            save()
        }
    }

    private func save() {
        do { try context.save() } catch { print("Save progress error: \(error)") }
        syncFromCoreData()
    }

    private func reportLevelUpAchievement() {
        if progress.level >= 5 {
            GameCenterManager.shared.report(achievementID: "level_5_reached", percentComplete: 100)
        }
    }
}

extension Notification.Name {
    static let didLevelUp = Notification.Name("didLevelUp")
}
