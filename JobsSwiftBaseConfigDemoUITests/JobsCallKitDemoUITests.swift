//
//  JobsCallKitDemoUITests.swift
//  JobsSwiftBaseConfigDemoUITests
//
//  Created by Jobs on 2026年12月25日，星期五.
//

import XCTest

final class JobsCallKitDemoUITests: XCTestCase {
    @MainActor
    func testExpiredSampleAndRegistrationGuidance() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments = ["--jobs-coverage-route",
                               "JobsCallKitDemoVC",
                               "-AppleLanguages",
                               "(zh-Hans)"]
        app.launch()
        let call = app.buttons["jobs.callkit.call"]
        let valid = app.buttons["jobs.callkit.valid"]
        let expired = app.buttons["jobs.callkit.expired"]
        let push = app.buttons["jobs.callkit.voip"]
        let status = app.textViews["jobs.callkit.status"]
        XCTAssertTrue(call.waitForExistence(timeout: 20))
        for button in [call,
                       valid,
                       expired,
                       push] {
            XCTAssertTrue(button.isHittable)
        }
        XCTAssertEqual(call.label, "演示系统来电")
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "JobsCallKitDemoVC"
        attachment.lifetime = .keepAlways
        add(attachment)
        expired.tap()
        XCTAssertTrue((status.value as? String)?.hasPrefix("邀请已过期，已拒绝") == true)
        XCTAssertEqual(call.label, "演示系统来电")
        XCTAssertTrue(valid.isEnabled)
        #if targetEnvironment(simulator)
        // 基座未启用后台 VoIP，检查配置提示，不使用真实推送证书。
        push.tap()
        XCTAssertTrue((status.value as? String)?.hasPrefix("请在签名的真机工程") == true)
        XCTAssertEqual(push.label, "注册 VoIP 推送")

        // 模拟器可能拒绝 CallKit 的系统来电。两种结果都要有明确状态且不得残留。
        for button in [valid,
                       call] {
            button.tap()
            let snapshot = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
            snapshot.name = button.identifier
            snapshot.lifetime = .keepAlways
            add(snapshot)
            let summary = status.value as? String ?? ""
            if summary.hasPrefix("系统未接受来电") {
                XCTAssertTrue(valid.isEnabled)
            } else {
                XCTAssertTrue(summary.hasPrefix("等待接听"), summary)
                XCTAssertFalse(valid.isEnabled)
                XCTAssertEqual(call.label, "结束通话")
                if call.isHittable {
                    call.tap()
                }
            }
            XCTAssertTrue(valid.wait(for: \.isEnabled,
                                     toEqual: true,
                                     timeout: 35))
            XCTAssertEqual(call.label, "演示系统来电")
        }
        #endif
    }
}
