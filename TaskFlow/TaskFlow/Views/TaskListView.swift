import SwiftUI

struct TaskListView: View {
    @Bindable var store: TaskStore
    @State private var isShowingAddTask = false
    @State private var searchText = ""

    private var filteredPendingTasks: [TaskItem] {
        if searchText.isEmpty {
            store.pendingTasks
        } else {
            store.pendingTasks.filter { $0.title.localizedStandardContains(searchText) }
        }
    }

    private var filteredCompletedTasks: [TaskItem] {
        if searchText.isEmpty {
            store.completedTasks
        } else {
            store.completedTasks.filter { $0.title.localizedStandardContains(searchText) }
        }
    }

    var body: some View {
        NavigationStack {
            Group {
                if store.tasks.isEmpty {
                    ContentUnavailableView(
                        "No Tasks Yet",
                        systemImage: "tray",
                        description: Text("Tap the + button to add your first task.")
                    )
                } else {
                    taskList
                }
            }
            .navigationTitle("TaskFlow")
            .searchable(text: $searchText, prompt: "Search tasks")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add Task", systemImage: "plus", action: showAddTask)
                }
            }
            .sheet(isPresented: $isShowingAddTask) {
                AddTaskView(store: store)
            }
            .navigationDestination(for: TaskItem.ID.self) { taskID in
                if let task = store.tasks.first(where: { $0.id == taskID }) {
                    TaskDetailView(task: task, store: store)
                }
            }
        }
    }

    private var taskList: some View {
        List {
            if !filteredPendingTasks.isEmpty {
                Section("Pending") {
                    ForEach(filteredPendingTasks) { task in
                        TaskRowView(task: task, store: store)
                    }
                }
            }

            if !filteredCompletedTasks.isEmpty {
                Section("Completed") {
                    ForEach(filteredCompletedTasks) { task in
                        TaskRowView(task: task, store: store)
                    }
                }
            }

            if filteredPendingTasks.isEmpty && filteredCompletedTasks.isEmpty {
                ContentUnavailableView.search
            }
        }
    }

    private func showAddTask() {
        isShowingAddTask = true
    }
}

#Preview {
    TaskListView(store: TaskStore())
}
