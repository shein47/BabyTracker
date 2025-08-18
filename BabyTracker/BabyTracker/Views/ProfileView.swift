//
//  ProfileView.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 15/8/25.
//

import SwiftUI

struct ProfileView: View {
    @State private var navigateToEdit = false
    @State private var babyProfile: BabyProfile = BabyProfile(name: "Nabeesath Shaheen",
                                                              gender: "Female",
                                                              dob: "28/07/1997",
                                                              bornTime: "11:15 pm",
                                                              weight: "2.8 Kg")
    
    var body: some View {
        ZStack {
            Image("profile_bg")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .ignoresSafeArea()
            VStack {
                HStack {
                    Spacer()
                        .frame(height: 2)
                        .background(Color(hex: "#a58971"))
                    Image("baby_bunny")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 150, height: 150)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(Color(hex: "#a58971"), lineWidth: 2))
                    Spacer()
                        .frame(height: 2)
                        .background(Color(hex: "#a58971"))
                }
                Text(babyProfile.name)
                    .font(.system(size: 20, weight: .light, design: .serif))
                    .italic()
                    .foregroundColor(Color(hex: "#5f4c3c"))
                Spacer()
                    .frame(height: 10)
                HStack {
                    Spacer()
                        .frame(width: 40)
                    Button(action: {
                        //MARK: Navigate to edit screen
                        navigateToEdit = true
                    }) {
                        Image("pencil_edit")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    }
                    .frame(width: 50, height: 50)
                    Spacer()
                }
                HStack {
                    Spacer()
                        .frame(width: 40)
                    VStack {
                        ProfileDetailView(name: "Gender:", value: babyProfile.gender)
                        ProfileDetailView(name: "Born Date:", value: babyProfile.dob)
                        ProfileDetailView(name: "Born Time:", value: babyProfile.bornTime)
                        ProfileDetailView(name: "Baby Weight:", value: babyProfile.weight)
                        Spacer()
                            .frame(height: 20)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .background(Color(hex: "#ceccca").opacity(0.7))
                    .cornerRadius(12)
                    Spacer()
                        .frame(width: 40)
                }
                Spacer()
            }
        }
        .navigationTitle(NavigationTitle.profile)
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $navigateToEdit) {
            EditProfileView()
         }
    }
}

struct ProfileDetailView: View {
    let name: String
    let value: String
    
    var body: some View {
        VStack {
            Spacer()
                .frame(height: 20)
            Text(name)
                .font(.system(size: 18, weight: .light, design: .serif))
                .italic()
                .foregroundColor(Color(hex: "#786e65"))
            Text(value)
                .font(.system(size: 16, weight: .light, design: .serif))
                .italic()
                .foregroundColor(Color(hex: "#433d38"))
        }
    }
}

#Preview {
    ProfileView()
}
