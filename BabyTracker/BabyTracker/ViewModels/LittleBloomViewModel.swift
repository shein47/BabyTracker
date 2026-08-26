//
//  LittleBloomViewModel.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 24/8/26.
//

import Foundation
import SwiftData

@MainActor
final class LittleBloomViewModel: ObservableObject {
    
    @Published var monthlyGrowth: [BabyGrowthModel] = []
    
    func saveImage(_ data: Data, for month: Int, modelContext: ModelContext) {
        
        let descriptor = FetchDescriptor<BabyGrowthModel>(
            predicate: #Predicate { growth in
                growth.month == month
            }
        )
        
        do {
            if let existingGrowth = try modelContext.fetch(descriptor).first {
                // Existing month → update
                existingGrowth.imageData = data
                
            } else {
                // First photo for this month → insert
                let newGrowth = BabyGrowthModel(data: data, month: month)
                
                modelContext.insert(newGrowth)
            }
            
            try modelContext.save()
            
        } catch {
            print("Failed to save image: \(error)")
        }
    }
}
