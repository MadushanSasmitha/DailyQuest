// StatsView.swift
// DailyQuest

import SwiftUI
import CoreData

struct StatsView: View {
    @Environment(\.managedObjectContext) private var context
    @EnvironmentObject var gameVM: GameViewModel

    @State private var last7Counts: [Int] = Array(repeating: 0, count: 7)
    @State private var totalCompletions: Int = 0

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                GroupBox(label: Text("Overview")) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Total completed: \(totalCompletions)")
                        Text("Current streak: \(gameVM.currentStreak)")
                        Text("Longest streak: \(gameVM.longestStreak)")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }

                GroupBox(label: Text("Last 7 Days")) {
                    HStack(alignment: .bottom, spacing: 8) {
                        ForEach(0..<7, id: \.self) { i in
                            let value = last7Counts[i]
                            VStack {
                                Rectangle()
                                    .fill(Color.green)
                                    .frame(width: 18, height: CGFloat(value) * 18)
                                Text(shortWeekday(indexFromToday: i))
                                    .font(.caption2)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }

                GroupBox(label: Text("Achievements")) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Level 5 Reached")
                        Text("10 Tasks Completed")
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Stats")
        .onAppear(perform: loadStats)
    }

    private func loadStats() {
        totalCompletions = (try? context.count(for: NSFetchRequest<TaskCompletion>(entityName: "TaskCompletion"))) ?? 0

        let cal = Calendar.current
        let today = cal.startOfDay(for: Date())
        last7Counts = (0..<7).map { offset in
            let dayStart = cal.date(byAdding: .day, value: -offset, to: today)!
            let next = cal.date(byAdding: .day, value: 1, to: dayStart)!
            let req = NSFetchRequest<TaskCompletion>(entityName: "TaskCompletion")
            req.predicate = NSPredicate(format: "date >= %@ AND date < %@", dayStart as NSDate, next as NSDate)
            let count = (try? context.count(for: req)) ?? 0
            return count
        }.reversed()
    }

    private func shortWeekday(indexFromToday i: Int) -> String {
        let cal = Calendar.current
        let today = cal.startOfDay(for: Date())
        let day = cal.date(byAdding: .day, value: -(6 - i), to: today)!
        let fmt = DateFormatter()
        fmt.dateFormat = "E"
        return fmt.string(from: day)
    }
}
