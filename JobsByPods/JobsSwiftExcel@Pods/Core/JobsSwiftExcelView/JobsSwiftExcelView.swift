//
//  JobsSwiftExcelView.swift
//  JobsSwiftExcel
//
//  Created by Jobs on 2026年7月21日，星期二.
//

import UIKit
import SnapKit                    // 自动布局约束
import JobsByUIKit                // UIKit 控件与配置封装
import JobsSwiftDSL               // 链式配置扩展
import JobsSwiftUILabelScrolling  // 标签滚动显示

@MainActor
public final class JobsSwiftExcelView: UIView {

    public private(set) var columns: [JobsSwiftExcelColumn] = []
    public private(set) var rows: [JobsSwiftExcelRow] = []
    /// nil 表示不冻结；N 表示冻结第 0...N 列。
    public private(set) var freezeThroughColumn: Int?
    /// nil 表示不冻结行；N 表示冻结表头和第 0...N 条数据行。
    public private(set) var freezeThroughRow: Int?
    public private(set) var style = JobsSwiftExcelStyle()
    public var onSelectCell: ((JobsSwiftExcelCellContext) -> Void)?
    public var onHorizontalOffsetChange: ((CGFloat) -> Void)?
    public var requiredHeight: CGFloat {
        style.headerHeight + CGFloat(rows.count) * style.rowHeight
    }
    public var horizontalContentOffset: CGFloat {
        horizontalScrollView.contentOffset.x
    }

    private lazy var verticalScrollView: UIScrollView = {
        UIScrollView
            .jobsMake { _ in }
            .byDelegate(self)
            .byAccessibilityIdentifier("jobs.excel.vertical")
            .byShowsHorizontalScrollIndicator(false)
            .byShowsVerticalScrollIndicator(false)
            .byBounces(false)
            .byDirectionalLockEnabled(true)
            .byContentInsetAdjustmentBehavior(.never)
    }()
    private lazy var verticalContentView: UIView = {
        UIView
            .jobsMake { _ in }
            .byAddTo(verticalScrollView)
    }()
    private lazy var frozenPaneView: UIView = {
        UIView
            .jobsMake { _ in }
            .byClipsToBounds(true)
            .byAddTo(self)
    }()
    private lazy var horizontalScrollView: UIScrollView = {
        UIScrollView
            .jobsMake { _ in }
            .byDelegate(self)
            .byAccessibilityIdentifier("jobs.excel.horizontal")
            .byShowsVerticalScrollIndicator(false)
            .byAlwaysBounceVertical(false)
            .byDirectionalLockEnabled(true)
            .byContentInsetAdjustmentBehavior(.never)
            .byAddTo(self)
    }()
    private lazy var scrollContentView: UIView = {
        UIView
            .jobsMake { _ in }
            .byAddTo(horizontalScrollView)
    }()
    private var generatedLabels: [UILabel] = []
    private var frozenLabelCandidates: [(row: Int, label: UILabel)] = []

    public override init(frame: CGRect) {
        super.init(frame: frame)
        jobsCommonInit()
    }

    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        jobsCommonInit()
    }

    public override var intrinsicContentSize: CGSize {
        CGSize(width: UIView.noIntrinsicMetric,
               height: requiredHeight)
    }

    public func configure(columns: [JobsSwiftExcelColumn],
                          rows: [JobsSwiftExcelRow],
                          freezeThroughColumn: Int? = nil,
                          style: JobsSwiftExcelStyle = JobsSwiftExcelStyle()) {
        configure(columns: columns,
                  rows: rows,
                  freezeThroughColumn: freezeThroughColumn,
                  freezeThroughRow: nil,
                  style: style)
    }

    public func configure(columns: [JobsSwiftExcelColumn],
                          rows: [JobsSwiftExcelRow],
                          freezeThroughColumn: Int? = nil,
                          freezeThroughRow: Int?,
                          style: JobsSwiftExcelStyle = JobsSwiftExcelStyle()) {
        self.columns = columns
        self.rows = rows
        self.freezeThroughColumn = freezeThroughColumn
        self.freezeThroughRow = freezeThroughRow
        if frozenRowCount == 0 {
            setVerticalContentOffset(0, animated: false)
        }
        self.style = style.normalized
        reloadData()
    }

    public func reloadData() {
        guard Thread.isMainThread else {
            DispatchQueue.main.async { [weak self] in
                self?.reloadData()
            }
            return
        }
        jobsRemoveGeneratedViews()
        jobsApplyStyle()
        jobsBuildGrid()
        jobsUpdateConstraints()
        invalidateIntrinsicContentSize()
        setNeedsLayout()
    }

    public func setHorizontalContentOffset(_ offset: CGFloat,
                                           animated: Bool) {
        guard offset.isFinite else {
            return
        }
        if window != nil {
            layoutIfNeeded()
        }
        let maximumOffset = max(0,
                                horizontalScrollView.contentSize.width - horizontalScrollView.bounds.width)
        horizontalScrollView.setContentOffset(CGPoint(x: min(max(0,offset),
                                                             maximumOffset),
                                                      y: 0),
                                              animated: animated)
    }

    public func setVerticalContentOffset(_ offset: CGFloat,
                                         animated: Bool) {
        guard verticalScrollView.superview === self else {
            return
        }
        layoutIfNeeded()
        let maximumOffset = max(0,
                                verticalScrollView.contentSize.height - verticalScrollView.bounds.height)
        let clampedOffset = offset.isFinite ? min(max(0, offset), maximumOffset) : 0
        verticalScrollView.setContentOffset(CGPoint(x: 0, y: clampedOffset),
                                            animated: animated)
    }

    public override func layoutSubviews() {
        super.layoutSubviews()
        jobsPositionFrozenRows()
    }
}

