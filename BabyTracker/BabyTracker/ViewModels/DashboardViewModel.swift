//
//  DashboardViewModel.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 15/8/25.
//

import Foundation
import SwiftUI

class DashboardViewModel {
    
    func getDetailView(for index: Int) -> some View {
        switch index {
        case 1:
            return ProfileView()
//        case 2:
//            return
//        case 3:
//            return
//        case 4:
//            return
        default:
            return ProfileView()
        }
    }
}
