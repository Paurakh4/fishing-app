import SwiftUI
import MapKit

struct HomeView: View {
    @State private var position: MapCameraPosition = .camera(
        MapCamera(
            centerCoordinate: CLLocationCoordinate2D(latitude: 61.2181, longitude: -149.9003),
            distance: 1000000 // Approximately the same zoom level
        )
    )
    @State private var searchText = ""
    @State private var selectedFilter: String? = "All"
    
    let filters = ["All", "Boat Launches", "Stocked", "Counting Stations"]
    
    var body: some View {
        ZStack(alignment: .top) {
            // Map Layer
            Map(position: $position) {
                UserAnnotation()
            }
            .edgesIgnoringSafeArea(.top)
            
            // Floating UI Layer
            VStack(spacing: 12) {
                // Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(Theme.Colors.onSurfaceVariant)
                    TextField("Search locations, lakes...", text: $searchText)
                    if !searchText.isEmpty {
                        Button(action: { searchText = "" }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(Theme.Colors.onSurfaceVariant)
                        }
                    }
                    Image(systemName: "mic") // Voice search icon common in M3
                        .foregroundColor(Theme.Colors.onSurfaceVariant)
                }
                .padding()
                .background(Theme.Colors.surfaceContainerHigh)
                .cornerRadius(28) // Full pill shape for search bar
                .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
                .padding(.horizontal, 16)
                .padding(.top, 16) // Status bar padding
                
                // Filter Chips
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(filters, id: \.self) { filter in
                            M3Chip(text: filter, isSelected: selectedFilter == filter) {
                                selectedFilter = filter
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                }
                
                Spacer()
                
                // Bottom FAB for "Near Me" or Action
                HStack {
                    Spacer()
                    M3FAB(icon: "location.fill") {
                        withAnimation {
                            position = .userLocation(fallback: .automatic)
                        }
                    }
                    .padding(.trailing, 16)
                    .padding(.bottom, 16)
                }
            }
        }
        .background(Theme.Colors.background)
    }
}

#Preview {
    HomeView()
}
