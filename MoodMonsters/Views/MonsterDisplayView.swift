//
//  MonsterDisplayView.swift
//  Mood Monsters
//
//  Show monster, name it, tap to randomize, save, share.
//

import SwiftUI

struct MonsterDisplayView: View {
    @State var definition: MonsterDefinition
    @State var name: String = ""
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var storage: MonsterStorage

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    Text("Your \(definition.emotion.displayName) Monster")
                        .font(.headline)
                        .foregroundColor(.secondary)

                    MonsterView(definition: definition, size: 220, showBackground: true)
                        .onTapGesture {
                            withAnimation(.spring(response: 0.4)) {
                                definition = MonsterGenerator.randomize(emotion: definition.emotion)
                            }
                        }
                        .accessibilityHint("Double tap to randomize features")

                    Text("Tap monster to randomize!")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    TextField("Name your monster", text: $name)
                        .textFieldStyle(.roundedBorder)
                        .padding(.horizontal, 24)
                        .frame(maxWidth: 320)

                    HStack(spacing: 16) {
                        Button(action: saveMonster) {
                            Label("Save to Gallery", systemImage: "heart.circle.fill")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.accentColor)
                                .foregroundColor(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        .buttonStyle(.plain)

                        Button(action: shareMonster) {
                            Label("Share", systemImage: "square.and.arrow.up")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(.secondarySystemFill))
                                .foregroundColor(.primary)
                                .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 24)
                }
                .padding(.vertical, 20)
            }
            .background(Color(.systemBackground))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }

    private func saveMonster() {
        let saved = SavedMonster(name: name.isEmpty ? "\(definition.emotion.displayName) Monster" : name, definition: definition)
        storage.save(saved)
        dismiss()
    }

    private func shareMonster() {
        let view = MonsterView(definition: definition, size: 300, showBackground: true)
        if let image = view.snapshot() {
            let av = UIActivityViewController(activityItems: [image], applicationActivities: nil)
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let root = windowScene.windows.first?.rootViewController {
                root.present(av, animated: true)
            }
        }
    }
}
