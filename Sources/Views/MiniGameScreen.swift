import SwiftUI

struct MiniGameScreen: View {
    @StateObject private var controller = GameController()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            AppColors.primary.opacity(0.1)
                .ignoresSafeArea()
            
            VStack(spacing: AppSpacing.xl) {
                // Header
                headerSection
                
                Spacer()
                
                // Game content
                if controller.gameState == .notStarted {
                    startView
                } else if controller.gameState == .playing {
                    gameView
                } else {
                    completionView
                }
                
                Spacer()
            }
            .padding()
        }
    }
    
    private var headerSection: some View {
        HStack {
            VStack(alignment: .leading) {
                Text("Mini Game")
                    .font(AppFonts.title2)
                    .foregroundColor(AppColors.textPrimary)
                
                Text("Earn bonus points!")
                    .font(AppFonts.caption)
                    .foregroundColor(AppColors.textSecondary)
            }
            
            Spacer()
            
            if controller.gameState == .playing {
                HStack(spacing: AppSpacing.md) {
                    Label("\(controller.score)", systemImage: "star.fill")
                        .font(AppFonts.headline)
                        .foregroundColor(AppColors.warning)
                    
                    Label("\(controller.timeRemaining)s", systemImage: "clock.fill")
                        .font(AppFonts.headline)
                        .foregroundColor(AppColors.primary)
                }
            }
        }
    }
    
    private var startView: some View {
        VStack(spacing: AppSpacing.lg) {
            Image(systemName: "gamecontroller.fill")
                .font(.system(size: 80))
                .foregroundColor(AppColors.primary)
            
            Text("Ready to Play?")
                .font(AppFonts.title)
                .foregroundColor(AppColors.textPrimary)
            
            Text("Match the pairs as quickly as you can!")
                .font(AppFonts.body)
                .foregroundColor(AppColors.textSecondary)
                .multilineTextAlignment(.center)
            
            Button("Start Game") {
                controller.startGame()
            }
            .primaryButtonStyle()
            .padding(.horizontal, AppSpacing.xl)
        }
    }
    
    private var gameView: some View {
        VStack(spacing: AppSpacing.lg) {
            if let question = controller.currentQuestion {
                Text(question.prompt)
                    .font(AppFonts.title3)
                    .foregroundColor(AppColors.textPrimary)
                    .multilineTextAlignment(.center)
                
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: AppSpacing.md) {
                    ForEach(question.items, id: \.self) { item in
                        GameItemCard(
                            text: item,
                            isSelected: controller.selectedItems.contains(item)
                        )
                        .onTapGesture {
                            controller.selectItem(item)
                        }
                    }
                }
                
                Button("Submit") {
                    controller.submitAnswer()
                }
                .primaryButtonStyle()
                .disabled(controller.selectedItems.isEmpty)
            }
        }
    }
    
    private var completionView: some View {
        VStack(spacing: AppSpacing.lg) {
            Image(systemName: "trophy.fill")
                .font(.system(size: 80))
                .foregroundColor(AppColors.warning)
            
            Text("Game Over!")
                .font(AppFonts.title)
                .foregroundColor(AppColors.textPrimary)
            
            Text("Final Score: \(controller.score)")
                .font(AppFonts.title2)
                .foregroundColor(AppColors.primary)
            
            HStack(spacing: AppSpacing.md) {
                Button("Play Again") {
                    controller.resetGame()
                    controller.startGame()
                }
                .secondaryButtonStyle()
                
                Button("Continue") {
                    dismiss()
                }
                .primaryButtonStyle()
            }
            .padding(.horizontal, AppSpacing.lg)
        }
    }
}

struct GameItemCard: View {
    let text: String
    let isSelected: Bool
    
    var body: some View {
        Text(text)
            .font(AppFonts.headline)
            .foregroundColor(isSelected ? .white : AppColors.textPrimary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, AppSpacing.lg)
            .background(isSelected ? AppColors.primary : Color.white)
            .cornerRadius(AppRadius.md)
            .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
            .scaleEffect(isSelected ? 0.95 : 1.0)
            .animation(.spring(response: 0.3), value: isSelected)
    }
}
