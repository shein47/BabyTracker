//
//  DashboardViewModel.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 15/8/25.
//

import Foundation
import SwiftUI

class DashboardViewModel {
    @ViewBuilder
    func getDetailView(for index: Int) -> some View {
        switch index {
        case 1:
            ProfileView()
        case 2:
            LittleBloomView()
        case 3:
            BabyJournelView()
//        case 4:
//            return
        default:
            ProfileView()
        }
    }
}
