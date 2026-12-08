//
//  GeminiAIService.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 8/12/26.
//

import Foundation

final class GeminiAIService {

    private let apiKey: String

    init() {
        guard let key = Bundle.main.object(
            forInfoDictionaryKey: "GEMINI_API_KEY"
        ) as? String, !key.isEmpty else {
            fatalError("Gemini API key is missing")
        }

        self.apiKey = key
    }
    
    
    func generateAnswer(for question: String) async throws -> String {

        let url = URL(string:
            "https://generativelanguage.googleapis.com/v1beta/models/gemini-3.8-flash:generateContent"
        )!

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(apiKey, forHTTPHeaderField: "x-goog-api-key")

        let prompt = """
        You are a helpful baby-care assistant.
        Answer baby-related questions in simple, friendly language.

        Important safety guidelines:
        - Do not diagnose medical conditions.
        - Do not prescribe medication or dosages.
        - For concerning symptoms, recommend consulting a pediatrician.
        - For emergency symptoms, advise seeking immediate medical attention.
        - Clearly mention when professional medical advice is needed.

        Parent's question: \(question)
        """

        let body = GeminiRequest(
            contents: [
                GeminiRequest.Content(
                    parts: [
                        GeminiRequest.Part(text: prompt)
                    ]
                )
            ]
        )

        request.httpBody = try JSONEncoder().encode(body)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            let errorBody = String(
                   data: data,
                   encoding: .utf8
               ) ?? "Unknown error"

               print("Gemini Status Code: \(httpResponse.statusCode)")
               print("Gemini Error: \(errorBody)")

               throw NSError(
                   domain: "GeminiAPI",
                   code: httpResponse.statusCode,
                   userInfo: [
                       NSLocalizedDescriptionKey: errorBody
                   ]
               )
        }

        let result = try JSONDecoder().decode(
            GeminiResponse.self,
            from: data
        )

        guard let answer = result.candidates.first?.content.parts
            .compactMap({ $0.text })
            .joined(separator: "\n"),
              !answer.isEmpty else {
            throw URLError(.cannotDecodeContentData)
        }

        return answer
    }
}
