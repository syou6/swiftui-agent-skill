import SwiftUI

enum AppTab: Hashable {
    case tasks
    case stats
}

struct ContentView: View {
    @State private var selectedTab: AppTab = .tasks
    @State private var store = TaskStore()

    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Tasks", systemImage: "checklist", value: .tasks) {
                TaskListView(store: store)
            }

            Tab("Stats", systemImage: "chart.bar.fill", value: .stats) {
                StatsView(store: store)
            }
        }
    }
}

#Preview {
    ContentView()
}
