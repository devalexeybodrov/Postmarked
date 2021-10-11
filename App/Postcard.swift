import Foundation

struct Postcard: Codable, Equatable {
    enum Scene: String, Codable {
        case harbor, peaks, dunes, hills, islands, cliffs
    }

    let id: String
    let city: String
    let country: String
    let scene: Scene

    static func load(from bundle: Bundle = .main) throws -> [Postcard] {
        guard let url = bundle.url(forResource: "Postcards", withExtension: "json") else {
            throw CocoaError(.fileNoSuchFile)
        }
        return try JSONDecoder().decode([Postcard].self, from: Data(contentsOf: url))
    }
}
