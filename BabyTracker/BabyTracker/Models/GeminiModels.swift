//
//  GeminiModels.swift
//  BabyTracker
//
//  Created by Nabeesath Shaheen on 8/12/26.
//

import Foundation

// MARK: - Request Model

struct GeminiRequest: Encodable {
    
    let contents: [Content]

    struct Content: Encodable {
        let parts: [Part]
    }

    struct Part: Encodable {
        let text: String
    }
}

// MARK: - Response Model

struct GeminiResponse: Decodable {
    
    let candidates: [Candidate]

    struct Candidate: Decodable {
        let content: Content
    }

    struct Content: Decodable {
        let parts: [Part]
    }

    struct Part: Decodable {
        let text: String?
    }
}
