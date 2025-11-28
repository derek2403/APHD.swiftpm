# APHD - Adaptive Personalized Homework & Development

An educational iOS app built with Swift Playgrounds that provides gamified learning experiences with study sessions, quizzes, mini-games, and a badge system.

## Features

- **Onboarding Flow**: Welcome new users and collect their learning preferences
- **Topic-Based Learning**: Organized content by category and difficulty level
- **Study Sessions**: Interactive learning with chunked content
- **Quick Checks**: Micro-quizzes with immediate feedback
- **Mini-Games**: Reward-based games for engagement
- **Badge System**: Achievement tracking and motivation
- **Weak Spot Detection**: Identify and review challenging concepts
- **Progress Tracking**: Monitor completion and streaks
- **User Profiles**: View stats, badges, and activity history

## Project Structure

```
APHD.swiftpm/
├── Sources/
│   ├── Models/              # Data models
│   │   ├── Topic.swift
│   │   ├── Chunk.swift
│   │   ├── User.swift
│   │   └── Badge.swift
│   ├── Views/               # SwiftUI screens
│   │   ├── OnboardingScreen.swift
│   │   ├── HomeScreen.swift
│   │   ├── StudyScreen.swift
│   │   ├── TopicDetailScreen.swift
│   │   ├── SessionPlayerScreen.swift
│   │   ├── QuickCheckScreen.swift
│   │   ├── MiniGameScreen.swift
│   │   ├── SessionSummaryScreen.swift
│   │   ├── WeakSpotsReviewScreen.swift
│   │   └── ProfileScreen.swift
│   ├── Controllers/         # Business logic
│   │   ├── HomeController.swift
│   │   ├── StudyController.swift
│   │   ├── TopicDetailController.swift
│   │   └── GameController.swift
│   ├── Utilities/           # Helpers and extensions
│   │   ├── Constants.swift
│   │   ├── Extensions.swift
│   │   └── Helpers.swift
│   └── App/                 # App configuration
│       └── AppConfiguration.swift
├── Assets.xcassets/         # Images and icons
├── MyApp.swift              # Main entry point
└── Package.swift            # SwiftPM manifest
```

## Getting Started

### Prerequisites

- macOS with Xcode 14.0 or later
- Swift Playgrounds app (for iPad)
- iOS 16.0 or later

### Running the App

1. Open `APHD.swiftpm` in Swift Playgrounds or Xcode
2. Select your target device (iPad or iPhone)
3. Click the Run button or press `Cmd + R`

### First Launch

On first launch, you'll be guided through an onboarding flow:
1. Welcome screen
2. Enter your name
3. Choose your learning category

## Architecture

### Models

- **Topic**: Represents a learning topic with category, difficulty, and chunks
- **Chunk**: Individual study units with content and quiz questions
- **User**: User profile with session history, badges, and preferences
- **Badge**: Achievement system with unlock conditions

### Controllers

- **HomeController**: Manages home screen state and topic filtering
- **StudyController**: Handles study session flow and progress
- **TopicDetailController**: Manages topic metadata and readiness
- **GameController**: Controls mini-game logic and scoring

### Data Persistence

User data and progress are stored locally using `UserDefaults`. The `DataManager` class handles all persistence operations.

## Adding Content

To add new topics, edit the `SampleData` struct in `Sources/Utilities/Helpers.swift`:

```swift
static let sampleTopics: [Topic] = [
    Topic(
        title: "Your Topic Title",
        description: "Topic description",
        category: .mathematics,
        difficulty: .beginner,
        chunks: [
            Chunk(
                title: "Chunk Title",
                content: "Learning content here...",
                order: 1,
                quizQuestions: [
                    QuizQuestion(
                        question: "Question text?",
                        options: ["A", "B", "C", "D"],
                        correctAnswerIndex: 0,
                        explanation: "Why this is correct"
                    )
                ]
            )
        ]
    )
]
```

## Customization

### Colors and Fonts

Edit `Sources/Utilities/Constants.swift` to customize the app's appearance:

```swift
struct AppColors {
    static let primary = Color(hex: "#6366F1")
    static let secondary = Color(hex: "#8B5CF6")
    // ... more colors
}
```

### Feature Flags

Enable or disable features in `Sources/App/AppConfiguration.swift`:

```swift
static let enableMiniGames = true
static let enableBadges = true
static let enableWeakSpotTracking = true
```

## Badge System

Badges are automatically unlocked based on user achievements:

- **First Steps**: Complete your first topic
- **Knowledge Seeker**: Complete 5 topics
- **Master Learner**: Complete 20 topics
- **On Fire**: Study for 3 days in a row
- **Unstoppable**: Study for 7 days in a row
- **Quick Learner**: Score 100% on a quiz
- **Perfectionist**: Get perfect scores on 5 quizzes
- **Speed Reader**: Complete a topic in record time

## Future Enhancements

- [ ] Cloud sync with CloudKit
- [ ] Social features and leaderboards
- [ ] More mini-game types
- [ ] Audio and video content support
- [ ] Spaced repetition algorithm
- [ ] Export progress reports
- [ ] Multiple language support

## License

This project is for educational purposes.

## Contact

For questions or feedback, please open an issue in the repository.
