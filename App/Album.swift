import Foundation

struct Album {
    private let all: [Postcard]
    private let defaults: UserDefaults
    private let key = "savedPostcards"
    private var saved: Set<String>

    init(cards: [Postcard] = [], defaults: UserDefaults = .standard) {
        all = cards
        self.defaults = defaults
        saved = Set(defaults.stringArray(forKey: key) ?? [])
    }

    func cards(savedOnly: Bool) -> [Postcard] {
        savedOnly ? all.filter(contains) : all
    }

    func contains(_ card: Postcard) -> Bool {
        saved.contains(card.id)
    }

    mutating func toggle(_ card: Postcard) {
        if !saved.insert(card.id).inserted {
            saved.remove(card.id)
        }
        defaults.set(saved.sorted(), forKey: key)
    }
}
