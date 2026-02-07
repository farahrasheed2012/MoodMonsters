//
//  ContentView.swift
//  Mood Monsters
//
//  Root: emotion picker, create monster, or open gallery.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var storage = MonsterStorage.shared
    @State private var selectedEmotion: Emotion?
    @State private var showGallery = false

    var body: some View {
        TabView {
            EmotionSelectionView { emotion in
                selectedEmotion = emotion
            }
            .sheet(item: $selectedEmotion) { emotion in
                let def = MonsterGenerator.generate(emotion: emotion)
                MonsterDisplayView(definition: def)
                    .environmentObject(storage)
            }
            .tabItem {
                Label("Create", systemImage: "plus.circle.fill")
            }

            GalleryView()
                .environmentObject(storage)
                .tabItem {
                    Label("Gallery", systemImage: "photo.on.rectangle.angled")
                }
        }
        .tint(.purple)
    }
}
