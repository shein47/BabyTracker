//
//  ProfileDataModel.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 19/8/25.
//

import SwiftData
import SwiftUI

@Model
class ProfileDataModel {
    var name: String
    var dob: String // Date of birth
    var tob: String // Time of birth
    var weight: String
    var gender: String
    var imgData: Data? // Profile Image Data
    var isNew: Bool

    init(name: String,
         dob: String,
         tob: String,
         weight: String,
         gender: String,
         imageData: Data? = nil,
         isNew: Bool = true) {
        self.name = name
        self.dob = dob
        self.tob = tob
        self.weight = weight
        self.gender = gender
        self.imgData = imageData
        self.isNew = isNew
    }
}
