//
//  EditProfileView.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 16/8/25.
//

import SwiftUI
import SwiftData

struct EditProfileView: View {
    @State private var selectedDate = Date()
    @State private var selectedTime = Date()
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) private var context
    var profileTask: ProfileDataModel
    @State var profileImg: UIImage?
    @State private var babyProfile: BabyProfile = BabyProfile(name: "",
                                                              gender: "",
                                                              dob: "",
                                                              bornTime: "",
                                                              weight: "")    
    var body: some View {
        ZStack {
            Image.editProfileBg
                .resizable()
                .aspectRatio(contentMode: .fill)
                .ignoresSafeArea()
            HStack {
                Spacer()
                    .frame(width: 30)
                VStack {
                    ImagePickerView(selectedImage: $profileImg)
                    ProfileItemView(name: ProfileConstant.name, placeholder: ProfileConstant.namePlaceholder, value: $babyProfile.name)
                    GenderRadioButtonView(selectedOption: $babyProfile.gender)
                    ProfileItemView(name: ProfileConstant.babyWeight, placeholder: ProfileConstant.weightPlaceholder, value: $babyProfile.weight)
                    DatePicker(selection: $selectedDate, displayedComponents: [.date]) {
                        Text(ProfileConstant.dob)
                            .foregroundColor(AppColors.espressoBrown)
                    }
                    Spacer()
                        .frame(height: 25)
                    DatePicker(selection: $selectedTime, displayedComponents: [.hourAndMinute]) {
                        Text(ProfileConstant.tob)
                            .foregroundColor(AppColors.espressoBrown)
                    }
                    Spacer()
                        .frame(height: 25)
                    
                    //Save Button
                    Button(action: {
                        //Save Changes to SwiftData and dismiss
                        saveData()
                        dismiss()
                    }) {
                        Text(ProfileConstant.save)
                            .frame(width: 100, height: 50)
                            .background(AppColors.espressoBrown.opacity(0.5))
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    
                }
                .frame(maxWidth: .infinity, alignment: .center)
                Spacer()
                    .frame(width: 30)
            }
        }
        .onAppear() {
            populateSavedData()
        }
        .navigationTitle(NavigationTitle.editProfile)
        .navigationBarTitleDisplayMode(.inline)
    }
    
    func populateSavedData() {
        babyProfile.name = profileTask.name
        babyProfile.gender = profileTask.gender
        babyProfile.dob = profileTask.dob
        babyProfile.bornTime = profileTask.tob
        babyProfile.weight = profileTask.weight
        selectedDate = TrackerUtils.parseDateFromString(profileTask.dob) ?? Date()
        selectedTime = TrackerUtils.parseTimeFrom12Hour(profileTask.tob) ?? Date()
        
        if let imgData = profileTask.imgData, let image = UIImage(data: imgData) {
            profileImg = image
        }
    }
    
    func saveData() {
        profileTask.name = babyProfile.name
        profileTask.dob = TrackerUtils.getFormattedDate(selectedDate)
        profileTask.tob = TrackerUtils.formatTimeTo12Hour(selectedTime)
        profileTask.weight = babyProfile.weight
        profileTask.gender = babyProfile.gender
        if let img = profileImg, let imgData = TrackerUtils.imageToData(img) {
            profileTask.imgData = imgData
        }
        
        if profileTask.isNew {
            profileTask.isNew = false
            context.insert(profileTask)
        }
        try? context.save()
    }
}

struct ProfileItemView: View {
    let name: String
    let placeholder: String
    @Binding var value: String
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(name)
                .foregroundColor(AppColors.espressoBrown)
            TextField(placeholder, text: $value)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            Spacer()
                .frame(height: 25)
        }
    }
}

//MARK: Gender Radio Button
struct GenderRadioButtonView: View {
    let options = [ProfileConstant.male, ProfileConstant.female]
    @Binding var selectedOption: String
    
    var body: some View {
        VStack {
            HStack {
                Text(ProfileConstant.gender)
                    .foregroundColor(AppColors.espressoBrown)
                Spacer()
            }
            HStack {
                ForEach(options, id: \.self) { option in
                    RadioButton(
                        label: option,
                        isSelected: selectedOption == option,
                        addSpacer: option == ProfileConstant.male
                    ) {
                        selectedOption = option
                    }
                }
            }
            Spacer()
                .frame(height: 25)
        }
    }
}

struct RadioButton: View {
    let label: String
    let isSelected: Bool
    let addSpacer: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: isSelected ? AssetNames.filledCircle : AssetNames.circle)
                    .foregroundColor(isSelected ? AppColors.camelBrown : .gray)
                Text(label)
                    .foregroundColor(.primary)
                if addSpacer {
                    Spacer()
                }
            }
            .padding(.vertical, 4)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

//MARK: Baby Image Picker
struct ImagePickerView: View {
    @Binding var selectedImage: UIImage?
    @State private var showImagePicker = false

    var body: some View {
        VStack {
            if let image = selectedImage {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 150, height: 150)
                    .clipShape(Circle())
            } else {
                Rectangle()
                    .fill(Color.gray.opacity(0.2))
                    .frame(width: 100, height: 100)
                    .overlay(Text(ProfileConstant.noImgSelected))
            }

            Button(ProfileConstant.chooseBabyImg) {
                showImagePicker = true
            }
            .foregroundColor(AppColors.espressoBrown)
            .padding()
        }
        .sheet(isPresented: $showImagePicker) {
            ImagePicker(selectedImage: $selectedImage)
        }
        .padding()
    }
}
