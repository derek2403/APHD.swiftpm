import Foundation
import Combine

@MainActor
class HomeController: ObservableObject {
    @Published var user: User?
    @Published var topics: [Topic] = []
    @Published var isLoading = false
    @Published var selectedCategory: Topic.Category?
    @Published var selectedDifficulty: Topic.Difficulty?
    
    private let dataManager = DataManager.shared
    
    init() {
        loadData()
    }
    
    func loadData() {
        isLoading = true
        
        // Load user data
        user = dataManager.loadUser()
        
        // Load topics
        topics = dataManager.loadTopics()
        
        // Update topic progress
        updateTopicProgress()
        
        isLoading = false
    }
    
    func updateTopicProgress() {
        for index in topics.indices {
            let progress = ProgressHelper.calculateTopicProgress(topic: topics[index])
            topics[index].progress = progress
            topics[index].isCompleted = progress >= 1.0
        }
        dataManager.saveTopics(topics)
    }
    
    func getFilteredTopics() -> [Topic] {
        var filtered = topics
        
        if let category = selectedCategory {
            filtered = filtered.filter { $0.category == category }
        }
        
        if let difficulty = selectedDifficulty {
            filtered = filtered.filter { $0.difficulty == difficulty }
        }
        
        return filtered
    }
    
    func getInProgressTopics() -> [Topic] {
        topics.filter { $0.progress > 0 && $0.progress < 1.0 }
    }
    
    func getCompletedTopics() -> [Topic] {
        topics.filter { $0.isCompleted }
    }
    
    func updateUserStreak() {
        guard var currentUser = user else { return }
        
        // Check if user studied today
        let today = Date()
        if let lastSession = currentUser.sessionHistory.last,
           Calendar.current.isDate(lastSession.date, inSameDayAs: today) {
            // Already studied today
            return
        }
        
        // Check if studied yesterday
        if let lastSession = currentUser.sessionHistory.last,
           let yesterday = Calendar.current.date(byAdding: .day, value: -1, to: today),
           Calendar.current.isDate(lastSession.date, inSameDayAs: yesterday) {
            currentUser.currentStreak += 1
        } else {
            currentUser.currentStreak = 1
        }
        
        if currentUser.currentStreak > currentUser.longestStreak {
            currentUser.longestStreak = currentUser.currentStreak
        }
        
        user = currentUser
        dataManager.saveUser(currentUser)
    }
}
