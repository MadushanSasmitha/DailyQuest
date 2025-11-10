// TaskViewModel.swift
// DailyQuest

import Foundation
import CoreData
import Combine

final class TaskViewModel: ObservableObject {
    @Published var todayTasks: [Task] = []
    @Published var showAddTaskSheet: Bool = false

    private let context: NSManagedObjectContext
    private let game: GameViewModel

    init(context: NSManagedObjectContext, game: GameViewModel) {
        self.context = context
        self.game = game
        fetchTodayTasks()
    }

    func fetchTodayTasks() {
        let request = NSFetchRequest<Task>(entityName: "Task")
        request.sortDescriptors = [NSSortDescriptor(key: "createdAt", ascending: false)]
        do {
            let tasks = try context.fetch(request)
            let cal = Calendar.current
            let startToday = cal.startOfDay(for: Date())
            todayTasks = tasks.filter { task in
                if task.isDaily { return true }
                return cal.isDate(task.createdAt, inSameDayAs: startToday)
            }
        } catch {
            print("Fetch tasks error: \(error)")
        }
    }

    func addTask(title: String, details: String?, category: String?, isDaily: Bool) {
        guard let entity = context.persistentStoreCoordinator?.managedObjectModel.entitiesByName["Task"] else { return }
        let t = Task(entity: entity, insertInto: context)
        t.id = UUID()
        t.title = title
        t.details = details
        t.category = category
        t.isDaily = isDaily
        t.isCompletedToday = false
        t.createdAt = Date()
        saveAndReload()
    }

    func update(task: Task, title: String, details: String?, category: String?, isDaily: Bool) {
        task.title = title
        task.details = details
        task.category = category
        task.isDaily = isDaily
        saveAndReload()
    }

    func complete(_ task: Task) {
        task.isCompletedToday.toggle()
        if task.isCompletedToday {
            addCompletion(for: task)
            game.addXPForCompletedTask()
            game.markActivityForTodayCompletedIfNeeded()
        } else {
            removeTodayCompletion(for: task)
        }
        saveAndReload()
    }

    private func addCompletion(for task: Task) {
        guard let entity = context.persistentStoreCoordinator?.managedObjectModel.entitiesByName["TaskCompletion"] else { return }
        let c = TaskCompletion(entity: entity, insertInto: context)
        c.id = UUID()
        c.date = Date()
        c.task = task
    }

    private func removeTodayCompletion(for task: Task) {
        let req = NSFetchRequest<TaskCompletion>(entityName: "TaskCompletion")
        let cal = Calendar.current
        let start = cal.startOfDay(for: Date())
        let end = cal.date(byAdding: .day, value: 1, to: start)!
        req.predicate = NSPredicate(format: "task == %@ AND date >= %@ AND date < %@", task, start as NSDate, end as NSDate)
        do {
            let list = try context.fetch(req)
            list.forEach { context.delete($0) }
        } catch { print("Remove completion error: \(error)") }
    }

    func delete(offsets: IndexSet) {
        offsets.map { todayTasks[$0] }.forEach(context.delete)
        saveAndReload()
    }

    private func saveAndReload() {
        do { try context.save() } catch { print("Task save error: \(error)") }
        fetchTodayTasks()
    }
}
