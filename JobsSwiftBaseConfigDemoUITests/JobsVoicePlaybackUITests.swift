//
//  JobsVoicePlaybackUITests.swift
//  JobsSwiftBaseConfigDemoUITests
//
//  Created by Jobs on 2026年11月27日，星期五.
//

import XCTest

final class JobsVoicePlaybackUITests: XCTestCase {
    @MainActor
    func testPlayPauseRatesAndCloseInVoiceDemo() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "JobsVoicePlaybackDemoVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launch()
        let voice = app.buttons["voice.demo.message"]
        XCTAssertTrue(voice.waitForExistence(timeout: 20))
        let title = app.staticTexts["语音消息与倍速播放"].firstMatch
        XCTAssertTrue(title.exists)
        XCTAssertGreaterThan(voice.frame.minY, title.frame.maxY)
        XCTAssertTrue(voice.isHittable)
        voice.tap()
        let toggle = app.buttons["voice.playback.toggle"]
        XCTAssertTrue(toggle.waitForExistence(timeout: 5), app.debugDescription)
        XCTAssertEqual(toggle.label, "暂停")
        toggle.tap()
        XCTAssertEqual(toggle.label, "播放")
        toggle.tap()
        XCTAssertEqual(toggle.label, "暂停")
        toggle.tap()

        let rate = app.buttons["voice.playback.rate"]
        XCTAssertEqual(rate.value as? String, "1×")
        for value in ["2×",
                      "3×",
                      "5×",
                      "1×"] {
            rate.tap()
            XCTAssertEqual(rate.value as? String, value)
        }
        let waveform = app.descendants(matching: .any).matching(identifier: "voice.demo.waveform").firstMatch
        XCTAssertTrue(waveform.waitForExistence(timeout: 5))
        waveform.coordinate(withNormalizedOffset: CGVector(dx: 0.12, dy: 0.5)).press(
            forDuration: 0.05, thenDragTo: waveform.coordinate(withNormalizedOffset: CGVector(dx: 0.69, dy: 0.5)))
        XCTAssertEqual(toggle.label, "播放")
        let progress = (waveform.value as? String ?? "").filter(\.isNumber)
        XCTAssertTrue((55...83).contains(Int(progress) ?? 0))
        app.buttons["voice.playback.close"].tap()
        XCTAssertFalse(toggle.isHittable)
    }

    @MainActor
    func testRecordPlayAndSwipeToDeleteTemporaryVoice() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "JobsVoicePlaybackDemoVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launch()
        let record = app.buttons["voice.demo.record"]
        XCTAssertTrue(record.waitForExistence(timeout: 20))
        record.tap()
        let board = XCUIApplication(bundleIdentifier: "com.apple.springboard")
        let permission = board.alerts.buttons.matching(NSPredicate(format: "label IN %@", ["Allow",
                                                                                           "OK",
                                                                                           "允许",
                                                                                           "好"])).firstMatch
        if permission.waitForExistence(timeout: 3) {
            permission.tap()
        }
        let end = NSPredicate(format: "label CONTAINS %@", "结束录音")
        let isRecording = XCTNSPredicateExpectation(predicate: end, object: record)
        XCTAssertEqual(XCTWaiter.wait(for: [isRecording], timeout: 6), .completed)
        let ready = expectation(description: "Samples are available")
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            ready.fulfill()
        }
        wait(for: [ready], timeout: 3)
        record.tap()
        let recorded = app.buttons["voice.demo.recording"]
        XCTAssertTrue(recorded.waitForExistence(timeout: 5))
        recorded.tap()
        XCTAssertTrue(app.buttons["voice.playback.toggle"].waitForExistence(timeout: 5))
        let cell = app.cells.containing(.button, identifier: "voice.demo.recording").firstMatch
        let right = cell.coordinate(withNormalizedOffset: CGVector(dx: 0.90, dy: 0.85))
        let left = cell.coordinate(withNormalizedOffset: CGVector(dx: 0.15, dy: 0.85))
        right.press(forDuration: 0.05, thenDragTo: left)
        let delete = app.buttons["删除"].firstMatch
        XCTAssertTrue(delete.waitForExistence(timeout: 4))
        delete.tap()
        XCTAssertTrue(recorded.waitForNonExistence(timeout: 5))
        XCTAssertTrue(app.buttons["voice.demo.message"].exists)
    }
}
