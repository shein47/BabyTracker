//
//  TrackerUtils.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 15/8/25.
//

import Foundation

class TrackerUtils {
    func loadDashboardItems() -> [DashboardItem] {
        guard let url = Bundle.main.url(forResource: "DashboardIcons", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let users = try? JSONDecoder().decode([DashboardItem].self, from: data) else {
            return []
        }
        return users
    }
}
