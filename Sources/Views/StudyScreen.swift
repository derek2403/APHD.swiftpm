import SwiftUI

struct StudyScreen: View {
    @StateObject private var controller = HomeController()
    @State private var searchText = ""
    @State private var selectedTopic: Topic?
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: AppSpacing.lg) {
                    // Search bar
                    searchBar
                    
                    // Difficulty filter
                    difficultyFilter
                    
                    // Topics list
                    topicsList
                }
                .padding()
            }
            .background(AppColors.background)
            .navigationTitle("Study")
            .sheet(item: $selectedTopic) { topic in
                TopicDetailScreen(topic: topic)
            }
        }
    }
    
    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(AppColors.textSecondary)
            
            TextField("Search topics...", text: $searchText)
                .font(AppFonts.body)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(AppRadius.md)
    }
    
    private var difficultyFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: AppSpacing.sm) {
                FilterChip(title: "All", isSelected: controller.selectedDifficulty == nil) {
                    controller.selectedDifficulty = nil
                }
                
                ForEach(Topic.Difficulty.allCases, id: \.self) { difficulty in
                    FilterChip(
                        title: difficulty.rawValue,
                        isSelected: controller.selectedDifficulty == difficulty
                    ) {
                        controller.selectedDifficulty = difficulty
                    }
                }
            }
        }
    }
    
    private var topicsList: some View {
        LazyVStack(spacing: AppSpacing.md) {
            ForEach(filteredTopics) { topic in
                TopicRow(topic: topic)
                    .onTapGesture {
                        selectedTopic = topic
                    }
            }
        }
    }
    
    private var filteredTopics: [Topic] {
        var topics = controller.getFilteredTopics()
        
        if !searchText.isEmpty {
            topics = topics.filter { topic in
                topic.title.localizedCaseInsensitiveContains(searchText) ||
                topic.description.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return topics
    }
}

struct TopicRow: View {
    let topic: Topic
    
    var body: some View {
        HStack(spacing: AppSpacing.md) {
            // Icon
            ZStack {
                Circle()
                    .fill(AppColors.primary.opacity(0.1))
                    .frame(width: 50, height: 50)
                
                Image(systemName: "book.fill")
                    .foregroundColor(AppColors.primary)
            }
            
            // Content
            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                Text(topic.title)
                    .font(AppFonts.headline)
                    .foregroundColor(AppColors.textPrimary)
                
                Text(topic.description)
                    .font(AppFonts.caption)
                    .foregroundColor(AppColors.textSecondary)
                    .lineLimit(2)
                
                HStack {
                    Label("\(topic.estimatedMinutes) min", systemImage: "clock")
                        .font(AppFonts.caption)
                        .foregroundColor(AppColors.textSecondary)
                    
                    Spacer()
                    
                    Text(topic.difficulty.rawValue)
                        .font(AppFonts.caption)
                        .foregroundColor(.white)
                        .padding(.horizontal, AppSpacing.sm)
                        .padding(.vertical, 4)
                        .background(difficultyColor)
                        .cornerRadius(AppRadius.sm)
                }
            }
            
            Spacer()
            
            // Progress indicator
            if topic.progress > 0 {
                VStack {
                    if topic.isCompleted {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(AppColors.success)
                    } else {
                        Text("\(Int(topic.progress * 100))%")
                            .font(AppFonts.caption)
                            .foregroundColor(AppColors.primary)
                    }
                }
            } else {
                Image(systemName: "chevron.right")
                    .foregroundColor(AppColors.textSecondary)
            }
        }
        .padding()
        .cardStyle()
    }
    
    private var difficultyColor: Color {
        switch topic.difficulty {
        case .beginner: return AppColors.success
        case .intermediate: return AppColors.warning
        case .advanced: return AppColors.error
        }
    }
}
