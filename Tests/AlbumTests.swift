@testable import Postmarked
import XCTest

final class AlbumTests: XCTestCase {
    private let suite = UUID().uuidString

    override func tearDown() {
        UserDefaults(suiteName: suite)?.removePersistentDomain(forName: suite)
        super.tearDown()
    }

    func testSavedCardsFollowTheirIDAfterReordering() throws {
        let cards = try Postcard.load()
        let favorite = try XCTUnwrap(cards.first)
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        var album = Album(cards: cards, defaults: defaults)
        album.toggle(favorite)

        let reopened = Album(cards: cards.reversed(), defaults: defaults)
        XCTAssertEqual(reopened.cards(savedOnly: true), [favorite])
        XCTAssertEqual(reopened.cards(savedOnly: false), cards.reversed())
    }

    func testRemovingTheLastFavoriteLeavesAllCardsAvailable() throws {
        let cards = try Postcard.load()
        let card = try XCTUnwrap(cards.last)
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        var album = Album(cards: cards, defaults: defaults)
        album.toggle(card)
        album.toggle(card)
        let reopened = Album(cards: cards, defaults: defaults)
        XCTAssertTrue(reopened.cards(savedOnly: true).isEmpty)
        XCTAssertEqual(reopened.cards(savedOnly: false), cards)
    }

    func testReusingACellClearsItsSelection() throws {
        let cell = PostcardCell(frame: .zero)
        let cards = try Postcard.load()
        try cell.show(XCTUnwrap(cards.first), saved: true)
        XCTAssertTrue(cell.accessibilityTraits.contains(.selected))
        let last = try XCTUnwrap(cards.last)
        cell.show(last, saved: false)
        XCTAssertFalse(cell.accessibilityTraits.contains(.selected))
        XCTAssertEqual(cell.accessibilityLabel, last.city + ", " + last.country)
    }
}
