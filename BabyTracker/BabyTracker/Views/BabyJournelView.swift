//
//  BabyJournelView.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 15/10/26.
//

import SwiftUI
import SwiftData

struct BabyJournelView: View {
    
    @Query private var journels: [BabyJournelModel] = []
    @State private var showAddJournelForm = false
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        ZStack {
            ScrollView {
                LazyVStack(spacing: 8) {
                    ForEach(journels, id: \.self) { journal in
                        JournelCardView(journelModel: journal) {
                                modelContext.delete(journal)
                            }
                    }
                }
            }.background(AppColors.journwlBg)
        }.sheet(isPresented: $showAddJournelForm) {
            JournelInputView()
        }.navigationTitle("All About You...")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing, content: {
                    Button(action: {
                        print("bar button tapped")
                        showAddJournelForm = true
                    }, label:  {
                        Image(systemName: "plus")
                    })
                })
            }
    }
    
}

struct JournelCardView: View {
    
    let journelModel: BabyJournelModel
    let onDelete: () -> Void
    @State private var showDeleteAlert = false
    
    var body: some View {
        HStack {
            if let imageData = journelModel.imageData,
               let uiImage = UIImage(data: imageData) {
                
                Image(uiImage: uiImage)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(maxHeight: .infinity)
                    .frame(width: 120)
                    .clipped()
            } else {
                Image(systemName: "photo")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(maxHeight: .infinity)
                    .frame(width: 120)
                    .clipped()
            }
            VStack(alignment: .leading) {
                Spacer()
                Text(journelModel.title)
                    .foregroundStyle(AppColors.c3)
                    .fontWeight(.bold)
                    .lineLimit(nil)
                Spacer()
                    .frame(height: 10)
                Text(journelModel.content)
                    .foregroundStyle(AppColors.c2)
                    .font(.system(size: 16))
                    .lineLimit(nil)
                Spacer()
            }
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .frame(height: 150)
        .background(AppColors.journelCardBg)
        .cornerRadius(10)
        .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 3)
        .padding(.horizontal, 15)
        .padding(.vertical, 5)
        .onLongPressGesture {
            showDeleteAlert = true
        }
        .alert("Delete Journal?", isPresented: $showDeleteAlert) {
            
            Button("Delete", role: .destructive) {
                onDelete()
            }
            
            Button("Cancel", role: .cancel) {
                showDeleteAlert = false
            }
            
        } message: {
            Text("Are you sure you want to delete this journal?")
        }
    }
}

struct JournelInputView: View {
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    
    @State var journelImage: UIImage?
    @State private var journelTitle = ""
    @State private var journelContent = ""
    
    var body: some View {
        Form {
            Section("Journel Image") {
                ImagePickerView(selectedImage: $journelImage)
            }
            Section("Journel Info") {
                TextField("Journel Title", text: $journelTitle)
                TextField("Journel Content", text: $journelContent)
            }
            Section {
                Button("Save") {
                    saveData()
                }
                .disabled(journelTitle.isEmpty || journelContent.isEmpty || journelImage == nil)
            }
        }
        .navigationTitle("Add Journel")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
    }
    
    private func saveData() {
        if let img = journelImage, let imgData = TrackerUtils.imageToData(img) {
            let journelData = BabyJournelModel(data: imgData, title: journelTitle, content: journelContent, date: Date())
            context.insert(journelData)
        }
        dismiss()
    }
}
