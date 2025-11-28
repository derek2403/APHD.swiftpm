import SwiftUI

struct SessionSummaryScreen: View {
    let sessionRecord: SessionRecord
    let user: User
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: AppSpacing.xl) {
            // Celebration header
            celebrationHeader
            
            // Stats
            statsSection
            
            // Badges earned
            if !sessionRecord.badgesEarned.isEmpty {
                badgesSection
            }
            
            Spacer()
            
            // Actions
            actionButtons
        }
        .padding()
        .background(AppColors.background)
    }
    
    private var celebrationHeader: some View {
        VStack(spacing: AppSpacing.md) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(AppColors.success)
            
            Text("Great Job!")
                .font(AppFonts.largeTitle)
                .foregroundColor(AppColors.textPrimary)
            
            Text("You completed this session")
                .font(AppFonts.body)
                .foregroundColor(AppColors.textSecondary)
        }
        .padding(.top, AppSpacing.xl)
    }
    
    private var statsSection: some View {
        VStack(spacing: AppSpacing.md) {
            Text("Session Summary")
                .font(AppFonts.headline)
                .foregroundColor(AppColors.textPrimary)
            
            VStack(spacing: AppSpacing.md) {
                SummaryRow(
                    icon: "clock.fill",
                    label: "Time Spent",
                    value: "\(sessionRecord.durationMinutes) min"
                )
                
                SummaryRow(
                    icon: "chart.bar.fill",
                    label: "Completion",
                    value: "\(Int(sessionRecord.completionPercentage * 100))%"
                )
                
                SummaryRow(
                    icon: "checkmark.circle.fill",
                    label: "Quiz Score",
                    value: "\(Int(sessionRecord.quizScore * 100))%"
                )
                
                SummaryRow(
                    icon: "flame.fill",
                    label: "Current Streak",
                    value: "\(user.currentStreak) days"
                )
            }
            .padding()
            .cardStyle()
        }
    }
    
    private var badgesSection: some View {
        VStack(spacing: AppSpacing.md) {
            Text("New Badges Earned! 🎉")
                .font(AppFonts.headline)
                .foregroundColor(AppColors.textPrimary)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: AppSpacing.md) {
                    ForEach(user.earnedBadges.filter { sessionRecord.badgesEarned.contains($0.id) }) { badge in
                        BadgeCard(badge: badge)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
    
    private var actionButtons: some View {
        VStack(spacing: AppSpacing.md) {
            if sessionRecord.quizScore < AppConfig.minQuizPassScore {
                Button("Review Weak Spots") {
                    // Navigate to weak spots review
                }
                .secondaryButtonStyle()
            }
            
            Button("Continue Learning") {
                dismiss()
            }
            .primaryButtonStyle()
        }
        .padding(.bottom, AppSpacing.xl)
    }
}

struct SummaryRow: View {
    let icon: String
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(AppColors.primary)
                .frame(width: 24)
            
            Text(label)
                .font(AppFonts.body)
                .foregroundColor(AppColors.textSecondary)
            
            Spacer()
            
            Text(value)
                .font(AppFonts.headline)
                .foregroundColor(AppColors.textPrimary)
        }
    }
}

struct BadgeCard: View {
    let badge: Badge
    
    var body: some View {
        VStack(spacing: AppSpacing.sm) {
            ZStack {
                Circle()
                    .fill(AppColors.warning.opacity(0.2))
                    .frame(width: 80, height: 80)
                
                Image(systemName: badge.iconName)
                    .font(.system(size: 40))
                    .foregroundColor(AppColors.warning)
            }
            
            Text(badge.title)
                .font(AppFonts.callout)
                .foregroundColor(AppColors.textPrimary)
                .multilineTextAlignment(.center)
            
            Text(badge.description)
                .font(AppFonts.caption)
                .foregroundColor(AppColors.textSecondary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(width: 150)
        .padding()
        .cardStyle()
    }
}
