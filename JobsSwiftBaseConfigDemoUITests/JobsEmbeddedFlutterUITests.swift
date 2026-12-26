//
//  JobsEmbeddedFlutterUITests.swift
//  JobsSwiftBaseConfigDemoUITests
//
//  Created by Jobs on 2026年11月29日，星期日.
//

import XCTest

final class JobsEmbeddedFlutterUITests: XCTestCase {
    @MainActor
    func testOpenFlutterAndReturnToNative() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "FlutterDemoVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launchEnvironment["JOBS_HOSTED_TESTS"] = "1"
        app.launch()
        defer {
            app.terminate()
        }

        let show = app.buttons["jobs.flutter.show"]
        XCTAssertTrue(show.waitForExistence(timeout: 20))
        let title = app.staticTexts["Flutter Page"]
        let returnButton = app.buttons["返回并回传给 iOS"]
        let prefilled = app.textFields.matching(NSPredicate(format: "value == %@", "hello from iOS")).firstMatch
        for _ in 0..<2 {
            show.tap()
            XCTAssertTrue(title.waitForExistence(timeout: 12), app.debugDescription)
            XCTAssertTrue(prefilled.waitForExistence(timeout: 5))
            XCTAssertTrue(returnButton.waitForExistence(timeout: 5))
            returnButton.tap()
            XCTAssertTrue(title.waitForNonExistence(timeout: 5))
            XCTAssertTrue(show.isHittable)
        }
    }
}
