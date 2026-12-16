import XCTest
@testable import EgoSpaceSwitcher

final class SpaceCardMatchingTests: XCTestCase {
    @MainActor func testIndexFallbackRequiresOtherCardsToMatchInProfileOrder() {
        let profile = BrowserProfile(id: "p", name: "Profile", spaces: [
            BrowserSpace(id: "1", name: "One"), BrowserSpace(id: "6", name: "Two"),
            BrowserSpace(id: "8", name: "Three")
        ])
        XCTAssertEqual(BrowserAccessibility.fallbackCardIndex(spaceID: "6", profile: profile,
                                                              cardNames: ["One", "Renamed", "Three"]), 1)
        XCTAssertNil(BrowserAccessibility.fallbackCardIndex(spaceID: "6", profile: profile,
                                                            cardNames: ["Three", "Renamed", "One"]))
        XCTAssertNil(BrowserAccessibility.fallbackCardIndex(spaceID: "6", profile: profile,
                                                            cardNames: ["One", "Renamed"]))
        XCTAssertNil(BrowserAccessibility.fallbackCardIndex(spaceID: "6", profile: profile,
                                                            cardNames: ["One", nil, "Three"]))
    }

    @MainActor func testIndexFallbackRejectsAmbiguousNamesAndMissingTarget() {
        let profile = BrowserProfile(id: "p", name: "Profile", spaces: [
            BrowserSpace(id: "1", name: "Same"), BrowserSpace(id: "6", name: "Same")
        ])
        XCTAssertNil(BrowserAccessibility.fallbackCardIndex(spaceID: "6", profile: profile,
                                                            cardNames: ["Same", "Same"]))
        XCTAssertNil(BrowserAccessibility.fallbackCardIndex(spaceID: "missing", profile: profile,
                                                            cardNames: ["One", "Two"]))
    }
}
