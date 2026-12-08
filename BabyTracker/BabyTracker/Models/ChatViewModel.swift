//
//  ChatViewModel.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 8/12/26.
//

import Foundation
import Combine

@MainActor
final class ChatViewModel: ObservableObject {

    @Published var answer: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let service: GeminiAIService

    // Dependency Injection
    init(service: GeminiAIService = GeminiAIService()) {
        self.service = service
    }

    func askQuestion(_ question: String) async {

        guard !question.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return
        }

        isLoading = true
        errorMessage = nil
        answer = ""

        do {
            let response = try await service.generateAnswer(for: question)
            answer = response
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }
}
