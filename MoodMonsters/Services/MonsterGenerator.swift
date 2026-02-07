//
//  MonsterGenerator.swift
//  Mood Monsters
//
//  Generates monster definitions from emotion + seed. Each emotion has predefined feature pools.
//

import SwiftUI

enum MonsterGenerator {

    private static let emotionColors: [Emotion: (Color, Color, Color)] = [
        .happy: (Color(red: 1, green: 0.85, blue: 0.4), Color(red: 1, green: 0.6, blue: 0.2), Color(red: 1, green: 0.9, blue: 0.6)),
        .sad: (Color(red: 0.5, green: 0.6, blue: 0.9), Color(red: 0.4, green: 0.5, blue: 0.8), Color(red: 0.7, green: 0.8, blue: 0.95)),
        .angry: (Color(red: 0.9, green: 0.3, blue: 0.25), Color(red: 0.6, green: 0.15, blue: 0.15), Color(red: 1, green: 0.5, blue: 0.4)),
        .excited: (Color(red: 1, green: 0.4, blue: 0.6), Color(red: 0.9, green: 0.2, blue: 0.5), Color(red: 1, green: 0.8, blue: 0.2)),
        .scared: (Color(red: 0.6, green: 0.5, blue: 0.8), Color(red: 0.4, green: 0.3, blue: 0.6), Color(red: 0.8, green: 0.7, blue: 0.95)),
        .calm: (Color(red: 0.5, green: 0.85, blue: 0.7), Color(red: 0.3, green: 0.6, blue: 0.5), Color(red: 0.8, green: 0.95, blue: 0.85)),
        .silly: (Color(red: 0.9, green: 0.5, blue: 1), Color(red: 0.6, green: 0.3, blue: 0.9), Color(red: 1, green: 0.8, blue: 0.4))
    ]

    private static let emotionBodies: [Emotion: [BodyShape]] = [
        .happy: [.round, .blobby],
        .sad: [.blobby, .round, .tall],
        .angry: [.spiky, .round],
        .excited: [.round, .blobby, .tiny],
        .scared: [.tiny, .blobby, .round],
        .calm: [.round, .tall, .blobby],
        .silly: [.blobby, .round, .tiny]
    ]

    private static let emotionEyes: [Emotion: [EyeStyle]] = [
        .happy: [.big, .wide],
        .sad: [.sleepy, .tiny],
        .angry: [.wide, .big],
        .excited: [.wide, .big, .manyEyes],
        .scared: [.wide, .big, .oneEye],
        .calm: [.sleepy, .tiny],
        .silly: [.manyEyes, .oneEye, .big]
    ]

    private static let emotionMouths: [Emotion: [MouthStyle]] = [
        .happy: [.smile, .huge],
        .sad: [.frown, .tiny],
        .angry: [.zigzag, .frown],
        .excited: [.huge, .smile],
        .scared: [.tiny, .zigzag],
        .calm: [.smile, .tiny],
        .silly: [.huge, .zigzag, .smile]
    ]

    private static let emotionAccessories: [Emotion: [Accessory]] = [
        .happy: [.antennae, .none, .wings],
        .sad: [.none, .tentacles],
        .angry: [.horns, .none],
        .excited: [.wings, .antennae, .none],
        .scared: [.tentacles, .none],
        .calm: [.wings, .none],
        .silly: [.antennae, .horns, .none]
    ]

    /// Generate a new monster from emotion. Seed = emotion hash + timestamp for variety.
    static func generate(emotion: Emotion, seed: UInt64? = nil) -> MonsterDefinition {
        let s = seed ?? (UInt64(emotion.rawValue.hashValue) &+ UInt64(Date().timeIntervalSince1970 * 1000))
        var rng = SeededRandomNumberGenerator(seed: s)

        let colors = emotionColors[emotion] ?? (Color.gray, Color.gray.opacity(0.8), Color.white)
        let bodyPool = emotionBodies[emotion] ?? BodyShape.allCases
        let eyePool = emotionEyes[emotion] ?? EyeStyle.allCases
        let mouthPool = emotionMouths[emotion] ?? MouthStyle.allCases
        let accessoryPool = emotionAccessories[emotion] ?? [.none]

        return MonsterDefinition(
            emotion: emotion,
            bodyShape: bodyPool.randomElement(using: &rng) ?? .round,
            eyeStyle: eyePool.randomElement(using: &rng) ?? .big,
            mouthStyle: mouthPool.randomElement(using: &rng) ?? .smile,
            colors: MonsterColors.from(primary: colors.0, secondary: colors.1, accent: colors.2),
            accessory: accessoryPool.randomElement(using: &rng) ?? .none,
            seed: s
        )
    }

    /// Randomize all features keeping the same emotion; new seed.
    static func randomize(emotion: Emotion) -> MonsterDefinition {
        generate(emotion: emotion, seed: nil)
    }
}

// Seeded RNG for reproducible but varied monsters
struct SeededRandomNumberGenerator: RandomNumberGenerator {
    private var state: UInt64
    init(seed: UInt64) { state = seed }
    mutating func next() -> UInt64 {
        state = state &* 6364136223846793005 &+ 1442695040888963407
        return state
    }
}

extension MonsterGenerator {
    static func accessoryPool(for emotion: Emotion) -> [Accessory] {
        emotionAccessories[emotion] ?? [.none]
    }
}
