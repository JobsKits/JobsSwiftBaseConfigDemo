//
//  JobsExcelStabilityTests.swift
//  JobsSwiftExcel
//
//  Created by Jobs on 2026年11月14日，星期六.
//

import UIKit
import XCTest
import JobsSwiftExcel  // 电子表格工具

final class JobsExcelStabilityTests: XCTestCase {

    func testRowsPreserveEmptyAndUnicodeCellsInOrder() {
        let row = JobsSwiftExcelRow(values: ["",
                                             "藏文 བོད་",
                                             "42"])
        XCTAssertEqual(row.cells.map(\.text), ["",
                                               "藏文 བོད་",
                                               "42"])
        XCTAssertTrue(JobsSwiftExcelRow(values: []).cells.isEmpty)
    }

    func testEditingCopiedRowDoesNotMutateOriginalRow() {
        let original = JobsSwiftExcelRow(values: ["原值"])
        var copy = original
        copy.cells[0].text = "新值"
        XCTAssertEqual(original.cells[0].text, "原值")
        XCTAssertEqual(copy.cells[0].text, "新值")
        let column = JobsSwiftExcelColumn(title: "标题", width: 128)
        XCTAssertEqual(column.header.text, "标题")
        XCTAssertEqual(column.width, 128)
    }

    @MainActor
    func testFrozenColumnsKeepTheScrollBoundaryAttached() throws {
        let columns = [JobsSwiftExcelColumn(title: "冻结列",
                                            width: 80),
                       JobsSwiftExcelColumn(title: "滚动列",
                                            width: 320)]
        let rows = [JobsSwiftExcelRow(values: ["A",
                                               "B"])]
        let style = JobsSwiftExcelStyle(bouncesHorizontally: true)
        let excel = JobsSwiftExcelView(frame: CGRect(x: 0, y: 0, width: 200, height: 160))

        excel.configure(columns: columns, rows: rows, freezeThroughColumn: 0, style: style)
        excel.layoutIfNeeded()
        let scrollPane = try XCTUnwrap(excel.subviews.compactMap { $0 as? UIScrollView }.first)
        let frozenPane = try XCTUnwrap(excel.subviews.first { $0 !== scrollPane })
        XCTAssertEqual(frozenPane.frame.maxX, scrollPane.frame.minX, accuracy: 0.01)
        XCTAssertFalse(scrollPane.bounces)
        XCTAssertFalse(scrollPane.alwaysBounceHorizontal)
        XCTAssertEqual(scrollPane.contentInsetAdjustmentBehavior, .never)
        excel.setHorizontalContentOffset(70, animated: false)
        XCTAssertEqual(excel.horizontalContentOffset, 70, accuracy: 0.01)
        excel.setHorizontalContentOffset(-40, animated: false)
        XCTAssertEqual(excel.horizontalContentOffset, 0, accuracy: 0.01)

        excel.configure(columns: columns, rows: rows, style: style)
        XCTAssertTrue(scrollPane.bounces)
        XCTAssertTrue(scrollPane.alwaysBounceHorizontal)
    }
}
