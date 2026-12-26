//
//  RootFoldDemoItemCellTests.swift
//  JobsSwiftBaseConfigDemoTests
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import XCTest
import JobsSwiftTimer                     // 计时器封装
@testable import JobsSwiftBaseConfigDemo  // Swift 示例应用测试入口
import JobsSwiftUILabelScrolling          // 标签滚动显示

final class RootFoldDemoItemCellTests: XCTestCase {

    @MainActor
    func testLeadingIconAlignmentWhileTitleScrolls() async throws {
        let title = "手写板｜本地保存编码、字迹恢复与未保存离开确认"
        let group = RootFoldTableCell(style: .default, reuseIdentifier: nil)
        group.configure(groupTitle: "功能", sectionNumber: 1,
                        items: [("👩🏽‍💻 " + title, LGOEditProfileDemoVC.self),
                                (title, JobsAsyncUIKitDemoVC.self)],
                        expanded: true, searchKeyword: "", onSelectItem: { _ in }, pinItem: { _ in })
        let table = UITableView()
        let emojiCell = try XCTUnwrap(group.tableView(table, cellForRowAt: IndexPath(row: 0, section: 0)) as? RootFoldDemoItemCell)
        let symbolCell = try XCTUnwrap(group.tableView(table, cellForRowAt: IndexPath(row: 1, section: 0)) as? RootFoldDemoItemCell)
        for cell in [emojiCell,
                     symbolCell] {
            cell.frame = CGRect(x: 0, y: 0, width: 320, height: 56)
            cell.layoutIfNeeded()
            cell.titleLabel.byStopTextScroll()
            XCTAssertEqual(cell.titleLabel.text, title)
        }

        let emojiColumn = try XCTUnwrap(emojiCell.contentView.subviews.first(where: \.accessibilityElementsHidden))
        let symbolColumn = try XCTUnwrap(symbolCell.contentView.subviews.first(where: \.accessibilityElementsHidden))
        let emoji = try XCTUnwrap(emojiColumn.subviews.compactMap { $0 as? UILabel }.first)
        let symbol = try XCTUnwrap(symbolColumn.subviews.compactMap { $0 as? UIImageView }.first)
        XCTAssertEqual(emoji.text, "👩🏽‍💻")
        XCTAssertNotNil(symbol.image)
        XCTAssertEqual(emojiColumn.frame, symbolColumn.frame)
        XCTAssertFalse(emojiColumn.frame.isEmpty)
        XCTAssertEqual(emojiCell.titleLabel.frame.minX, symbolCell.titleLabel.frame.minX, accuracy: 0.5)

        let iconFrame = emojiColumn.frame
        try await verifyTitleMoves(in: emojiCell)
        XCTAssertEqual(emojiColumn.frame, iconFrame)
        XCTAssertEqual(emoji.text, "👩🏽‍💻")
    }

    @MainActor
    func testProgressRowsShowAStaticIconAndTheFullChargingAnimationInTheTitle() async throws {
        let longTitle = "自定义进度条（进度值加前进方向，再查看完整的充电式动效）"
        let group = RootFoldTableCell(style: .default, reuseIdentifier: nil)
        group.configure(groupTitle: "进度",
                        sectionNumber: 1,
                        items: [("系统进度条", JobsSysProgressDemoVC.self),
                                ("🔋 " + longTitle, JobsProgressDemoVC.self),
                                ("其他", JobsAsyncUIKitDemoVC.self)],
                        expanded: true,
                        searchKeyword: "",
                        onSelectItem: { _ in },
                        pinItem: { _ in })
        let table = UITableView()
        let cells = try (0..<3).map { row in
            return try XCTUnwrap(group.tableView(table, cellForRowAt: IndexPath(row: row, section: 0)) as? RootFoldDemoItemCell)
        }
        var images: [UIImage] = []
        for cell in cells {
            cell.frame = CGRect(x: 0, y: 0, width: 250, height: 56)
            cell.layoutIfNeeded()
            let iconColumn = try XCTUnwrap(cell.contentView.subviews.first(where: \.accessibilityElementsHidden))
            let image = try XCTUnwrap(iconColumn.subviews.compactMap { $0 as? UIImageView }.first?.image)
            images.append(image)
            guard cell !== cells[2] else {
                XCTAssertNil(cell.titleChargingProgress)
                continue
            }

            let charging = try XCTUnwrap(cell.titleChargingProgress)
            let titleRow = try XCTUnwrap(cell.titleLabel.superview)
            XCTAssertTrue(charging.superview === titleRow)
            let chargingFrame = charging.convert(charging.bounds, to: cell.contentView)
            XCTAssertGreaterThan(chargingFrame.width, 0)
            XCTAssertGreaterThan(chargingFrame.minX, iconColumn.frame.maxX)
            XCTAssertLessThan(charging.frame.maxX, cell.titleLabel.frame.minX)
            XCTAssertTrue(titleRow.bounds.contains(charging.frame))
            XCTAssertEqual(charging.subviews.count, 3)
            XCTAssertTrue(charging.subviews.allSatisfy { charging.bounds.contains($0.frame) })

            for (phase, expected) in [(0, 1),
                                      (1, 2),
                                      (2, 3),
                                      (0, 1)] {
                charging.update(phase: phase)
                let active = charging.subviews.filter { ($0.backgroundColor?.cgColor.alpha ?? 0) > 0.9 }
                XCTAssertEqual(active.count, expected)
            }
            if cell === cells[1] {
                cell.titleLabel.byStopTextScroll()
                XCTAssertEqual(cell.titleLabel.text, longTitle)
                try await verifyTitleMoves(in: cell)
                XCTAssertEqual(charging.convert(charging.bounds, to: cell.contentView), chargingFrame)
            }
        }
        XCTAssertNotEqual(images[0], images[1])
    }

    @MainActor
    private func verifyTitleMoves(in cell: RootFoldDemoItemCell) async throws {
        let label = cell.titleLabel
        label.byTextDisplayMode(.scrolling,
                                scrollConfiguration: .continuous(speed: 60,
                                                                  startDelay: 0,
                                                                  timerKind: .gcd,
                                                                  respectsReduceMotion: false))
        defer { label.byStopTextScroll() }

        let deadline = Date().addingTimeInterval(3)
        var moved = false
        while !moved, Date() < deadline {
            moved = (label.layer.sublayers ?? []).flatMap { viewport in
                return viewport.sublayers ?? []
            }.contains { layer in
                return layer.affineTransform().tx < -1
            }
            if !moved {
                try await Task.sleep(nanoseconds: 50_000_000)
            }
        }
        XCTAssertTrue(moved, "过长的标题应该出现横向位移。")
    }
}
