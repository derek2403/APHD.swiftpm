import SwiftUI

struct ProfileScreen: View {
    @StateObject private var homeController = HomeController()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: AppSpacing.xl) {
                    // Profile header
                    profileHeader
                    
                    // Stats
                    statsSection
                    
                    // Badges
                    badgesSection
                    
                    // Recent activity
                    recentActivitySection
                }
                .padding()
            }
            .background(AppColors.background)
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private var profileHeader: some View {
        VStack(spacing: AppSpacing.md) {
            ZStack {
                Circle()
                    .fill(AppColors.primary.opacity(0.2))
                    .frame(width: 100, height: 100)
                
                Text(homeController.user?.name.prefix(1).uppercased() ?? "U")
                    .font(.system(size: 40, weight: .bold))
                    .foregroundColor(AppColors.primary)
            }
            
            Text(homeController.user?.name ?? "User")
                .font(AppFonts.title2)
                .foregroundColor(AppColors.textPrimary)
            
            if let category = homeController.user?.selectedCategory {
                Text(category.rawValue)
                    .font(AppFonts.body)
                    .foregroundColor(AppColors.textSecondary)
            }
        }
        .padding(.vertical, AppSpacing.lg)
    }
    
    private var statsSection: some View {
        VStack(spacing: AppSpacing.md) {
            Text("Your Stats")
                .font(AppFonts.headline)
                .foregroundColor(AppColors.textPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: AppSpacing.md) {
                StatCard(
                    icon: "book.fill",
                    value: "\(homeController.getCompletedTopics().count)",
                    label: "Topics Completed"
                )
                
                StatCard(
                    icon: "clock.fill",
                    value: "\(homeController.user?.totalStudyMinutes ?? 0)",
                    label: "Minutes Studied"
                )
                
                StatCard(
                    icon: "flame.fill",
                    value: "\(homeController.user?.currentStreak ?? 0)",
                    label: "Day Streak"
                )
                
                StatCard(
                    icon: "trophy.fill",
                    value: "\(homeController.user?.earnedBadges.count ?? 0)",
                    label: "Badges Earned"
                )
            }
        }
    }
    
    private var badgesSection: some View {
        VStack(spacing: AppSpacing.md) {
            HStack {
                Text("Badges")
                    .font(AppFonts.headline)
                    .foregroundColor(AppColors.textPrimary)
                
                Spacer()
                
                Text("\(homeController.user?.earnedBadges.count ?? 0)/\(Badge.allBadges.count)")
                    .font(AppFonts.caption)
                    .foregroundColor(AppColors.textSecondary)
            }
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: AppSpacing.md) {
                ForEach(Badge.allBadges) { badge in
                    let isEarned = homeController.user?.earnedBadges.contains(where: { $0.id == badge.id }) ?? false
                    
                    VStack(spacing: AppSpacing.sm) {
                        ZStack {
                            Circle()
                                .fill(isEarned ? AppColors.warning.opacity(0.2) : Color.gray.opacity(0.1))
                                .frame(width: 60, height: 60)
                            
                            Image(systemName: badge.iconName)
                                .font(.system(size: 30))
                                .foregroundColor(isEarned ? AppColors.warning : Color.gray)
                        }
                        
                        Text(badge.title)
                            .font(AppFonts.caption)
                            .foregroundColor(isEarned ? AppColors.textPrimary : AppColors.textSecondary)
                            .multilineTextAlignment(.center)
                            .lineLimit(2)
                    }
                    .opacity(isEarned ? 1.0 : 0.5)
                }
            }
            .padding()
            .cardStyle()
        }
    }
    
    private var recentActivitySection: some View {
        VStack(spacing: AppSpacing.md) {
            Text("Recent Activity")
                .font(AppFonts.headline)
                .foregroundColor(AppColors.textPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            if let sessions = homeController.user?.sessionHistory.suffix(5).reversed() {
                VStack(spacing: AppSpacing.sm) {
                    ForEach(Array(sessions), id: \.id) { session in
                        ActivityRow(session: session)
                    }
                }
                .padding()
                .cardStyle()
            } else {
                Text("No recent activity")
                    .font(AppFonts.body)
                    .foregroundColor(AppColors.textSecondary)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .cardStyle()
            }
        }
    }
}

struct StatCard: View {
    let icon: String
    let value: String
    let label: String
    
    var body: some View {
        VStack(spacing: AppSpacing.sm) {
            Image(systemName: icon)
                .font(.system(size: 30))
                .foregroundColor(AppColors.primary)
            
            Text(value)
                .font(AppFonts.title2)
                .foregroundColor(AppColors.textPrimary)
            
            Text(label)
                .font(AppFonts.caption)
                .foregroundColor(AppColors.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .cardStyle()
    }
}

struct ActivityRow: View {
    let session: SessionRecord
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(session.date.formatted(style: .medium))
                    .font(AppFonts.callout)
                    .foregroundColor(AppColors.textPrimary)
                
                Text("\(session.durationMinutes) min • \(Int(session.quizScore * 100))% score")
                    .font(AppFonts.caption)
                    .foregroundColor(AppColors.textSecondary)
            }
            
            Spacer()
            
            if session.completionPercentage >= 1.0 {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(AppColors.success)
            }
        }
    }
}
