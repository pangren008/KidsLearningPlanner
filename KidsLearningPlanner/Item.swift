//
//  Item.swift
//  KidsLearningPlanner
//
//  Created by xufjnmy on 2026/2/27.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
