//
//  JobsSwiftBaseConfigDemoUITests.swift
//  JobsSwiftBaseConfigDemoUITests
//
//  Created by Jobs on 2026年1月18日，星期日.
//

import XCTest

// 用途：通过独立 UI 测试进程启动 App，检查悬浮熔断按钮长按不崩溃，并测量启动性能。
// 运行：在 Xcode 测试导航器选择 JobsSwiftBaseConfigDemoUITests，或按 ⌘U 运行 Scheme 中启用的测试。
// 边界：属于 UI 测试 Target；当前 CI 仅选择单元测试 Target，本文件不会随普通 App 启动执行。

final class JobsSwiftBaseConfigDemoUITests: XCTestCase {
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false
        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    @MainActor
    func testExample() throws {
        // UI tests must launch the application that they test.
        let app = XCUIApplication()
        app.launch()
        // Use XCTAssert and related functions to verify your tests produce the correct results.
    }

    @MainActor
    func testSuspendFuseButtonLongPressDoesNotCrash() throws {
        let app = XCUIApplication()
        app.launch()
        let button = app.buttons["RootListVC.suspendFuseBtn"]
        XCTAssertTrue(button.waitForExistence(timeout: 10))
        button.press(forDuration: 5.0)
        XCTAssertEqual(app.state, .runningForeground)
    }

    @MainActor
    func testHomeSearchKeepsGroupNumberAndNormalContactProfileRow() throws {
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "RootListVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launchEnvironment["JOBS_HOSTED_TESTS"] = "1"
        app.launch()
        defer { app.terminate() }

        let menu = app.buttons["jobs.root.functionMenu.open"]
        XCTAssertTrue(menu.waitForExistence(timeout: 15))
        let homeOrder = app.staticTexts["jobs.root.groupOrder"]
        XCTAssertTrue(homeOrder.waitForExistence(timeout: 5))
        let homeIndex = try XCTUnwrap(homeOrder.label.split(separator: ",").firstIndex(of: "MessageListDemoVC"))
        menu.tap()
        let search = app.tables["jobs.root.functionMenu.panel"].cells.firstMatch
        XCTAssertTrue(search.waitForExistence(timeout: 5))
        search.tap()

        let field = app.textFields["jobs.root.search.field"]
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        field.tap()
        field.typeText("编辑个人资料")

        let profile = app.cells["jobs.coverage.root.demo.LGOEditProfileDemoVC"]
        XCTAssertTrue(profile.waitForExistence(timeout: 5))
        let group = app.cells["jobs.coverage.root.group.LGOEditProfileDemoVC"]
        XCTAssertTrue(group.exists)
        XCTAssertTrue(group.label.hasPrefix("\(homeIndex + 1). "), group.label)
        XCTAssertTrue(profile.staticTexts["编辑个人资料"].exists)
        XCTAssertFalse(profile.staticTexts["🔥 编辑个人资料"].exists)
        XCTAssertFalse(profile.staticTexts["LGOEditProfileDemoVC"].exists)
    }

    @MainActor
    func testHomeSearchShowsTheTwoProgressEntries() async throws {
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "RootListVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launchEnvironment["JOBS_HOSTED_TESTS"] = "1"
        app.launch()
        defer { app.terminate() }

        let menu = app.buttons["jobs.root.functionMenu.open"]
        XCTAssertTrue(menu.waitForExistence(timeout: 15))
        menu.tap()
        let search = app.tables["jobs.root.functionMenu.panel"].cells.firstMatch
        XCTAssertTrue(search.waitForExistence(timeout: 5))
        search.tap()
        let field = app.textFields["jobs.root.search.field"]
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        field.tap()
        field.typeText("进度条")

        let system = app.cells["jobs.coverage.root.demo.JobsSysProgressDemoVC"]
        let custom = app.cells["jobs.coverage.root.demo.JobsProgressDemoVC"]
        XCTAssertTrue(system.waitForExistence(timeout: 5))
        XCTAssertTrue(custom.isHittable)
        for sample in 1...6 {
            let attachment = XCTAttachment(screenshot: app.screenshot())
            attachment.name = "首页进度 Demo 充电相位 \(sample)"
            attachment.lifetime = .keepAlways
            add(attachment)
            try await Task.sleep(nanoseconds: 280_000_000)
        }
    }

