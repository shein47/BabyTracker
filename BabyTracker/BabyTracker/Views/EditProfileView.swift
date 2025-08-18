//
//  EditProfileView.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 16/8/25.
//

import SwiftUI

struct EditProfileView: View {
    @State private var selectedDate = Date()
    @State private var selectedTime = Date()
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ZStack {
            Image("edit_profile_bg")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .ignoresSafeArea()
            HStack {
                Spacer()
                    .frame(width: 20)
                VStack {
                    ImagePickerView()
                    ProfileItemView(name: "Name:", placeholder: "Enter Baby Name")
                    GenderRadioButtonView()
                    ProfileItemView(name: "Baby Weight:", placeholder: "Enter Baby Weight(Kg)")
                    DatePicker(selection: $selectedDate, displayedComponents: [.date]) {
                        Text("Birth Date:")
                            .foregroundColor(Color(hex: "#322820"))
                    }
                    Spacer()
                        .frame(height: 25)
                    DatePicker(selection: $selectedTime, displayedComponents: [.hourAndMinute]) {
                        Text("Birth Time:")
                            .foregroundColor(Color(hex: "#322820"))
                    }
                    Spacer()
                        .frame(height: 25)
                    
                    //Save Button
                    Button(action: {
                        //Save Changes to SwiftData and dismiss
                        dismiss()
                    }) {
                        Text("Save")
                            .frame(width: 100, height: 50)
                            .background(Color(hex: "#322820").opacity(0.5))
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    
                }
                .frame(maxWidth: .infinity, alignment: .center)
                Spacer()
                    .frame(width: 20)
            }
        }
        .navigationTitle(NavigationTitle.editProfile)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    EditProfileView()
}

struct ProfileItemView: View {
    let name: String
    let placeholder: String

    @State private var value: String = ""
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(name)
                .foregroundColor(Color(hex: "#322820"))
            TextField(placeholder, text: $value)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            Spacer()
                .frame(height: 25)
        }
    }
}

//MARK: Gender Radio Button
struct GenderRadioButtonView: View {
    let options = ["Male", "Female"]
    @State private var selectedOption = "Female"
    
    var body: some View {
        VStack {
            HStack {
                Text("Gender:")
                    .foregroundColor(Color(hex: "#322820"))
                Spacer()
            }
            HStack {
                ForEach(options, id: \.self) { option in
                    RadioButton(
                        label: option,
                        isSelected: selectedOption == option,
                        addSpacer: option == "Male"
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
                Image(systemName: isSelected ? "largecircle.fill.circle" : "circle")
                    .foregroundColor(isSelected ? Color(hex: "#9b7c62") : .gray)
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
    @State private var selectedImage: UIImage?
    @State private var showImagePicker = false

    var body: some View {
        VStack {
            if let image = selectedImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 100)
                    .cornerRadius(10)
            } else {
                Rectangle()
                    .fill(Color.gray.opacity(0.2))
                    .frame(width: 100, height: 100)
                    .overlay(Text("No Image Selected"))
            }

            Button("Select Baby Image") {
                showImagePicker = true
            }
            .foregroundColor(Color(hex: "#322820"))
            .padding()
        }
        .sheet(isPresented: $showImagePicker) {
            ImagePicker(selectedImage: $selectedImage)
        }
        .padding()
    }
}
