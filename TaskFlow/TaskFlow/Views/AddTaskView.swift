import SwiftUI

struct AddTaskView: View {
    let store: TaskStore
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var note = ""
    @State private var priority: Priority = .medium
    @State private var hasDueDate = false
    @State private var dueDate: Date = .now

    private var isValid: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Task") {
                    TextField("Title", text: $title)

                    TextField("Notes (optional)", text: $note, axis: .vertical)
                        .lineLimit(3...)
                }

                Section("Priority") {
                    Picker("Priority", selection: $priority) {
                        ForEach(Priority.allCases) { priority in
                            Label(priority.label, systemImage: priority.systemImage)
                                .tag(priority)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Due Date") {
                    Toggle("Set due date", isOn: $hasDueDate)

                    if hasDueDate {
                        DatePicker(
                            "Due date",
                            selection: $dueDate,
                            in: Date.now...,
                            displayedComponents: .date
                        )
                    }
                }
            }
            .navigationTitle("New Task")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel", action: dismiss.callAsFunction)
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Add", action: addTask)
                        .disabled(!isValid)
                }
            }
        }
    }

    private func addTask() {
        let task = TaskItem(
            title: title.trimmingCharacters(in: .whitespaces),
            note: note,
            priority: priority,
            dueDate: hasDueDate ? dueDate : nil
        )
        store.addTask(task)
        dismiss()
    }
}

#Preview {
    AddTaskView(store: TaskStore())
}
