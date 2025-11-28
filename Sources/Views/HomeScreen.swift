import SwiftUI

struct HomeScreen: View {
    @StateObject private var controller = HomeController()
    @State private var showProfile = false
    @State private var selectedTopic: Topic?
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: AppSpacing.lg) {
                    // Welcome header
                    welcomeHeader
                    
                    // Continue learning section
                    if !controller.getInProgressTopics().isEmpty {
                        continueSection
                    }
                    
                    // Filter section
                    filterSection
                    
                    // Topics grid
                    topicsSection
                }
                .padding()
            }
            .background(AppColors.background)
            .navigationTitle("APHD")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showProfile = true
                    } label: {
                        Image(systemName: "person.circle.fill")
                            .foregroundColor(AppColors.primary)
                    }
                }
            }
            .sheet(isPresented: $showProfile) {
                ProfileScreen()
            }
            .sheet(item: $selectedTopic) { topic in
                TopicDetailScreen(topic: topic)
            }
        }
    }
    
    private var welcomeHeader: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            Text("Hello, \(controller.user?.name ?? "Learner")! 👋")
                .font(AppFonts.title)
                .foregroundColor(AppColors.textPrimary)
            
            Text("Ready to learn something new?")
                .font(AppFonts.body)
                .foregroundColor(AppColors.textSecondary)
        }
        .padding(.vertical, AppSpacing.md)
    }
    
    private var continueSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            Text("Continue Learning")
                .font(AppFonts.headline)
                .foregroundColor(AppColors.textPrimary)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: AppSpacing.md) {
                    ForEach(controller.getInProgressTopics()) { topic in
                        ContinueCard(topic: topic)
                            .onTapGesture {
                                selectedTopic = topic
                            }
                    }
                }
            }
        }
    }
    
    private var filterSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            Text("Explore Topics")
                .font(AppFonts.headline)
                .foregroundColor(AppColors.textPrimary)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: AppSpacing.sm) {
                    FilterChip(
                        title: "All",
                        isSelected: controller.selectedCategory == nil
                    ) {
                        controller.selectedCategory = nil
                    }
                    
                    ForEach(Topic.Category.allCases, id: \.self) { category in
                        FilterChip(
                            title: category.rawValue,
                            isSelected: controller.selectedCategory == category
                        ) {
                            controller.selectedCategory = category
                        }
                    }
                }
            }
        }
    }
    
    private var topicsSection: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: AppSpacing.md) {
            ForEach(controller.getFilteredTopics()) { topic in
                TopicCard(topic: topic)
                    .onTapGesture {
                        selectedTopic = topic
                    }
            }
        }
    }
}

struct ContinueCard: View {
    let topic: Topic
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            HStack {
                Image(systemName: "book.fill")
                    .foregroundColor(AppColors.primary)
                Spacer()
                Text("\(Int(topic.progress * 100))%")
                    .font(AppFonts.caption)
                    .foregroundColor(AppColors.textSecondary)
            }
            
            Text(topic.title)
                .font(AppFonts.callout)
                .foregroundColor(AppColors.textPrimary)
                .lineLimit(2)
            
            ProgressView(value: topic.progress)
                .tint(AppColors.primary)
        }
        .padding()
        .frame(width: 200)
        .cardStyle()
    }
}

struct TopicCard: View {
    let topic: Topic
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            HStack {
                Image(systemName: "book.fill")
                    .foregroundColor(AppColors.primary)
                Spacer()
                if topic.isCompleted {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(AppColors.success)
                }
            }
            
            Text(topic.title)
                .font(AppFonts.callout)
                .foregroundColor(AppColors.textPrimary)
                .lineLimit(2)
                .frame(height: 40, alignment: .top)
            
            HStack {
                Label("\(topic.estimatedMinutes) min", systemImage: "clock")
                    .font(AppFonts.caption)
                    .foregroundColor(AppColors.textSecondary)
                Spacer()
            }
            
            if topic.progress > 0 {
                ProgressView(value: topic.progress)
                    .tint(AppColors.primary)
            }
        }
        .padding()
        .cardStyle()
    }
}

struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppFonts.subheadline)
                .foregroundColor(isSelected ? .white : AppColors.textPrimary)
                .padding(.horizontal, AppSpacing.md)
                .padding(.vertical, AppSpacing.sm)
                .background(isSelected ? AppColors.primary : Color.white)
                .cornerRadius(AppRadius.lg)
        }
    }
}
