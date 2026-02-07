//
//  Emotion.swift
//  Mood Monsters
//
//  Seven emotions with emoji and display names.
//

import SwiftUI

enum Emotion: String, CaseIterable, Identifiable, Codable {
    case happy
    case sad
    case angry
    case excited
    case scared
    case calm
    case silly

    var id: String { rawValue }

    var emoji: String {
        switch self {
        case .happy: return "😊"
        case .sad: return "😢"
        case .angry: return "😠"
        case .excited: return "🤩"
        case .scared: return "😨"
        case .calm: return "😌"
        case .silly: return "🤪"
        }
    }

    var displayName: String {
        switch self {
        case .happy: return "Happy"
        case .sad: return "Sad"
        case .angry: return "Angry"
        case .excited: return "Excited"
        case .scared: return "Scared"
        case .calm: return "Calm"
        case .silly: return "Silly"
        }
    }
}
