import SwiftUI

struct TaskRowView: View {
    let task: TaskItem
    let store: TaskStore

    var body: some View {
        NavigationLink(value: task.id) {
            HStack(spacing: Design.Spacing.medium) {
                Button("Toggle completion", systemImage: task.isCompleted ? "checkmark.circle.fill" : "circle", action: toggleTask)
                    .labelStyle(.iconOnly)
                    .foregroundStyle(task.isCompleted ? .green : .secondary)
                    .sensoryFeedback(.success, trigger: task.isCompleted)

                VStack(alignment: .leading, spacing: Design.Spacing.small) {
                    Text(task.title)
                        .font(.body)
                        .strikethrough(task.isCompleted)
                        .foregroundStyle(task.isCompleted ? .secondary : .primary)

                    if let dueDate = task.dueDate {
                        Label {
                            Text(dueDate, format: .dateTime.month().day())
                        } icon: {
                            Image(systemName: "calendar")
                        }
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    }
                }

                Spacer()

                Label(task.priority.label, systemImage: task.priority.systemImage)
                    .labelStyle(.iconOnly)
                    .foregroundStyle(priorityColor)
                    .font(.body)
            }
        }
        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
            Button("Delete", systemImage: "trash", role: .destructive, action: deleteTask)
        }
    }

    private var priorityColor: Color {
        switch task.priority {
        case .high: .red
        case .medium: .orange
        case .low: .blue
        }
    }

    private func toggleTask() {
        withAnimation(Design.Animation.standard) {
            store.toggleCompletion(for: task)
        }
    }

    private func deleteTask() {
        withAnimation(Design.Animation.standard) {
            store.deleteTask(task)
        }
    }
}

#Preview {
    NavigationStack {
        List {
            TaskRowView(
                task: TaskItem(title: "Sample Task", priority: .high),
                store: TaskStore()
            )
        }
    }
}
