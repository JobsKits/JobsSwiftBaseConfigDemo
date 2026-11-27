//
//  JobsAvatarHistoryUITests.swift
//  JobsSwiftBaseConfigDemoUITests
//
//  Created by Jobs on 2026年11月26日，星期四.
//

import XCTest

final class JobsAvatarHistoryUITests: XCTestCase {
    @MainActor
    func testPullSwipeDeleteAndCollapse() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route", "JobsAvatarHistoryDemoVC", "-AppleLanguages", "(zh-Hans)"]
        app.launch()
        let table = app.tables["jobs.avatarHistory.demoTable"]
        let editAvatar = app.buttons["jobs.avatarHistory.edit"]
        XCTAssertTrue(editAvatar.waitForExistence(timeout: 20))

        let start = table.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.25))
        let end = table.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.89))
        start.press(forDuration: 0.10, thenDragTo: end)
        let gallery = app.collectionViews["jobs.avatarHistory.gallery"]
        XCTAssertTrue(gallery.waitForExistence(timeout: 5))

        let firstPhoto = gallery.cells["jobs.avatarHistory.image.leaf.fill"]
        XCTAssertTrue(firstPhoto.isHittable)
        gallery.swipeLeft()
        let oldPhoto = gallery.cells["jobs.avatarHistory.image.moon.stars.fill"]
        let hittable = NSPredicate(format: "hittable == true")
        expectation(for: hittable, evaluatedWith: oldPhoto)
        waitForExpectations(timeout: 4)
        oldPhoto.press(forDuration: 0.7)
        let delete = app.buttons.matching(NSPredicate(format: "label IN %@", ["删除", "Delete"])).firstMatch
        XCTAssertTrue(delete.waitForExistence(timeout: 4))
        XCTAssertTrue(oldPhoto.exists)
        delete.tap()
        XCTAssertTrue(oldPhoto.waitForNonExistence(timeout: 5))

        table.cells["jobs.avatarHistory.demoCollapse"].tap()
        XCTAssertTrue(editAvatar.waitForExistence(timeout: 5))
        XCTAssertFalse(gallery.isHittable)

        start.press(forDuration: 0.10, thenDragTo: end)
        XCTAssertTrue(gallery.waitForExistence(timeout: 5))
        let modestLift = table.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.85))
        end.press(forDuration: 0.10, thenDragTo: modestLift)
        XCTAssertTrue(gallery.isHittable)
        XCTAssertFalse(editAvatar.isHittable)

        end.press(forDuration: 0.10, thenDragTo: start)
        XCTAssertTrue(editAvatar.waitForExistence(timeout: 5))
        XCTAssertFalse(gallery.isHittable)
        start.press(forDuration: 0.10, thenDragTo: end)
        XCTAssertTrue(gallery.cells["jobs.avatarHistory.image.sun.max.fill"].waitForExistence(timeout: 5))
        XCTAssertFalse(gallery.cells["jobs.avatarHistory.image.leaf.fill"].exists)
    }
}
