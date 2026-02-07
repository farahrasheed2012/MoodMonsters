//
//  GalleryView.swift
//  Mood Monsters
//
//  Grid of saved monsters (3 columns). Tap to view/share/delete.
//

import SwiftUI

struct GalleryView: View {
    @EnvironmentObject var storage: MonsterStorage
    @State private var selectedMonster: SavedMonster?

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        NavigationView {
            Group {
                if storage.monsters.isEmpty {
                    VStack(spacing: 16) {
                        Text("No monsters yet!")
                            .font(.title2)
                            .foregroundColor(.secondary)
                        Text("Create one from the home screen.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 12) {
                            ForEach(storage.monsters) { monster in
                                GalleryMonsterCell(monster: monster) {
                                    selectedMonster = monster
                                }
                            }
                        }
                        .padding(16)
                    }
                }
            }
            .background(Color(.systemBackground))
            .navigationTitle("My Monsters")
            .navigationBarTitleDisplayMode(.inline)
            .sheet(item: $selectedMonster) { monster in
                MonsterDetailSheet(monster: monster)
            }
        }
    }
}

struct GalleryMonsterCell: View {
    let monster: SavedMonster
    var onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 6) {
                MonsterView(definition: monster.definition, size: 90, showBackground: false)
                Text(monster.name)
                    .font(.caption)
                    .lineLimit(1)
                    .foregroundColor(.primary)
            }
            .frame(maxWidth: .infinity)
            .padding(8)
            .background(Color(.secondarySystemFill))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }
}

struct MonsterDetailSheet: View {
    let monster: SavedMonster
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var storage: MonsterStorage

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                MonsterView(definition: monster.definition, size: 200, showBackground: true)
                Text(monster.name)
                    .font(.title2)
                    .fontWeight(.semibold)
                HStack(spacing: 20) {
                    Button(action: shareThis) {
                        Label("Share", systemImage: "square.and.arrow.up")
                    }
                    Button(role: .destructive, action: deleteThis) {
                        Label("Delete", systemImage: "trash")
                    }
                }
                .padding()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemBackground))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }

    private func shareThis() {
        let view = MonsterView(definition: monster.definition, size: 300, showBackground: true)
        if let image = view.snapshot() {
            let av = UIActivityViewController(activityItems: [image], applicationActivities: nil)
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let root = windowScene.windows.first?.rootViewController {
                root.present(av, animated: true)
            }
        }
    }

    private func deleteThis() {
        storage.delete(monster)
        dismiss()
    }
}
