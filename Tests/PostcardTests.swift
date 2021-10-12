@testable import Postmarked
import XCTest

final class PostcardTests: XCTestCase {
    func testEveryPostcardHasItsOwnID() throws {
        let cards = try Postcard.load()
        XCTAssertFalse(cards.isEmpty)
        XCTAssertEqual(Set(cards.map(\.id)).count, cards.count)
    }

    func testTheDeckSurvivesARoundTrip() throws {
        let cards = try Postcard.load()
        let data = try JSONEncoder().encode(cards)
        XCTAssertEqual(try JSONDecoder().decode([Postcard].self, from: data), cards)
    }
}