private extension JobsSwiftExcelView {

    var resolvedColumnWidths: [CGFloat] {
        columns.map {
            $0.width.isFinite && $0.width > 0 ? min($0.width,
                                                    100_000) : style.defaultColumnWidth
        }
    }

    var frozenColumnCount: Int {
        guard let freezeThroughColumn, !columns.isEmpty, freezeThroughColumn >= 0 else {
            return 0
        }
        return min(freezeThroughColumn,
                   columns.count - 1) + 1
    }

    var frozenRowCount: Int {
        guard let freezeThroughRow, freezeThroughRow >= 0, !rows.isEmpty else {
            return 0
        }
        return min(freezeThroughRow, rows.count - 1) + 1
    }

    func jobsPositionFrozenRows() {
        guard !frozenLabelCandidates.isEmpty else {
            return
        }
        let available = verticalScrollView.bounds.height - style.headerHeight - 1
        let rowsThatFit = Int(min(CGFloat(frozenRowCount), max(0, floor(available / style.rowHeight))))
        let offset = max(0, verticalScrollView.contentOffset.y)
        for (row, label) in frozenLabelCandidates {
            let isPinned = rowsThatFit > 0 && row < rowsThatFit
            label.transform = isPinned ? CGAffineTransform(translationX: 0, y: offset) : .identity
            if row == -1 {
                label.isUserInteractionEnabled = isPinned
            }
        }
    }

    func jobsCommonInit() {
        clipsToBounds = true
        frozenPaneView.byVisible(true)
        horizontalScrollView.byVisible(true)
        scrollContentView.byVisible(true)
        reloadData()
    }

    func jobsMakeLabel() -> UILabel {
        UILabel
            .jobsMake { _ in }
            .byTextAlignment(.center)
            .byBorderWidth(style.gridLineWidth)
            .byBorderColor(style.gridLineColor)
    }

    func jobsRemoveGeneratedViews() {
        generatedLabels.forEach {
            $0.byStopTextScroll()
            $0.removeFromSuperview()
        }
        generatedLabels.removeAll()
        frozenLabelCandidates.removeAll()
    }

    func jobsApplyStyle() {
        let gridContainer: UIView
        if frozenRowCount > 0 {
            if verticalScrollView.superview == nil {
                verticalScrollView.byAddTo(self) { make in
                    make.edges.equalToSuperview()
                }
            }
            verticalScrollView.showsVerticalScrollIndicator = true
            gridContainer = verticalContentView
        } else {
            gridContainer = self
        }
        if frozenPaneView.superview !== gridContainer {
            frozenPaneView.byAddTo(gridContainer)
            horizontalScrollView.byAddTo(gridContainer)
        }
        if gridContainer === self {
            verticalScrollView.removeFromSuperview()
        }
        let allowsBounce = style.bouncesHorizontally && frozenColumnCount == 0
        horizontalScrollView
            .byShowsHorizontalScrollIndicator(style.showsHorizontalScrollIndicator)
            .byBounces(allowsBounce)
            .byAlwaysBounceHorizontal(allowsBounce && !columns.isEmpty)
        scrollContentView.byBackgroundColor(style.bodyBackgroundColor)
    }

