import SwiftUI

struct M3Chip: View {
    let text: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(text)
                .font(Theme.Typography.labelLarge)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Theme.Colors.secondaryContainer : Theme.Colors.surface)
                .foregroundColor(isSelected ? Theme.Colors.onSecondaryContainer : Theme.Colors.onSurfaceVariant)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(isSelected ? Color.clear : Theme.Colors.outline, lineWidth: 1)
                )
        }
    }
}

struct M3FilterChip: View {
    let text: String
    @Binding var isSelected: Bool
    
    var body: some View {
        Button(action: { isSelected.toggle() }) {
            HStack(spacing: 6) {
                if isSelected {
                    Image(systemName: "checkmark")
                        .font(.system(size: 12))
                }
                Text(text)
                    .font(Theme.Typography.labelLarge)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(isSelected ? Theme.Colors.secondaryContainer : Color.clear)
            .foregroundColor(isSelected ? Theme.Colors.onSecondaryContainer : Theme.Colors.onSurfaceVariant)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(isSelected ? Color.clear : Theme.Colors.outline, lineWidth: 1)
            )
        }
    }
}
