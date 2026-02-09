import SwiftUI

struct M3Card<Content: View>: View {
    let content: Content
    let elevation: CGFloat
    
    init(elevation: CGFloat = 0, @ViewBuilder content: () -> Content) {
        self.content = content()
        self.elevation = elevation
    }
    
    var body: some View {
        content
            .padding(16)
            .background(Theme.Colors.surfaceContainerHigh)
            .cornerRadius(Theme.Layout.cornerRadius)
            // Material 3 prefers tonal elevation (surface colors) over shadow, 
            // but we can add a very subtle shadow for "lift" if needed.
            // Keeping it flat as per Material You recommendations for default state.
    }
}

struct M3ElevatedCard<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .padding(16)
            .background(Theme.Colors.surfaceContainerLow)
            .cornerRadius(Theme.Layout.cornerRadius)
            .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}

struct M3OutlinedCard<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .padding(16)
            .background(Theme.Colors.surface)
            .cornerRadius(Theme.Layout.cornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                    .stroke(Theme.Colors.outline.opacity(0.3), lineWidth: 1)
            )
    }
}
