//
//  Constants.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 18/8/25.
//

import Foundation
import SwiftUI

enum AppConstants {
    static let posixLocale = Locale(identifier: "en_US_POSIX")
}

struct NavigationTitle {
    static let profile = "Profile"
    static let editProfile = "Edit Profile"
    static let littleBloom = "Little Bloom"
}

struct ProfileConstant {
    static let name = "Name:"
    static let namePlaceholder = "Enter Baby Name"
    static let gender = "Gender:"
    static let dob = "Born Date:"
    static let tob = "Born Time:"
    static let babyWeight = "Baby Weight:"
    static let weightPlaceholder = "Enter Baby Weight(Kg)"
    static let save = "Save"
    static let male = "Male"
    static let female = "Female"
    static let noImgSelected = "No Image Selected"
    static let chooseImg = "Choose Image"
}

enum AssetNames {
    static let filledCircle = "largecircle.fill.circle"
    static let circle = "circle"
    static let bunny = "baby_bunny"
}

enum TackerDateFormat {
    static let ddMMMyyyy = "dd MMM yyyy" // 30 Apr 1995
    static let hmma = "h:mm a" // 2:14 PM
}

enum AppColors {
    static let profileBoundary = Color(hex: "#a58971")
    static let coffeeBrown = Color(hex: "#5f4c3c")
    static let warmGray = Color(hex: "#ceccca")
    static let ashBrown = Color(hex: "#786e65")
    static let charcoalBrown = Color(hex: "#433d38")
    static let espressoBrown = Color(hex: "#322820")
    static let camelBrown = Color(hex: "#9b7c62")
    static let sandstone = Color(hex: "#c1b3a0")
    static let journwlBg = Color(hex: "#ede0d4")
    static let c2 = Color(hex: "#f0ead2")
    static let c3 = Color(hex: "#fbf2c0")
    static let journelCardBg = Color(hex: "#b6a690")
}
