//
//  Item.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 14/8/25.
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
