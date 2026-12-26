//
//  JobsCrashLogGroupsUITests.swift
//  JobsSwiftBaseConfigDemoUITests
//
//  Created by Jobs on 2026年11月29日，星期日.
//

import XCTest

final class JobsCrashLogGroupsUITests: XCTestCase {
    @MainActor
    func testSampleAndArchivedLogGroupsAndPersistentDeletion() throws {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "CrashLogDemoVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launchEnvironment["JOBS_HOSTED_TESTS"] = "1"
        app.launch()
        defer {
            app.terminate()
        }
        let list = app.tables["jobs.advancedMessage.table"]
        let sampleIDs = ["sample.1",
                         "sample.2",
                         "sample.3"]
        let first = list.cells["jobs.advancedMessage.row.sample.1"]
        XCTAssertTrue(list.waitForExistence(timeout: 15) || app.staticTexts["jobs.advancedMessage.empty"].exists)
        try XCTSkipUnless(first.exists, "Run on a fresh simulator to verify the built-in records.")
        XCTAssertEqual(list.cells.allElementsBoundByIndex.prefix(3).map(\.identifier),
                       sampleIDs.map { "jobs.advancedMessage.row." + $0 })
        let fixture = list.cells.containing(.staticText, identifier: "JobsCrashFixtureForGrouping").firstMatch
        let hasArchivedFixture = fixture.exists
        let detail = app.textViews["jobs.crashLog.detail"]
        first.press(forDuration: 0.8)
        XCTAssertFalse(app.buttons["置顶"].exists)
        first.tap()
        XCTAssertTrue(detail.waitForExistence(timeout: 5))
        XCTAssertTrue((detail.value as? String)?.contains("sampleArrayAccess()") == true)
        app.buttons["返回"].firstMatch.tap()
        XCTAssertTrue(first.waitForExistence(timeout: 5))

        app.buttons["jobs.advancedMessage.edit"].tap()
        for id in sampleIDs {
            app.buttons["jobs.advancedMessage.select." + id].tap()
        }
        let remove = app.buttons["jobs.advancedMessage.delete"]
        let confirm = app.buttons["jobs.advancedMessage.confirm"]
        remove.tap()
        app.buttons["jobs.advancedMessage.cancel"].tap()
        XCTAssertTrue(first.exists)
        remove.tap()
        confirm.tap()
        XCTAssertTrue(first.waitForNonExistence(timeout: 5))
        XCTAssertFalse(app.staticTexts["测试数据"].exists)

        if hasArchivedFixture {
            app.buttons["jobs.advancedMessage.edit"].tap()
            XCTAssertEqual(list.cells.firstMatch.identifier, fixture.identifier)
            fixture.tap()
            XCTAssertTrue(detail.waitForExistence(timeout: 5))
            XCTAssertTrue((detail.value as? String)?.contains("archive grouping detail") == true)
            app.buttons["返回"].firstMatch.tap()
            XCTAssertTrue(fixture.waitForExistence(timeout: 5))
            fixture.swipeLeft()
            let swipeDelete = app.buttons["jobs.advancedMessage.swipeAction.0"]
            XCTAssertTrue(swipeDelete.waitForExistence(timeout: 5))
            swipeDelete.tap()
            confirm.tap()
            XCTAssertTrue(fixture.waitForNonExistence(timeout: 5))
        }

        if !list.exists || list.cells.count == 0 {
            XCTAssertTrue(app.staticTexts["jobs.advancedMessage.empty"].isHittable)
            XCTAssertFalse(app.buttons["jobs.advancedMessage.edit"].exists)
            XCTAssertFalse(remove.exists)
        }
        XCUIDevice.shared.press(.home)
        app.terminate()
        app.launch()
        XCTAssertTrue(list.waitForExistence(timeout: 3) || app.staticTexts["jobs.advancedMessage.empty"].exists)
        XCTAssertFalse(first.exists)
        XCTAssertFalse(fixture.exists)
    }
}
