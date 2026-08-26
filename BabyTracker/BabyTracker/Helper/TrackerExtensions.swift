//
//  TrackerExtensions.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 15/8/25.
//

import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        let scanner = Scanner(string: hex)

        // Remove # if present
        if hex.hasPrefix("#") {
            scanner.currentIndex = hex.index(after: hex.startIndex)
        }

        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)

        let r, g, b, a: Double
        if hex.count == 7 { // #RRGGBB
            r = Double((rgb & 0xFF0000) >> 16) / 255
            g = Double((rgb & 0x00FF00) >> 8) / 255
            b = Double(rgb & 0x0000FF) / 255
            a = 1
        } else if hex.count == 9 { // #RRGGBBAA
            r = Double((rgb & 0xFF000000) >> 24) / 255
            g = Double((rgb & 0x00FF0000) >> 16) / 255
            b = Double((rgb & 0x0000FF00) >> 8) / 255
            a = Double(rgb & 0x000000FF) / 255
        } else {
            r = 0; g = 0; b = 0; a = 1
        }

        self.init(.sRGB, red: r, green: g, blue: b, opacity: a)
    }
}

extension Image {
    static let dashboardBg = Image("dashboard_bg")
    static let profileBg = Image("profile_bg")
    static let pencilEdit = Image("pencil_edit")
    static let editProfileBg = Image("edit_profile_bg")
    static let babyPlaceholder = Image("baby_placeholder")
    static let littleBloomBg = Image("little_bloom_bg")
}
