//
//  JobsSearcherStabilityTests.swift
//  JobsSwiftSearcher
//
//  Created by Jobs on 2026年11月14日，星期六.
//

import UIKit
import XCTest
import JobsSwiftSearcher  // 列表查找与搜索

final class JobsSearcherStabilityTests: XCTestCase {

    func testHistoryScopeSeparatesAccountsWithoutWritingPreferences() {
        let configuration = JobsSwiftSearcherConfig()
        configuration.historyStorageKey = "test.history"
        XCTAssertEqual(configuration.effectiveHistoryStorageKey, "test.history")
        configuration.historyScope = "account-a"
        let first = configuration.effectiveHistoryStorageKey
        configuration.historyScope = "account-b"
        XCTAssertNotEqual(first, configuration.effectiveHistoryStorageKey)
        XCTAssertTrue(first.hasPrefix("test.history.account."))
        configuration.historyScope = ""
        XCTAssertEqual(configuration.effectiveHistoryStorageKey, "test.history")
    }

    func testDefaultConfigurationsDoNotShareMutableSettings() {
        let first = JobsSwiftSearcherConfig.defaultConfig
        let second = JobsSwiftSearcherConfig.defaultConfig
        first.maxHistoryCount = 1
        first.persistsHistory = false
        XCTAssertEqual(second.maxHistoryCount, 20)
        XCTAssertTrue(second.persistsHistory)
    }

    @MainActor
    func testVisibleCancelUsesARoundedBackground() throws {
        let configuration = JobsSwiftSearcherConfig()
        configuration.showsCancelButton = true
        let searcher = JobsSwiftSearcherView(config: configuration)
        let cancelID = configuration.accessibilityIdentifierPrefix + ".cancel"
        func findCancel(in view: UIView) -> UIButton? {
            if let button = view as? UIButton, button.accessibilityIdentifier == cancelID {
                return button
            }
            return view.subviews.lazy.compactMap { findCancel(in: $0) }.first
        }
        let button = try XCTUnwrap(findCancel(in: searcher))
        let background = try XCTUnwrap(button.configuration?.background)
        let color = try XCTUnwrap(background.backgroundColor)
        XCTAssertFalse(button.isHidden)
        XCTAssertGreaterThan(background.cornerRadius, 0)
        XCTAssertGreaterThan(color.resolvedColor(with: UITraitCollection(userInterfaceStyle: .light)).cgColor.alpha, 0)
        XCTAssertGreaterThan(color.resolvedColor(with: UITraitCollection(userInterfaceStyle: .dark)).cgColor.alpha, 0)
    }
}
