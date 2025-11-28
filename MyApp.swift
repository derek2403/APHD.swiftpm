import SwiftUI

@main
struct MyApp: App {
    @State private var isOnboardingComplete = false
    
    init() {
        // Check if user has completed onboarding
        if DataManager.shared.loadUser() != nil {
            _isOnboardingComplete = State(initialValue: true)
        }
    }
    
    var body: some Scene {
        WindowGroup {
            if isOnboardingComplete {
                HomeScreen()
            } else {
                OnboardingScreen(isOnboardingComplete: $isOnboardingComplete)
            }
        }
    }
}
