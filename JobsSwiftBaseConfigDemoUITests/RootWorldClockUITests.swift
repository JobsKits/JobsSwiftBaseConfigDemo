//
//  RootWorldClockUITests.swift
//  JobsSwiftBaseConfigDemoUITests
//
//  Created by Jobs on 2026年11月16日，星期一.
//

import XCTest

#if targetEnvironment(simulator) && compiler(>=6.4)
// 部分 XCTest 头文件没有 hinge 声明，使用公开的 Objective-C 选择器按设备能力调用。
@MainActor
@objc private protocol JobsHingeSelectors {
    @objc(hinge) func jobsHinge() -> NSObject?
    @objc(angle) func jobsAngle() -> CGFloat
    @objc(setAngle:) func jobsSetAngle(_ angle: CGFloat)
}
#endif

final class RootWorldClockUITests: XCTestCase {

    @MainActor
    func testHomeControlsFollowWindow() {
        continueAfterFailure = false
        let app = XCUIApplication(bundleIdentifier: "com.jobs.JobsSwiftBaseConfigDemo.JobsSwiftBaseConfigDemo")
        app.launchArguments = ["--jobs-coverage-route",
                               "RootListVC"]
        app.launch()
        dismissSystemAlerts()
        let clock = app.buttons["jobs.root.time"]
        let menu = app.buttons["jobs.root.navigationMenu"]
        let spin = app.buttons["jobs.root.spin"]
        let fuse = app.buttons["RootListVC.suspendFuseBtn"]
        let table = app.tables["jobs.root.demoTable"]
        XCTAssertTrue(clock.waitForExistence(timeout: 20))

        // 折展时 App 外框与内容可能处在不同坐标系，以同一窗口内的列表为准。
        func verifyControls() {
            let content = table.frame
            XCTAssertTrue(menu.isHittable)
            XCTAssertGreaterThanOrEqual(clock.frame.minY, menu.frame.maxY)
            XCTAssertEqual(clock.frame.minX, content.minX + 15, accuracy: 2)
            XCTAssertEqual(spin.frame.midX, content.maxX - 40, accuracy: 2)
            XCTAssertEqual(fuse.frame.midX, content.minX + 40, accuracy: 2)
            XCTAssertEqual(spin.frame.midY, content.maxY - 45, accuracy: 2)
            XCTAssertEqual(fuse.frame.midY, spin.frame.midY, accuracy: 2)
            let screenshot = XCTAttachment(screenshot: app.screenshot())
            screenshot.lifetime = .keepAlways
            add(screenshot)
        }
        verifyControls()
        #if targetEnvironment(simulator) && compiler(>=6.4)
        if #available(iOS 27.1, *) {
            let device: AnyObject = XCUIDevice.shared
            guard let hinge = device.jobsHinge?() else {
                return
            }
            let control: AnyObject = hinge
            guard let originalAngle = control.jobsAngle?(),
                  let setAngle = control.jobsSetAngle else {
                XCTFail("模拟器报告存在铰链，但无法读写角度")
                return
            }
            defer {
                setAngle(originalAngle)
            }
            for angle in [CGFloat.zero,
                          .pi / 2,
                          .pi] {
                setAngle(angle)
                XCTAssertTrue(app.wait(for: .runningForeground, timeout: 10))
                XCTAssertTrue(menu.wait(for: \.isHittable, toEqual: true, timeout: 10))
                verifyControls()
            }
        }
        #endif
    }

    @MainActor
    func testHomeClockFinalColorSnapshot() {
        continueAfterFailure = false
        let app = XCUIApplication(bundleIdentifier: "com.jobs.JobsSwiftBaseConfigDemo.JobsSwiftBaseConfigDemo")
        app.launchArguments = ["--jobs-coverage-route",
                               "RootListVC"]
        app.launch()
        dismissSystemAlerts()
        let clock = app.buttons["jobs.root.time"]
        XCTAssertTrue(clock.waitForExistence(timeout: 20))
        XCTAssertTrue(clock.isHittable)
        for (name, screenshot) in [("UIKit final home clock deep blue", clock.screenshot()),
                                   ("UIKit final home first layout", app.screenshot())] {
            let attachment = XCTAttachment(screenshot: screenshot)
            attachment.name = name
            attachment.lifetime = .keepAlways
            add(attachment)
        }
        let menuButton = app.buttons["jobs.root.functionMenu.open"]
        XCTAssertTrue(menuButton.waitForExistence(timeout: 5))
        menuButton.tap()
        let menu = app.tables["jobs.root.functionMenu.panel"]
        XCTAssertTrue(menu.waitForExistence(timeout: 5))
        XCTAssertEqual(menu.cells.count, 3)
        XCTAssertGreaterThanOrEqual(menu.frame.minY, menuButton.frame.maxY)
        XCTAssertGreaterThanOrEqual(menu.frame.minX, app.frame.minX)
        XCTAssertLessThanOrEqual(menu.frame.maxX, app.frame.maxX)
        XCTAssertLessThanOrEqual(menu.frame.maxY, app.frame.maxY)
        let expandedMenu = XCTAttachment(screenshot: app.screenshot())
        expandedMenu.name = "UIKit final home anchored menu"
        expandedMenu.lifetime = .keepAlways
        add(expandedMenu)
    }

    @MainActor
    func testStationaryLongPressHidesClockAndSettingsRestoreIt() {
        continueAfterFailure = false
        let app = XCUIApplication(bundleIdentifier: "com.jobs.JobsSwiftBaseConfigDemo.JobsSwiftBaseConfigDemo")
        app.launchArguments = ["--jobs-coverage-route",
                               "RootListVC",
                               "-AppleLanguages",
                               "(zh-Hans)",
                               "-AppleLocale",
                               "zh_CN"]
        app.launch()
        dismissSystemAlerts()
        let clock = app.buttons["jobs.root.time"]
        XCTAssertTrue(clock.waitForExistence(timeout: 20))
        clock.press(forDuration: 0.7)
        XCTAssertTrue(clock.waitForNonExistence(timeout: 3))
        XCTAssertFalse(app.alerts.firstMatch.exists)
        XCTAssertFalse(app.tables["jobs.worldClock.list"].exists)
        app.buttons["jobs.root.functionMenu.open"].tap()
        app.tables["jobs.root.functionMenu.panel"].cells.element(boundBy: 2).tap()
        let toggle = app.staticTexts["悬浮时间：关"]
        XCTAssertTrue(toggle.waitForExistence(timeout: 5))
        toggle.tap()
        XCTAssertTrue(app.staticTexts["悬浮时间：开"].waitForExistence(timeout: 5))
        app.navigationBars.firstMatch.buttons.firstMatch.tap()
        XCTAssertTrue(clock.waitForExistence(timeout: 5))
    }

    @MainActor
    func testClockDragNavigationAnd12HourPersistence() {
        continueAfterFailure = false
        let app = XCUIApplication(bundleIdentifier: "com.jobs.JobsSwiftBaseConfigDemo.JobsSwiftBaseConfigDemo")
        app.launchArguments = ["--jobs-coverage-route",
                               "RootListVC"]
        app.launch()
        dismissSystemAlerts()
        let clock = app.buttons["jobs.root.time"]
        XCTAssertTrue(clock.waitForExistence(timeout: 20))
        XCTAssertTrue(clock.isHittable)
        let originalFrame = clock.frame
        let start = clock.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5))
        let destination = app.coordinate(withNormalizedOffset: CGVector(dx: 0.8, dy: 0.6))
        start.press(forDuration: 0.7,
                    thenDragTo: destination)
        XCTAssertFalse(app.tables["jobs.worldClock.list"].exists)
        XCTAssertGreaterThan(abs(clock.frame.minX - originalFrame.minX)
                              + abs(clock.frame.minY - originalFrame.minY), 20)
        let movedClock = clock.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5))
        let inNavigation = app.coordinate(withNormalizedOffset: CGVector(dx: 0.45, dy: 0.10))
        movedClock.press(forDuration: 0.7,
                         thenDragTo: inNavigation)
        XCTAssertLessThan(clock.frame.minY, originalFrame.minY)
        XCTAssertFalse(app.tables["jobs.worldClock.list"].exists)
        let dockedFrame = clock.frame
        clock.tap()
        let table = app.tables["jobs.worldClock.list"]
        XCTAssertTrue(table.waitForExistence(timeout: 10))
        let titles = ["世界时钟",
                      "世界時鐘",
                      "World Clock",
                      "世界時計",
                      "Horloge mondiale",
                      "Reloj mundial",
                      "Weltzeituhr",
                      "Мировые часы",
                      "세계 시계",
                      "འཛམ་གླིང་ཆུ་ཚོད།",
                      "Orasan ng Mundo"]
        let title = app.staticTexts["jobs.worldClock.title"]
        XCTAssertTrue(title.waitForExistence(timeout: 5))
        XCTAssertTrue(titles.contains(title.label))
        XCTAssertEqual(title.frame.midX, app.frame.midX, accuracy: 2)
        XCTAssertFalse(app.staticTexts["RootWorldClockVC"].exists)
        let toggle = app.switches["jobs.worldClock.format12"]
        XCTAssertTrue(toggle.waitForExistence(timeout: 5))
        let initiallyOn = toggle.value as? String == "1"
        if !initiallyOn {
            toggle.tap()
        }
        XCTAssertEqual(toggle.value as? String, "1")
        let amPM = table.staticTexts.matching(NSPredicate(format: "label CONTAINS 'AM' OR label CONTAINS 'PM'")).firstMatch
        XCTAssertTrue(amPM.waitForExistence(timeout: 5))
        table.swipeUp()
        table.swipeUp()
        XCTAssertTrue(amPM.waitForExistence(timeout: 5))
        toggle.tap()
        XCTAssertEqual(toggle.value as? String, "0")
        let removedAMPM = XCTNSPredicateExpectation(predicate: NSPredicate(format: "exists == false"),
                                                    object: amPM)
        XCTAssertEqual(XCTWaiter.wait(for: [removedAMPM], timeout: 5), .completed)
        table.swipeDown()
        table.swipeDown()
        XCTAssertFalse(amPM.exists)
        toggle.tap()
        XCTAssertEqual(toggle.value as? String, "1")
        XCTAssertTrue(amPM.waitForExistence(timeout: 5))
        let screenshot = XCTAttachment(screenshot: app.screenshot())
        screenshot.name = "World clock with uppercase AM PM"
        screenshot.lifetime = .keepAlways
        add(screenshot)

        app.navigationBars.firstMatch.buttons.element(boundBy: 0).tap()
        XCTAssertTrue(clock.waitForExistence(timeout: 5))
        XCTAssertEqual(clock.frame.minX, dockedFrame.minX, accuracy: 1)
        XCTAssertEqual(clock.frame.minY, dockedFrame.minY, accuracy: 1)
        clock.tap()
        XCTAssertTrue(table.waitForExistence(timeout: 5))
        XCTAssertEqual(toggle.value as? String, "1")
        XCTAssertTrue(amPM.waitForExistence(timeout: 5))

        app.terminate()
        app.launchArguments = ["--jobs-coverage-route",
                               "RootWorldClockVC"]
        app.launch()
        dismissSystemAlerts()
        XCTAssertTrue(toggle.waitForExistence(timeout: 15))
        XCTAssertEqual(toggle.value as? String, "1")
        XCTAssertTrue(amPM.waitForExistence(timeout: 5))
        if !initiallyOn {
            toggle.tap()
        }
        XCTAssertEqual(toggle.value as? String, initiallyOn ? "1" : "0")
    }

    @MainActor
    private func dismissSystemAlerts() {
        let springboard = XCUIApplication(bundleIdentifier: "com.apple.springboard")
        for _ in 0..<3 {
            let alert = springboard.alerts.firstMatch
            guard alert.waitForExistence(timeout: 1),
                  let button = alert.buttons.allElementsBoundByIndex.last else {
                return
            }
            button.tap()
        }
    }
}
