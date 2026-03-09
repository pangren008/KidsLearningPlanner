//
//  PeppaButton.swift
//  KidsLearningPlanner
//
//  Created by xufjnmy on 2026/2/27.
//

import SwiftUI

struct PeppaButton: View {
    let title: String
    let icon: String
    let action: () -> Void
    var backgroundColor: Color = PeppaTheme.primaryPink
    var isEnabled: Bool = true
    
    @State private var isPressed = false
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.title2)
                
                Text(title)
                    .font(PeppaTheme.roundedFont(18, weight: .semibold))
            }
            .padding(.horizontal, 25)
            .padding(.vertical, 15)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(isEnabled ? backgroundColor : Color.gray.opacity(0.5))
            )
            .foregroundColor(.white)
            .scaleEffect(isPressed ? 0.95 : 1.0)
        }
        .buttonStyle(PlainButtonStyle())
        .disabled(!isEnabled)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in isPressed = true }
                .onEnded { _ in isPressed = false }
        )
    }
}
