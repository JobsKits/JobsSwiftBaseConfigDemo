//
//  JobsMediaGridStabilityTests.swift
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import XCTest
@testable import JobsMediaGrid  // 媒体网格与预览

final class JobsMediaGridStabilityTests: XCTestCase {
    @MainActor
    func testGridExposesFirstFreeSlotAndEnforcesNineItemLimit() {
        let grid = JobsMediaGridView().byEditing(true)
        XCTAssertEqual(grid.visibleTileCount, 1)
        XCTAssertEqual(grid.height(for: 312), 100)
        let samples = (0..<12).map { JobsMediaGridItem(kind: .image(Data([$0]))) }
        grid.byAddingItems(samples)
        XCTAssertEqual(grid.items, Array(samples.prefix(9)))
        XCTAssertEqual(grid.visibleTileCount, 9)
        XCTAssertEqual(grid.height(for: 312), 312)

        grid.byRemovingItem(at: 2)
        XCTAssertEqual(grid.items, [samples[0],
                                    samples[1]] + Array(samples[3..<9]))
        XCTAssertEqual(grid.visibleTileCount, 9)
        grid.byEditing(false)
        XCTAssertEqual(grid.visibleTileCount, 8)
        grid.bySwappingItem(at: 0, with: 1).byAddingItems([samples[9]]).byRemovingItem(at: 0)
        XCTAssertEqual(grid.items.first, samples[0])
        XCTAssertEqual(grid.items.count, 8)
    }

    @MainActor
    func testDeletionCompactsResourcesAndNewSelectionAppendsAtTheEnd() {
        let items = (0..<7).map { JobsMediaGridItem(kind: .image(Data([$0]))) }
        let grid = CountingThumbnailGrid().byEditing(true).byItems(items)
        XCTAssertEqual(grid.addTileIndex, 7)
        let initialThumbnails = grid.thumbnailUpdates
        grid.byRemovingItem(at: 2)
        XCTAssertEqual(grid.items, Array(items.prefix(2)) + Array(items.dropFirst(3)))
        XCTAssertEqual(grid.addTileIndex, 6)
        XCTAssertEqual(grid.thumbnailUpdates, initialThumbnails)

        grid.byAddingItems([items[2]])
        XCTAssertEqual(grid.items.last, items[2])
        XCTAssertEqual(grid.addTileIndex, 7)
        grid.byEditing(false)
        XCTAssertNil(grid.addTileIndex)
        XCTAssertEqual(grid.visibleTileCount, 7)
        grid.byEditing(true)
        XCTAssertEqual(grid.addTileIndex, 7)
    }

    @MainActor
    func testStableIDsPreserveOrderAndReportOnlyUserEdits() {
        let first = JobsMediaGridItem(kind: .image(Data([1])))
        let repeated = JobsMediaGridItem(id: first.id, kind: .animatedImage(Data([2])))
        let second = JobsMediaGridItem(kind: .video(URL(fileURLWithPath: "/fixture.mp4")))
        var edits: [[JobsMediaGridItem]] = []
        let grid = JobsMediaGridView()
            .byEditing(true)
            .byOnItemsChange { edits.append($0) }
            .byItems([first,
                      repeated,
                      second])
        XCTAssertEqual(edits.count, 0)
        XCTAssertEqual(grid.items, [first,
                                    second])

        grid.bySwappingItem(at: 0, with: 1)
        grid.byRemovingItem(at: 1)
        XCTAssertEqual(edits, [[second,
                                first],
                               [second]])
        XCTAssertTrue(grid.byItems([]).byEditing(false).items.isEmpty)
        XCTAssertEqual(grid.height(for: 312), 0)
    }

    @MainActor
    func testAutoLayoutMatchesSquareRows() {
        let grid = JobsMediaGridView().byEditing(true)
        grid.byItems((0..<4).map { JobsMediaGridItem(kind: .image(Data([$0]))) })
        let size = grid.systemLayoutSizeFitting(CGSize(width: 312, height: 0),
                                                withHorizontalFittingPriority: .required,
                                                verticalFittingPriority: .fittingSizeLevel)
        XCTAssertEqual(size.height, 206, accuracy: 0.5)
        XCTAssertEqual(size.height, grid.height(for: 312), accuracy: 0.5)
    }
}

@MainActor
private final class CountingThumbnailGrid: JobsMediaGridView {
    private(set) var thumbnailUpdates: [UUID: Int] = [:]

    override func configureThumbnail(_ thumbnail: UIView, item: JobsMediaGridItem?) {
        if let item {
            thumbnailUpdates[item.id, default: 0] += 1
        }
    }
}
