# BabyTracker
Baby Tracker is an iOS application designed to help parents track their baby's growth, record important milestones, and preserve precious childhood memories in one place.

The app provides an easy way to monitor baby development, document memorable moments with photos and notes, and get assistance with baby-related questions through an AI-powered chat assistant integrated with Google Gemini.

## Features

- Growth Tracking: Record your baby's Birth weight and height.

- Milestone Journal: Capture important developmental milestones and memorable moments.

- Photo Memories: Add photos to journal entries to preserve special memories.

- AI Baby Assistant: Get answers to general baby-related questions through an AI-powered chat assistant.

## AI Integration

- The application integrates Google Gemini AI to provide an interactive baby assistant.

Key implementation details:

- Integrated Gemini using REST APIs.

- Used URLSession for network communication.

- Used Codable for request and response serialization.

- Implemented async/await for asynchronous network operations.

- Followed a service-based architecture to handle AI communication.

## Tech Stack

- Language: Swift

- Framework: SwiftUI

- Architecture: MVVM

- Data Persistence: SwiftData

- Networking: URLSession

- Concurrency: Swift Concurrency (async/await)

- AI Integration: Google Gemini API

- Data Handling: Codable

## Screenshots

<p align="center">
  <img src="BabyTracker/BabyTracker/Screenshots/Dashboard.png" width="200" />
  <img src="BabyTracker/BabyTracker/Screenshots/Profile.png" width="200" />
  <img src="BabyTracker/BabyTracker/Screenshots/ProfileEdit.png" width="200" />
  <img src="BabyTracker/BabyTracker/Screenshots/LittleBloomEmpty.png" width="200" />
  <img src="BabyTracker/BabyTracker/Screenshots/LittleBloomAdded.png" width="200" />
  <img src="BabyTracker/BabyTracker/Screenshots/BabyJournel.png" width="200" />
  <img src="BabyTracker/BabyTracker/Screenshots/AIAssistantEmpty.png" width="200" />
  <img src="BabyTracker/BabyTracker/Screenshots/AIAssistantChat.png" width="200" />
</p>

## API Configuration

The AI assistant requires a Google Gemini API key.

