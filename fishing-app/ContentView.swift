import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Explore", systemImage: "map")
                }
                .tag(0)
            
            ReportsView()
                .tabItem {
                    Label("Reports", systemImage: "newspaper")
                }
                .tag(1)
            
            RegulationsView()
                .tabItem {
                    Label("Rules", systemImage: "book")
                }
                .tag(2)
            
            SpeciesView()
                .tabItem {
                    Label("Species", systemImage: "fish")
                }
                .tag(3)
            
            MoreView()
                .tabItem {
                    Label("More", systemImage: "ellipsis")
                }
                .tag(4)
        }
        .tint(Theme.Colors.primary)
    }
}

#Preview {
    ContentView()
}
