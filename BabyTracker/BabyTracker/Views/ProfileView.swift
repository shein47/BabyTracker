//
//  ProfileView.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 15/8/25.
//

import SwiftUI
import SwiftData

struct ProfileView: View {
    @Query var profileTask: [ProfileDataModel]
    @State private var navigateToEdit = false
    @State private var profileImg: UIImage = UIImage(named: AssetNames.bunny)!
    @State private var babyProfile: BabyProfile = BabyProfile(name: "-",
                                                              gender: "-",
                                                              dob: "-",
                                                              bornTime: "-",
                                                              weight: "-")
    @Environment(\.modelContext) private var context
    
    var body: some View {
        ZStack {
            Image.profileBg
                .resizable()
                .aspectRatio(contentMode: .fill)
                .ignoresSafeArea()
            VStack {
                HStack {
                    Spacer()
                        .frame(height: 2)
                        .background(AppColors.profileBoundary)
                    Image(uiImage: profileImg)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 150, height: 150)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(AppColors.profileBoundary, lineWidth: 2))
                    Spacer()
                        .frame(height: 2)
                        .background(AppColors.profileBoundary)
                }
                Text(babyProfile.name)
                    .font(.system(size: 20, weight: .light, design: .serif))
                    .italic()
                    .foregroundColor(AppColors.coffeeBrown)
                Spacer()
                    .frame(height: 10)
                HStack {
                    Spacer()
                        .frame(width: 40)
                    Button(action: {
                        //MARK: Navigate to edit screen
                        navigateToEdit = true
                    }) {
                        Image.pencilEdit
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
                        ProfileDetailView(name: ProfileConstant.gender, value: babyProfile.gender)
                        ProfileDetailView(name: ProfileConstant.dob, value: babyProfile.dob)
                        ProfileDetailView(name: ProfileConstant.tob, value: babyProfile.bornTime)
                        ProfileDetailView(name: ProfileConstant.babyWeight, value: babyProfile.weight)
                        Spacer()
                            .frame(height: 20)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .background(AppColors.warmGray.opacity(0.7))
                    .cornerRadius(12)
                    Spacer()
                        .frame(width: 40)
                }
                Spacer()
            }
        }
        .onAppear() {
            readSavedData()
        }
        .navigationTitle(NavigationTitle.profile)
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(isPresented: $navigateToEdit) {
            let task = ProfileDataModel(name: "", dob: "", tob: "", weight: "", gender: "", isNew: true)
            EditProfileView(profileTask: self.profileTask.first ?? task)
         }
    }
    
    func readSavedData() {
        if let task = profileTask.first {
            babyProfile.name = TrackerUtils.getHyphenIfEmptyString(for: task.name)
            babyProfile.gender = TrackerUtils.getHyphenIfEmptyString(for: task.gender)
            babyProfile.dob = TrackerUtils.getHyphenIfEmptyString(for: task.dob)
            babyProfile.bornTime = TrackerUtils.getHyphenIfEmptyString(for: task.tob)
            babyProfile.weight = TrackerUtils.getHyphenIfEmptyString(for: task.weight)
            if let imgData = task.imgData, let image = UIImage(data: imgData) {
                profileImg = image
            }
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
                .foregroundColor(AppColors.ashBrown)
            Text(value)
                .font(.system(size: 16, weight: .light, design: .serif))
                .italic()
                .foregroundColor(AppColors.charcoalBrown)
        }
    }
}

#Preview {
    ProfileView()
}
