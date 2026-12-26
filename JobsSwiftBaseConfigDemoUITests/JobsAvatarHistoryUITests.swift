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
        app.launchArguments = ["--jobs-coverage-route",
                               "JobsAvatarHistoryDemoVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launch()
        let table = app.tables["jobs.avatarHistory.demoTable"]
        let editAvatar = app.buttons["jobs.avatarHistory.edit"]
        XCTAssertTrue(editAvatar.waitForExistence(timeout: 20))
        XCTAssertFalse(table.cells["jobs.avatarHistory.demoEdit"].exists)
        XCTAssertFalse(table.cells["jobs.avatarHistory.demoCollapse"].exists)
        XCTAssertFalse(app.buttons.containing(.staticText, identifier: "暂无数据").firstMatch.exists)
        editAvatar.tap()
        let album = app.buttons["jobs.photoSourceSheet.album"]
        let camera = app.buttons["jobs.photoSourceSheet.camera"]
        let cancel = app.buttons["jobs.photoSourceSheet.cancel"]
        XCTAssertTrue(album.waitForExistence(timeout: 5))
        XCTAssertTrue(camera.isHittable)
        XCTAssertEqual(camera.label, "拍摄")
        XCTAssertEqual(album.label, "从手机相册选择")
        XCTAssertGreaterThanOrEqual(camera.frame.width, app.frame.width - 1)
        XCTAssertLessThan(camera.frame.maxY, album.frame.minY)
        XCTAssertGreaterThan(cancel.frame.minY, camera.frame.maxY)
        cancel.tap()
        XCTAssertTrue(cancel.waitForNonExistence(timeout: 4))

        let start = table.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.25))
        let end = table.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.89))
        start.press(forDuration: 0.10, thenDragTo: end)
        let gallery = app.collectionViews["jobs.avatarHistory.gallery"]
        XCTAssertTrue(gallery.waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons.containing(.staticText, identifier: "暂无数据").firstMatch.exists)

        let firstPhoto = gallery.cells["jobs.avatarHistory.image.leaf.fill"]
        XCTAssertTrue(firstPhoto.isHittable)
        gallery.swipeLeft()
        let oldPhoto = gallery.cells["jobs.avatarHistory.image.moon.stars.fill"]
        let hittable = NSPredicate(format: "hittable == true")
        expectation(for: hittable, evaluatedWith: oldPhoto)
        waitForExpectations(timeout: 4)
        let sound = gallery.buttons["jobs.avatarHistory.videoSound"]
        XCTAssertTrue(sound.waitForExistence(timeout: 8))
        XCTAssertTrue(["开启视频声音",
                       "Turn video sound on"].contains(sound.label))
        sound.tap()
        expectation(for: NSPredicate(format: "label IN %@", ["关闭视频声音",
                                                             "Turn video sound off"]), evaluatedWith: sound)
        waitForExpectations(timeout: 4)
        sound.tap()
        XCTAssertTrue(["开启视频声音",
                       "Turn video sound on"].contains(sound.label))
        oldPhoto.press(forDuration: 0.7)
        let delete = app.buttons.matching(NSPredicate(format: "label IN %@", ["删除",
                                                                              "Delete"])).firstMatch
        XCTAssertTrue(delete.waitForExistence(timeout: 4))
        XCTAssertTrue(oldPhoto.exists)
        delete.tap()
        XCTAssertTrue(oldPhoto.waitForNonExistence(timeout: 5))

        let modestLift = table.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.85))
        end.press(forDuration: 0.10, thenDragTo: modestLift)
        XCTAssertTrue(gallery.isHittable)
        XCTAssertFalse(editAvatar.isHittable)

        end.press(forDuration: 0.10, thenDragTo: start)
        XCTAssertTrue(editAvatar.waitForExistence(timeout: 5))
        XCTAssertFalse(gallery.isHittable)
        start.press(forDuration: 0.10, thenDragTo: end)
        XCTAssertTrue(gallery.cells["jobs.avatarHistory.image.sun.max.fill"].waitForExistence(timeout: 5))
        XCTAssertFalse(gallery.cells["jobs.avatarHistory.image.moon.stars.fill"].exists)
    }

    @MainActor
    func testPhotoLibraryVideoAppearsInCarousel() throws {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "JobsAvatarHistoryDemoVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launch()
        defer { app.terminate() }

        let avatar = app.buttons["jobs.avatarHistory.edit"]
        XCTAssertTrue(avatar.waitForExistence(timeout: 15))
        avatar.tap()
        let album = app.buttons["jobs.photoSourceSheet.album"]
        XCTAssertTrue(album.waitForExistence(timeout: 5))
        album.tap()
        let video = app.images.matching(NSPredicate(
            format: "label BEGINSWITH[c] 'Video,' OR label BEGINSWITH[c] '视频,' OR label BEGINSWITH[c] '视频，' OR label BEGINSWITH[c] '影片,'"
        )).firstMatch
        try XCTSkipUnless(video.waitForExistence(timeout: 12), "Seed the simulator Photos library with JobsAvatarHistorySample.mp4")
        video.tap()
        let gallery = app.collectionViews["jobs.avatarHistory.gallery"]
        XCTAssertTrue(gallery.waitForExistence(timeout: 15))
        let imported = gallery.cells.matching(NSPredicate(
            format: "identifier MATCHES %@", #"jobs\.avatarHistory\.image\.[0-9A-Fa-f-]{36}"#
        )).firstMatch
        let sound = imported.buttons["jobs.avatarHistory.videoSound"]
        let hittable = XCTNSPredicateExpectation(predicate: NSPredicate(format: "hittable == true"), object: sound)
        XCTAssertEqual(XCTWaiter.wait(for: [hittable], timeout: 18), .completed, app.debugDescription)
        sound.tap()
        let soundOn = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "label IN %@", ["关闭视频声音",
                                                           "Turn video sound off"]), object: sound)
        XCTAssertEqual(XCTWaiter.wait(for: [soundOn], timeout: 5), .completed)
        XCTAssertFalse(app.staticTexts["暂无数据"].exists)
    }

}
