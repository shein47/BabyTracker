//
//  DashboardView.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 15/8/25.
//

import SwiftUI

struct DashboardView: View {
    
    @State private var items: [DashboardItem] = []
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    @State private var visibleItems: Set<Int> = []
    
    var body: some View {
        ZStack {
            Image("dashboard_bg")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .ignoresSafeArea()
            VStack {
                Spacer()
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(items) { item in
                        Circle()
                            .fill(Color(hex: "#c1b3a0"))
                            .frame(width: 150, height: 150)
                            .overlay(
                                Text(item.name)
                                    .font(.title3)
                                    .foregroundColor(.white)
                            )
                            .scaleEffect(visibleItems.contains(item.id) ? 1 : 0.6)
                            .opacity(visibleItems.contains(item.id) ? 1 : 0)
                            .animation(
                                .spring(response: 0.4, dampingFraction: 0.6)
                                .delay(Double(item.id) * 0.05),
                                value: visibleItems
                            )
                            .onTapGesture {
                                print("Clicked: \(item.name)")
                            }
                    }
                }
                Spacer()
            }
            .padding([.leading, .trailing], 40)
        }
        .onAppear {
            items = TrackerUtils().loadDashboardItems()
            for item in items {
                DispatchQueue.main.asyncAfter(deadline: .now() + Double(item.id) * 0.05) {
                    visibleItems.insert(item.id)
                }
            }
        }
    }
}

#Preview {
    DashboardView()
}
