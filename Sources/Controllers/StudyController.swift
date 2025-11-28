import Foundation
import Combine

@MainActor
class StudyController: ObservableObject {
    @Published var currentTopic: Topic?
    @Published var currentChunkIndex = 0
    @Published var sessionStartTime: Date?
    @Published var quizResults: [(chunkId: UUID, topicId: UUID, isCorrect: Bool, concept: String)] = []
    @Published var isSessionActive = false
    
    private let dataManager = DataManager.shared
    
    var currentChunk: Chunk? {
        guard let topic = currentTopic,
              currentChunkIndex < topic.chunks.count else {
            return nil
        }
        return topic.chunks[currentChunkIndex]
    }
    
    var progress: Double {
        guard let topic = currentTopic, !topic.chunks.isEmpty else {
            return 0.0
        }
        return Double(currentChunkIndex) / Double(topic.chunks.count)
    }
    
    func startSession(topic: Topic) {
        currentTopic = topic
        currentChunkIndex = 0
        sessionStartTime = Date()
        isSessionActive = true
        quizResults = []
    }
    
    func nextChunk() {
        guard let topic = currentTopic else { return }
        
        if currentChunkIndex < topic.chunks.count - 1 {
            currentChunkIndex += 1
        }
    }
    
    func previousChunk() {
        if currentChunkIndex > 0 {
            currentChunkIndex -= 1
        }
    }
    
    func markChunkCompleted() {
        guard var topic = currentTopic,
              currentChunkIndex < topic.chunks.count else {
            return
        }
        
        topic.chunks[currentChunkIndex].isCompleted = true
        currentTopic = topic
        
        // Update topic in storage
        var topics = dataManager.loadTopics()
        if let index = topics.firstIndex(where: { $0.id == topic.id }) {
            topics[index] = topic
            dataManager.saveTopics(topics)
        }
    }
    
    func recordQuizAnswer(question: QuizQuestion, selectedIndex: Int, chunkId: UUID, topicId: UUID) {
        let isCorrect = selectedIndex == question.correctAnswerIndex
        quizResults.append((chunkId: chunkId, topicId: topicId, isCorrect: isCorrect, concept: question.question))
    }
    
    func endSession(user: inout User) -> SessionRecord {
        guard let topic = currentTopic,
              let startTime = sessionStartTime else {
            fatalError("Session not properly initialized")
        }
        
        let duration = Int(Date().timeIntervalSince(startTime) / 60) // minutes
        let completionPercentage = ProgressHelper.calculateTopicProgress(topic: topic)
        
        let correctAnswers = quizResults.filter { $0.isCorrect }.count
        let quizScore = ProgressHelper.calculateQuizScore(correctAnswers: correctAnswers, totalQuestions: quizResults.count)
        
        // Check for new badges
        let newBadges = BadgeHelper.checkAndUnlockBadges(for: &user)
        
        // Detect weak spots
        WeakSpotHelper.detectWeakSpots(from: quizResults, user: &user)
        
        // Create session record
        let sessionRecord = SessionRecord(
            topicId: topic.id,
            durationMinutes: duration,
            completionPercentage: completionPercentage,
            quizScore: quizScore,
            badgesEarned: newBadges.map { $0.id }
        )
        
        user.sessionHistory.append(sessionRecord)
        user.totalStudyMinutes += duration
        
        // Save updated user
        dataManager.saveUser(user)
        
        // Save updated topic
        var topics = dataManager.loadTopics()
        if let index = topics.firstIndex(where: { $0.id == topic.id }) {
            topics[index] = currentTopic!
            dataManager.saveTopics(topics)
        }
        
        isSessionActive = false
        
        return sessionRecord
    }
    
    func exitSession() {
        isSessionActive = false
        currentTopic = nil
        currentChunkIndex = 0
        sessionStartTime = nil
        quizResults = []
    }
}
