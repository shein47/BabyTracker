//
//  TrackerModel.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 15/8/25.
//

import Foundation

struct DashboardItem: Identifiable, Codable {
    var id: Int
    var name: String
}

struct BabyProfile {
    var name: String
    var gender: String
    var dob: String
    var bornTime: String
    var weight: String
}
