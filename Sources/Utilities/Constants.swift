import SwiftUI

// MARK: - Color Palette
struct AppColors {
    static let primary = Color(hex: "#6366F1") // Indigo
    static let secondary = Color(hex: "#8B5CF6") // Purple
    static let accent = Color(hex: "#F59E0B") // Amber
    static let success = Color(hex: "#10B981") // Green
    static let warning = Color(hex: "#F59E0B") // Amber
    static let error = Color(hex: "#EF4444") // Red
    
    static let background = Color(hex: "#F9FAFB") // Light gray
    static let cardBackground = Color.white
    static let textPrimary = Color(hex: "#111827") // Dark gray
    static let textSecondary = Color(hex: "#6B7280") // Medium gray
}

// MARK: - Typography
struct AppFonts {
    static let largeTitle = Font.system(size: 34, weight: .bold)
    static let title = Font.system(size: 28, weight: .bold)
    static let title2 = Font.system(size: 22, weight: .semibold)
    static let title3 = Font.system(size: 20, weight: .semibold)
    static let headline = Font.system(size: 17, weight: .semibold)
    static let body = Font.system(size: 17, weight: .regular)
    static let callout = Font.system(size: 16, weight: .regular)
    static let subheadline = Font.system(size: 15, weight: .regular)
    static let footnote = Font.system(size: 13, weight: .regular)
    static let caption = Font.system(size: 12, weight: .regular)
}

// MARK: - Spacing
struct AppSpacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
    static let xl: CGFloat = 32
    static let xxl: CGFloat = 48
}

// MARK: - Corner Radius
struct AppRadius {
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 24
}

// MARK: - Animation Durations
struct AppAnimations {
    static let fast: Double = 0.2
    static let normal: Double = 0.3
    static let slow: Double = 0.5
}

// MARK: - App Configuration
struct AppConfig {
    static let minQuizPassScore: Double = 0.7 // 70%
    static let streakRequiredDays = 3
    static let weakSpotThreshold = 2 // Number of times missed before flagged
}
