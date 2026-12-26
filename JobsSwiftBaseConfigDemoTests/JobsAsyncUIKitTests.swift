//
//  JobsAsyncUIKitTests.swift
//  JobsSwiftBaseConfigDemoTests
//  Created by Jobs on 2026年12月3日，星期四.
//

import UIKit
import XCTest
import CoreText
import Foundation
import AVFoundation
import JobsAsyncUIKit                     // 异步界面组件
import JobsSwiftBaseDefines               // 基础常量与系统工具
@testable import JobsSwiftBaseConfigDemo  // Swift 示例应用测试入口

final class JobsAsyncUIKitTests: XCTestCase {
    @MainActor
    func testDemoPlaceholderTracksTheAppTheme() {
        let center = JobsThemeCenter.shared
        let previous = center.currentMode
        defer {
            center.setMode(previous)
        }

        center.setMode(.light)
        let view = JobsAsyncUIKitDemoAppearance.renderView()
        let light = view.placeholderColor
        XCTAssertEqual(light, center.resolvedColor(.backgroundSecondary))

        center.setMode(.dark)
        XCTAssertEqual(view.placeholderColor, center.resolvedColor(.backgroundSecondary))
        XCTAssertNotEqual(view.placeholderColor, light)
    }

    @MainActor
    func testFeedAssetsArePackagedAndDistinct() throws {
        let urls = (1...9).compactMap { index in
            Bundle.main.url(forResource: "JobsAsyncMoments\(index)", withExtension: "jpg")
        }
        XCTAssertEqual(urls.count, 9)
        let images = try urls.map { try Data(contentsOf: $0) }
        XCTAssertEqual(Set(images).count, 9)
        XCTAssertTrue(images.allSatisfy { $0.starts(with: [0xff,
                                                           0xd8]) })
    }

    @MainActor
    func testFirstPostHasNineMediaItemsAndBundledVideoLoads() async throws {
        let post = try XCTUnwrap(AsyncMomentsContent.page(startingAt: 1).first)
        XCTAssertEqual(post.media.count, 9)
        guard case let .video(url) = post.media[1] else {
            return XCTFail("九宫格第 2 格应是视频。")
        }
        XCTAssertEqual(url, JobsAppSplashVideo.url)
        XCTAssertEqual(url.lastPathComponent, "welcome_video.mp4")
        guard case let .animated(animation) = post.media[2] else {
            return XCTFail("九宫格第 3 格应是动图。")
        }
        XCTAssertTrue(animation.starts(with: Array("GIF".utf8)))
        XCTAssertEqual(post.time, "10:09")
        let tracks = try await AVURLAsset(url: url).loadTracks(withMediaType: .video)
        XCTAssertFalse(tracks.isEmpty)
        XCTAssertEqual(AsyncMomentsContent.gridItems(post.media).count, 9)
    }

    @MainActor
    func testBodyLayoutOnlyAddsExpandToTextThatExceedsThreeLines() throws {
        let font = JobsAsyncUIKitMomentBodyLayout.Font(value: UIFont.systemFont(ofSize: 16) as CTFont)
        let text = String(repeating: "今天遇见了海。👩‍💻回来的路上看着晚霞。", count: 8)
        let collapsed = JobsAsyncUIKitMomentBodyLayout.make(text: text, font: font, width: 220, expanded: false)
        let expanded = JobsAsyncUIKitMomentBodyLayout.make(text: text, font: font, width: 220, expanded: true)
        let short = JobsAsyncUIKitMomentBodyLayout.make(text: "今天遇见了海。", font: font, width: 220, expanded: false)
        let action = try XCTUnwrap(collapsed.actionFrame)
        XCTAssertTrue(collapsed.text.hasSuffix("…\u{00a0}显示"))
        XCTAssertGreaterThan(action.width, 0)
        XCTAssertLessThanOrEqual(action.maxX, 220)
        XCTAssertLessThanOrEqual(action.maxY, collapsed.height)
        XCTAssertTrue(expanded.text.hasPrefix(text))
        XCTAssertEqual(expanded.actionText, "收起")
        XCTAssertGreaterThan(expanded.height, collapsed.height)
        XCTAssertEqual(short.text, "今天遇见了海。")
        XCTAssertNil(short.actionText)
        XCTAssertNil(short.actionFrame)
    }
}
