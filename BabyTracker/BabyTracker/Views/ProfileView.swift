//
//  ProfileView.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 15/8/25.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        ZStack {
            Image("profile_bg")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .ignoresSafeArea()
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    ProfileView()
}
