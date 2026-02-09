import SwiftUI

struct M3Button: View {
    let title: String
    let icon: String?
    let action: () -> Void
    let type: ButtonType
    
    enum ButtonType {
        case filled
        case tonal
        case outlined
        case text
    }
    
    init(_ title: String, icon: String? = nil, type: ButtonType = .filled, action: @escaping () -> Void) {
        self.title = title
        self.icon = icon
        self.action = action
        self.type = type
    }
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.system(size: 18))
                }
                Text(title)
                    .font(Theme.Typography.labelLarge)
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
            .background(backgroundColor)
            .foregroundColor(foregroundColor)
            .clipShape(Capsule())
            .overlay(
                Capsule()
                    .stroke(borderColor, lineWidth: type == .outlined ? 1 : 0)
            )
        }
    }
    
    private var backgroundColor: Color {
        switch type {
        case .filled: return Theme.Colors.primary
        case .tonal: return Theme.Colors.secondaryContainer
        case .outlined, .text: return .clear
        }
    }
    
    private var foregroundColor: Color {
        switch type {
        case .filled: return Theme.Colors.onPrimary
        case .tonal: return Theme.Colors.onSecondaryContainer
        case .outlined: return Theme.Colors.primary
        case .text: return Theme.Colors.primary
        }
    }
    
    private var borderColor: Color {
        switch type {
        case .outlined: return Theme.Colors.outline
        default: return .clear
        }
    }
}

struct M3FAB: View {
    let icon: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(Theme.Colors.onPrimaryContainer)
                .frame(width: 56, height: 56)
                .background(Theme.Colors.primaryContainer)
                .cornerRadius(16) // FAB in M3 is more squared
                .shadow(color: Color.black.opacity(0.15), radius: 6, x: 0, y: 4)
        }
    }
}
