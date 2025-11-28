import SwiftUI

struct SessionPlayerScreen: View {
    @StateObject private var controller = StudyController()
    @StateObject private var homeController = HomeController()
    @State private var showQuickCheck = false
    @State private var showSummary = false
    @Environment(\.dismiss) var dismiss
    
    let topic: Topic
    
    var body: some View {
        VStack(spacing: 0) {
            // Header with progress
            headerSection
            
            // Content
            if let chunk = controller.currentChunk {
                ScrollView {
                    VStack(alignment: .leading, spacing: AppSpacing.lg) {
                        Text(chunk.title)
                            .font(AppFonts.title2)
                            .foregroundColor(AppColors.textPrimary)
                        
                        Text(chunk.content)
                            .font(AppFonts.body)
                            .foregroundColor(AppColors.textSecondary)
                            .lineSpacing(8)
                        
                        // Media references placeholder
                        if !chunk.mediaReferences.isEmpty {
                            ForEach(chunk.mediaReferences, id: \.self) { mediaRef in
                                Image(systemName: "photo")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(height: 200)
                                    .background(Color.gray.opacity(0.2))
                                    .cornerRadius(AppRadius.md)
                            }
                        }
                    }
                    .padding()
                }
            }
            
            // Navigation buttons
            navigationButtons
        }
        .background(AppColors.background)
        .onAppear {
            controller.startSession(topic: topic)
        }
        .sheet(isPresented: $showQuickCheck) {
            if let chunk = controller.currentChunk {
                QuickCheckScreen(
                    questions: chunk.quizQuestions,
                    onComplete: { results in
                        // Record quiz results
                        for (index, result) in results.enumerated() {
                            if index < chunk.quizQuestions.count {
                                controller.recordQuizAnswer(
                                    question: chunk.quizQuestions[index],
                                    selectedIndex: result,
                                    chunkId: chunk.id,
                                    topicId: topic.id
                                )
                            }
                        }
                        controller.markChunkCompleted()
                        showQuickCheck = false
                    }
                )
            }
        }
        .fullScreenCover(isPresented: $showSummary) {
            if var user = homeController.user {
                let sessionRecord = controller.endSession(user: &user)
                SessionSummaryScreen(sessionRecord: sessionRecord, user: user)
            }
        }
    }
    
    private var headerSection: some View {
        VStack(spacing: AppSpacing.sm) {
            HStack {
                Button {
                    controller.exitSession()
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .foregroundColor(AppColors.textPrimary)
                }
                
                Spacer()
                
                Text("Chunk \(controller.currentChunkIndex + 1) of \(topic.chunks.count)")
                    .font(AppFonts.caption)
                    .foregroundColor(AppColors.textSecondary)
            }
            
            ProgressView(value: controller.progress)
                .tint(AppColors.primary)
        }
        .padding()
        .background(Color.white)
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
    
    private var navigationButtons: some View {
        HStack(spacing: AppSpacing.md) {
            if controller.currentChunkIndex > 0 {
                Button("Previous") {
                    controller.previousChunk()
                }
                .secondaryButtonStyle()
            }
            
            Button(isLastChunk ? "Finish" : hasQuiz ? "Take Quiz" : "Next") {
                if hasQuiz {
                    showQuickCheck = true
                } else if isLastChunk {
                    controller.markChunkCompleted()
                    showSummary = true
                } else {
                    controller.markChunkCompleted()
                    controller.nextChunk()
                }
            }
            .primaryButtonStyle()
        }
        .padding()
        .background(Color.white)
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: -2)
    }
    
    private var isLastChunk: Bool {
        controller.currentChunkIndex == topic.chunks.count - 1
    }
    
    private var hasQuiz: Bool {
        controller.currentChunk?.quizQuestions.isEmpty == false
    }
}
