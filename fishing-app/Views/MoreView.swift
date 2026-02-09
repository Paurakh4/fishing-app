import SwiftUI

struct MoreView: View {
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("Fishing License")) {
                    NavigationLink("My License") { Text("License Details") }
                    NavigationLink("Purchase License") { Text("Store") }
                }
                
                Section(header: Text("Offline Data")) {
                    NavigationLink("Manage Downloads") { Text("Downloads") }
                }
                
                Section(header: Text("Settings")) {
                    NavigationLink("Notifications") { Text("Notification Settings") }
                    NavigationLink("About") { Text("About App") }
                }
            }
            .navigationTitle("More")
            .background(Theme.Colors.background)
            .scrollContentBackground(.hidden) // For List to respect background
        }
    }
}
