import SwiftUI

struct WeakSpotsReviewScreen: View {
    @StateObject private var homeController = HomeController()
    @State private var selectedWeakSpot: WeakSpot?
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: AppSpacing.lg) {
                    // Header
                    headerSection
                    
                    // Weak spots list
                    if let user = homeController.user, !user.weakSpots.isEmpty {
                        weakSpotsList
                    } else {
                        emptyState
                    }
                }
                .padding()
            }
            .background(AppColors.background)
            .navigationTitle("Weak Spots")
        }
    }
    
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            Text("Review & Improve")
                .font(AppFonts.title2)
                .foregroundColor(AppColors.textPrimary)
            
            Text("Focus on concepts that need more practice")
                .font(AppFonts.body)
                .foregroundColor(AppColors.textSecondary)
        }
    }
    
    private var weakSpotsList: some View {
        LazyVStack(spacing: AppSpacing.md) {
            ForEach(homeController.user?.weakSpots ?? []) { weakSpot in
                WeakSpotCard(weakSpot: weakSpot)
                    .onTapGesture {
                        selectedWeakSpot = weakSpot
                    }
            }
        }
    }
    
    private var emptyState: some View {
        VStack(spacing: AppSpacing.lg) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 60))
                .foregroundColor(AppColors.success)
            
            Text("No Weak Spots!")
                .font(AppFonts.title3)
                .foregroundColor(AppColors.textPrimary)
            
            Text("You're doing great! Keep learning to maintain your progress.")
                .font(AppFonts.body)
                .foregroundColor(AppColors.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, AppSpacing.xxl)
    }
}

struct WeakSpotCard: View {
    let weakSpot: WeakSpot
    
    var body: some View {
        HStack(spacing: AppSpacing.md) {
            // Icon
            ZStack {
                Circle()
                    .fill(AppColors.warning.opacity(0.2))
                    .frame(width: 50, height: 50)
                
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundColor(AppColors.warning)
            }
            
            // Content
            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                Text(weakSpot.concept)
                    .font(AppFonts.headline)
                    .foregroundColor(AppColors.textPrimary)
                
                Text("Missed \(weakSpot.missedCount) time\(weakSpot.missedCount > 1 ? "s" : "")")
                    .font(AppFonts.caption)
                    .foregroundColor(AppColors.textSecondary)
                
                if let lastReview = weakSpot.lastReviewDate {
                    Text("Last reviewed: \(lastReview.timeAgo())")
                        .font(AppFonts.caption)
                        .foregroundColor(AppColors.textSecondary)
                }
            }
            
            Spacer()
            
            // Action
            Button {
                // Review action
            } label: {
                Text("Review")
                    .font(AppFonts.caption)
                    .foregroundColor(.white)
                    .padding(.horizontal, AppSpacing.md)
                    .padding(.vertical, AppSpacing.sm)
                    .background(AppColors.primary)
                    .cornerRadius(AppRadius.sm)
            }
        }
        .padding()
        .cardStyle()
    }
}
