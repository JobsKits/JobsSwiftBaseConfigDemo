//
//  JobsAvatarHistoryStabilityTests.swift
//  JobsAvatarHistory
//
//  Created by Jobs on 2026年11月29日，星期日.
//

import UIKit
import XCTest
import JobsSwiftDSL       // 链式配置扩展
import JobsAvatarHistory  // 头像历史组件

final class JobsAvatarHistoryStabilityTests: XCTestCase {

    @MainActor
    func testGalleryDeduplicatesContentAndCanExcludeCurrentAvatar() throws {
        let header = JobsAvatarHistoryHeader()
        let gallery = try XCTUnwrap(header.subviews.compactMap { $0 as? UICollectionView }.first)
        let pages = try XCTUnwrap(header.subviews.compactMap { $0 as? UIPageControl }.first)
        var configuredIDs: [String?] = []
        header.configureAvatar = { _, id in
            configuredIDs.append(id)
        }

        header.setContent(currentID: "current", historyIDs: ["older",
                                                             "",
                                                             "current",
                                                             "older",
                                                             "oldest"])

        XCTAssertEqual(pages.numberOfPages, 3)
        XCTAssertTrue(gallery.isScrollEnabled)
        XCTAssertEqual(configuredIDs, ["current"])

        header.includesCurrentInGallery = false
        header.setContent(currentID: "current", historyIDs: ["older",
                                                             "older",
                                                             ""])

        XCTAssertEqual(pages.numberOfPages, 1)
        XCTAssertFalse(gallery.isScrollEnabled)
        XCTAssertEqual(configuredIDs, ["current",
                                       "current"])

        header.setContent(currentID: nil, historyIDs: [])

        XCTAssertEqual(pages.numberOfPages, 0)
        XCTAssertEqual(header.collectionView(gallery, numberOfItemsInSection: 0), 1)
        XCTAssertEqual(configuredIDs, ["current",
                                       "current",
                                       nil])
    }

    @MainActor
    func testShowHistoryKeepsSelectionAcrossReorderingAndClampsAfterDeletion() throws {
        let header = JobsAvatarHistoryHeader()
        let pages = try XCTUnwrap(header.subviews.compactMap { $0 as? UIPageControl }.first)
        let table = makeTable()
        header.setContent(currentID: "current", historyIDs: ["selected",
                                                             "older"])

        header.showHistory(itemID: "selected")
        XCTAssertFalse(header.isExpanded)

        header.attach(to: table)
        header.showHistory(itemID: "missing")
        XCTAssertFalse(header.isExpanded)

        header.showHistory(itemID: "selected")
        XCTAssertTrue(header.isExpanded)
        XCTAssertTrue(table.tableHeaderView === header)
        XCTAssertGreaterThan(header.frame.height, JobsAvatarHistoryHeader.collapsedHeight)
        XCTAssertEqual(pages.currentPage, 1)

        header.setContent(currentID: "current", historyIDs: ["older",
                                                             "selected"])
        XCTAssertEqual(pages.currentPage, 2)

        header.setContent(currentID: "current", historyIDs: ["older"])
        XCTAssertEqual(pages.currentPage, 1)

        header.resetExpansion()
        XCTAssertFalse(header.isExpanded)
        XCTAssertEqual(header.frame.height, JobsAvatarHistoryHeader.collapsedHeight)
        XCTAssertTrue(pages.isHidden)
    }

    @MainActor
    func testPullCommitsOnlyAfterCrossingThresholdOnAttachedTable() {
        let header = JobsAvatarHistoryHeader()
        let table = makeTable()
        let unrelatedTable = makeTable()
        header.attach(to: table)
        header.setContent(currentID: "current", historyIDs: ["older"])

        unrelatedTable.byContentOffsetBy(CGPoint(x: 0, y: -100 - unrelatedTable.adjustedContentInset.top))
        header.updateScroll(unrelatedTable)
        header.endPull(in: unrelatedTable)
        XCTAssertFalse(header.isExpanded)

        table.byContentOffsetBy(CGPoint(x: 0, y: -30 - table.adjustedContentInset.top))
        header.updateScroll(table)
        header.endPull(in: table)
        XCTAssertFalse(header.isExpanded)
        XCTAssertEqual(header.frame.height, JobsAvatarHistoryHeader.collapsedHeight)

        table.byContentOffsetBy(CGPoint(x: 0, y: -100 - table.adjustedContentInset.top))
        header.updateScroll(table)
        header.endPull(in: table)
        XCTAssertTrue(header.isExpanded)
        XCTAssertGreaterThan(header.frame.height, JobsAvatarHistoryHeader.collapsedHeight)
        header.resetExpansion()
    }

    @MainActor
    func testDeleteMenuIsOfferedOnlyForConfiguredHistoryItem() throws {
        let header = JobsAvatarHistoryHeader()
        let gallery = try XCTUnwrap(header.subviews.compactMap { $0 as? UICollectionView }.first)
        let item = IndexPath(item: 0, section: 0)
        header.setContent(currentID: "current", historyIDs: ["older"])

        XCTAssertNil(header.collectionView(gallery, contextMenuConfigurationForItemAt: item, point: .zero))

        header.deleteActionTitle = "删除"
        header.onRequestDelete = { _ in }
        let menu = try XCTUnwrap(header.collectionView(gallery, contextMenuConfigurationForItemAt: item, point: .zero))
        XCTAssertEqual(menu.identifier as? String, "current")

        let missing = IndexPath(item: 2, section: 0)
        XCTAssertNil(header.collectionView(gallery, contextMenuConfigurationForItemAt: missing, point: .zero))
    }

    @MainActor
    private func makeTable() -> UITableView {
        UITableView.jobsMake {
            $0.byFrame(CGRect(x: 0, y: 0, width: 320, height: 640))
        }
    }
}
