import Foundation

struct User: Codable {
    var name: String
    var selectedCategory: Topic.Category?
    var sessionHistory: [SessionRecord]
    var earnedBadges: [Badge]
    var weakSpots: [WeakSpot]
    var totalStudyMinutes: Int
    var currentStreak: Int
    var longestStreak: Int
    
    init(name: String, selectedCategory: Topic.Category? = nil, sessionHistory: [SessionRecord] = [], earnedBadges: [Badge] = [], weakSpots: [WeakSpot] = [], totalStudyMinutes: Int = 0, currentStreak: Int = 0, longestStreak: Int = 0) {
        self.name = name
        self.selectedCategory = selectedCategory
        self.sessionHistory = sessionHistory
        self.earnedBadges = earnedBadges
        self.weakSpots = weakSpots
        self.totalStudyMinutes = totalStudyMinutes
        self.currentStreak = currentStreak
        self.longestStreak = longestStreak
    }
}

struct SessionRecord: Identifiable, Codable {
    let id: UUID
    var topicId: UUID
    var date: Date
    var durationMinutes: Int
    var completionPercentage: Double
    var quizScore: Double
    var badgesEarned: [UUID]
    
    init(id: UUID = UUID(), topicId: UUID, date: Date = Date(), durationMinutes: Int, completionPercentage: Double, quizScore: Double, badgesEarned: [UUID] = []) {
        self.id = id
        self.topicId = topicId
        self.date = date
        self.durationMinutes = durationMinutes
        self.completionPercentage = completionPercentage
        self.quizScore = quizScore
        self.badgesEarned = badgesEarned
    }
}

struct WeakSpot: Identifiable, Codable {
    let id: UUID
    var topicId: UUID
    var chunkId: UUID
    var concept: String
    var missedCount: Int
    var lastReviewDate: Date?
    
    init(id: UUID = UUID(), topicId: UUID, chunkId: UUID, concept: String, missedCount: Int = 1, lastReviewDate: Date? = nil) {
        self.id = id
        self.topicId = topicId
        self.chunkId = chunkId
        self.concept = concept
        self.missedCount = missedCount
        self.lastReviewDate = lastReviewDate
    }
}
