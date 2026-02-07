//
//  MonsterFeatures.swift
//  Mood Monsters
//
//  Procedural monster parts: body, eyes, mouth, colors, accessories. All Codable for persistence.
//

import SwiftUI

// MARK: - Body shape

enum BodyShape: String, CaseIterable, Codable {
    case round
    case spiky
    case blobby
    case tall
    case tiny
}

// MARK: - Eye style

enum EyeStyle: String, CaseIterable, Codable {
    case big
    case tiny
    case oneEye
    case manyEyes
    case sleepy
    case wide
}

// MARK: - Mouth style

enum MouthStyle: String, CaseIterable, Codable {
    case smile
    case frown
    case zigzag
    case tiny
    case huge
}

// MARK: - Accessory

enum Accessory: String, CaseIterable, Codable {
    case horns
    case antennae
    case wings
    case tentacles
    case none
}

// MARK: - Color scheme (stored as hex for Codable)

struct MonsterColors: Codable, Equatable {
    var primary: String   // hex
    var secondary: String
    var accent: String

    static func from(primary: Color, secondary: Color, accent: Color) -> MonsterColors {
        MonsterColors(
            primary: primary.toHex(),
            secondary: secondary.toHex(),
            accent: accent.toHex()
        )
    }

    var primaryColor: Color { Color(hex: primary) }
    var secondaryColor: Color { Color(hex: secondary) }
    var accentColor: Color { Color(hex: accent) }
}

// MARK: - Full monster definition (for generation + display)

struct MonsterDefinition: Codable, Equatable {
    var emotion: Emotion
    var bodyShape: BodyShape
    var eyeStyle: EyeStyle
    var mouthStyle: MouthStyle
    var colors: MonsterColors
    var accessory: Accessory
    var seed: UInt64
}

// MARK: - Saved monster (with name and date)

struct SavedMonster: Identifiable, Codable, Equatable {
    var id: UUID
    var name: String
    var definition: MonsterDefinition
    var createdAt: Date

    init(id: UUID = UUID(), name: String, definition: MonsterDefinition, createdAt: Date = Date()) {
        self.id = id
        self.name = name.isEmpty ? "Unnamed Monster" : name
        self.definition = definition
        self.createdAt = createdAt
    }
}

// MARK: - Color hex helpers

extension Color {
    func toHex() -> String {
        let uic = UIColor(self)
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        uic.getRed(&r, green: &g, blue: &b, alpha: &a)
        return String(format: "#%02X%02X%02X", Int(r * 255), Int(g * 255), Int(b * 255))
    }

    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default: (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
