//
//  JobsAsyncUIKitUITests.swift
//  JobsSwiftBaseConfigDemoUITests
//
//  Created by Jobs on 2026年12月3日，星期四.
//

import XCTest

final class JobsAsyncUIKitUITests: XCTestCase {
    @MainActor
    private func openDemo(search query: String = "JobsAsyncUIKit", title: String = "JobsAsyncUIKit") -> XCUIApplication {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "RootListVC"]
        app.launchEnvironment["JOBS_HOSTED_TESTS"] = "1"
        app.launch()

        let menu = app.buttons["jobs.root.functionMenu.open"]
        XCTAssertTrue(menu.waitForExistence(timeout: 15))
        menu.tap()
        let search = app.tables["jobs.root.functionMenu.panel"].cells.firstMatch
        XCTAssertTrue(search.waitForExistence(timeout: 5))
        search.tap()

        let field = app.textFields["jobs.root.search.field"]
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        field.tap()
        field.typeText(query)

        let entry = app.staticTexts[title].firstMatch
        XCTAssertTrue(entry.waitForExistence(timeout: 8), "首页搜索应能定位 \(title)。")
        entry.tap()
        return app
    }

    @MainActor
    func testControlsOpenFromHomeSearch() {
        let app = openDemo()
        defer { app.terminate() }

        let controls = app.cells["jobs.asyncUIKit.controls"]
        XCTAssertTrue(controls.waitForExistence(timeout: 8))
        XCTAssertTrue(app.cells["jobs.asyncUIKit.moments"].exists)
        controls.tap()

        let catalog = app.tables["jobs.asyncUIKit.controlsPage"]
        XCTAssertTrue(catalog.waitForExistence(timeout: 8))
        keepScreenshot("JobsAsyncUIKit 控件全配置目录", app: app)
        let featured = ["UITableView",
                        "UIScrollView",
                        "UICollectionView",
                        "UINavigationController",
                        "UIViewController"]
        for (index, name) in featured.enumerated() {
            let row = catalog.cells.element(boundBy: index)
            XCTAssertEqual(row.identifier, "jobs.asyncUIKit.controls.item.\(name)")
            row.tap()

            verifyFeaturedControl(name, app: app)

            let back = app.buttons["jobs.asyncUIKit.controls.back"]
            XCTAssertTrue(back.waitForExistence(timeout: 5))
            back.tap()
            XCTAssertTrue(catalog.waitForExistence(timeout: 5))
        }
        XCTAssertEqual(app.state, .runningForeground)
    }

    @MainActor
    func testCollectionViewControllerFillsViewportAndDisplaysSelectableItems() {
        let app = openDemo()
        defer { app.terminate() }

        let controls = app.cells["jobs.asyncUIKit.controls"]
        XCTAssertTrue(controls.waitForExistence(timeout: 8))
        controls.tap()

        let catalog = app.tables["jobs.asyncUIKit.controlsPage"]
        XCTAssertTrue(catalog.waitForExistence(timeout: 8))
        let row = catalog.cells["jobs.asyncUIKit.controls.item.UICollectionViewController"]
        for _ in 0..<4 where !row.isHittable {
            catalog.swipeUp()
        }
        XCTAssertTrue(row.isHittable)
        row.tap()

        let collection = app.collectionViews["jobs.asyncUIKit.controls.specimen.UICollectionViewController"]
        XCTAssertTrue(collection.cells.firstMatch.waitForExistence(timeout: 8))
        verifyViewport(collection, in: app)
        XCTAssertTrue(collection.staticTexts["项目 1.1"].exists)
        collection.cells.firstMatch.tap()
        let status = app.staticTexts["jobs.asyncUIKit.controls.example.UICollectionViewController.output"]
        XCTAssertTrue(status.waitForExistence(timeout: 5))
        XCTAssertEqual(status.label, "选中 项目 1.1")
        keepScreenshot("JobsAsyncUIKit UICollectionViewController 网格", app: app)
    }

    @MainActor
    func testControlSectionsCollapseIndependentlyAndRestoreRows() {
        let app = openDemo()
        defer { app.terminate() }

        let controls = app.cells["jobs.asyncUIKit.controls"]
        XCTAssertTrue(controls.waitForExistence(timeout: 8))
        controls.tap()

        let catalog = app.tables["jobs.asyncUIKit.controlsPage"]
        let containers = catalog.buttons["jobs.asyncUIKit.controls.section.0"]
        let display = catalog.buttons["jobs.asyncUIKit.controls.section.1"]
        let table = catalog.cells["jobs.asyncUIKit.controls.item.UITableView"]
        let view = catalog.cells["jobs.asyncUIKit.controls.item.UIView"]
        XCTAssertTrue(containers.waitForExistence(timeout: 8))
        XCTAssertEqual(containers.value as? String, "已展开")
        XCTAssertTrue(table.exists)
        let containersFrame = containers.frame

        containers.tap()
        XCTAssertFalse(table.exists)
        XCTAssertEqual(containers.value as? String, "已收起")
        XCTAssertEqual(containers.frame.minY, containersFrame.minY, accuracy: 1)
        XCTAssertTrue(display.isHittable)
        XCTAssertEqual(display.value as? String, "已展开")
        XCTAssertTrue(view.exists)

        display.tap()
        XCTAssertTrue(view.waitForNonExistence(timeout: 5))
        XCTAssertEqual(display.value as? String, "已收起")
        keepScreenshot("控件全配置两个独立收起的分组", app: app)

        containers.tap()
        XCTAssertTrue(table.waitForExistence(timeout: 5))
        XCTAssertEqual(containers.value as? String, "已展开")
        XCTAssertFalse(view.exists)

        containers.tap(withNumberOfTaps: 2, numberOfTouches: 1)
        XCTAssertEqual(containers.value as? String, "已展开")
        XCTAssertEqual(containers.frame.minY, containersFrame.minY, accuracy: 1)
        XCTAssertTrue(table.isHittable)
        table.tap()
        XCTAssertTrue(app.tables["jobs.asyncUIKit.controls.specimen.UITableView"].waitForExistence(timeout: 8))
    }

    @MainActor
    private func verifyFeaturedControl(_ name: String, app: XCUIApplication) {
        let specimenID = "jobs.asyncUIKit.controls.specimen.\(name)"
        switch name {
        case "UITableView":
            let table = app.tables[specimenID]
            XCTAssertTrue(table.cells.firstMatch.waitForExistence(timeout: 5))
            verifyViewport(table, in: app)
            let subtitle = table.cells.firstMatch.staticTexts["可选中的示例项目"]
            XCTAssertTrue(subtitle.exists)
            XCTAssertGreaterThanOrEqual(subtitle.frame.height, 13, "副标题须保留完整的一行高度。")
            keepScreenshot("JobsAsyncUIKit UITableView 副标题", app: app)
            table.cells.firstMatch.tap()
            XCTAssertTrue(app.staticTexts["jobs.asyncUIKit.controls.example.UITableView.output"].waitForExistence(timeout: 5))
        case "UIScrollView":
            let scroll = app.scrollViews[specimenID]
            XCTAssertTrue(scroll.waitForExistence(timeout: 5))
            verifyViewport(scroll, in: app)
            let lastItem = scroll.staticTexts["内容 14"]
            for _ in 0..<4 where !lastItem.isHittable {
                scroll.swipeUp()
            }
            XCTAssertTrue(lastItem.isHittable)
        case "UICollectionView":
            let collection = app.collectionViews[specimenID]
            XCTAssertTrue(collection.cells.firstMatch.waitForExistence(timeout: 5))
            verifyViewport(collection, in: app)
            let first = collection.cells.element(boundBy: 0).frame
            let second = collection.cells.element(boundBy: 1).frame
            XCTAssertEqual(first.minY, second.minY, accuracy: 1)
            XCTAssertEqual(first.width, second.width, accuracy: 1)
            XCTAssertEqual(second.minX - first.maxX, 12, accuracy: 2)
            keepScreenshot("JobsAsyncUIKit UICollectionView 等宽网格", app: app)
            collection.cells.firstMatch.tap()
            XCTAssertTrue(app.staticTexts["jobs.asyncUIKit.controls.example.UICollectionView.output"].waitForExistence(timeout: 5))
            let lastItem = collection.staticTexts["项目 1.20"]
            for _ in 0..<4 where !lastItem.isHittable {
                collection.swipeUp()
            }
            XCTAssertTrue(lastItem.isHittable)
        case "UINavigationController":
            let open = app.buttons["jobs.asyncUIKit.controls.navigation.open"]
            XCTAssertTrue(open.waitForExistence(timeout: 5))
            open.tap()
            let push = app.buttons["jobs.asyncUIKit.controls.navigation.push"]
            XCTAssertTrue(push.waitForExistence(timeout: 5))
            push.tap()
            let detail = app.staticTexts["jobs.asyncUIKit.controls.navigation.detail"]
            XCTAssertTrue(detail.waitForExistence(timeout: 8))
            let close = app.buttons["jobs.asyncUIKit.controls.navigation.close"].firstMatch
            XCTAssertTrue(close.waitForExistence(timeout: 5))
            close.tap()
            XCTAssertTrue(detail.waitForNonExistence(timeout: 5))
        default:
            XCTAssertTrue(app.staticTexts["UIViewController 子页面"].waitForExistence(timeout: 5))
        }
    }

    @MainActor
    private func verifyViewport(_ element: XCUIElement, in app: XCUIApplication) {
        XCTAssertGreaterThan(element.frame.height, app.frame.height * 0.7)
        XCTAssertLessThanOrEqual(app.frame.maxY - element.frame.maxY, 64)
    }

    @MainActor
    func testMomentsOpenAndScroll() {
        let app = openDemo()
        defer { app.terminate() }

        let feed = openMoments(in: app)
        XCTAssertTrue(feed.cells.firstMatch.waitForExistence(timeout: 5))
        let more = feed.buttons["jobs.asyncUIKit.moments.more.1"]
        reveal([more], in: feed)
        let time = feed.staticTexts["jobs.asyncUIKit.moments.time.1"]
        XCTAssertEqual(time.label, "10:09")
        XCTAssertLessThan(time.frame.midX, more.frame.midX)
        XCTAssertGreaterThan(time.frame.midY, feed.buttons["jobs.asyncUIKit.moments.media.1.8"].frame.midY)
        tapCenter(of: more, in: app)
        let like = menuAction("like", in: app)
        XCTAssertTrue(like.waitForExistence(timeout: 5))
        XCTAssertEqual(like.label, "点赞")
        let comment = menuAction("comment", in: app)
        XCTAssertTrue(comment.exists)
        XCTAssertEqual(comment.label, "评论")
        XCTAssertEqual(like.frame.midY, comment.frame.midY, accuracy: 2)
        XCTAssertLessThan(like.frame.midX, comment.frame.midX)
        XCTAssertEqual(comment.frame.maxX - like.frame.minX, 212, accuracy: 2)
        XCTAssertGreaterThanOrEqual(like.frame.height, 44)
        keepScreenshot("JobsAsyncUIKit 朋友圈更多操作", app: app)
        like.tap()
        XCTAssertTrue(like.waitForNonExistence(timeout: 5))
        tapCenter(of: more, in: app)
        XCTAssertTrue(like.waitForExistence(timeout: 5))
        XCTAssertEqual(like.label, "取消 1")
        like.tap()
        XCTAssertTrue(like.waitForNonExistence(timeout: 5))
        tapCenter(of: more, in: app)
        XCTAssertTrue(like.waitForExistence(timeout: 5))
        XCTAssertEqual(like.label, "点赞")
        tapCenter(of: time, in: app)
        XCTAssertTrue(like.waitForNonExistence(timeout: 5))
        tapCenter(of: more, in: app)
        XCTAssertTrue(like.waitForExistence(timeout: 5))
        feed.swipeUp()
        XCTAssertTrue(like.waitForNonExistence(timeout: 5))
        feed.swipeDown()
        reveal([more], in: feed)
        tapCenter(of: more, in: app)
        XCTAssertTrue(like.waitForExistence(timeout: 5))
        feed.swipeDown()
        XCTAssertTrue(like.waitForNonExistence(timeout: 5))

        reveal([more], in: feed)
        tapCenter(of: more, in: app)
        XCTAssertTrue(like.waitForExistence(timeout: 5))
        let photo = feed.buttons["jobs.asyncUIKit.moments.media.1.8"]
        XCTAssertTrue(photo.isHittable)
        tapCenter(of: photo, in: app)
        let close = app.buttons["jobs.mediaGrid.preview.close"]
        XCTAssertTrue(close.waitForExistence(timeout: 5))
        close.tap()
        XCTAssertTrue(like.waitForNonExistence(timeout: 5))
        feed.swipeDown()
        let author = feed.staticTexts["林晴"].firstMatch
        let body = feed.staticTexts["jobs.asyncUIKit.moments.text.1"]
        XCTAssertTrue(author.waitForExistence(timeout: 5))
        XCTAssertTrue(body.waitForExistence(timeout: 5))
        XCTAssertTrue(body.label.contains("遇见周末的光"))
        keepScreenshot("JobsAsyncUIKit 朋友圈滚动复用正文", app: app)
        XCTAssertEqual(app.state, .runningForeground)
    }

    @MainActor
    func testMomentsLongTextExpandsAndCollapsesInline() {
        let app = openDemo()
        defer { app.terminate() }

        _ = openMoments(in: app)
        let body = app.staticTexts["jobs.asyncUIKit.moments.text.1"]
        let expand = app.buttons["jobs.asyncUIKit.moments.expand.1"]
        XCTAssertTrue(body.waitForExistence(timeout: 8))
        XCTAssertTrue(expand.waitForExistence(timeout: 8))
        XCTAssertEqual(expand.label, "显示")
        let collapsedText = body.label
        XCTAssertTrue(collapsedText.contains("…"))
        XCTAssertTrue(collapsedText.hasSuffix("显示"))
        XCTAssertGreaterThan(expand.frame.minX, body.frame.minX)
        XCTAssertLessThan(expand.frame.minY, body.frame.maxY)
        tapCenter(of: expand, in: app)
        let expanded = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "label == %@", "收起"),
            object: expand
        )
        XCTAssertEqual(XCTWaiter.wait(for: [expanded], timeout: 5), .completed)
        XCTAssertGreaterThan(body.label.count, collapsedText.count)
        keepScreenshot("JobsAsyncUIKit 朋友圈展开长文", app: app)

        XCTAssertTrue(expand.exists)
        tapCenter(of: expand, in: app)
        let collapsed = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "label == %@", "显示"),
            object: expand
        )
        XCTAssertEqual(XCTWaiter.wait(for: [collapsed], timeout: 5), .completed)
        XCTAssertEqual(body.label, collapsedText)

    }

    @MainActor
    func testMomentsShowsChineseLetterAndEmojiInitials() {
        let app = openDemo()
        defer { app.terminate() }

        let feed = openMoments(in: app)
        for (postID, initial) in [(1, "林"),
                                  (2, "A"),
                                  (3, "🪴")] {
            let avatar = app.staticTexts["jobs.asyncUIKit.moments.avatar.\(postID)"]
            for _ in 0..<6 where !avatar.exists {
                feed.swipeUp()
            }
            XCTAssertTrue(avatar.waitForExistence(timeout: 5))
            XCTAssertEqual(avatar.label, initial)
        }
    }

    @MainActor
    func testMomentsCommentUsesKeyboardComposer() {
        let app = openDemo()
        defer { app.terminate() }

        let feed = openMoments(in: app)
        let more = feed.buttons["jobs.asyncUIKit.moments.more.1"]
        reveal([more], in: feed)
        tapCenter(of: more, in: app)
        let comment = menuAction("comment", in: app)
        XCTAssertTrue(comment.waitForExistence(timeout: 5))
        comment.tap()

        let keyboard = app.keyboards.firstMatch
        let input = momentElement("composer.input", in: app)
        let send = app.buttons["jobs.asyncUIKit.moments.composer.send"]
        XCTAssertTrue(keyboard.waitForExistence(timeout: 5))
        XCTAssertTrue(input.waitForExistence(timeout: 5))
        XCTAssertTrue(send.waitForExistence(timeout: 5))
        XCTAssertFalse(app.alerts.firstMatch.exists)
        let message = "Test comment"
        let accessoryGap = keyboard.frame.minY - max(input.frame.maxY, send.frame.maxY)
        XCTAssertGreaterThanOrEqual(accessoryGap, -5)
        XCTAssertLessThanOrEqual(accessoryGap, 60)
        input.typeText(message)
        XCTAssertEqual(input.value as? String, message)
        keepScreenshot("JobsAsyncUIKit 朋友圈键盘评论", app: app)
        send.tap()

        XCTAssertTrue(keyboard.waitForNonExistence(timeout: 5))
        let posted = feed.staticTexts.containing(NSPredicate(format: "label CONTAINS %@", message)).firstMatch
        XCTAssertTrue(posted.waitForExistence(timeout: 5))
    }

    @MainActor
    func testMomentsMixedMediaOpensVideoAndReturnsToFeed() {
        let app = openDemo()
        defer { app.terminate() }

        let feed = openMoments(in: app)
        let photo = app.buttons["jobs.asyncUIKit.moments.media.1.0"]
        let video = app.buttons["jobs.asyncUIKit.moments.media.1.1"]
        XCTAssertTrue(photo.waitForExistence(timeout: 8))
        XCTAssertTrue(video.waitForExistence(timeout: 8))
        XCTAssertFalse(photo.frame.intersects(video.frame))
        keepScreenshot("JobsAsyncUIKit 朋友圈图文与视频", app: app)

        tapCenter(of: photo, in: app)
        let close = app.buttons["jobs.mediaGrid.preview.close"]
        let pager = app.scrollViews["jobs.mediaGrid.preview.pager"]
        let volume = app.buttons["jobs.mediaGrid.preview.mute"]
        let indicator = app.descendants(matching: .any)["jobs.mediaGrid.preview.indicator"].firstMatch
        XCTAssertTrue(close.waitForExistence(timeout: 8))
        XCTAssertTrue(pager.exists)
        XCTAssertTrue(app.images["jobs.mediaGrid.preview.image.0"].waitForExistence(timeout: 5))
        XCTAssertEqual(indicator.value as? String, "1 / 9")
        XCTAssertFalse(volume.exists)
        pager.swipeLeft()
        XCTAssertTrue(volume.waitForExistence(timeout: 5))
        XCTAssertEqual(indicator.value as? String, "2 / 9")
        XCTAssertEqual(volume.value as? String, "已静音")
        volume.tap()
        XCTAssertEqual(volume.value as? String, "有声")
        keepScreenshot("JobsAsyncUIKit 朋友圈统一浏览器视频页", app: app)
        let splashVideoEndTimeout: TimeInterval = 25
        let playback = app.buttons["jobs.mediaGrid.preview.playback"]
        let ended = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "label == %@", "播放视频"),
            object: playback
        )
        XCTAssertEqual(XCTWaiter.wait(for: [ended], timeout: splashVideoEndTimeout), .completed)
        pager.swipeLeft()
        XCTAssertTrue(app.images["jobs.mediaGrid.preview.image.2"].waitForExistence(timeout: 5))
        XCTAssertTrue(volume.waitForNonExistence(timeout: 5))
        pager.swipeRight()
        let restarted = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "label == %@", "暂停视频"),
            object: playback
        )
        XCTAssertEqual(XCTWaiter.wait(for: [restarted], timeout: 5), .completed)
        let endedAgain = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "label == %@", "播放视频"),
            object: playback
        )
        XCTAssertEqual(XCTWaiter.wait(for: [endedAgain], timeout: splashVideoEndTimeout), .completed)
        pager.swipeDown()
        XCTAssertTrue(close.waitForNonExistence(timeout: 5))
        XCTAssertTrue(feed.waitForExistence(timeout: 5))

        tapCenter(of: video, in: app)
        XCTAssertTrue(volume.waitForExistence(timeout: 5))
        XCTAssertEqual(volume.value as? String, "已静音")
        pager.swipeUp()
        XCTAssertTrue(close.waitForNonExistence(timeout: 5))
        XCTAssertTrue(video.exists)
    }

    @MainActor
    func testMediaGridDemoSwitchesEditingAndPreview() {
        let app = openGridMenu()
        defer { app.terminate() }

        let entry = app.cells["jobs.mediaGrid.menu.async"]
        XCTAssertTrue(entry.waitForExistence(timeout: 8))
        entry.tap()
        let addTile = app.buttons["jobs.mediaGrid.demo.async.add"]
        XCTAssertTrue(addTile.waitForExistence(timeout: 5))
        addTile.tap()
        verifyMediaSourceSheet(in: app, prefix: "jobs.mediaGrid.demo.async.source", screenshot: "异步九宫格媒体来源面板")
        let editing = app.switches["编辑模式"].firstMatch
        XCTAssertTrue(editing.exists)
        editing.tap()
        XCTAssertTrue(addTile.waitForNonExistence(timeout: 5))
        let tile = app.buttons["jobs.mediaGrid.demo.async.2"]
        XCTAssertTrue(tile.exists)
        tile.tap()
        let close = app.buttons["jobs.mediaGrid.preview.close"]
        XCTAssertTrue(close.waitForExistence(timeout: 5))
        let sound = app.buttons["jobs.mediaGrid.preview.mute"]
        XCTAssertTrue(sound.waitForExistence(timeout: 5))
        XCTAssertEqual(sound.value as? String, "已静音")
        close.tap()
        editing.tap()
        XCTAssertTrue(addTile.waitForExistence(timeout: 5))
    }

    @MainActor
    func testUIKitMediaGridOpensFromBasicNavigationGroup() {
        let app = openGridMenu()
        defer { app.terminate() }

        app.cells["jobs.mediaGrid.menu.native"].tap()
        let addTile = app.buttons["jobs.mediaGrid.demo.native.add"]
        XCTAssertTrue(addTile.waitForExistence(timeout: 5))
        addTile.tap()
        verifyMediaSourceSheet(in: app, prefix: "jobs.mediaGrid.demo.native.source", screenshot: "UIKit 九宫格媒体来源面板")
        let editing = app.switches["编辑模式"].firstMatch
        XCTAssertTrue(editing.exists)
        editing.tap()
        XCTAssertTrue(addTile.waitForNonExistence(timeout: 5))
        let video = app.buttons["jobs.mediaGrid.demo.native.2"]
        XCTAssertTrue(video.exists)
        video.press(forDuration: 0.65)
        let sound = app.buttons["jobs.mediaGrid.preview.mute"]
        XCTAssertTrue(sound.waitForExistence(timeout: 5))
        XCTAssertEqual(sound.value as? String, "已静音")
        app.buttons["jobs.mediaGrid.preview.close"].tap()
        XCTAssertTrue(sound.waitForNonExistence(timeout: 5))
    }

    @MainActor
    func testPostDraftUsesTheSameMediaSourceSheet() {
        let app = openDemo(search: "图文发帖编辑与草稿存取", title: "图文发帖编辑与草稿存取")
        defer { app.terminate() }

        let add = app.buttons["jobs.coverage.post.addMedia"]
        XCTAssertTrue(add.waitForExistence(timeout: 8))
        add.tap()
        verifyMediaSourceSheet(in: app, prefix: "jobs.coverage.post.mediaSource", screenshot: "图文草稿编辑媒体来源面板")
        XCTAssertTrue(add.isHittable)
    }

    @MainActor
    private func verifyMediaSourceSheet(in app: XCUIApplication,
                                        prefix: String,
                                        screenshot: String) {
        let camera = app.buttons[prefix + ".camera"]
        let album = app.buttons[prefix + ".album"]
        let cancel = app.buttons[prefix + ".cancel"]
        XCTAssertTrue(camera.waitForExistence(timeout: 5))
        XCTAssertEqual(camera.label, "拍摄")
        XCTAssertEqual(album.label, "从手机相册选择")
        XCTAssertEqual(cancel.label, "取消")
        XCTAssertGreaterThanOrEqual(camera.frame.width, app.frame.width - 1)
        XCTAssertEqual(camera.frame.minX, album.frame.minX, accuracy: 1)
        XCTAssertLessThan(camera.frame.maxY, album.frame.minY)
        XCTAssertEqual(cancel.frame.minY - album.frame.maxY, 8, accuracy: 1)
        keepScreenshot(screenshot, app: app)
        cancel.tap()
        XCTAssertTrue(cancel.waitForNonExistence(timeout: 5))
    }

    @MainActor
    func testMomentsMediaOnlyPostHasNoTextGap() {
        let app = openDemo()
        defer { app.terminate() }

        let feed = openMoments(in: app)
        let avatar = feed.staticTexts["jobs.asyncUIKit.moments.avatar.5"]
        let firstMedia = feed.buttons["jobs.asyncUIKit.moments.media.5.0"]
        reveal([avatar,
                firstMedia], in: feed)
        XCTAssertFalse(app.staticTexts["jobs.asyncUIKit.moments.text.5"].exists)
        XCTAssertGreaterThanOrEqual(firstMedia.frame.minY, avatar.frame.maxY)
        XCTAssertLessThan(firstMedia.frame.minY - avatar.frame.maxY, 22)
        keepScreenshot("JobsAsyncUIKit 朋友圈纯媒体帖", app: app)
    }

    @MainActor
    private func openGridMenu() -> XCUIApplication {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "RootListVC"]
        app.launchEnvironment["JOBS_HOSTED_TESTS"] = "1"
        app.launch()

        let group = app.cells["jobs.coverage.root.group.JobsMediaGridMenuVC"]
        XCTAssertTrue(group.waitForExistence(timeout: 12))
        let expanded = group.staticTexts.containing(NSPredicate(format: "label ENDSWITH %@", "已展开")).firstMatch
        if !expanded.exists {
            group.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.35)).tap()
        }
        XCTAssertTrue(expanded.waitForExistence(timeout: 6))
        let entry = app.cells["jobs.coverage.root.demo.JobsMediaGridMenuVC"]
        if entry.isHittable {
            entry.tap()
        } else {
            group.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.75)).tap()
        }
        let menu = app.tables["jobs.mediaGrid.menu"]
        XCTAssertTrue(menu.waitForExistence(timeout: 6))
        XCTAssertEqual(menu.cells.count, 2)
        return app
    }

    @MainActor
    private func menuAction(_ name: String, in app: XCUIApplication) -> XCUIElement {
        return app.buttons["jobs.asyncUIKit.moments.actions.\(name)"]
    }

    @MainActor
    private func momentElement(_ key: String, in parent: XCUIElement) -> XCUIElement {
        return parent.descendants(matching: .any)
            .matching(identifier: "jobs.asyncUIKit.moments.\(key)").firstMatch
    }

    @MainActor
    private func reveal(_ elements: [XCUIElement], in feed: XCUIElement) {
        let start = feed.coordinate(withNormalizedOffset: CGVector(dx: 0.3, dy: 0.75))
        let end = feed.coordinate(withNormalizedOffset: CGVector(dx: 0.3, dy: 0.3))
        for _ in 0..<8 {
            if elements.allSatisfy({ isVisible($0, in: feed) }) {
                return
            }
            start.press(forDuration: 0.01, thenDragTo: end)
        }
        for element in elements {
            XCTAssertTrue(isVisible(element, in: feed), "不可见：\(element)")
        }
    }

    @MainActor
    private func isVisible(_ element: XCUIElement, in feed: XCUIElement) -> Bool {
        guard element.exists else {
            return false
        }
        let frame = element.frame
        let viewport = feed.frame
        return element.isHittable && !frame.isEmpty && !frame.isNull
            && frame.minY > viewport.minY + 1
            && frame.maxY < viewport.maxY
    }

    @MainActor
    private func tapCenter(of element: XCUIElement, in app: XCUIApplication) {
        let frame = element.frame
        let offset = CGVector(dx: frame.midX - app.frame.minX, dy: frame.midY - app.frame.minY)
        app.coordinate(withNormalizedOffset: .zero).withOffset(offset).tap()
    }

    @MainActor
    func testTextureMomentsShowsMediaInsidePostCards() {
        let app = openDemo(search: "GKPhotoBrowserByTexture", title: "朋友圈@GKPhotoBrowserByTexture")
        defer { app.terminate() }

        let firstPost = app.staticTexts["User 1"]
        XCTAssertTrue(firstPost.waitForExistence(timeout: 8))
        let feed = app.tables.firstMatch
        XCTAssertTrue(feed.exists)
        keepScreenshot("Texture 朋友圈单视频及多图卡片", app: app)

        let laterPost = app.staticTexts["User 4"]
        for _ in 0..<6 where !laterPost.isHittable {
            feed.swipeUp()
        }
        XCTAssertTrue(laterPost.isHittable)
        keepScreenshot("Texture 朋友圈未填满的媒体网格", app: app)
    }

    @MainActor
    private func openMoments(in app: XCUIApplication) -> XCUIElement {
        let moments = app.cells["jobs.asyncUIKit.moments"]
        XCTAssertTrue(moments.waitForExistence(timeout: 8))
        moments.tap()

        let feed = app.tables["jobs.asyncUIKit.momentsPage"]
        XCTAssertTrue(feed.waitForExistence(timeout: 8))
        return feed
    }

    @MainActor
    private func keepScreenshot(_ name: String, app: XCUIApplication) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
