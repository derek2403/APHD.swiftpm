import SwiftUI

struct QuickCheckScreen: View {
    let questions: [QuizQuestion]
    let onComplete: ([Int]) -> Void
    
    @State private var currentQuestionIndex = 0
    @State private var selectedAnswers: [Int] = []
    @State private var selectedAnswer: Int?
    @State private var showExplanation = false
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: AppSpacing.lg) {
            // Header
            headerSection
            
            Spacer()
            
            // Question
            if currentQuestionIndex < questions.count {
                questionSection
            }
            
            Spacer()
            
            // Action button
            actionButton
        }
        .padding()
        .background(AppColors.background)
    }
    
    private var headerSection: some View {
        VStack(spacing: AppSpacing.sm) {
            HStack {
                Text("Quick Check")
                    .font(AppFonts.title2)
                    .foregroundColor(AppColors.textPrimary)
                
                Spacer()
                
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(AppColors.textSecondary)
                }
            }
            
            HStack(spacing: AppSpacing.xs) {
                ForEach(0..<questions.count, id: \.self) { index in
                    Circle()
                        .fill(index < currentQuestionIndex ? AppColors.success :
                              index == currentQuestionIndex ? AppColors.primary :
                              AppColors.textSecondary.opacity(0.3))
                        .frame(width: 8, height: 8)
                }
            }
        }
    }
    
    private var questionSection: some View {
        let question = questions[currentQuestionIndex]
        
        return VStack(alignment: .leading, spacing: AppSpacing.lg) {
            Text("Question \(currentQuestionIndex + 1) of \(questions.count)")
                .font(AppFonts.caption)
                .foregroundColor(AppColors.textSecondary)
            
            Text(question.question)
                .font(AppFonts.title3)
                .foregroundColor(AppColors.textPrimary)
            
            VStack(spacing: AppSpacing.md) {
                ForEach(0..<question.options.count, id: \.self) { index in
                    AnswerOption(
                        text: question.options[index],
                        isSelected: selectedAnswer == index,
                        isCorrect: showExplanation ? index == question.correctAnswerIndex : nil
                    )
                    .onTapGesture {
                        if !showExplanation {
                            selectedAnswer = index
                        }
                    }
                }
            }
            
            if showExplanation {
                VStack(alignment: .leading, spacing: AppSpacing.sm) {
                    HStack {
                        Image(systemName: selectedAnswer == question.correctAnswerIndex ? "checkmark.circle.fill" : "xmark.circle.fill")
                            .foregroundColor(selectedAnswer == question.correctAnswerIndex ? AppColors.success : AppColors.error)
                        
                        Text(selectedAnswer == question.correctAnswerIndex ? "Correct!" : "Incorrect")
                            .font(AppFonts.headline)
                            .foregroundColor(selectedAnswer == question.correctAnswerIndex ? AppColors.success : AppColors.error)
                    }
                    
                    Text(question.explanation)
                        .font(AppFonts.body)
                        .foregroundColor(AppColors.textSecondary)
                }
                .padding()
                .background(AppColors.primary.opacity(0.05))
                .cornerRadius(AppRadius.md)
            }
        }
    }
    
    private var actionButton: some View {
        Button {
            if showExplanation {
                // Move to next question or complete
                if let answer = selectedAnswer {
                    selectedAnswers.append(answer)
                }
                
                if currentQuestionIndex < questions.count - 1 {
                    currentQuestionIndex += 1
                    selectedAnswer = nil
                    showExplanation = false
                } else {
                    onComplete(selectedAnswers)
                    dismiss()
                }
            } else {
                // Show explanation
                showExplanation = true
            }
        } label: {
            Text(showExplanation ? (currentQuestionIndex < questions.count - 1 ? "Next Question" : "Complete") : "Submit Answer")
        }
        .primaryButtonStyle()
        .disabled(selectedAnswer == nil && !showExplanation)
    }
}

struct AnswerOption: View {
    let text: String
    let isSelected: Bool
    let isCorrect: Bool?
    
    var body: some View {
        HStack {
            Text(text)
                .font(AppFonts.body)
                .foregroundColor(textColor)
            
            Spacer()
            
            if let correct = isCorrect {
                Image(systemName: correct ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .foregroundColor(correct ? AppColors.success : AppColors.error)
            } else if isSelected {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(AppColors.primary)
            }
        }
        .padding()
        .background(backgroundColor)
        .overlay(
            RoundedRectangle(cornerRadius: AppRadius.md)
                .stroke(borderColor, lineWidth: 2)
        )
        .cornerRadius(AppRadius.md)
    }
    
    private var textColor: Color {
        if let correct = isCorrect {
            return correct ? AppColors.success : AppColors.error
        }
        return isSelected ? AppColors.primary : AppColors.textPrimary
    }
    
    private var backgroundColor: Color {
        if let correct = isCorrect {
            return correct ? AppColors.success.opacity(0.1) : AppColors.error.opacity(0.1)
        }
        return isSelected ? AppColors.primary.opacity(0.1) : Color.white
    }
    
    private var borderColor: Color {
        if let correct = isCorrect {
            return correct ? AppColors.success : AppColors.error
        }
        return isSelected ? AppColors.primary : Color.clear
    }
}
