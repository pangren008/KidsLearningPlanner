//
//  Theme.swift
//  KidsLearningPlanner
//
//  Created by xufjnmy on 2026/2/27.
//

import SwiftUI

struct PeppaTheme {
    // 颜色配置
    static let primaryPink = Color(red: 1.0, green: 0.42, blue: 0.62)
    static let accentBlue = Color(red: 0.31, green: 0.76, blue: 0.97)
    static let sunnyYellow = Color(red: 1.0, green: 0.84, blue: 0.31)
    static let grassGreen = Color(red: 0.51, green: 0.78, blue: 0.52)
    static let backgroundColor = Color(red: 1.0, green: 0.97, blue: 0.88)
    static let cardBackground = Color.white
    static let textPrimary = Color(red: 0.2, green: 0.2, blue: 0.2)
    static let textSecondary = Color(red: 0.4, green: 0.4, blue: 0.4)
    
    // 字体配置
    static func roundedFont(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        Font.system(size: size, weight: weight, design: .rounded)
    }
    
    // 动画配置
    static let gentleBounce = Animation.spring(response: 0.6, dampingFraction: 0.7)
    static let quickSpring = Animation.spring(response: 0.3, dampingFraction: 0.7)
}

// 视图扩展
extension View {
    func peppaShadow() -> some View {
        self.shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
    }
    
    func peppaCardStyle() -> some View {
        self
            .background(PeppaTheme.cardBackground)
            .cornerRadius(20)
            .peppaShadow()
    }
}
