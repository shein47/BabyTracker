//
//  ChatView.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 8/12/26.
//

import SwiftUI

struct ChatView: View {

    @StateObject private var viewModel = ChatViewModel()
    @State private var question: String = ""
    @State private var showErrorAlert = false

    var body: some View {

        VStack(spacing: 16) {

            // AI Response Area
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {

                    if viewModel.answer.isEmpty && !viewModel.isLoading {
                        Text("Hello! 👋")
                            .font(.title2)
                            .bold()

                        Text("I'm your AI Baby Assistant. Ask me anything about your baby's growth, feeding, sleep or development.")
                            .foregroundStyle(.secondary)
                    }

                    if viewModel.isLoading {
                        HStack {
                            ProgressView()
                            Text("Thinking...")
                                .foregroundStyle(.secondary)
                        }
                    }

                    if !viewModel.answer.isEmpty {
                        Text("AI Assistant")
                            .font(.headline)

                        Text(viewModel.answer)
                            .textSelection(.enabled)
                    }

//                    if let error = viewModel.errorMessage {
//                        Text(error)
//                            .foregroundStyle(.red)
//                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            }

            // Question Input Area
            HStack(alignment: .bottom, spacing: 10) {

                TextField("Ask a baby-related question...", text: $question, axis: .vertical)
                    .lineLimit(1...4)
                    .textFieldStyle(.roundedBorder)

                Button {
                    let userQuestion = question
                    question = ""

                    Task {
                        await viewModel.askQuestion(userQuestion)
                    }

                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.system(size: 32))
                }
                .disabled(
                    question.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                    || viewModel.isLoading
                )
            }
            .padding()
        }
        .alert(
            "Something went wrong",
            isPresented: Binding(
                get: { viewModel.errorMessage != nil },
                set: { isPresented in
                    if !isPresented {
                        viewModel.errorMessage = nil
                    }
                }
            )
        ) {
            Button("OK", role: .cancel) {
                viewModel.errorMessage = nil
            }
        } message: {
            Text(viewModel.errorMessage ?? "Please try again.")
        }
        .navigationTitle("AI Baby Assistant")
        .navigationBarTitleDisplayMode(.inline)
    }
}
