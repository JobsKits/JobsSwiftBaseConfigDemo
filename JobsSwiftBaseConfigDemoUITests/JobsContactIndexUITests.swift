//
//  JobsContactIndexUITests.swift
//  JobsSwiftBaseConfigDemoUITests
//
//  Created by Jobs on 2026年11月28日，星期六.
//

import XCTest

final class JobsContactIndexUITests: XCTestCase {
    @MainActor
    func testDraggingIndexLocatesContactGroupAndDismissesIndicator() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "JobsContactIndexDemoVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launchEnvironment["JOBS_HOSTED_TESTS"] = "1"
        app.launch()
        defer { app.terminate() }

        let list = app.tables["indexedContacts.list"]
        let rail = app.descendants(matching: .any).matching(identifier: "indexedContacts.index").firstMatch
        XCTAssertTrue(rail.waitForExistence(timeout: 15), app.debugDescription)
        XCTAssertGreaterThan(rail.frame.minY - list.frame.minY, 24)
        XCTAssertEqual(rail.frame.midY, list.frame.midY, accuracy: 2)
        let alice = list.cells.containing(.staticText, identifier: "Alice Lin").firstMatch
        XCTAssertTrue(alice.isHittable)
        alice.coordinate(withNormalizedOffset: CGVector(dx: 0.09, dy: 0.5)).tap()
        XCTAssertTrue(app.buttons["Alice Lin"].waitForExistence(timeout: 2))

        let initial = rail.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5 / 27))
        let destination = rail.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 16.5 / 27))
        initial.tap()
        XCTAssertEqual(rail.value as? String, "A")
        XCTAssertTrue(alice.isHittable)
        initial.press(forDuration: 0.1, thenDragTo: destination)
        let located = list.cells.containing(.staticText, identifier: "Quentin Jin").firstMatch
        XCTAssertTrue(located.isHittable)
        XCTAssertEqual(rail.value as? String, "Q")
        XCTAssertFalse(app.staticTexts["indexedContacts.indicator"].exists)

        rail.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 26.5 / 27)).tap()
        XCTAssertTrue(list.cells.containing(.staticText, identifier: "123 Studio").firstMatch.isHittable)
        XCTAssertTrue(list.cells.containing(.staticText, identifier: "👩🏽‍💻 Studio").firstMatch.isHittable)
        XCTAssertEqual(rail.value as? String, "#")
    }
}
