// Models.swift
// DailyQuest

import Foundation
import CoreData

@objc(Task)
public class Task: NSManagedObject {
    @NSManaged public var id: UUID
    @NSManaged public var title: String
    @NSManaged public var details: String?
    @NSManaged public var createdAt: Date
    @NSManaged public var isDaily: Bool
    @NSManaged public var isCompletedToday: Bool
    @NSManaged public var category: String?
    @NSManaged public var completions: Set<TaskCompletion>?
}

@objc(TaskCompletion)
public class TaskCompletion: NSManagedObject {
    @NSManaged public var id: UUID
    @NSManaged public var date: Date
    @NSManaged public var task: Task
}

@objc(UserProgress)
public class UserProgress: NSManagedObject {
    @NSManaged public var id: UUID
    @NSManaged public var level: Int16
    @NSManaged public var currentXP: Int32
    @NSManaged public var totalXP: Int64
    @NSManaged public var currentStreak: Int16
    @NSManaged public var longestStreak: Int16
}

extension Task: Identifiable {}
extension TaskCompletion: Identifiable {}
extension UserProgress: Identifiable {}