    func jobsBuildGrid() {
        let widths = resolvedColumnWidths
        var frozenOffset: CGFloat = 0
        var scrollOffset: CGFloat = 0
        for columnIndex in columns.indices {
            let isFrozen = columnIndex < frozenColumnCount
            let parentView = isFrozen ? frozenPaneView : scrollContentView
            let offset = isFrozen ? frozenOffset : scrollOffset
            let width = widths[columnIndex]
            jobsAddLabel(cell: columns[columnIndex].header,
                         font: style.headerFont,
                         textColor: isFrozen ? style.frozenHeaderTextColor : style.headerTextColor,
                         backgroundColor: isFrozen ? style.frozenHeaderBackgroundColor : style.headerBackgroundColor,
                         parentView: parentView,
                         row: -1,
                         column: columnIndex,
                         top: 0,
                         left: offset,
                         width: width,
                         height: style.headerHeight,
                         selectable: false)
            for rowIndex in rows.indices {
                let cell = rows[rowIndex].cells.indices.contains(columnIndex)
                    ? rows[rowIndex].cells[columnIndex]
                    : JobsSwiftExcelCell(text: "")
                jobsAddLabel(cell: cell,
                             font: style.bodyFont,
                             textColor: isFrozen ? style.primaryTextColor : style.secondaryTextColor,
                             backgroundColor: isFrozen ? style.frozenColumnBackgroundColor : style.bodyBackgroundColor,
                             parentView: parentView,
                             row: rowIndex,
                             column: columnIndex,
                             top: style.headerHeight + CGFloat(rowIndex) * style.rowHeight,
                             left: offset,
                             width: width,
                             height: style.rowHeight,
                             selectable: true)
            }
            if isFrozen {
                frozenOffset += width
            } else {
                scrollOffset += width
            }
        }
        for (_, label) in frozenLabelCandidates.reversed() {
            label.superview?.bringSubviewToFront(label)
        }
    }

    func jobsAddLabel(cell: JobsSwiftExcelCell,
                      font: UIFont,
                      textColor: UIColor,
                      backgroundColor: UIColor,
                      parentView: UIView,
                      row: Int,
                      column: Int,
                      top: CGFloat,
                      left: CGFloat,
                      width: CGFloat,
                      height: CGFloat,
                      selectable: Bool) {
        let label = jobsMakeLabel()
            .byTag(selectable ? row * max(1,columns.count) + column : -1)
            .byAccessibilityIdentifier("jobs.excel.cell.\(row).\(column)")
            .byText(cell.text)
            .byTextColor(textColor)
            .byFont(font)
            .byBackgroundColor(backgroundColor)
            .byTextDisplayMode(cell.textDisplayMode,
                               minimumScaleFactor: cell.minimumScaleFactor,
                               maximumNumberOfLines: cell.maximumNumberOfLines,
                               scrollConfiguration: cell.scrollConfiguration)
        if selectable {
            label.onTap { [weak self] sender in
                self?.jobsHandleCellTap(sender)
            }
        }
        label.byAddTo(parentView) { make in
            make.top.equalToSuperview().offset(top)
            make.left.equalToSuperview().offset(left)
            make.width.equalTo(width)
            make.height.equalTo(height)
        }
        generatedLabels.append(label)
        if frozenRowCount > 0 && row < frozenRowCount {
            frozenLabelCandidates.append((row, label))
        }
    }

    func jobsUpdateConstraints() {
        let widths = resolvedColumnWidths
        let frozenWidth = widths.prefix(frozenColumnCount).reduce(0,
                                                                  +)
        let scrollWidth = widths.dropFirst(frozenColumnCount).reduce(0,
                                                                     +)
        let contentHeight = max(1,
                                requiredHeight)
        if frozenRowCount > 0 {
            verticalContentView.snp.remakeConstraints { make in
                make.edges.equalTo(verticalScrollView.contentLayoutGuide)
                make.width.equalTo(verticalScrollView.frameLayoutGuide)
                make.height.equalTo(contentHeight)
            }
        }
        frozenPaneView.snp.remakeConstraints { make in
            make.top.left.bottom.equalToSuperview()
            make.width.equalTo(frozenWidth).priority(999)
            make.width.lessThanOrEqualToSuperview()
        }
        horizontalScrollView.snp.remakeConstraints { make in
            make.top.right.bottom.equalToSuperview()
            make.left.equalTo(frozenPaneView.snp.right)
        }
        scrollContentView.snp.remakeConstraints { make in
            make.edges.equalToSuperview()
            make.width.equalTo(max(1,scrollWidth))
            make.height.equalTo(contentHeight)
        }
    }

    func jobsHandleCellTap(_ label: UILabel) {
        let columnCount = max(1,
                              columns.count)
        let row = label.tag / columnCount
        let column = label.tag % columnCount
        guard rows.indices.contains(row), columns.indices.contains(column) else {
            return
        }
        let value = rows[row].cells.indices.contains(column) ? rows[row].cells[column].text : ""
        onSelectCell?(JobsSwiftExcelCellContext(row: row,
                                                column: column,
                                                value: value))
    }
}

extension JobsSwiftExcelView: UIScrollViewDelegate {

    public func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard let contentParent = scrollView.superview else {
            return
        }
        if scrollView === verticalScrollView && contentParent === self {
            jobsPositionFrozenRows()
        } else if scrollView === horizontalScrollView {
            onHorizontalOffsetChange?(scrollView.contentOffset.x)
        }
    }
}
