import SwiftUI

struct RegulationsView: View {
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Location Awareness Card
                    M3ElevatedCard {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                HStack {
                                    Image(systemName: "location.fill")
                                        .foregroundColor(Theme.Colors.primary)
                                    Text("Current Location")
                                        .font(Theme.Typography.labelMedium)
                                        .foregroundColor(Theme.Colors.primary)
                                }
                                Text("Kenai River (Lower)")
                                    .font(Theme.Typography.titleLarge)
                                    .foregroundColor(Theme.Colors.onSurface)
                                Text("Southcentral Region")
                                    .font(Theme.Typography.bodyMedium)
                                    .foregroundColor(Theme.Colors.onSurfaceVariant)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(Theme.Colors.onSurfaceVariant)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                    
                    // Search
                    HStack {
                        Image(systemName: "magnifyingglass")
                        TextField("Search regulations...", text: $searchText)
                    }
                    .padding()
                    .background(Theme.Colors.surfaceContainerHigh)
                    .cornerRadius(28)
                    .padding(.horizontal, 16)
                    
                    // Categories
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Browse by Region")
                            .font(Theme.Typography.titleMedium)
                            .padding(.horizontal, 16)
                        
                        ForEach(["Southeast", "Southcentral", "Interior", "Southwest", "Arctic"], id: \.self) { region in
                            NavigationLink(destination: Text(region)) {
                                HStack {
                                    Text(region)
                                        .font(Theme.Typography.bodyLarge)
                                        .foregroundColor(Theme.Colors.onSurface)
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .foregroundColor(Theme.Colors.onSurfaceVariant)
                                }
                                .padding()
                                .background(Theme.Colors.surface)
                                .cornerRadius(12)
                            }
                            .padding(.horizontal, 16)
                        }
                    }
                }
            }
            .background(Theme.Colors.background)
            .navigationTitle("Regulations")
            .toolbarBackground(Theme.Colors.background, for: .navigationBar)
        }
    }
}

#Preview {
    RegulationsView()
}
