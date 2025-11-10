// TaskCardView.swift
// DailyQuest

import SwiftUI

struct TaskCardView: View {
    let task: Task
    let onComplete: () -> Void

    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            Button(action: onComplete) {
                Image(systemName: task.isCompletedToday ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(task.isCompletedToday ? .green : .secondary)
                    .font(.system(size: 24))
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .font(.headline)
                if let details = task.details, !details.isEmpty {
                    Text(details)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }
            }
            Spacer()
            if let category = task.category, !category.isEmpty {
                Text(category)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.purple.opacity(0.1))
                    .clipShape(Capsule())
            }
        }
        .padding(.vertical, 6)
    }
}
