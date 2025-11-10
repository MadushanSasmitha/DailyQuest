// TodayView.swift
// DailyQuest

import SwiftUI

struct TodayView: View {
    @EnvironmentObject var taskVM: TaskViewModel
    @EnvironmentObject var gameVM: GameViewModel
    @EnvironmentObject var authVM: AuthViewModel
    @State private var showAccount = false

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Text("Level \(gameVM.level)")
                    .font(.headline)
                Spacer()
                Text("Streak: \(gameVM.currentStreak)")
                    .font(.subheadline)
            }
            XPBarView(currentXP: gameVM.currentXP, maxXP: gameVM.xpPerLevel)
            List {
                ForEach(taskVM.todayTasks) { task in
                    NavigationLink(destination: EditTaskView(task: task).environmentObject(taskVM)) {
                        TaskCardView(task: task) {
                            taskVM.complete(task)
                        }
                    }
                    .swipeActions(edge: .leading) {
                        Button {
                            taskVM.complete(task)
                        } label: {
                            Label("Complete", systemImage: task.isCompletedToday ? "arrow.uturn.backward" : "checkmark")
                        }
                        .tint(.green)
                    }
                }
                .onDelete(perform: taskVM.delete)
            }
            .listStyle(.insetGrouped)
        }
        .padding([.horizontal, .top])
        .navigationTitle("Today")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    showAccount = true
                } label: {
                    Image(systemName: "person.circle")
                }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    taskVM.showAddTaskSheet = true
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $taskVM.showAddTaskSheet) {
            NavigationStack { AddTaskView() }
                .environmentObject(taskVM)
        }
        .sheet(isPresented: $showAccount) {
            AccountView()
                .environmentObject(authVM)
        }
    }

}

struct TodayView_Previews: PreviewProvider {
    static var previews: some View {
        let context = PersistenceController.inMemory().context
        let game = GameViewModel(context: context)
        let task = TaskViewModel(context: context, game: game)
        let auth = AuthViewModel()
        return TodayView()
            .environmentObject(game)
            .environmentObject(task)
            .environmentObject(auth)
    }
}
