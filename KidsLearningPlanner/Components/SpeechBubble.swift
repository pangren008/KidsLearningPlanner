//
//  SpeechBubble.swift
//  KidsLearningPlanner
//
//  Created by xufjnmy on 2026/2/27.
//

import SwiftUI

struct SpeechBubble: View {
    let text: String
    var isLeft: Bool = true
    
    var body: some View {
        Text(text)
            .font(PeppaTheme.roundedFont(18))
            .foregroundColor(PeppaTheme.textPrimary)
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white)
                    .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)
            )
            .padding(.horizontal, 20)
    }
}
