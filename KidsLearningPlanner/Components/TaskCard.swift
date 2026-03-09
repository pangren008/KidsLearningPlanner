//
//  TaskCard.swift
//  KidsLearningPlanner
//
//  Created by xufjnmy on 2026/2/27.
//

import SwiftUI

struct TaskCard: View {
    let task: DataModel.LearningTask
    let onToggle: () -> Void
    let onDelete: () -> Void
    @State private var isAnimating = false
    
    var body: some View {
        HStack(spacing: 15) {
            // 完成按钮
            Button(action: onToggle) {
                ZStack {
                    Circle()
                        .stroke(PeppaTheme.accentBlue, lineWidth: 2)
                        .frame(width: 30, height: 30)
                    
                    if task.isCompleted {
                        Circle()
                            .fill(PeppaTheme.grassGreen)
                            .frame(width: 24, height: 24)
                            .overlay(
                                Image(systemName: "checkmark")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(.white)
                            )
                    }
                }
            }
            .buttonStyle(PlainButtonStyle())
            
            // 任务文本
            Text(task.title)
                .font(PeppaTheme.roundedFont(18))
                .foregroundColor(task.isCompleted ?
                               PeppaTheme.textSecondary :
                               PeppaTheme.textPrimary)
                .strikethrough(task.isCompleted)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.vertical, 5)
            
            // 删除按钮
            Button(action: onDelete) {
                Image(systemName: "trash")
                    .foregroundColor(.gray)
                    .font(.system(size: 16))
            }
            .buttonStyle(PlainButtonStyle())
        }
        .padding(15)
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .stroke(task.isCompleted ?
                       PeppaTheme.grassGreen :
                       Color.gray.opacity(0.2),
                       lineWidth: 1)
        )
        .scaleEffect(isAnimating ? 1.02 : 1.0)
        .animation(PeppaTheme.gentleBounce, value: isAnimating)
        .onChange(of: task.isCompleted) { _ in
            isAnimating = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                isAnimating = false
            }
        }
    }
}
