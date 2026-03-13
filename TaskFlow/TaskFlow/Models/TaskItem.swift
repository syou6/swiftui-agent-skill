import Foundation

struct TaskItem: Identifiable, Comparable {
    let id: UUID
    var title: String
    var note: String
    var priority: Priority
    var isCompleted: Bool
    var createdAt: Date
    var dueDate: Date?

    init(
        id: UUID = UUID(),
        title: String,
        note: String = "",
        priority: Priority = .medium,
        isCompleted: Bool = false,
        createdAt: Date = .now,
        dueDate: Date? = nil
    ) {
        self.id = id
        self.title = title
        self.note = note
        self.priority = priority
        self.isCompleted = isCompleted
        self.createdAt = createdAt
        self.dueDate = dueDate
    }

    static func < (lhs: TaskItem, rhs: TaskItem) -> Bool {
        if lhs.priority != rhs.priority {
            lhs.priority.sortOrder < rhs.priority.sortOrder
        } else {
            lhs.createdAt < rhs.createdAt
        }
    }
}

enum Priority: String, CaseIterable, Identifiable, Codable {
    case high
    case medium
    case low

    var id: String { rawValue }

    var label: String {
        switch self {
        case .high: "High"
        case .medium: "Medium"
        case .low: "Low"
        }
    }

    var systemImage: String {
        switch self {
        case .high: "exclamationmark.triangle.fill"
        case .medium: "flag.fill"
        case .low: "arrow.down.circle"
        }
    }

    var color: String {
        switch self {
        case .high: "red"
        case .medium: "orange"
        case .low: "blue"
        }
    }

    var sortOrder: Int {
        switch self {
        case .high: 0
        case .medium: 1
        case .low: 2
        }
    }
}
