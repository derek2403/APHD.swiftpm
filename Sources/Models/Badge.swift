import Foundation

struct Badge: Identifiable, Codable {
    let id: UUID
    var type: BadgeType
    var title: String
    var description: String
    var iconName: String
    var earnedDate: Date?
    var isUnlocked: Bool
    
    enum BadgeType: String, Codable {
        case completion = "Completion"
        case streak = "Streak"
        case mastery = "Mastery"
        case speed = "Speed"
        case perfect = "Perfect Score"
    }
    
    init(id: UUID = UUID(), type: BadgeType, title: String, description: String, iconName: String, earnedDate: Date? = nil, isUnlocked: Bool = false) {
        self.id = id
        self.type = type
        self.title = title
        self.description = description
        self.iconName = iconName
        self.earnedDate = earnedDate
        self.isUnlocked = isUnlocked
    }
    
    // Predefined badges
    static let allBadges: [Badge] = [
        Badge(type: .completion, title: "First Steps", description: "Complete your first topic", iconName: "star.fill"),
        Badge(type: .completion, title: "Knowledge Seeker", description: "Complete 5 topics", iconName: "book.fill"),
        Badge(type: .completion, title: "Master Learner", description: "Complete 20 topics", iconName: "graduationcap.fill"),
        Badge(type: .streak, title: "On Fire", description: "Study for 3 days in a row", iconName: "flame.fill"),
        Badge(type: .streak, title: "Unstoppable", description: "Study for 7 days in a row", iconName: "bolt.fill"),
        Badge(type: .mastery, title: "Quick Learner", description: "Score 100% on a quiz", iconName: "brain.head.profile"),
        Badge(type: .perfect, title: "Perfectionist", description: "Get perfect scores on 5 quizzes", iconName: "checkmark.seal.fill"),
        Badge(type: .speed, title: "Speed Reader", description: "Complete a topic in record time", iconName: "hare.fill")
    ]
}
