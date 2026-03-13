import SwiftUI

@MainActor
@Observable
final class TaskStore {
    var tasks: [TaskItem] = TaskStore.sampleTasks

    var pendingTasks: [TaskItem] {
        tasks.filter { !$0.isCompleted }.sorted()
    }

    var completedTasks: [TaskItem] {
        tasks.filter(\.isCompleted).sorted()
    }

    var completionRate: Double {
        guard !tasks.isEmpty else { return 0 }
        let completed = Double(tasks.count(where: \.isCompleted))
        return completed / Double(tasks.count)
    }

    var highPriorityCount: Int {
        tasks.count(where: { !$0.isCompleted && $0.priority == .high })
    }

    func addTask(_ task: TaskItem) {
        tasks.append(task)
    }

    func toggleCompletion(for task: TaskItem) {
        guard let index = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[index].isCompleted.toggle()
    }

    func deleteTask(_ task: TaskItem) {
        tasks.removeAll { $0.id == task.id }
    }

    func updateTask(_ task: TaskItem) {
        guard let index = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[index] = task
    }

    private static var sampleTasks: [TaskItem] {
        [
            TaskItem(title: "Design app icon", note: "Create a modern, minimal icon for TaskFlow", priority: .high),
            TaskItem(title: "Write unit tests", note: "Cover TaskStore methods with tests", priority: .medium),
            TaskItem(title: "Add dark mode support", priority: .low),
            TaskItem(title: "Review pull requests", note: "Check open PRs on GitHub", priority: .medium),
            TaskItem(title: "Update dependencies", priority: .low, isCompleted: true),
        ]
    }
}
