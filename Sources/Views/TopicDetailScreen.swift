import SwiftUI

struct TopicDetailScreen: View {
    @StateObject private var controller: TopicDetailController
    @State private var showSessionPlayer = false
    @Environment(\.dismiss) var dismiss
    
    init(topic: Topic) {
        _controller = StateObject(wrappedValue: TopicDetailController(topic: topic))
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppSpacing.lg) {
                // Header
                headerSection
                
                // Stats
                statsSection
                
                // Description
                descriptionSection
                
                // Chunks list
                chunksSection
                
                // Action button
                actionButton
            }
            .padding()
        }
        .background(AppColors.background)
        .navigationTitle(controller.topic.title)
        .navigationBarTitleDisplayMode(.inline)
        .fullScreenCover(isPresented: $showSessionPlayer) {
            SessionPlayerScreen(topic: controller.topic)
        }
    }
    
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            HStack {
                Text(controller.topic.category.rawValue)
                    .font(AppFonts.caption)
                    .foregroundColor(AppColors.primary)
                    .padding(.horizontal, AppSpacing.sm)
                    .padding(.vertical, 4)
                    .background(AppColors.primary.opacity(0.1))
                    .cornerRadius(AppRadius.sm)
                
                Text(controller.topic.difficulty.rawValue)
                    .font(AppFonts.caption)
                    .foregroundColor(.white)
                    .padding(.horizontal, AppSpacing.sm)
                    .padding(.vertical, 4)
                    .background(Color(hex: controller.getDifficultyColor()))
                    .cornerRadius(AppRadius.sm)
                
                Spacer()
            }
        }
    }
    
    private var statsSection: some View {
        HStack(spacing: AppSpacing.lg) {
            StatItem(
                icon: "clock",
                value: "\(controller.estimatedTimeRemaining)",
                label: "min left"
            )
            
            StatItem(
                icon: "book.pages",
                value: "\(controller.getCompletedChunksCount())/\(controller.getTotalChunksCount())",
                label: "chunks"
            )
            
            StatItem(
                icon: "chart.bar.fill",
                value: "\(controller.getProgressPercentage())%",
                label: "complete"
            )
        }
        .padding()
        .cardStyle()
    }
    
    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            Text("About")
                .font(AppFonts.headline)
                .foregroundColor(AppColors.textPrimary)
            
            Text(controller.topic.description)
                .font(AppFonts.body)
                .foregroundColor(AppColors.textSecondary)
        }
    }
    
    private var chunksSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.md) {
            Text("Learning Path")
                .font(AppFonts.headline)
                .foregroundColor(AppColors.textPrimary)
            
            ForEach(controller.topic.chunks.sorted(by: { $0.order < $1.order })) { chunk in
                ChunkRow(chunk: chunk)
            }
        }
    }
    
    private var actionButton: some View {
        Button {
            showSessionPlayer = true
        } label: {
            Text(controller.shouldShowContinue() ? "Continue Learning" : "Start Learning")
        }
        .primaryButtonStyle()
        .disabled(!controller.canStartSession)
    }
}

struct StatItem: View {
    let icon: String
    let value: String
    let label: String
    
    var body: some View {
        VStack(spacing: AppSpacing.xs) {
            Image(systemName: icon)
                .foregroundColor(AppColors.primary)
            
            Text(value)
                .font(AppFonts.headline)
                .foregroundColor(AppColors.textPrimary)
            
            Text(label)
                .font(AppFonts.caption)
                .foregroundColor(AppColors.textSecondary)
        }
        .frame(maxWidth: .infinity)
    }
}

struct ChunkRow: View {
    let chunk: Chunk
    
    var body: some View {
        HStack(spacing: AppSpacing.md) {
            // Order number
            ZStack {
                Circle()
                    .fill(chunk.isCompleted ? AppColors.success : AppColors.primary.opacity(0.1))
                    .frame(width: 32, height: 32)
                
                if chunk.isCompleted {
                    Image(systemName: "checkmark")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                } else {
                    Text("\(chunk.order)")
                        .font(AppFonts.caption)
                        .foregroundColor(AppColors.primary)
                }
            }
            
            // Content
            VStack(alignment: .leading, spacing: 4) {
                Text(chunk.title)
                    .font(AppFonts.callout)
                    .foregroundColor(AppColors.textPrimary)
                
                Label("\(chunk.estimatedMinutes) min", systemImage: "clock")
                    .font(AppFonts.caption)
                    .foregroundColor(AppColors.textSecondary)
            }
            
            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(AppRadius.md)
    }
}
