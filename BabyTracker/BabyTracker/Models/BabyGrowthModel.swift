//
//  BabyGrowthModel.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 24/8/26.
//

import SwiftData
import SwiftUI

@Model
class BabyGrowthModel {
    var imageData: Data?
    var month: Int
    
    init(data: Data? = nil, month: Int) {
        self.imageData = data
        self.month = month
    }
}
