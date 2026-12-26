//
//  JobsAsyncMediaGridStabilityTests.swift
//  JobsAsyncMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import XCTest
import JobsMediaGrid                 // 媒体网格与预览
@testable import JobsAsyncMediaGrid  // 异步媒体网格

final class JobsAsyncMediaGridStabilityTests: XCTestCase {
    @MainActor
    func testUsesAsyncRenderViewForThumbnailContent() {
        let grid = JobsAsyncMediaGridView()
        let thumbnail = grid.makeThumbnailView()
        XCTAssertTrue(thumbnail.subviews.contains { NSStringFromClass(type(of: $0)).contains("JobsAsyncUIKitRenderView") })

        let item = JobsMediaGridItem(kind: .animatedImage(Data([1,
                                                                2,
                                                                3])))
        grid.configureThumbnail(thumbnail, item: item)
        grid.configureThumbnail(thumbnail, item: nil)
        grid.byEditing(true).byItems([item])
        XCTAssertEqual(grid.items, [item])
        XCTAssertEqual(grid.height(for: 312), 100)
    }
}
