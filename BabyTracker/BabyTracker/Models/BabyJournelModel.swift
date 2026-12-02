//
//  BabyJournelModel.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 27/11/26.
//

import Foundation

import SwiftData
import SwiftUI

@Model
class BabyJournelModel {
    var imageData: Data?
    var title: String
    var content: String
    var date: Date
    
    init(data: Data? = nil, title: String, content: String, date: Date?) {
        self.imageData = data
        self.title = title
        self.content = content
        self.date = Date()
    }
}
