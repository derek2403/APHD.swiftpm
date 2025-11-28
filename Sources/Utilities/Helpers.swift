import Foundation

// MARK: - Data Persistence
@MainActor
class DataManager {
    static let shared = DataManager()
    private let userKey = "aphd_user_data"
    private let topicsKey = "aphd_topics_data"
    
    private init() {}
    
    func saveUser(_ user: User) {
        if let encoded = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(encoded, forKey: userKey)
        }
    }
    
    func loadUser() -> User? {
        if let data = UserDefaults.standard.data(forKey: userKey),
           let user = try? JSONDecoder().decode(User.self, from: data) {
            return user
        }
        return nil
    }
    
    func saveTopics(_ topics: [Topic]) {
        if let encoded = try? JSONEncoder().encode(topics) {
            UserDefaults.standard.set(encoded, forKey: topicsKey)
        }
    }
    
    func loadTopics() -> [Topic] {
        if let data = UserDefaults.standard.data(forKey: topicsKey),
           let topics = try? JSONDecoder().decode([Topic].self, from: data) {
            return topics
        }
        return SampleData.sampleTopics
    }
}

// MARK: - Progress Calculations
struct ProgressHelper {
    static func calculateTopicProgress(topic: Topic) -> Double {
        guard !topic.chunks.isEmpty else { return 0.0 }
        let completedChunks = topic.chunks.filter { $0.isCompleted }.count
        return Double(completedChunks) / Double(topic.chunks.count)
    }
    
    static func calculateQuizScore(correctAnswers: Int, totalQuestions: Int) -> Double {
        guard totalQuestions > 0 else { return 0.0 }
        return Double(correctAnswers) / Double(totalQuestions)
    }
}

// MARK: - Badge Logic
struct BadgeHelper {
    static func checkAndUnlockBadges(for user: inout User) -> [Badge] {
        var newlyUnlocked: [Badge] = []
        
        for badge in Badge.allBadges {
            if !user.earnedBadges.contains(where: { $0.id == badge.id }) {
                if shouldUnlockBadge(badge, for: user) {
                    var unlockedBadge = badge
                    unlockedBadge.isUnlocked = true
                    unlockedBadge.earnedDate = Date()
                    user.earnedBadges.append(unlockedBadge)
                    newlyUnlocked.append(unlockedBadge)
                }
            }
        }
        
        return newlyUnlocked
    }
    
    private static func shouldUnlockBadge(_ badge: Badge, for user: User) -> Bool {
        switch badge.type {
        case .completion:
            let completedCount = user.sessionHistory.filter { $0.completionPercentage >= 1.0 }.count
            if badge.title == "First Steps" { return completedCount >= 1 }
            if badge.title == "Knowledge Seeker" { return completedCount >= 5 }
            if badge.title == "Master Learner" { return completedCount >= 20 }
        case .streak:
            if badge.title == "On Fire" { return user.currentStreak >= 3 }
            if badge.title == "Unstoppable" { return user.currentStreak >= 7 }
        case .mastery, .perfect:
            let perfectScores = user.sessionHistory.filter { $0.quizScore >= 1.0 }.count
            if badge.title == "Quick Learner" { return perfectScores >= 1 }
            if badge.title == "Perfectionist" { return perfectScores >= 5 }
        case .speed:
            // Check if any session was completed faster than expected
            return user.sessionHistory.contains { $0.durationMinutes < 20 && $0.completionPercentage >= 1.0 }
        }
        return false
    }
}

// MARK: - Weak Spot Detection
struct WeakSpotHelper {
    static func detectWeakSpots(from quizResults: [(chunkId: UUID, topicId: UUID, isCorrect: Bool, concept: String)], user: inout User) {
        for result in quizResults where !result.isCorrect {
            if let existingIndex = user.weakSpots.firstIndex(where: { $0.chunkId == result.chunkId && $0.concept == result.concept }) {
                user.weakSpots[existingIndex].missedCount += 1
            } else {
                let weakSpot = WeakSpot(topicId: result.topicId, chunkId: result.chunkId, concept: result.concept)
                user.weakSpots.append(weakSpot)
            }
        }
    }
    
    static func markWeakSpotReviewed(weakSpotId: UUID, user: inout User) {
        if let index = user.weakSpots.firstIndex(where: { $0.id == weakSpotId }) {
            user.weakSpots[index].lastReviewDate = Date()
        }
    }
}

// MARK: - Sample Data
struct SampleData {
    static let sampleTopics: [Topic] = [
        Topic(
            title: "Introduction to Algebra",
            description: "Learn the basics of algebraic expressions and equations",
            category: .mathematics,
            difficulty: .beginner,
            chunks: [
                Chunk(title: "What is Algebra?", content: "Algebra is a branch of mathematics that uses symbols and letters to represent numbers and quantities in formulas and equations.", order: 1),
                Chunk(title: "Variables and Constants", content: "Variables are symbols that represent unknown values, while constants are fixed values that don't change.", order: 2)
            ],
            estimatedMinutes: 25
        ),
        Topic(
            title: "The Solar System",
            description: "Explore the planets and celestial bodies in our solar system",
            category: .science,
            difficulty: .beginner,
            chunks: [
                Chunk(title: "The Sun", content: "The Sun is the star at the center of our solar system, providing light and heat to all the planets.", order: 1),
                Chunk(title: "The Planets", content: "There are eight planets in our solar system, divided into terrestrial and gas giant planets.", order: 2)
            ],
            estimatedMinutes: 30
        )
    ]
}
