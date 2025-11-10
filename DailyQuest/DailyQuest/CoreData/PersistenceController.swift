// PersistenceController.swift
// DailyQuest

import Foundation
import CoreData

final class PersistenceController {
    static let shared = PersistenceController()

    let container: NSPersistentContainer

    var context: NSManagedObjectContext { container.viewContext }

    private init(inMemory: Bool = false) {
        let model = Self.makeModel()
        container = NSPersistentContainer(name: "DailyQuestModel", managedObjectModel: model)

        if inMemory {
            let description = NSPersistentStoreDescription()
            description.type = NSInMemoryStoreType
            container.persistentStoreDescriptions = [description]
        }

        container.loadPersistentStores { _, error in
            if let error = error {
                print("Error loading persistent stores: \(error)")
            }
            self.container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
            self.container.viewContext.automaticallyMergesChangesFromParent = true
        }
    }

    static func inMemory() -> PersistenceController {
        return PersistenceController(inMemory: true)
    }

    static func makeModel() -> NSManagedObjectModel {
        let model = NSManagedObjectModel()

        // Task entity
        let taskEntity = NSEntityDescription()
        taskEntity.name = "Task"
        taskEntity.managedObjectClassName = NSStringFromClass(Task.self)

        let taskId = NSAttributeDescription()
        taskId.name = "id"
        taskId.attributeType = .UUIDAttributeType
        taskId.isOptional = false

        let title = NSAttributeDescription()
        title.name = "title"
        title.attributeType = .stringAttributeType
        title.isOptional = false

        let details = NSAttributeDescription()
        details.name = "details"
        details.attributeType = .stringAttributeType
        details.isOptional = true

        let createdAt = NSAttributeDescription()
        createdAt.name = "createdAt"
        createdAt.attributeType = .dateAttributeType
        createdAt.isOptional = false

        let isDaily = NSAttributeDescription()
        isDaily.name = "isDaily"
        isDaily.attributeType = .booleanAttributeType
        isDaily.isOptional = false

        let isCompletedToday = NSAttributeDescription()
        isCompletedToday.name = "isCompletedToday"
        isCompletedToday.attributeType = .booleanAttributeType
        isCompletedToday.isOptional = false

        let category = NSAttributeDescription()
        category.name = "category"
        category.attributeType = .stringAttributeType
        category.isOptional = true

        // TaskCompletion entity
        let completionEntity = NSEntityDescription()
        completionEntity.name = "TaskCompletion"
        completionEntity.managedObjectClassName = NSStringFromClass(TaskCompletion.self)

        let completionId = NSAttributeDescription()
        completionId.name = "id"
        completionId.attributeType = .UUIDAttributeType
        completionId.isOptional = false

        let completionDate = NSAttributeDescription()
        completionDate.name = "date"
        completionDate.attributeType = .dateAttributeType
        completionDate.isOptional = false

        // UserProgress entity
        let progressEntity = NSEntityDescription()
        progressEntity.name = "UserProgress"
        progressEntity.managedObjectClassName = NSStringFromClass(UserProgress.self)

        let progressId = NSAttributeDescription()
        progressId.name = "id"
        progressId.attributeType = .UUIDAttributeType
        progressId.isOptional = false

        let level = NSAttributeDescription()
        level.name = "level"
        level.attributeType = .integer16AttributeType
        level.isOptional = false

        let currentXP = NSAttributeDescription()
        currentXP.name = "currentXP"
        currentXP.attributeType = .integer32AttributeType
        currentXP.isOptional = false

        let totalXP = NSAttributeDescription()
        totalXP.name = "totalXP"
        totalXP.attributeType = .integer64AttributeType
        totalXP.isOptional = false

        let currentStreak = NSAttributeDescription()
        currentStreak.name = "currentStreak"
        currentStreak.attributeType = .integer16AttributeType
        currentStreak.isOptional = false

        let longestStreak = NSAttributeDescription()
        longestStreak.name = "longestStreak"
        longestStreak.attributeType = .integer16AttributeType
        longestStreak.isOptional = false

        // Relationships
        let taskToCompletions = NSRelationshipDescription()
        taskToCompletions.name = "completions"
        taskToCompletions.destinationEntity = completionEntity
        taskToCompletions.minCount = 0
        taskToCompletions.maxCount = 0 // to-many
        taskToCompletions.deleteRule = .cascadeDeleteRule

        let completionToTask = NSRelationshipDescription()
        completionToTask.name = "task"
        completionToTask.destinationEntity = taskEntity
        completionToTask.minCount = 1
        completionToTask.maxCount = 1
        completionToTask.deleteRule = .nullifyDeleteRule

        taskToCompletions.inverseRelationship = completionToTask
        completionToTask.inverseRelationship = taskToCompletions

        taskEntity.properties = [taskId, title, details, createdAt, isDaily, isCompletedToday, category, taskToCompletions]
        completionEntity.properties = [completionId, completionDate, completionToTask]
        progressEntity.properties = [progressId, level, currentXP, totalXP, currentStreak, longestStreak]

        model.entities = [taskEntity, completionEntity, progressEntity]
        return model
    }

    func save() {
        guard context.hasChanges else { return }
        do { try context.save() } catch { print("CoreData save error: \(error)") }
    }
}
