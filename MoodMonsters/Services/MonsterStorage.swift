//
//  MonsterStorage.swift
//  Mood Monsters
//
//  Persist saved monsters using FileManager + JSON.
//

import Foundation

final class MonsterStorage: ObservableObject {
    static let shared = MonsterStorage()

    @Published private(set) var monsters: [SavedMonster] = []

    private let fileManager = FileManager.default
    private var fileURL: URL {
        let dir = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
        return dir.appendingPathComponent("monsters.json")
    }

    init() {
        load()
    }

    func load() {
        guard fileManager.fileExists(atPath: fileURL.path),
              let data = try? Data(contentsOf: fileURL),
              let decoded = try? JSONDecoder().decode([SavedMonster].self, from: data) else {
            monsters = []
            return
        }
        monsters = decoded.sorted { $0.createdAt > $1.createdAt }
    }

    func save(_ monster: SavedMonster) {
        if let idx = monsters.firstIndex(where: { $0.id == monster.id }) {
            monsters[idx] = monster
        } else {
            monsters.insert(monster, at: 0)
        }
        persist()
    }

    func delete(_ monster: SavedMonster) {
        monsters.removeAll { $0.id == monster.id }
        persist()
    }

    private func persist() {
        guard let data = try? JSONEncoder().encode(monsters) else { return }
        try? data.write(to: fileURL)
    }
}
