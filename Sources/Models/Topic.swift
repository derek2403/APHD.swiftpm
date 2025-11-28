import Foundation

struct Topic: Identifiable, Codable {
    let id: UUID
    var title: String
    var description: String
    var category: Category
    var difficulty: Difficulty
    var chunks: [Chunk]
    var isCompleted: Bool
    var progress: Double // 0.0 to 1.0
    var estimatedMinutes: Int
    
    enum Category: String, Codable, CaseIterable {
        case mathematics = "Mathematics"
        case science = "Science"
        case history = "History"
        case language = "Language"
        case arts = "Arts"
        case technology = "Technology"
    }
    
    enum Difficulty: String, Codable, CaseIterable {
        case beginner = "Beginner"
        case intermediate = "Intermediate"
        case advanced = "Advanced"
    }
    
    init(id: UUID = UUID(), title: String, description: String, category: Category, difficulty: Difficulty, chunks: [Chunk] = [], isCompleted: Bool = false, progress: Double = 0.0, estimatedMinutes: Int = 30) {
        self.id = id
        self.title = title
        self.description = description
        self.category = category
        self.difficulty = difficulty
        self.chunks = chunks
        self.isCompleted = isCompleted
        self.progress = progress
        self.estimatedMinutes = estimatedMinutes
    }
}
