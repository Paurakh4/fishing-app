import SwiftUI

struct SpeciesView: View {
    let speciesList = FishSpecies.mocks
    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(speciesList) { species in
                        NavigationLink(destination: SpeciesDetailView(species: species)) {
                            SpeciesCard(species: species)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(16)
            }
            .background(Theme.Colors.background)
            .navigationTitle("Species ID")
            .toolbarBackground(Theme.Colors.background, for: .navigationBar)
        }
    }
}

struct SpeciesCard: View {
    let species: FishSpecies
    
    var body: some View {
        M3OutlinedCard {
            VStack(alignment: .center, spacing: 12) {
                // Placeholder Image
                Circle()
                    .fill(Theme.Colors.secondaryContainer)
                    .frame(width: 80, height: 80)
                    .overlay(
                        Image(systemName: "fish")
                            .font(.system(size: 40))
                            .foregroundColor(Theme.Colors.onSecondaryContainer)
                    )
                
                VStack(spacing: 4) {
                    Text(species.name)
                        .font(Theme.Typography.titleMedium)
                        .foregroundColor(Theme.Colors.onSurface)
                        .multilineTextAlignment(.center)
                    
                    Text(species.family)
                        .font(Theme.Typography.labelSmall)
                        .foregroundColor(Theme.Colors.onSurfaceVariant)
                }
            }
            .frame(maxWidth: .infinity)
        }
    }
}

struct SpeciesDetailView: View {
    let species: FishSpecies
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                // Header Image
                Rectangle()
                    .fill(Theme.Colors.secondaryContainer)
                    .frame(height: 200)
                    .overlay(
                        Image(systemName: "fish")
                            .font(.system(size: 80))
                            .foregroundColor(Theme.Colors.onSecondaryContainer)
                    )
                
                VStack(alignment: .leading, spacing: 16) {
                    Text(species.name)
                        .font(Theme.Typography.displaySmall)
                        .foregroundColor(Theme.Colors.onSurface)
                    
                    Text(species.scientificName)
                        .font(Theme.Typography.titleMedium)
                        .italic()
                        .foregroundColor(Theme.Colors.onSurfaceVariant)
                    
                    M3Chip(text: species.family, isSelected: true, action: {})
                        .disabled(true)
                    
                    Divider()
                    
                    Text("Description")
                        .font(Theme.Typography.headlineSmall)
                        .foregroundColor(Theme.Colors.onSurface)
                    
                    Text(species.description)
                        .font(Theme.Typography.bodyLarge)
                        .foregroundColor(Theme.Colors.onSurface)
                }
                .padding(24)
            }
        }
        .background(Theme.Colors.background)
        .edgesIgnoringSafeArea(.top)
    }
}

#Preview {
    SpeciesView()
}
