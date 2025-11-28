import Foundation
import Combine

@MainActor
class TopicDetailController: ObservableObject {
    @Published var topic: Topic
    @Published var canStartSession = true
    @Published var estimatedTimeRemaining: Int = 0
    
    init(topic: Topic) {
        self.topic = topic
        calculateEstimatedTime()
    }
    
    func calculateEstimatedTime() {
        let remainingChunks = topic.chunks.filter { !$0.isCompleted }
        estimatedTimeRemaining = remainingChunks.reduce(0) { $0 + $1.estimatedMinutes }
    }
    
    func getCompletedChunksCount() -> Int {
        topic.chunks.filter { $0.isCompleted }.count
    }
    
    func getTotalChunksCount() -> Int {
        topic.chunks.count
    }
    
    func getProgressPercentage() -> Int {
        let progress = ProgressHelper.calculateTopicProgress(topic: topic)
        return Int(progress * 100)
    }
    
    func getNextIncompleteChunk() -> Chunk? {
        topic.chunks.first { !$0.isCompleted }
    }
    
    func shouldShowContinue() -> Bool {
        // Show continue if there's progress but not completed
        return topic.progress > 0 && topic.progress < 1.0
    }
    
    func getDifficultyColor() -> String {
        switch topic.difficulty {
        case .beginner:
            return "#10B981" // Green
        case .intermediate:
            return "#F59E0B" // Amber
        case .advanced:
            return "#EF4444" // Red
        }
    }
}