    @MainActor
    func testSearchHistoryClearRequiresConfirmation() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "RootListVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launchEnvironment["JOBS_HOSTED_TESTS"] = "1"
        app.launch()
        defer { app.terminate() }

        let menu = app.buttons["jobs.root.functionMenu.open"]
        let search = app.tables["jobs.root.functionMenu.panel"].cells.firstMatch
        let field = app.textFields["jobs.root.search.field"]
        XCTAssertTrue(menu.waitForExistence(timeout: 15))
        menu.tap()
        search.tap()
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        field.tap()
        field.typeText("CoreData\n")
        app.buttons["jobs.root.search.cancel"].tap()
        menu.tap()
        search.tap()

        let row = app.cells["jobs.root.search.history.0"]
        XCTAssertTrue(row.waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["jobs.root.search.history.delete.0"].exists)
        let clear = app.buttons["jobs.root.search.history.clear"].firstMatch
        clear.tap()
        let confirmation = app.alerts.firstMatch
        XCTAssertTrue(confirmation.waitForExistence(timeout: 5))
        let confirm = confirmation.buttons["清空"]
        let cancel = confirmation.buttons["取消"]
        XCTAssertLessThan(confirm.frame.minX, cancel.frame.minX)
        cancel.tap()
        XCTAssertTrue(row.exists)
        clear.tap()
        confirm.tap()
        let empty = app.buttons["jobs.root.search.history.empty"].firstMatch
        XCTAssertTrue(empty.waitForExistence(timeout: 5))
        XCTAssertTrue(empty.isHittable)
        app.buttons["jobs.root.search.cancel"].tap()
        menu.tap()
        search.tap()
        XCTAssertTrue(empty.waitForExistence(timeout: 5))
        XCTAssertTrue(empty.isHittable)
    }

    @MainActor
    func testRefresherUsesOneCollapsibleAnimationSection() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "JobsSwiftRefresherDemoVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launchEnvironment["JOBS_HOSTED_TESTS"] = "1"
        app.launch()
        defer { app.terminate() }

        let intro = app.textViews["jobs.refresher.instructions"]
        let section = app.buttons["jobs.refresher.animationSection"]
        let option = app.cells["jobs.refresher.animator.1"]
        let horizontal = app.collectionViews["jobs.refresher.horizontal"]
        let vertical = app.tables["jobs.refresher.vertical"]
        XCTAssertTrue(intro.waitForExistence(timeout: 15))
        XCTAssertLessThan(intro.frame.maxY, section.frame.minY)
        XCTAssertLessThan(section.frame.maxY, horizontal.frame.minY)
        XCTAssertLessThan(horizontal.frame.maxY, vertical.frame.minY)
        XCTAssertFalse(option.isHittable)
        section.tap()
        XCTAssertTrue(option.waitForExistence(timeout: 5))
        option.tap()
        XCTAssertTrue(section.label.contains("抖音双球"))
        section.tap()
        XCTAssertFalse(option.isHittable)
        XCTAssertTrue(horizontal.isHittable)
        XCTAssertTrue(vertical.isHittable)
    }

    @MainActor
    func testButtonDemosUseCompleteNavigationTitles() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "JobsButtonCoverCellDemoListVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launchEnvironment["JOBS_HOSTED_TESTS"] = "1"
        app.launch()

        let subtitle = app.staticTexts["UITableViewCell / UICollectionViewCell"]
        XCTAssertTrue(subtitle.waitForExistence(timeout: 15))
        let entries = app.tables["jobs.list.JobsButtonCoverCellDemoListVC"]
        let first = entries.cells["jobs.route.JobsButtonCoverCellDemoListVC.tableView"]
        XCTAssertTrue(first.isHittable)
        XCTAssertLessThan(first.frame.minY - entries.frame.minY, 26)
        XCTAssertLessThan(first.frame.height, 75)
        app.terminate()

        app.launchArguments = ["--jobs-coverage-route",
                               "UIButtonDemoVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launch()
        defer { app.terminate() }
        XCTAssertTrue(app.staticTexts["语法糖 Demo"].waitForExistence(timeout: 15))
        let button = app.buttons.matching(NSPredicate(format: "label BEGINSWITH %@", "① ")).firstMatch
        XCTAssertTrue(button.isHittable)
        XCTAssertFalse(app.buttons.matching(NSPredicate(format: "label BEGINSWITH %@", "1) ")).firstMatch.exists)
    }

    @MainActor
    func testHomeLinkageKeepsBothDestinationsAndFitsLabels() {
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "HomeLinkageDemoListVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launchEnvironment["JOBS_HOSTED_TESTS"] = "1"
        app.launch()
        defer { app.terminate() }

        let table = app.tables["jobs.list.HomeLinkageDemoListVC"]
        let cashback = table.cells["jobs.route.HomeLinkageDemoListVC.cashback"]
        let linkage = table.cells["jobs.route.HomeLinkageDemoListVC.linkageMenu"]
        XCTAssertTrue(cashback.waitForExistence(timeout: 15))
        XCTAssertEqual(table.cells.count, 2)
        XCTAssertTrue(cashback.staticTexts["JXSegmentedView 页签联动示例"].exists)
        XCTAssertTrue(linkage.staticTexts["🧭 首页联动切换子页面 @Pod"].exists)
        XCTAssertFalse(linkage.staticTexts["JobsSwiftLinkageMenuView 子页面切换示例"].exists)
        attachLinkageScreenshot(app, name: "Home linkage menu")

        cashback.tap()
        XCTAssertTrue(app.tables["jobs.linkage.page.rebate"].waitForExistence(timeout: 5))
        let cashbackTitle = app.staticTexts["返水 - 棋牌.5 活动 1"].firstMatch
        let cashbackSubtitle = app.staticTexts["神秘彩金等你来拿"].firstMatch
        XCTAssertTrue(cashbackTitle.isHittable)
        XCTAssertTrue(cashbackSubtitle.isHittable)
        XCTAssertLessThanOrEqual(cashbackTitle.frame.maxY, cashbackSubtitle.frame.minY)
        attachLinkageScreenshot(app, name: "Cashback tabs")
        let activitySegment = app.descendants(matching: .any)["jobs.linkage.segment.activity"].firstMatch
        XCTAssertTrue(activitySegment.isHittable)
        activitySegment.tap()
        XCTAssertTrue(app.staticTexts["jobs.linkage.page.activity"].waitForExistence(timeout: 5))

        let back = app.buttons.containing(.staticText, identifier: "返回").firstMatch
        if back.exists {
            back.tap()
        } else {
            app.buttons["返回"].firstMatch.tap()
        }
        XCTAssertTrue(linkage.waitForExistence(timeout: 5))
        linkage.tap()
        let status = app.staticTexts["jobs.linkage.mode.status"]
        XCTAssertTrue(status.waitForExistence(timeout: 5))
        XCTAssertTrue(status.label.contains("日常.1"))
        let content = app.scrollViews["jobs.linkage.mode.content"]
        XCTAssertTrue(content.exists)
        let title = content.staticTexts["活动 - 日常.1 活动 1"]
        let subtitle = content.staticTexts["神秘彩金等你来拿"].firstMatch
        XCTAssertTrue(title.isHittable)
        XCTAssertTrue(subtitle.isHittable)
        XCTAssertLessThanOrEqual(title.frame.maxY, subtitle.frame.minY)
        attachLinkageScreenshot(app, name: "Pod linkage content")
        app.buttons["内容固定"].tap()
        XCTAssertTrue(title.isHittable)
        app.buttons["新人.1"].tap()
        XCTAssertTrue(status.label.contains("新人.1"))
        XCTAssertTrue(content.staticTexts["活动 - 新人.1 活动 1"].isHittable)
    }

    private func attachLinkageScreenshot(_ app: XCUIApplication, name: String) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }

    @MainActor
    func testMessageMenuAndAdvancedEditing() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "MessageListDemoVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launchEnvironment["JOBS_HOSTED_TESTS"] = "1"
        app.launch()
        defer { app.terminate() }

        let ordinary = app.cells["jobs.message.openOrdinary"]
        let advanced = app.cells["jobs.message.openAdvanced"]
        XCTAssertTrue(ordinary.waitForExistence(timeout: 15))
        XCTAssertTrue(advanced.exists)
        ordinary.tap()

        let ordinaryList = app.tables["jobs.message.ordinary"]
        let ordinaryFirst = ordinaryList.cells["jobs.message.row.0"]
        XCTAssertTrue(ordinaryFirst.waitForExistence(timeout: 5))
        XCTAssertLessThan(ordinaryFirst.frame.minY - ordinaryList.frame.minY, 16)
        let ordinarySecond = ordinaryList.cells["jobs.message.row.1"]
        ordinarySecond.press(forDuration: 1)
        let ordinaryPin = app.buttons["置顶"]
        XCTAssertTrue(ordinaryPin.waitForExistence(timeout: 5))
        ordinaryPin.tap()
        XCTAssertTrue(ordinaryFirst.staticTexts["消息 2"].exists)
        ordinaryFirst.swipeLeft()
        let ordinaryDelete = app.buttons["jobs.message.swipeAction.0"]
        XCTAssertTrue(ordinaryDelete.waitForExistence(timeout: 5))
        XCTAssertEqual(ordinaryDelete.label, "删除")
        ordinaryDelete.tap()
        let confirmOrdinary = app.buttons["jobs.advancedMessage.confirm"]
        XCTAssertTrue(confirmOrdinary.waitForExistence(timeout: 5))
        confirmOrdinary.tap()
        XCTAssertTrue(ordinaryFirst.staticTexts["消息 1"].waitForExistence(timeout: 5))
        ordinaryFirst.tap()
        XCTAssertTrue(app.staticTexts["jobs.message.detail.body"].waitForExistence(timeout: 5))

        let back = app.buttons.containing(.staticText, identifier: "返回").firstMatch
        if back.exists {
            back.tap()
            back.tap()
        } else {
            app.buttons["返回"].firstMatch.tap()
            app.buttons["返回"].firstMatch.tap()
        }
        XCTAssertTrue(advanced.waitForExistence(timeout: 5))
        advanced.tap()

        let table = app.tables["jobs.advancedMessage.table"]
        let row1 = table.cells["jobs.advancedMessage.row.1"]
        let row2 = table.cells["jobs.advancedMessage.row.2"]
        let row3 = table.cells["jobs.advancedMessage.row.3"]
        XCTAssertTrue(row1.waitForExistence(timeout: 5))
        let edit = app.buttons["jobs.advancedMessage.edit"]
        let delete = app.buttons["jobs.advancedMessage.delete"]
        XCTAssertEqual(edit.label, "编辑")
        XCTAssertFalse(delete.isEnabled)
        edit.tap()
        XCTAssertEqual(edit.label, "完成")
        let select1 = app.buttons["jobs.advancedMessage.select.1"]
        let select2 = app.buttons["jobs.advancedMessage.select.2"]
        XCTAssertTrue(select1.waitForExistence(timeout: 5))
        select1.tap()
        select2.tap()
        XCTAssertEqual(select1.label, "取消选择")
        XCTAssertTrue(delete.isEnabled)
        delete.tap()

        let confirm = app.buttons["jobs.advancedMessage.confirm"]
        let cancel = app.buttons["jobs.advancedMessage.cancel"]
        XCTAssertTrue(confirm.waitForExistence(timeout: 5))
        XCTAssertLessThan(confirm.frame.midX, cancel.frame.midX)
        cancel.tap()
        XCTAssertTrue(row1.exists)
        XCTAssertTrue(row2.exists)
        delete.tap()
        XCTAssertTrue(confirm.waitForExistence(timeout: 5))
        confirm.tap()
        let gone = XCTNSPredicateExpectation(predicate: NSPredicate(format: "exists == false"), object: row1)
        XCTAssertEqual(XCTWaiter.wait(for: [gone], timeout: 5), .completed)
        XCTAssertFalse(row2.exists)
        XCTAssertTrue(row3.exists)
        edit.tap()
        XCTAssertEqual(edit.label, "编辑")

        row3.swipeLeft()
        let swipeDelete = app.buttons["jobs.advancedMessage.swipeAction.0"]
        XCTAssertTrue(swipeDelete.waitForExistence(timeout: 5))
        XCTAssertEqual(swipeDelete.label, "删除")
        swipeDelete.tap()
        XCTAssertTrue(cancel.waitForExistence(timeout: 5))
        cancel.tap()
        let closeConfirmation = XCTNSPredicateExpectation(predicate: NSPredicate(format: "exists == false"), object: cancel)
        XCTAssertEqual(XCTWaiter.wait(for: [closeConfirmation], timeout: 5), .completed)
        XCTAssertTrue(row3.exists)

        let row4 = table.cells["jobs.advancedMessage.row.4"]
        row4.press(forDuration: 1)
        let pin = app.buttons["置顶"]
        XCTAssertTrue(pin.waitForExistence(timeout: 5))
        pin.tap()
        XCTAssertLessThan(row4.frame.minY, row3.frame.minY)

        XCTAssertFalse(app.buttons["jobs.advancedMessage.layout"].exists)
        XCTAssertFalse(app.collectionViews["jobs.advancedMessage.collection"].exists)
        app.buttons["jobs.advancedMessage.close"].tap()
        XCTAssertTrue(advanced.waitForExistence(timeout: 5))
    }

    @MainActor
    func testDrawerCrashLogOpensRecord() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages",
                               "(zh-Hans)"]
        app.launchEnvironment["JOBS_HOSTED_TESTS"] = "1"
        app.launch()
        defer { app.terminate() }

        let drawer = app.buttons["jobs.root.navigationMenu"]
        XCTAssertTrue(drawer.waitForExistence(timeout: 15))
        expectation(for: NSPredicate(format: "hittable == true"), evaluatedWith: drawer)
        waitForExpectations(timeout: 15)
        drawer.tap()
        let crashLogs = app.cells["JobsMeCenter.crashLog"]
        XCTAssertTrue(crashLogs.waitForExistence(timeout: 5))
        crashLogs.tap()
        let list = app.tables["jobs.advancedMessage.table"]
        let empty = app.staticTexts["jobs.advancedMessage.empty"]
        let hasRecords = list.waitForExistence(timeout: 5)
        XCTAssertTrue(hasRecords || empty.exists)
        let fixture = list.cells.containing(.staticText, identifier: "JobsCrashFixtureSecond").firstMatch
        let hasFixture = fixture.exists
        let record = hasFixture ? fixture : list.cells.firstMatch
        if record.exists {
            record.press(forDuration: 1)
            XCTAssertFalse(app.buttons["置顶"].exists)
            XCTAssertFalse(app.buttons["取消置顶"].exists)
            record.tap()
            let detail = app.textViews["jobs.crashLog.detail"]
            XCTAssertTrue(detail.waitForExistence(timeout: 5))
            let text = detail.value as? String ?? ""
            XCTAssertFalse(text.isEmpty)
            if hasFixture {
                XCTAssertTrue(text.contains("second fixture stack"))
                XCTAssertFalse(text.contains("first fixture stack"))
            }
        } else {
            XCTAssertTrue(empty.exists)
            XCTAssertEqual(empty.label, "暂无数据")
            XCTAssertFalse(app.staticTexts["暂无崩溃日志"].exists)
        }
    }

    @MainActor
    func testLaunchPerformance() throws {
        // This measures how long it takes to launch your application.
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
