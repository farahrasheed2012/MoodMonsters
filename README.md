# Mood Monsters

A friendly iOS app that turns your emotions into unique, procedural monsters.

## Features

- **7 emotions:** Happy, Sad, Angry, Excited, Scared, Calm, Silly
- **Procedural monsters:** Each emotion uses its own pools for:
  - Body shape (round, spiky, blobby, tall, tiny)
  - Eyes (big, tiny, one eye, many eyes, sleepy, wide)
  - Mouth (smile, frown, zigzag, tiny, huge)
  - Color scheme and accessories (horns, antennae, wings, tentacles)
- **Tap to randomize** monster features
- **Name your monster** and **save to gallery**
- **Gallery** – 3-column grid of all saved monsters
- **Share** – export monster as image
- **Animations** – idle breathing and blinking eyes
- **Light & dark mode** – uses system colors

## Tech

- SwiftUI, iOS 15+
- Codable + FileManager for persistence
- SwiftUI shapes for drawing monsters
- View snapshot to UIImage for sharing

## Run in Xcode

1. Open `MoodMonsters.xcodeproj` in Xcode.
2. Select the **Mood Monsters** scheme and a simulator or device.
3. Set your **Team** under Signing & Capabilities.
4. Press **Run** (⌘R).

## Project structure

```
MoodMonsters/
├── MoodMonstersApp.swift
├── ContentView.swift
├── Models/
│   ├── Emotion.swift
│   └── MonsterFeatures.swift
├── Services/
│   ├── MonsterGenerator.swift
│   └── MonsterStorage.swift
├── Views/
│   ├── EmotionSelectionView.swift
│   ├── MonsterView.swift
│   ├── MonsterDisplayView.swift
│   └── GalleryView.swift
├── Utilities/
│   └── ViewSnapshot.swift
├── Assets.xcassets
└── Info.plist
```
