import SwiftUI

struct Theme {
    struct Colors {
        // Primary - River Green
        static let primary = Color(hex: "006C4C")
        static let onPrimary = Color.white
        static let primaryContainer = Color(hex: "89F8C7")
        static let onPrimaryContainer = Color(hex: "002114")
        
        // Secondary - Muted Green/Grey
        static let secondary = Color(hex: "4C6358")
        static let onSecondary = Color.white
        static let secondaryContainer = Color(hex: "CEE9DA")
        static let onSecondaryContainer = Color(hex: "092017")
        
        // Tertiary - Deep Blue (for water/info)
        static let tertiary = Color(hex: "3E6373")
        static let onTertiary = Color.white
        static let tertiaryContainer = Color(hex: "C1E8FB")
        static let onTertiaryContainer = Color(hex: "001F29")
        
        // Error
        static let error = Color(hex: "BA1A1A")
        static let onError = Color.white
        static let errorContainer = Color(hex: "FFDAD6")
        static let onErrorContainer = Color(hex: "410002")
        
        // Background & Surface
        static let background = Color(hex: "F5FBF7")
        static let onBackground = Color(hex: "171D1A")
        static let surface = Color(hex: "F5FBF7")
        static let onSurface = Color(hex: "171D1A")
        
        // Surface Variants
        static let surfaceVariant = Color(hex: "DBE5DE")
        static let onSurfaceVariant = Color(hex: "404944")
        static let outline = Color(hex: "707974")
        
        // Surface Container (for cards)
        static let surfaceContainerLow = Color(hex: "EFF5F1")
        static let surfaceContainer = Color(hex: "E9EFEC")
        static let surfaceContainerHigh = Color(hex: "E3E9E6")
    }
    
    struct Layout {
        static let cornerRadius: CGFloat = 16
        static let smallCornerRadius: CGFloat = 12
        static let largeCornerRadius: CGFloat = 24
        static let padding: CGFloat = 16
        static let smallPadding: CGFloat = 8
    }
    
    struct Typography {
        static let displayLarge = Font.m3DisplayLarge
        static let displayMedium = Font.m3DisplayMedium
        static let displaySmall = Font.m3DisplaySmall
        
        static let headlineLarge = Font.m3HeadlineLarge
        static let headlineMedium = Font.m3HeadlineMedium
        static let headlineSmall = Font.m3HeadlineSmall
        
        static let titleLarge = Font.m3TitleLarge
        static let titleMedium = Font.m3TitleMedium
        static let titleSmall = Font.m3TitleSmall
        
        static let labelLarge = Font.m3LabelLarge
        static let labelMedium = Font.m3LabelMedium
        static let labelSmall = Font.m3LabelSmall
        
        static let bodyLarge = Font.m3BodyLarge
        static let bodyMedium = Font.m3BodyMedium
        static let bodySmall = Font.m3BodySmall
    }
}

// Helper for Hex Colors
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// Material 3 Typography
extension Font {
    static let m3DisplayLarge = Font.system(size: 57, weight: .regular)
    static let m3DisplayMedium = Font.system(size: 45, weight: .regular)
    static let m3DisplaySmall = Font.system(size: 36, weight: .regular)
    
    static let m3HeadlineLarge = Font.system(size: 32, weight: .regular)
    static let m3HeadlineMedium = Font.system(size: 28, weight: .regular)
    static let m3HeadlineSmall = Font.system(size: 24, weight: .regular)
    
    static let m3TitleLarge = Font.system(size: 22, weight: .regular)
    static let m3TitleMedium = Font.system(size: 16, weight: .medium)
    static let m3TitleSmall = Font.system(size: 14, weight: .medium)
    
    static let m3LabelLarge = Font.system(size: 14, weight: .medium)
    static let m3LabelMedium = Font.system(size: 12, weight: .medium)
    static let m3LabelSmall = Font.system(size: 11, weight: .medium)
    
    static let m3BodyLarge = Font.system(size: 16, weight: .regular)
    static let m3BodyMedium = Font.system(size: 14, weight: .regular)
    static let m3BodySmall = Font.system(size: 12, weight: .regular)
}
