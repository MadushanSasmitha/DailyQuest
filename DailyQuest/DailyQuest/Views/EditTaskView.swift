// EditTaskView.swift
// DailyQuest

import SwiftUI

struct EditTaskView: View {
    @EnvironmentObject var taskVM: TaskViewModel
    @Environment(\.dismiss) private var dismiss

    let task: Task
    @State private var title: String = ""
    @State private var details: String = ""
    @State private var category: String = ""
    @State private var isDaily: Bool = true

    var body: some View {
        Form {
            Section("Task") {
                TextField("Title", text: $title)
                TextField("Details (optional)", text: $details)
                TextField("Category (optional)", text: $category)
                Toggle("Repeats Daily", isOn: $isDaily)
            }
        }
        .navigationTitle("Edit Task")
        .onAppear { load() }
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { dismiss() }
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    taskVM.update(task: task, title: title, details: details.isEmpty ? nil : details, category: category.isEmpty ? nil : category, isDaily: isDaily)
                    dismiss()
                }
            }
        }
    }

    private func load() {
        title = task.title
        details = task.details ?? ""
        category = task.category ?? ""
        isDaily = task.isDaily
    }
}
