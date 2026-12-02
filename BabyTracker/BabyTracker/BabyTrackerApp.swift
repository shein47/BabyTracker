//
//  BabyTrackerApp.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 14/8/25.
//

import SwiftUI
import SwiftData

@main
struct BabyTrackerApp: App {

    var body: some Scene {
        WindowGroup {
            DashboardView()
        }
        .modelContainer(for: [ProfileDataModel.self,
                              BabyGrowthModel.self,
                              BabyJournelModel.self])
    }
}
