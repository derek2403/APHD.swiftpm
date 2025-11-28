import Foundation
import Combine

@MainActor
class GameController: ObservableObject {
    @Published var gameState: GameState = .notStarted
    @Published var score = 0
    @Published var timeRemaining = 30
    @Published var currentQuestion: GameQuestion?
    @Published var selectedItems: [String] = []
    
    enum GameState {
        case notStarted
        case playing
        case completed
    }
    
    enum GameType {
        case matching
        case sorting
        case quickTap
    }
    
    struct GameQuestion {
        let prompt: String
        let items: [String]
        let correctAnswer: [String]
    }
    
    private var timerTask: Task<Void, Never>?
    private let gameType: GameType
    
    init(gameType: GameType = .matching) {
        self.gameType = gameType
    }
    
    func startGame() {
        gameState = .playing
        score = 0
        timeRemaining = 30
        generateQuestion()
        startTimer()
    }
    
    private func startTimer() {
        timerTask?.cancel()
        timerTask = Task { @MainActor in
            while !Task.isCancelled && timeRemaining > 0 {
                try? await Task.sleep(nanoseconds: 1_000_000_000) // 1 second
                if !Task.isCancelled {
                    timeRemaining -= 1
                    if timeRemaining == 0 {
                        endGame()
                    }
                }
            }
        }
    }
    
    private func generateQuestion() {
        switch gameType {
        case .matching:
            currentQuestion = GameQuestion(
                prompt: "Match the pairs!",
                items: ["Apple", "Banana", "Cherry", "Date"].shuffled(),
                correctAnswer: ["Apple", "Banana"]
            )
        case .sorting:
            currentQuestion = GameQuestion(
                prompt: "Sort from smallest to largest",
                items: ["5", "2", "8", "1", "9"].shuffled(),
                correctAnswer: ["1", "2", "5", "8", "9"]
            )
        case .quickTap:
            currentQuestion = GameQuestion(
                prompt: "Tap all the correct answers!",
                items: ["True", "False", "Maybe", "Always"].shuffled(),
                correctAnswer: ["True"]
            )
        }
    }
    
    func selectItem(_ item: String) {
        if selectedItems.contains(item) {
            selectedItems.removeAll { $0 == item }
        } else {
            selectedItems.append(item)
        }
    }
    
    func submitAnswer() {
        guard let question = currentQuestion else { return }
        
        if selectedItems.sorted() == question.correctAnswer.sorted() {
            score += 10
            timeRemaining += 5 // Bonus time
        }
        
        selectedItems = []
        generateQuestion()
    }
    
    func endGame() {
        timerTask?.cancel()
        gameState = .completed
    }
    
    func resetGame() {
        gameState = .notStarted
        score = 0
        timeRemaining = 30
        selectedItems = []
        currentQuestion = nil
    }
    
    deinit {
        timerTask?.cancel()
    }
}
