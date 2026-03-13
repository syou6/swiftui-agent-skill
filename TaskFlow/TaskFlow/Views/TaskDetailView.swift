import SwiftUI

struct TaskDetailView: View {
    @State private var task: TaskItem
    let store: TaskStore
    @State private var isShowingDeleteConfirmation = false

    init(task: TaskItem, store: TaskStore) {
        self._task = State(initialValue: task)
        self.store = store
    }

    var body: some View {
        Form {
            Section("Details") {
                TextField("Title", text: $task.title)

                TextField("Notes", text: $task.note, axis: .vertical)
                    .lineLimit(3...)
            }

            Section("Priority") {
                Picker("Priority", selection: $task.priority) {
                    ForEach(Priority.allCases) { priority in
                        Label(priority.label, systemImage: priority.systemImage)
                            .tag(priority)
                    }
                }
            }

            Section("Due Date") {
                Toggle("Set due date", isOn: hasDueDateBinding)

                if task.dueDate != nil {
                    DatePicker(
                        "Due date",
                        selection: dueDateBinding,
                        displayedComponents: .date
                    )
                }
            }

            Section {
                Button("Mark as \(task.isCompleted ? "Pending" : "Completed")", systemImage: task.isCompleted ? "arrow.uturn.backward" : "checkmark", action: toggleCompletion)

                Button("Delete Task", systemImage: "trash", role: .destructive, action: confirmDelete)
                    .confirmationDialog("Delete Task?", isPresented: $isShowingDeleteConfirmation) {
                        Button("Delete", role: .destructive, action: deleteTask)
                    } message: {
                        Text("This action cannot be undone.")
                    }
            }
        }
        .navigationTitle("Task Details")
        .onChange(of: task) {
            store.updateTask(task)
        }
    }

    private var hasDueDateBinding: Binding<Bool> {
        Binding(
            get: { task.dueDate != nil },
            set: { newValue in
                task.dueDate = newValue ? .now : nil
            }
        )
    }

    private var dueDateBinding: Binding<Date> {
        Binding(
            get: { task.dueDate ?? .now },
            set: { task.dueDate = $0 }
        )
    }

    private func toggleCompletion() {
        withAnimation(Design.Animation.standard) {
            task.isCompleted.toggle()
        }
    }

    private func confirmDelete() {
        isShowingDeleteConfirmation = true
    }

    private func deleteTask() {
        store.deleteTask(task)
    }
}

#Preview {
    NavigationStack {
        TaskDetailView(
            task: TaskItem(title: "Sample Task", note: "Some notes", priority: .high),
            store: TaskStore()
        )
    }
}
