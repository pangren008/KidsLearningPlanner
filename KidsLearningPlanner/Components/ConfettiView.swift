//
//  ConfettiView.swift
//  KidsLearningPlanner
//
//  Created by xufjnmy on 2026/2/27.
//

import SwiftUI

struct ConfettiView: View {
    @State private var confettiPieces: [ConfettiPiece] = []
    
    struct ConfettiPiece: Identifiable {
        let id = UUID()
        let xPosition: CGFloat
        let yPosition: CGFloat
        let color: Color
        let rotation: Double
        let scale: CGFloat
    }
    
    let colors: [Color] = [
        PeppaTheme.primaryPink,
        PeppaTheme.accentBlue,
        PeppaTheme.sunnyYellow,
        PeppaTheme.grassGreen
    ]
    
    var body: some View {
        ZStack {
            ForEach(confettiPieces) { piece in
                Rectangle()
                    .fill(piece.color)
                    .frame(width: 10, height: 10)
                    .cornerRadius(2)
                    .rotationEffect(.degrees(piece.rotation))
                    .offset(x: piece.xPosition * 400 - 200,
                           y: -300)
                    .animation(
                        Animation.easeOut(duration: 2)
                            .delay(piece.xPosition * 0.5),
                        value: confettiPieces.count
                    )
            }
        }
        .onAppear {
            createConfetti()
        }
    }
    
    private func createConfetti() {
        confettiPieces.removeAll()
        
        for _ in 0..<50 {
            let piece = ConfettiPiece(
                xPosition: CGFloat.random(in: 0...1),
                yPosition: 0,
                color: colors.randomElement() ?? PeppaTheme.primaryPink,
                rotation: Double.random(in: 0...360),
                scale: CGFloat.random(in: 0.5...1.2)
            )
            confettiPieces.append(piece)
        }
    }
}
