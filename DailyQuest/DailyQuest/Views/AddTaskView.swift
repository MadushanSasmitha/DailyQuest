// AddTaskView.swift
// DailyQuest

import SwiftUI

struct AddTaskView: View {
    @EnvironmentObject var taskVM: TaskViewModel
    @Environment(\.dismiss) private var dismiss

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
        .navigationTitle("Add Task")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { dismiss() }
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    taskVM.addTask(title: title, details: details.isEmpty ? nil : details, category: category.isEmpty ? nil : category, isDaily: isDaily)
                    dismiss()
                }.disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
    }
}
