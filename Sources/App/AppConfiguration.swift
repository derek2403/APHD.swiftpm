import Foundation

struct AppConfiguration {
    // MARK: - App Info
    static let appName = "APHD"
    static let version = "1.0"
    static let buildNumber = "1"
    
    // MARK: - Environment
    enum Environment {
        case development
        case production
    }
    
    static let currentEnvironment: Environment = .development
    
    // MARK: - Feature Flags
    static let enableMiniGames = true
    static let enableBadges = true
    static let enableWeakSpotTracking = true
    static let enableStreakTracking = true
    
    // MARK: - Default Settings
    static let defaultCategory: Topic.Category? = nil
    static let showOnboardingOnFirstLaunch = true
    
    // MARK: - Quiz Settings
    static let minPassingScore = 0.7 // 70%
    static let showExplanationsImmediately = true
    
    // MARK: - Session Settings
    static let autoSaveProgress = true
    static let sessionTimeoutMinutes = 30
    
    // MARK: - Badge Thresholds
    struct BadgeThresholds {
        static let firstStepsTopics = 1
        static let knowledgeSeekerTopics = 5
        static let masterLearnerTopics = 20
        static let onFireStreakDays = 3
        static let unstoppableStreakDays = 7
        static let perfectionistPerfectScores = 5
        static let speedReaderMaxMinutes = 20
    }
    
    // MARK: - UI Settings
    static let animationsEnabled = true
    static let hapticFeedbackEnabled = true
    
    // MARK: - Data Settings
    static let maxSessionHistoryCount = 100
    static let maxWeakSpotsCount = 50
}
