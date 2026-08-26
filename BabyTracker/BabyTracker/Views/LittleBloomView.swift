//
//  LittleBloomView.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 19/5/26.
//

import SwiftUI
import PhotosUI
import SwiftData

// MARK: - Cell
struct BabyGrowthCell: View {
    
    let monthlyGrowth: BabyGrowthModel
    @State private var selectedItem: PhotosPickerItem?
    let onImageSelected: (Data) -> Void
    
    var body: some View {
        VStack(spacing: 8) {
            PhotosPicker(
                selection: $selectedItem,
                matching: .images
            ) {
                if let imageData = monthlyGrowth.imageData,
                   let uiImage = UIImage(data: imageData) {
                    
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 120, height: 150)
                        .clipped()
                        .cornerRadius(5)
                    
                } else {
                    Image.babyPlaceholder
                        .resizable()
                        .scaledToFill()
                        .frame(width: 120, height: 150)
                        .clipped()
                        .cornerRadius(5)
                }
            }.onChange(of: selectedItem) { _, newItem in
                Task {
                    if let data = try? await newItem?.loadTransferable(type: Data.self) {
                        //monthlyGrowth.imageData = data
                        onImageSelected(data)
                    }
                }
            }
            Text(monthlyGrowth.month == 1 ? "\(monthlyGrowth.month) month" : "\(monthlyGrowth.month) months")
                .frame(width: 120, height: 20)
                .foregroundStyle(AppColors.coffeeBrown)
            
        }   .frame(maxWidth: .infinity)
            .frame(height: 220)
            .background(Color.gray.opacity(0.45))
            .cornerRadius(12)
    }
}

struct LittleBloomView: View {
    
    @StateObject private var viewModel = LittleBloomViewModel()
    @Environment(\.modelContext) private var modelContext
    @Query private var growthRecords: [BabyGrowthModel]
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        ZStack {
            Image.littleBloomBg
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .opacity(0.35)
            
            ScrollView {
                LazyVGrid(columns: columns, spacing: 8) {
                    
                    ForEach(1...12, id: \.self) { month in

                        let growth = growthRecords.first {
                            $0.month == month
                        }
                    
                        BabyGrowthCell(monthlyGrowth: growth ?? BabyGrowthModel(month: month), onImageSelected: { data in
                            viewModel.saveImage(
                                data,
                                for: month,
                                modelContext: modelContext
                            )
                        })
                    }
                }
                .padding()
            }
        }.navigationTitle(NavigationTitle.littleBloom).navigationBarTitleDisplayMode(.inline)
    }
}

