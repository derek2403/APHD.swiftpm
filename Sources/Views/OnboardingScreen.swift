import SwiftUI

struct OnboardingScreen: View {
    @State private var userName = ""
    @State private var selectedCategory: Topic.Category?
    @State private var currentStep = 0
    @Binding var isOnboardingComplete: Bool
    
    var body: some View {
        VStack(spacing: AppSpacing.xl) {
            // Progress indicator
            HStack(spacing: AppSpacing.sm) {
                ForEach(0..<3) { index in
                    Circle()
                        .fill(index <= currentStep ? AppColors.primary : AppColors.textSecondary.opacity(0.3))
                        .frame(width: 10, height: 10)
                }
            }
            .padding(.top, AppSpacing.xl)
            
            Spacer()
            
            // Content based on step
            Group {
                if currentStep == 0 {
                    welcomeStep
                } else if currentStep == 1 {
                    nameStep
                } else {
                    categoryStep
                }
            }
            
            Spacer()
            
            // Navigation buttons
            HStack(spacing: AppSpacing.md) {
                if currentStep > 0 {
                    Button("Back") {
                        withAnimation {
                            currentStep -= 1
                        }
                    }
                    .secondaryButtonStyle()
                }
                
                Button(currentStep == 2 ? "Get Started" : "Next") {
                    if currentStep == 2 {
                        completeOnboarding()
                    } else {
                        withAnimation {
                            currentStep += 1
                        }
                    }
                }
                .primaryButtonStyle()
                .disabled(!canProceed)
            }
            .padding(.horizontal, AppSpacing.lg)
            .padding(.bottom, AppSpacing.xl)
        }
        .background(AppColors.background)
    }
    
    private var welcomeStep: some View {
        VStack(spacing: AppSpacing.lg) {
            Image(systemName: "brain.head.profile")
                .font(.system(size: 80))
                .foregroundColor(AppColors.primary)
            
            Text("Welcome to APHD")
                .font(AppFonts.largeTitle)
                .foregroundColor(AppColors.textPrimary)
            
            Text("Your personalized learning companion")
                .font(AppFonts.body)
                .foregroundColor(AppColors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, AppSpacing.xl)
        }
    }
    
    private var nameStep: some View {
        VStack(spacing: AppSpacing.lg) {
            Image(systemName: "person.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(AppColors.primary)
            
            Text("What's your name?")
                .font(AppFonts.title)
                .foregroundColor(AppColors.textPrimary)
            
            TextField("Enter your name", text: $userName)
                .font(AppFonts.body)
                .padding()
                .background(Color.white)
                .cornerRadius(AppRadius.md)
                .padding(.horizontal, AppSpacing.xl)
        }
    }
    
    private var categoryStep: some View {
        VStack(spacing: AppSpacing.lg) {
            Image(systemName: "books.vertical.fill")
                .font(.system(size: 80))
                .foregroundColor(AppColors.primary)
            
            Text("Choose your focus")
                .font(AppFonts.title)
                .foregroundColor(AppColors.textPrimary)
            
            Text("Select a category to get started")
                .font(AppFonts.body)
                .foregroundColor(AppColors.textSecondary)
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: AppSpacing.md) {
                ForEach(Topic.Category.allCases, id: \.self) { category in
                    CategoryCard(
                        category: category,
                        isSelected: selectedCategory == category
                    )
                    .onTapGesture {
                        selectedCategory = category
                    }
                }
            }
            .padding(.horizontal, AppSpacing.lg)
        }
    }
    
    private var canProceed: Bool {
        switch currentStep {
        case 0: return true
        case 1: return !userName.isEmpty
        case 2: return selectedCategory != nil
        default: return false
        }
    }
    
    private func completeOnboarding() {
        let user = User(name: userName, selectedCategory: selectedCategory)
        DataManager.shared.saveUser(user)
        isOnboardingComplete = true
    }
}

struct CategoryCard: View {
    let category: Topic.Category
    let isSelected: Bool
    
    var body: some View {
        VStack(spacing: AppSpacing.sm) {
            Image(systemName: iconName)
                .font(.system(size: 40))
                .foregroundColor(isSelected ? .white : AppColors.primary)
            
            Text(category.rawValue)
                .font(AppFonts.callout)
                .foregroundColor(isSelected ? .white : AppColors.textPrimary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, AppSpacing.lg)
        .background(isSelected ? AppColors.primary : Color.white)
        .cornerRadius(AppRadius.md)
        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
    
    private var iconName: String {
        switch category {
        case .mathematics: return "function"
        case .science: return "atom"
        case .history: return "clock.fill"
        case .language: return "text.book.closed.fill"
        case .arts: return "paintpalette.fill"
        case .technology: return "laptopcomputer"
        }
    }
}
