import Foundation

struct Chunk: Identifiable, Codable {
    let id: UUID
    var title: String
    var content: String
    var order: Int
    var estimatedMinutes: Int
    var mediaReferences: [String] // Image/video names
    var quizQuestions: [QuizQuestion]
    var isCompleted: Bool
    
    init(id: UUID = UUID(), title: String, content: String, order: Int, estimatedMinutes: Int = 5, mediaReferences: [String] = [], quizQuestions: [QuizQuestion] = [], isCompleted: Bool = false) {
        self.id = id
        self.title = title
        self.content = content
        self.order = order
        self.estimatedMinutes = estimatedMinutes
        self.mediaReferences = mediaReferences
        self.quizQuestions = quizQuestions
        self.isCompleted = isCompleted
    }
}

struct QuizQuestion: Identifiable, Codable {
    let id: UUID
    var question: String
    var options: [String]
    var correctAnswerIndex: Int
    var explanation: String
    
    init(id: UUID = UUID(), question: String, options: [String], correctAnswerIndex: Int, explanation: String) {
        self.id = id
        self.question = question
        self.options = options
        self.correctAnswerIndex = correctAnswerIndex
        self.explanation = explanation
    }
}
