import SwiftUI

struct StatsView: View {
    let store: TaskStore

    var body: some View {
        NavigationStack {
            List {
                Section("Overview") {
                    LabeledContent("Total Tasks") {
                        Text(store.tasks.count, format: .number)
                    }

                    LabeledContent("Completed") {
                        Text(store.completedTasks.count, format: .number)
                    }

                    LabeledContent("Pending") {
                        Text(store.pendingTasks.count, format: .number)
                    }
                }

                Section("Completion") {
                    VStack(alignment: .leading, spacing: Design.Spacing.medium) {
                        Text(store.completionRate, format: .percent.precision(.fractionLength(0)))
                            .font(.title)
                            .bold()

                        ProgressView(value: store.completionRate)
                            .tint(.green)
                    }
                    .padding(.vertical, Design.Spacing.small)
                }

                Section("Priority Breakdown") {
                    ForEach(Priority.allCases) { priority in
                        let count = store.tasks.count(where: { $0.priority == priority && !$0.isCompleted })
                        LabeledContent {
                            Text(count, format: .number)
                        } label: {
                            Label(priority.label, systemImage: priority.systemImage)
                                .foregroundStyle(colorForPriority(priority))
                        }
                    }
                }

                if store.highPriorityCount > 0 {
                    Section {
                        Label {
                            Text("^[\(store.highPriorityCount) high-priority task](inflect: true) remaining")
                        } icon: {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundStyle(.red)
                        }
                    }
                }
            }
            .navigationTitle("Statistics")
        }
    }

    private func colorForPriority(_ priority: Priority) -> Color {
        switch priority {
        case .high: .red
        case .medium: .orange
        case .low: .blue
        }
    }
}

#Preview {
    StatsView(store: TaskStore())
}
