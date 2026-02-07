//
//  EmotionSelectionView.swift
//  Mood Monsters
//
//  Big emoji buttons to pick an emotion.
//

import SwiftUI

struct EmotionSelectionView: View {
    var onSelect: (Emotion) -> Void

    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Text("How are you feeling?")
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .padding(.top, 20)

                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(Emotion.allCases) { emotion in
                        Button(action: { onSelect(emotion) }) {
                            VStack(spacing: 8) {
                                Text(emotion.emoji)
                                    .font(.system(size: 56))
                                Text(emotion.displayName)
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .foregroundColor(.primary)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 20)
                            .background(Color(.secondarySystemFill))
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 20)
            }
        }
        .background(Color(.systemBackground))
    }
}
