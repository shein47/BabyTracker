//
//  TrackerUtils.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 15/8/25.
//

import Foundation
import SwiftUI

class TrackerUtils {
    static func loadDashboardItems() -> [DashboardItem] {
        guard let url = Bundle.main.url(forResource: "DashboardIcons", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let users = try? JSONDecoder().decode([DashboardItem].self, from: data) else {
            return []
        }
        return users
    }
    
    static func getFormattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = TackerDateFormat.ddMMMyyyy
        formatter.locale = AppConstants.posixLocale // Ensures consistent month abbreviation
        return formatter.string(from: date)
    }
    
    static func parseDateFromString(_ dateString: String) -> Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = TackerDateFormat.ddMMMyyyy
        formatter.locale = AppConstants.posixLocale // Ensures month abbreviation works correctly
        return formatter.date(from: dateString)
    }
    
    static func formatTimeTo12Hour(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = TackerDateFormat.hmma // 12-hour format with AM/PM
        formatter.locale = AppConstants.posixLocale // Ensures AM/PM stays consistent
        return formatter.string(from: date).lowercased()
    }
    
    static func parseTimeFrom12Hour(_ timeString: String) -> Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = TackerDateFormat.hmma
        formatter.locale = AppConstants.posixLocale // Use a fixed locale
        return formatter.date(from: timeString)
    }
    
    static func getHyphenIfEmptyString(for text: String) -> String {
        return (text.isEmpty ? "-" : text)
    }
    
    static func imageToData(_ image: UIImage, preferPNG: Bool = false) -> Data? {
        if preferPNG {
            return image.pngData()
        } else {
            return image.jpegData(compressionQuality: 0.8)
        }
    }
}
