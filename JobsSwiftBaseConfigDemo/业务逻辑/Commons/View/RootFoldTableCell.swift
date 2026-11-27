//
//  RootFoldTableCell.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif

import JobsByUIKit
import JobsIconfont
import JobsImageRotation
import JobsSwiftDSL
import JobsSwiftAppTools
import JobsSwiftBaseDefines
import JobsSwiftCountryCodeCtrl
import JobsSwiftUILabelScrolling
import SnapKit

#if DEBUG
import JobsDebugPanel
#endif

// ================================== RootFoldTableCell（折叠 + 内嵌Table） ==================================
final class RootFoldTableCell: UITableViewCell,
                               UITableViewCellInsetProtocol,
                               UITableViewCellRoundable {

    typealias DemoItem = (title: String, vcType: UIViewController.Type)
    let contentInsets: UIEdgeInsets = .zero
    let shouldInsetSeparator = false
    let cornerRadius: CGFloat = 14
    // MARK: - Layout
    private static let vInset: CGFloat = 8
    private static let cardHorizontalInset: CGFloat = 10
    private static let headerHorizontalInset: CGFloat = 16
    private static let chevronSize: CGFloat = 16
    private static let chevronSpacing: CGFloat = 10
    private static let countSpacing: CGFloat = 8
    private static let sectionNumberDiameter: CGFloat = 22
    private static let sectionNumberSpacing: CGFloat = 8
    private static let titleFont = JobsFont.systemFont(ofSize: 17,
                                                       weight: .medium)
    private static let subTitleFont = JobsFont.systemFont(ofSize: 13,
                                                          weight: .regular)
    private static let headerTitleTop: CGFloat = 11
    private static let headerTitleGap: CGFloat = 5
    private static let headerTitleBottom: CGFloat = 10
    private static let minimumHeaderHeight: CGFloat = 64
    static let estimatedRowHeight = minimumHeaderHeight + vInset * 2
    private static let innerRowH: CGFloat = 56
    private static let innerTitleFont = JobsFont.systemFont(ofSize: 17,
                                                            weight: .regular)
    private static let innerSubTitleFont = JobsFont.systemFont(ofSize: 12,
                                                               weight: .regular)
    private static let innerTop: CGFloat = 10
    private static let innerBottom: CGFloat = 10
    private static let innerCellReuseID = "RootFoldInnerCell"
    private static let animatedTitleIconSize = CGSize(width: 22,
                                                      height: 22)
    private static let animatedTitleIconTextGap: CGFloat = 6
    private static var animatedTitleTextLeadingInset: CGFloat {
        animatedTitleIconSize.width + animatedTitleIconTextGap
    }
    // MARK: - Data
    private var items: [DemoItem] = []
    private var innerSections: [(title: String?, rows: Range<Int>)] = [(nil, 0..<0)]
    private var onSelectItem: ((Int) -> Void)?
    private var onPinItem: ((Int) -> Void)?
    private var pinAccessoryIndex: Int?
    private var pinnedSectionStyle = false
    private var isExpanded: Bool = false
    private var chargingProgressPhase = 0
    private var innerTableHeight: Constraint?
    private var detailClipHeight: Constraint?
    private var groupTitle = ""
    private var sectionNumber = 0
    private var searchKeyword = ""
    // MARK: - Lazy UI
    private lazy var card: UIView = {
        UIView
            .jobsMake { _ in }
            .byBackgroundColor(RootListPreferences.foldCardBackgroundColor)
            .byCornerRadius(cornerRadius)
            .byClipsToBounds(YES)
            .byAddTo(contentView) { make in
                make.top.equalToSuperview().offset(Self.vInset)
                make.bottom.equalToSuperview().inset(Self.vInset)
                make.left.equalToSuperview().offset(Self.cardHorizontalInset)
                make.right.equalToSuperview().inset(Self.cardHorizontalInset)
            }
    }()

    private lazy var header: UIView = {
        UIView
            .jobsMake { _ in }
            .byAddTo(card) { make in
                make.top.left.right.equalToSuperview()
                make.height.greaterThanOrEqualTo(Self.minimumHeaderHeight).priority(999)
            }
    }()

    private lazy var sectionNumberLab: UILabel = {
        UILabel.jobsMake { label in
            label.isAccessibilityElement = false
        }
        .byFont(JobsFont.monospacedDigitSystemFont(ofSize: 13, weight: .semibold))
        .byTextAlignment(.center)
        .byAdjustsFontSizeToFitWidth(YES)
        .byMinimumScaleFactor(0.7)
        .byCornerRadius(Self.sectionNumberDiameter / 2)
        .byBorderWidth(1)
        .byAddTo(header) { make in
            make.left.equalToSuperview().offset(Self.headerHorizontalInset)
            make.centerY.equalToSuperview()
            make.size.equalTo(Self.sectionNumberDiameter)
        }
    }()

    private lazy var titleLab: UILabel = {
        UILabel
            .jobsMake { label in
                label.setContentHuggingPriority(.defaultLow, for: .horizontal)
            }
            .byFont(Self.scaledTitleFont(for: traitCollection))
            .byAdjustsFontForContentSizeCategory(true)
            .byTextColor(RootListPreferences.foldPrimaryTextColor)
            .byNumberOfLines(0)
            .byLineBreakMode(.byWordWrapping)
            .byAddTo(header) { [unowned self] make in
                make.top.equalToSuperview().offset(Self.headerTitleTop)
                make.left.equalTo(self.sectionNumberLab.snp.right).offset(Self.sectionNumberSpacing)
                make.right.equalTo(self.itemCountLab.snp.left).offset(-Self.countSpacing)
            }
    }()

    private lazy var itemCountLab: UILabel = {
        UILabel.jobsMake { label in
            label.setContentHuggingPriority(.required, for: .horizontal)
            label.setContentCompressionResistancePriority(.required, for: .horizontal)
        }
        .byFont(Self.scaledTitleFont(for: traitCollection))
        .byAdjustsFontForContentSizeCategory(true)
        .byNumberOfLines(1)
        .byAddTo(header) { [unowned self] make in
            make.top.equalToSuperview().offset(Self.headerTitleTop)
            make.right.lessThanOrEqualTo(self.chevron.snp.left).offset(-Self.chevronSpacing)
        }
    }()

    private lazy var subTitleLab: UILabel = {
        UILabel
            .jobsMake { _ in }
            .byFont(Self.scaledSubTitleFont(for: traitCollection))
            .byAdjustsFontForContentSizeCategory(true)
            .byTextColor(RootListPreferences.foldSecondaryTextColor)
            .byNumberOfLines(0)
            .byLineBreakMode(.byWordWrapping)
            .byAddTo(header) { [unowned self] make in
                make.top.equalTo(titleLab.snp.bottom).offset(Self.headerTitleGap)
                make.left.equalTo(self.titleLab)
                make.right.equalTo(self.chevron.snp.left).offset(-10)
                make.bottom.lessThanOrEqualToSuperview().inset(Self.headerTitleBottom).priority(999)
            }
    }()

    private lazy var chevron: UIImageView = {
        UIImageView(image: "chevron.right".sysImg)
            .byTintColor(RootListPreferences.foldSecondaryTextColor)
            .byContentMode(.scaleAspectFit)
            .byAddTo(header) { make in
                make.centerY.equalToSuperview()
                make.right.equalToSuperview().inset(Self.headerHorizontalInset)
                make.size.equalTo(CGSize(width: Self.chevronSize, height: Self.chevronSize))
            }
    }()

    private lazy var detailClip: UIView = {
        UIView
            .jobsMake { _ in }
            .byClipsToBounds(YES)
            .byVisible(NO)
            .byAddTo(card) { [unowned self] make in
                make.top.equalTo(self.header.snp.bottom)
                make.left.right.bottom.equalToSuperview()
                self.detailClipHeight = make.height.equalTo(0).priority(999).constraint
            }
    }()

    private lazy var detailContent: UIView = {
        UIView
            .jobsMake { _ in }
            .byVisible(NO) // 默认折叠
        .byAddTo(detailClip) { make in
                make.edges.equalToSuperview()
            }
    }()

    private lazy var innerTableView: UITableView = {
        UITableView(frame: .zero,
                    style: .plain)
            .byBackgroundColor(JobsCor.clear)
            .bySeparatorStyle(.singleLine)
            .bySeparatorColor(RootListPreferences.separatorColor)
            .byRowHeight(Self.innerRowH)
            .byScrollEnabled(NO)
            .byBounces(NO)
            .byEstimatedRowHeight(0)
            .byEstimatedSectionHeaderHeight(0)
            .byEstimatedSectionFooterHeight(0)
            .byContentInsetAdjustmentBehavior(.never)
            .byContentInset(.zero)
            .byScrollIndicatorInsets(.zero)
            .bySectionHeaderTopPadding(0)
            .byDataSource(self)
            .byDelegate(self)
            .byAddTo(detailContent) { [unowned self] make in
                make.top.equalToSuperview().offset(Self.innerTop)
                make.left.right.equalToSuperview()
                self.innerTableHeight = make.height.equalTo(0).priority(999).constraint
            }
    }()

    private lazy var innerCellLongPressGesture: UILongPressGestureRecognizer = {
        let gesture = UILongPressGestureRecognizer(target: self,
                                                   action: #selector(handleInnerCellLongPress(_:)))
        gesture.minimumPressDuration = 0.45
        gesture.cancelsTouchesInView = false
        return gesture
    }()

    private lazy var shadow: UIView = {
        UIView
            .jobsMake { _ in }
            .byBackgroundColor(JobsCor.black)
            .byVisible(NO)
            .byAddTo(detailClip) { make in
                make.edges.equalToSuperview()
            }
    }()
    // MARK: - Init
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override init(style: UITableViewCell.CellStyle,
                  reuseIdentifier: String?) {
        super.init(style: style,
                   reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        self.byBackgroundColor(JobsCor.clear)
        contentView.byBackgroundColor(JobsCor.clear)
        card.byVisible(YES)
        header.byVisible(YES)
        titleLab.byVisible(YES)
        itemCountLab.byVisible(YES)
        subTitleLab.byVisible(YES)
        chevron.byVisible(YES)
        detailClip.byVisible(YES)
        detailContent.byVisible(YES)
        innerTableView.byVisible(YES)
        shadow.byVisible(YES)
        innerTableView.addGestureRecognizer(innerCellLongPressGesture)
        if #available(iOS 17.0, tvOS 17.0, *) {
            _ = registerForTraitChanges([UITraitUserInterfaceStyle.self,
                                         UITraitDisplayScale.self,
                                         UITraitPreferredContentSizeCategory.self]) { (cell: RootFoldTableCell, _) in
                cell.refreshTheme()
            }
        }
        applyTheme()
        setExpanded(false,
                    animated: false)
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        stopVisibleInnerTextScrolling()
        updateItems([])
        innerTableView.reloadData()
        onSelectItem = nil
        onPinItem = nil
        pinAccessoryIndex = nil
        pinnedSectionStyle = false
        searchKeyword = ""
        subTitleLab.byVisible(YES)
        chevron
            .byVisible(YES)
            .byImage("chevron.right".sysImg)
        applyTheme()
        setExpanded(false,
                    animated: false)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        applyInsets()      // 水平边距@距离TableView
        applyCornerStyle() // 圆角
        innerTableView.visibleCells.forEach {
            positionAnimatedTitleIcon(in: $0)
            syncAnimatedTitleTextBoundary(for: $0)
        }
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        if window != nil {
            refreshTheme()
        }
        syncVisibleInnerTextScrollingState()
    }

    @available(iOS, introduced: 8.0, deprecated: 17.0)
    @available(tvOS, introduced: 9.0, deprecated: 17.0)
    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        if #available(iOS 17.0, tvOS 17.0, *) {
            return
        }
        super.traitCollectionDidChange(previousTraitCollection)
        if #available(iOS 13.0, tvOS 13.0, *),
           previousTraitCollection?.hasDifferentColorAppearance(comparedTo: traitCollection) == true ||
            previousTraitCollection?.preferredContentSizeCategory != traitCollection.preferredContentSizeCategory {
            refreshTheme()
        }
    }
}

extension RootFoldTableCell {

    private static func scaledTitleFont(for traits: UITraitCollection) -> UIFont {
        UIFontMetrics.default.scaledFont(for: titleFont, compatibleWith: traits)
    }

    private static func scaledSubTitleFont(for traits: UITraitCollection) -> UIFont {
        UIFontMetrics(forTextStyle: .footnote).scaledFont(for: subTitleFont, compatibleWith: traits)
    }

    private static func itemCountText(_ count: Int) -> String {
        "(\(count))"
    }

    private static func innerSecondaryText(for item: DemoItem) -> String {
        if item.vcType == JobsSwiftCountryCodeCtrlDemoVC.self,
           let country = JobsSwiftCountryCodeCtrl.selectedCountry {
            return country.displayName
        }
        return String(describing: item.vcType)
    }

    private func updateInnerTableHeight() {
        let headingHeight = innerSections.reduce(CGFloat.zero) { height, section in
            height + (section.title == nil ? 0 : innerSectionHeaderHeight)
        }
        let contentHeight = isExpanded ? CGFloat(items.count) * Self.innerRowH + headingHeight : 0
        innerTableHeight?.update(offset: contentHeight)
        detailClipHeight?.update(offset: isExpanded ? Self.innerTop + contentHeight + Self.innerBottom : 0)
    }

    private var innerSectionHeaderHeight: CGFloat {
        return ceil(Self.scaledSubTitleFont(for: traitCollection).lineHeight) + 12
    }

    private func updateItems(_ items: [DemoItem], showsDatabaseGroups: Bool = false) {
        self.items = items
        guard showsDatabaseGroups else {
            innerSections = [(nil, items.indices)]
            return
        }
        let nativeCount = items.prefix { $0.vcType == JobsCoreDataDemoVC.self }.count
        innerSections = [
            (RootListVC.nativeDatabaseSectionTitle.tr, 0..<nativeCount),
            (RootListVC.thirdPartyDatabaseSectionTitle.tr, nativeCount..<items.count)
        ].filter { !$0.1.isEmpty }
    }

    private func itemIndex(at indexPath: IndexPath) -> Int? {
        guard innerSections.indices.contains(indexPath.section) else {
            return nil
        }
        let rows = innerSections[indexPath.section].rows
        let index = rows.lowerBound + indexPath.row
        return rows.contains(index) ? index : nil
    }

    @discardableResult
    func configure(groupTitle: String,
                   sectionNumber: Int,
                   items: [DemoItem],
                   expanded: Bool,
                   showsDatabaseGroups: Bool = false,
                   searchKeyword: String,
                   onSelectItem: @escaping (Int) -> Void,
                   pinItem: @escaping (Int) -> Void) -> Self {
        pinnedSectionStyle = false
        self.groupTitle = groupTitle
        self.sectionNumber = sectionNumber
        updateItems(items, showsDatabaseGroups: showsDatabaseGroups)
        self.searchKeyword = searchKeyword
        if let first = items.first {
            self.byAccessibilityIdentifier("jobs.coverage.root.group." + String(describing: first.vcType))
        }
        self.onSelectItem = onSelectItem
        self.onPinItem = pinItem
        pinAccessoryIndex = nil
        applyTheme()
        subTitleLab.byText(subTitleText(expanded: expanded))
        chevron
            .byImage("chevron.right".sysImg)
            .byVisible(YES)
        if window != nil {
            innerTableView.reloadData()
        }
        setExpanded(expanded,
                    animated: false)
        return self
    }

    @discardableResult
    func configurePinned(groupTitle: String,
                         sectionNumber: Int,
                         items: [DemoItem],
                         selectItem: @escaping (Int) -> Void,
                         unpinItem: @escaping (Int) -> Void) -> Self {
        pinnedSectionStyle = true
        self.groupTitle = groupTitle
        self.sectionNumber = sectionNumber
        updateItems(items)
        searchKeyword = ""
        self.onSelectItem = selectItem
        self.onPinItem = unpinItem
        pinAccessoryIndex = nil
        applyTheme()
        subTitleLab.byText(subTitleText(expanded: true))
        chevron
            .byImage(nil)
            .byVisible(NO)
        if window != nil {
            innerTableView.reloadData()
        }
        setExpanded(true,
                    animated: false)
        return self
    }

    /// 展开/收起的核心方法
    func setExpanded(_ expanded: Bool,
                     animated: Bool) {
        let targetExpanded = pinnedSectionStyle ? true : expanded
        isExpanded = targetExpanded
        subTitleLab.byText(subTitleText(expanded: targetExpanded))
        updateInnerTableHeight()
        // ✅ 展开前先把容器露出来（折叠完成后会隐藏回去）
        if targetExpanded || animated {
            detailClip.byVisible(YES)
        }
        if targetExpanded {
            detailContent.byVisible(YES)
        } else if animated {
            // ✅ 如果是“从展开 -> 折叠”的动画，内容此时本来就是可见的；这里兜底保证可见以便折页动画能演
            detailContent.byVisible(YES)
        }
        if window != nil {
            detailContent.layoutIfNeeded()
        }
        let targetTransform = targetExpanded ? CATransform3DIdentity : foldedTransform()
        let targetAlpha: CGFloat = targetExpanded ? 1.0 : 0.0
        let targetChevron = targetExpanded ? CGAffineTransform(rotationAngle: .pi / 2) : .identity
        let apply = { [self] in
            detailContent
                .byLayer {
                    $0.byTransform(targetTransform)
                }
                .byAlpha(targetAlpha)
            chevron.byTransform(targetChevron)
            // ✅ shadow 永远不参与显示（彻底消灭“灰条”）
            shadow.byVisible(NO)
        }
        if animated {
            UIView.jobsAnimateWithSpring(0.35,
                                         dampingRatio: 0.92,
                                         initialVelocity: 0,
                                         options: [.beginFromCurrentState, .allowUserInteraction],
                                         animations: {
                self.detailContent.layoutIfNeeded()
                apply()
            },
                                         completion: { [weak self] _ in
                guard let self else {
                    return
                }
                if !targetExpanded {
                    self.detailContent.byVisible(NO)
                    self.detailClip.byVisible(NO) // ✅ 折叠完成：连容器一起藏掉，彻底无残影
                }
            })
        } else {
            UIView.jobsPerformWithoutAnimation {
                apply()
            }
            if !targetExpanded {
                detailContent.byVisible(NO)
                detailClip.byVisible(NO) // ✅ 非动画折叠：直接隐藏
            }
        }
        syncVisibleInnerTextScrollingState()
    }

    @objc private func handleInnerCellLongPress(_ gesture: UILongPressGestureRecognizer) {
        guard gesture.state == .began else {
            return
        }
        let point = gesture.location(in: innerTableView)
        guard let indexPath = innerTableView.indexPathForRow(at: point),
              let itemIndex = itemIndex(at: indexPath) else {
            return
        }
        pinAccessoryIndex = itemIndex
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        innerTableView.reloadData()
    }

    @objc private func handlePinAccessoryButtonTap(_ sender: UIButton) {
        pinAccessoryIndex = nil
        onPinItem?(sender.tag)
        innerTableView.reloadData()
    }

    private var numberedGroupTitle: String {
        sectionNumber > 0 ? "\(sectionNumber). \(groupTitle)" : groupTitle
    }

    func updateSectionNumber(_ number: Int) {
        sectionNumber = number
        refreshGroupTitle()
        setNeedsLayout()
    }

    private func applyTheme() {
        self.byBackgroundColor(JobsCor.clear)
        contentView.byBackgroundColor(JobsCor.clear)
        card.byBackgroundColor(RootListPreferences.foldCardBackgroundColor)
        refreshGroupTitle()
        subTitleLab
            .byFont(Self.scaledSubTitleFont(for: traitCollection))
            .byTextColor(RootListPreferences.foldSecondaryTextColor)
        chevron.byTintColor(RootListPreferences.foldSecondaryTextColor)
        innerTableView
            .byBackgroundColor(JobsCor.clear)
            .bySeparatorColor(RootListPreferences.separatorColor)
    }

    private func refreshGroupTitle() {
        let titleColor = RootListPreferences.foldPrimaryTextColor
        let font = Self.scaledTitleFont(for: traitCollection)
        let attributes: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: titleColor]
        let count = Self.itemCountText(items.count)
        let numberColor = JobsThemeCenter.shared.isDarkMode
            ? UIColor(r: 88, g: 170, b: 255)
            : UIColor(r: 0, g: 92, b: 197)
        sectionNumberLab
            .byText(sectionNumber > 0 ? String(sectionNumber) : nil)
            .byVisible(sectionNumber > 0)
            .byTextColor(numberColor)
            .byBorderColor(numberColor)
            .byAccessibilityIdentifier("jobs.root.sectionNumber.\(sectionNumber)")
        card.byAccessibilityIdentifier("jobs.root.sectionCard.\(sectionNumber)")
        titleLab
            .byTextColor(titleColor)
            .byFont(font)
            .byAccessibilityIdentifier("jobs.root.sectionTitle.\(sectionNumber)")
        itemCountLab
            .byTextColor(titleColor)
            .byFont(font)
            .byText(count)
            .byAccessibilityIdentifier("jobs.root.sectionItemCount.\(sectionNumber)")
        subTitleLab.byAccessibilityIdentifier("jobs.root.sectionSubtitle.\(sectionNumber)")
        accessibilityLabel = "\(numberedGroupTitle)  \(count)"
        if let highlightedTitle = SearchResultHighlight.attributedText(groupTitle,
                                                                       matching: searchKeyword,
                                                                       attributes: attributes) {
            titleLab.byAttributedString(highlightedTitle)
        } else {
            titleLab.byText(groupTitle)
        }
    }

    private func refreshTheme() {
        applyTheme()
        updateInnerTableHeight()
        if window != nil {
            innerTableView.reloadData()
        }
    }

    private func subTitleText(expanded: Bool) -> String {
        let stateText = pinnedSectionStyle ? "已置顶".tr : (expanded ? "已展开".tr : "点击展开".tr)
        return "\(items.count) Demo · \(stateText)"
    }

    private func isChargingProgressItem(_ item: DemoItem) -> Bool {
        item.vcType == JobsSysProgressDemoVC.self ||
            item.vcType == JobsProgressDemoVC.self
    }

    private func hasAnimatedTitleIcon(_ item: DemoItem) -> Bool {
        item.vcType == ClockDemoVC.self || isChargingProgressItem(item)
    }

    private static func animatedTitleTextPrefix(for font: UIFont) -> String {
        let blank = "\u{00A0}"
        let blankWidth = max(1,
                             (blank as NSString).size(withAttributes: [.font: font]).width)
        let count = Int(ceil(animatedTitleTextLeadingInset / blankWidth))
        return String(repeating: blank,
                      count: count)
    }

    private func displayTitle(for item: DemoItem) -> String {
        guard hasAnimatedTitleIcon(item) else {
            return item.title
        }
        return "\(Self.animatedTitleTextPrefix(for: Self.innerTitleFont))\(item.title)"
    }

    private func displaySecondaryText(for item: DemoItem) -> String {
        let text = Self.innerSecondaryText(for: item)
        guard hasAnimatedTitleIcon(item) else {
            return text
        }
        return "\(Self.animatedTitleTextPrefix(for: Self.innerSubTitleFont))\(text)"
    }

    func updateChargingProgress(phase: Int) {
        chargingProgressPhase = max(0,
                                    phase) % 3
        for indexPath in innerTableView.indexPathsForVisibleRows ?? [] {
            guard let itemIndex = itemIndex(at: indexPath),
                  isChargingProgressItem(items[itemIndex]),
                  let cell = innerTableView.cellForRow(at: indexPath),
                  let progressIcon = chargingProgressIcon(in: cell) else {
                continue
            }
            progressIcon.update(phase: chargingProgressPhase)
        }
    }

    private func syncVisibleInnerTextScrollingState() {
        innerTableView.visibleCells.forEach(syncTextScrollingState(for:))
    }

    private func applyTextDisplayStrategy(to label: UILabel?) {
        guard let label else {
            return
        }
        switch RootListPreferences.cellTextDisplayStrategy {
        /// 处理 .normal 分支
        case .normal:
            label
                .byStopTextScroll()
                .byNumberOfLines(1)
                .byAdjustsFontSizeToFitWidth(false)
                .byMinimumScaleFactor(1)
                .byLineBreakMode(.byClipping)
        /// 处理 .tailTruncation 分支
        case .tailTruncation:
            label.byTextDisplayMode(.singleLineTailTruncation)
        /// 处理 .scaleToFit 分支
        case .scaleToFit:
            label.byTextDisplayMode(.scaleToFit,
                                    minimumScaleFactor: 0.5)
        /// 处理 .continuous 分支
        case .continuous:
            label.byTextDisplayMode(.scrolling,
                                    scrollConfiguration: .continuous())
        /// 处理 .pingPong 分支
        case .pingPong:
            label.byTextDisplayMode(.scrolling,
                                    scrollConfiguration: .pingPong())
        }
    }

    private func syncTextScrollingState(for cell: UITableViewCell) {
        [cell.textLabel, cell.detailTextLabel]
            .compactMap {
                $0
            }
            .forEach { label in
                if window != nil, isExpanded {
                    label.byResumeTextScroll()
                } else {
                    label.byPauseTextScroll()
                }
            }
        syncAnimatedTitleIconState(for: cell)
        syncAnimatedTitleTextBoundary(for: cell)
    }

    private func stopVisibleInnerTextScrolling() {
        innerTableView.visibleCells.forEach { cell in
            cell
                .byTextLabel {
                    $0.byStopTextScroll()
                }
                .byDetailTextLabel {
                    $0.byStopTextScroll()
                }
            clockIcon(in: cell)?.stop(reset: false)
        }
    }

    private func installAnimatedTitleIcon(for item: DemoItem,
                                          in cell: UITableViewCell) {
        removeAnimatedTitleIcons(from: cell)
        guard cell.textLabel != nil else {
            return
        }
        if item.vcType == ClockDemoVC.self {
            JobsClockIconView(interval: JobsClockIconView.defaultInterval)
                .byTintColor(RootListPreferences.foldSecondaryTextColor)
                .byAddTo(cell.contentView) { make in
                    make.left.top.equalToSuperview()
                    make.size.equalTo(Self.animatedTitleIconSize)
                }
        } else if isChargingProgressItem(item) {
            JobsChargingProgressIconView()
                .byTintColor(RootListPreferences.foldSecondaryTextColor)
                .byAddTo(cell.contentView) { make in
                    make.left.top.equalToSuperview()
                    make.size.equalTo(Self.animatedTitleIconSize)
                }
                .update(phase: chargingProgressPhase)
        }
        positionAnimatedTitleIcon(in: cell)
        syncAnimatedTitleIconState(for: cell)
        syncAnimatedTitleTextBoundary(for: cell)
    }

    private func positionAnimatedTitleIcon(in cell: UITableViewCell,
                                           retryIfNeeded: Bool = true) {
        guard let titleLabel = cell.textLabel,
              let animatedIcon = (clockIcon(in: cell) as UIView?) ?? chargingProgressIcon(in: cell)
        else {
            return
        }
        guard titleLabel.bounds.width > 0,
              titleLabel.bounds.height > 0 else {
            guard retryIfNeeded else {
                return
            }
            DispatchQueue.main.async { [weak self, weak cell] in
                guard let self,
                      let cell,
                      cell.window != nil else {
                    return
                }
                self.positionAnimatedTitleIcon(in: cell,
                                               retryIfNeeded: false)
            }
            return
        }
        let titleFrame = cell.contentView.convert(titleLabel.bounds,
                                                  from: titleLabel)
        let iconOrigin = CGPoint(x: titleFrame.minX,
                                 y: titleFrame.midY - Self.animatedTitleIconSize.height / 2)
        animatedIcon.snp.updateConstraints { make in
            make.left.equalToSuperview().offset(iconOrigin.x)
            make.top.equalToSuperview().offset(iconOrigin.y)
        }
    }

    private func removeAnimatedTitleIcons(from cell: UITableViewCell) {
        [cell.textLabel, cell.detailTextLabel]
            .compactMap {
                $0
            }
            .forEach {
                $0.layer.byMask(nil)
            }
        cell.contentView.subviews.forEach { subview in
            if let clockIcon = subview as? JobsClockIconView {
                clockIcon.stop()
                clockIcon.byRemoveFromSuperview()
            } else if subview is JobsChargingProgressIconView {
                subview.byRemoveFromSuperview()
            }
        }
    }

    private func clockIcon(in cell: UITableViewCell) -> JobsClockIconView? {
        cell.contentView.subviews
            .compactMap {
                $0 as? JobsClockIconView
            }
            .first
    }

    private func chargingProgressIcon(in cell: UITableViewCell) -> JobsChargingProgressIconView? {
        cell.contentView.subviews
            .compactMap {
                $0 as? JobsChargingProgressIconView
            }
            .first
    }

    private func syncAnimatedTitleIconState(for cell: UITableViewCell) {
        guard let clockIcon = clockIcon(in: cell) else {
            return
        }
        if window != nil,
           isExpanded,
           !UIAccessibility.isReduceMotionEnabled {
            if !clockIcon.isRunning {
                clockIcon.start()
            }
        } else {
            clockIcon.stop(reset: false)
        }
    }

    private func syncAnimatedTitleTextBoundary(for cell: UITableViewCell) {
        let hasAnimatedIcon = clockIcon(in: cell) != nil ||
            chargingProgressIcon(in: cell) != nil
        [cell.textLabel, cell.detailTextLabel]
            .compactMap {
                $0
            }
            .forEach { label in
                guard hasAnimatedIcon,
                      label.bounds.width > Self.animatedTitleTextLeadingInset,
                      label.bounds.height > 0 else {
                    label.layer.byMask(nil)
                    return
                }
                label.layer.byMask(
                CALayer
                    .jobsMake { _ in }
                    .byFrame(
                    CGRect(x: Self.animatedTitleTextLeadingInset,
                           y: 0,
                           width: label.bounds.width - Self.animatedTitleTextLeadingInset,
                           height: label.bounds.height)
                )
                    .byBackgroundColor(JobsCor.black)
            )
            }
    }

    private static let fallbackDemoIconSymbolName = "questionmark.square.dashed"
    private static let coreDataDemoIcon = compactDemoIcon(named: "CoreDataDatabaseIcon")
    private static let deviceGuardDemoIcon = compactDemoIcon(named: "JobsDeviceGuardShield")
    private static var reportedMissingDemoIconVCNames = Set<String>()
    private static let demoIconSymbolNamesByVCType: [String: String] = {
        let names = [
            "JobsRustOCRDemoVC": "doc.text.viewfinder",
            "FSPopoverDemoVC": "arrowtriangle.down.circle", "PicLoadDemoVC": "photo",
            "JobsIconfontDemoListVC": "square.text.square.fill",
            "BRPickerDemoVC": "slider.horizontal.3", "GKPhotoBrowserByUIKitDemoVC": "photo.on.rectangle",
            "GKPhotoBrowserByTextureSwiftSupportDemoVC": "photo.stack", "ComponentKitLikeKitchenSinkVC": "square.3.layers.3d",
            "LunarDemoVC": "calendar", "XLSXDemoVC": "tablecells", "JobsSwiftExcelDemoVC": "tablecells.fill",
            "ObjectBoxDemoVC": "shippingbox",
            "PDFDemoVC": "doc.richtext", "PromiseKitDemoVC": "link", "LottieDemoVC": "sparkles",
            "SkeletonViewDemoVC": "rectangle.dashed", "SwiftEntryKitDemoVC": "rectangle.portrait.and.arrow.forward",
            "LiveChatDemoVC": "bubble.left.and.bubble.right", "FMDBDemoVC": "cylinder",
            "JobsCoreDataDemoVC": "cylinder.fill", "JobsRealmDemoVC": "cylinder.split.1x2",
            "WCDBDemoVC": "externaldrive", "FlutterDemoVC": "arrow.left.arrow.right",
            "UnityDemoVC": "cube", "SwiftPackageManagerDemoVC": "shippingbox.fill",
            "JobsWorkerDemoVC": "tortoise", "TaskCenterComponentDemoVC": "checklist",
            "TimerDemoVC": "timer", "JobsTimerMgrDemoVC": "stopwatch",
            "JobsImageRotationDemoVC": "clock.arrow.circlepath",
            "JobsMultiTimerTableDemoVC": "list.number", "AnimationEffectLabelDemoVC": "textformat.123",
            "AnimatedButtonNumberDemoVC": "capsule", "JobsMarqueeDemoVC": "text.line.first.and.arrowtriangle.forward",
            "UILabelScrollingDemoVC": "text.line.last.and.arrowtriangle.forward",
            "JobsCountdownDemoVC": "hourglass", "ClockDemoVC": "clock",
            "LuckyWheelDemoVC": "circle.grid.cross", "RedPacketRainDemoVC": "envelope.open",
            "JobsCountdownLayerDemoVC": "flame", "JobsSysProgressDemoVC": "gauge",
            "JobsProgressDemoVC": "chart.bar", "JobsNetworkingListDemoVC": "network",
            "JobsNetworkingDemoVC": "server.rack", "YTKNetworkDemoVC": "globe",
            "JobsWebSocketDemoVC": "arrow.left.arrow.right.circle.fill",
            "MoyaDemoVC": "drop", "AFDemoVC": "cloud", "HKLocalRecordVC": "record.circle",
            "LiveCommentDemoVC": "text.bubble", "HKLiveVC": "dot.radiowaves.left.and.right",
            "BMPlayerDemoVC": "play.rectangle", "PNPlayerDemoVC": "play.square",
            "FoldTableDemoVC": "rectangle.compress.vertical", "JobsWalletDemoVC": "creditcard",
            "TransparentRegionVC": "viewfinder", "MosaicDemoListVC": "square.grid.3x3",
            "JobsLongPressLikeDemoVC": "hand.thumbsup.fill",
            "SphereDemoVC": "globe.asia.australia", "IrregularButtonDemoVC": "hexagon",
            "SlideToUnlockDemoVC": "lock.open", "GestureUnlockDemoVC": "hand.draw",
            "FTDashboadDemoVC": "speedometer", "JobsButtonDemoVC": "circle",
            "UIButtonDemoVC": "capsule.fill", "UIButtonBackgroundColorDemoVC": "paintbrush",
            "BaseWebViewDemoVC": "safari", "UITextFieldDemoVC": "textbox",
            "UITextViewDemoVC": "text.cursor", "JobsHandwritingDemoVC": "pencil.tip.crop.circle",
            "EmptyTableViewDemoVC": "list.bullet.rectangle",
            "UITableViewCellCornerDemoVC": "rectangle.roundedtop", "EmptyCollectionViewDemoVC": "square.grid.2x2",
            "JobsSwiftCommentDemoVC": "message", "JobsSwiftSearcherDemoVC": "magnifyingglass",
            "JobsAudioRecorderDemoVC": "mic.fill",
            "JobsBluetoothDemoVC": "antenna.radiowaves.left.and.right",
            "JobsCoreMotionDemoVC": "gyroscope",
            "JobsSceneDelegateDemoVC": "macwindow.on.rectangle",
            "JobsMotionAppIconDemoVC": "app.badge.checkmark",
            "JobsScreenshotTipsDemoVC": "camera.viewfinder",
            "JobsScreenshotProtectionDemoVC": "eye.slash",
            "JobsDeviceGuardDemoVC": "shield",
            "JobsWidgetDemoVC": "widget.small",
            "JobsPostDraftDemoVC": "square.and.pencil",
            "JobsSaltedImageStoreDemoVC": "lock.doc.fill",
            "JobsLandscapeSwitchDemoVC": "rectangle.2.swap",
            "JobsStringCompressionDemoVC": "archivebox.fill",
            "JobsContextMenuDemoVC": "hand.tap",
            "JobsClipboardCueDemoVC": "doc.on.doc.fill",
            "JobsLabelBehaviorDemoVC": "character.textbox",
            "JobsInteractiveLabelDemoVC": "hand.tap.fill",
            "JobsBulletTextDemoVC": "list.bullet.indent",
            "JobsLabelRotationDemoVC": "rotate.right",
            "JobsRandomNumberDemoVC": "die.face.5",
            "JobsCardStackDemoVC": "rectangle.stack",
            "JobsDockingScrollDemoVC": "arrow.up.and.down.square",
            "JobsButtonCoverCellDemoListVC": "rectangle.grid.1x2",
            "JobsNavigationDemoVC": "arrow.triangle.turn.up.right.diamond", "LocalNotificationDemoVC": "bell",
            "JobsSwiftRefresherDemoVC": "arrow.clockwise", "JobsSwiftRefresherBy非正式协议闭包化DemoVC": "arrow.triangle.2.circlepath",
            "JobsDouyinRefreshDemoVC": "music.note",
            "KeyboardDemoVC": "keyboard", "PhotoAlbumDemoVC": "camera",
            "JobsSwiftCountryCodeCtrlDemoVC": "flag", "JobsSwiftCalendarDemoVC": "calendar.badge.plus",
            "JobsSwiftPatchDemoVC": "wrench", "JobsControlEventsDemoVC": "gamecontroller",
            "JobsSwiftNumberStepperDemoVC": "plusminus.circle",
            "JobsSwiftGraphicCaptchaDemoVC": "checkmark.shield", "TabBarDemoVC": "rectangle.bottomthird.inset.filled",
            "ToastDemoVC": "text.bubble.fill", "UIAlertDemoVC": "exclamationmark.triangle",
            "QRCodeDemoVC": "qrcode", "CNIDDemoVC": "person.text.rectangle",
            "TraitChangeDemoVC": "circle.lefthalf.fill", "JobsOpenDemoVC": "arrow.up.right.square",
            "SnapKitAnimationDemoVC": "arrow.up.and.down.and.arrow.left.and.right",
            "MessageListDemoVC": "envelope", "LGOEditProfileDemoVC": "person.crop.circle",
            "HomeLinkageDemoListVC": "rectangle.split.2x1", "JobsAppDoorDemoVC": "key",
            "CashbackRootVC": "rectangle.split.2x1",
            "JobsMarkdownDocumentsDemoVC": "book.closed.fill",
            "RichTextDemoVC": "textformat", "JobsTextDemoVC": "character.book.closed",
            "CoreTextLearningDemoVC": "text.magnifyingglass",
            "JobsViewPushDemoVC": "arrow.right.square", "JobsSideDrawerDemoVC": "sidebar.left",
            "SafetyPushDemoVC": "shield.lefthalf.fill",
            "SafetyPresentDemoVC": "rectangle.portrait.and.arrow.right", "自定义注解DemoVC": "mappin",
            "SafeCodableDemoVC": "doc.text", "SnowflakeDemoVC": "snowflake"
        ]
        let duplicatedSymbolNames = Dictionary(grouping: names.values,
                                               by: {
            $0
        })
            .compactMap { symbolName, mappings in
                mappings.count > 1 ? symbolName : nil
            }
            .sorted()
        if !duplicatedSymbolNames.isEmpty {
            print("⚠️ Demo 入口图标存在重复：\(duplicatedSymbolNames.joined(separator: ", "))")
        }
        return names
    }()

    private static func demoIconSymbolName(for item: DemoItem) -> String {
        let vcName = String(describing: item.vcType).split(separator: ".").last.map(String.init) ?? ""
        guard let symbolName = demoIconSymbolNamesByVCType[vcName] else {
            if reportedMissingDemoIconVCNames.insert(vcName).inserted {
                print("⚠️ Demo 入口 \(vcName) 缺少显式图标映射，已使用兜底图标")
            }
            return fallbackDemoIconSymbolName
        }
        return symbolName
    }

    private static func demoIconImage(for item: DemoItem,
                                      traitCollection: UITraitCollection) -> UIImage {
        if item.vcType == JobsCoreDataDemoVC.self, let coreDataDemoIcon {
            return coreDataDemoIcon
        }
        let vcName = String(describing: item.vcType).split(separator: ".").last.map(String.init) ?? ""
        if vcName == "JobsDeviceGuardDemoVC", let deviceGuardDemoIcon {
            return deviceGuardDemoIcon
        }
        // 复用已打包的 iconfont：移动容器、切换会话、组件平台、隔离校验和资源运行方向。
        let learningGlyphs: [String: JobsIconfontGlyph] = [
            "JobsMicroApplicationDemoVC": .iPhone,
            "JobsMultiSessionDemoVC": .switcher,
            "JobsMPaaSDemoVC": .component,
            "JobsSandboxDemoVC": .verified,
            "JobsPWADemoVC": .direction
        ]
        if let glyph = learningGlyphs[vcName] {
            return JobsIconfont.shared.iconImage(glyph,
                                                 size: CGSize(width: 30, height: 30),
                                                 color: JobsCor.systemBlue,
                                                 traitCollection: traitCollection).withRenderingMode(.alwaysOriginal)
        }
        #if DEBUG
        if vcName == "JobsDebugPanelDemoVC", let image = JobsDebugPanel.buttonImage {
            return image.withRenderingMode(.alwaysOriginal)
        }
        #endif
        if vcName == "JobsIconfontDemoListVC" {
            return JobsIconfont.shared.iconImage(.component,
                                                 size: CGSize(width: 30, height: 30),
                                                 color: JobsCor.systemBlue,
                                                 traitCollection: traitCollection).withRenderingMode(.alwaysOriginal)
        } else if vcName == "JobsSceneDelegateDemoVC" {
            return JobsIconfont.shared.iconImage(.switcher,
                                                 size: CGSize(width: 30, height: 30),
                                                 color: JobsCor.systemBlue,
                                                 traitCollection: traitCollection).withRenderingMode(.alwaysOriginal)
        }
        return demoIconSymbolName(for: item).sysImg.withRenderingMode(.alwaysTemplate)
    }

    private static func compactDemoIcon(named name: String) -> UIImage? {
        guard let source = UIImage.make(named: name) else {
            return nil
        }
        let size = CGSize(width: 18, height: 18)
        let ratio = min(size.width / source.size.width, size.height / source.size.height)
        let width = source.size.width * ratio
        let height = source.size.height * ratio
        let frame = CGRect(x: (size.width - width) / 2,
                           y: (size.height - height) / 2,
                           width: width,
                           height: height)
        return JobsGraphics.image(size: size) { _ in
            source.draw(in: frame)
        }?.withRenderingMode(.alwaysTemplate)
    }

    private func pinAccessoryButton(index: Int) -> UIButton {
        let imageName = pinnedSectionStyle ? "minus.circle.fill" : "pin.fill"
        let image = imageName.sysImg.withRenderingMode(.alwaysTemplate)
        return UIButton.sys()
            .byAccessibilityIdentifier("jobs.coverage.root.pin." + String(describing: items[index].vcType))
            .byImage(image)
            .byImage(image,
                     for: .highlighted)
            .byTintColor(JobsCor.systemRed)
            .byFrame(CGRect(x: 0,
                            y: 0,
                            width: 40,
                            height: 40))
            .byImageEdgeInsets(UIEdgeInsets(top: 8,
                                            left: 8,
                                            bottom: 8,
                                            right: 8))
            .byTag(index)
            .byAddTarget(self,
                         action: #selector(handlePinAccessoryButtonTap(_:)),
                         for: .touchUpInside)
    }
    // MARK: - Fold
    private func foldedTransform() -> CATransform3D {
        let h = max(detailContent.bounds.height,
                    1)
        var t = CATransform3DIdentity
        t.m34 = -1.0 / 520.0
        t = CATransform3DTranslate(t,
                                   0,
                                   -h / 2.0,
                                   0)
        t = CATransform3DRotate(t,
                                -CGFloat.pi / 2.0,
                                1,
                                0,
                                0)
        t = CATransform3DTranslate(t,
                                   0,
                                   h / 2.0,
                                   0)
        return t
    }
}
// MARK: - Inner Table（二级目录）
extension RootFoldTableCell: UITableViewDataSource,
                             UITableViewDelegate {

    func numberOfSections(in tableView: UITableView) -> Int {
        return innerSections.count
    }

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return innerSections[section].rows.count
    }

    func tableView(_ tableView: UITableView,
                   heightForHeaderInSection section: Int) -> CGFloat {
        return innerSections[section].title == nil ? .leastNonzeroMagnitude : innerSectionHeaderHeight
    }

    func tableView(_ tableView: UITableView,
                   viewForHeaderInSection section: Int) -> UIView? {
        guard let title = innerSections[section].title else {
            return nil
        }
        let container = UIView.jobsMake { _ in }
            .byBackgroundColor(RootListPreferences.foldCardBackgroundColor)
        UILabel.jobsMake { label in
            label.accessibilityTraits.insert(.header)
        }
        .byText(title)
        .byFont(Self.scaledSubTitleFont(for: traitCollection))
        .byTextColor(JobsThemeCenter.shared.resolvedColor(.textSecondary).withAlphaComponent(1))
        .byAddTo(container) { make in
            make.left.right.equalToSuperview().inset(Self.headerHorizontalInset)
            make.centerY.equalToSuperview()
        }
        return container
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Self.innerCellReuseID) ??
            UITableViewCell(style: .subtitle,
                            reuseIdentifier: Self.innerCellReuseID)
        guard let itemIndex = itemIndex(at: indexPath) else {
            removeAnimatedTitleIcons(from: cell)
            return cell
                .byContentConfiguration(nil)
                .byText(nil)
                .byDetailText(nil)
                .byDetailAttributedText(nil)
                .byImage(nil)
                .byAccessoryView(nil)
                .byAccessoryType(.none)
        }
        let item = items[itemIndex]
        let title = displayTitle(for: item)
        let subtitle = displaySecondaryText(for: item)
        cell.byAccessibilityIdentifier("jobs.coverage.root.demo." + String(describing: item.vcType))
        /// 复用旧 Cell 时先退出动态 UIListContentConfiguration，恢复可直接配置的 UILabel。
        cell
            .byContentConfiguration(nil)
            .byText(title)
            .byTitleFont(Self.innerTitleFont)
            .byTitleCor(RootListPreferences.foldPrimaryTextColor)
            .byDetailText(subtitle)
            .byDetailTitleFont(Self.innerSubTitleFont)
            .byDetailTitleCor(RootListPreferences.foldSecondaryTextColor)
            .byTextLabel {
                applyTextDisplayStrategy(to: $0)
            }
            .byDetailTextLabel {
                applyTextDisplayStrategy(to: $0)
            }
            .byImage(Self.demoIconImage(for: item,
                                        traitCollection: traitCollection))
            .bySelectionStyle(.default)
            .bySelectedBackgroundView(
            UIView
                .jobsMake { _ in }
                .byBackgroundColor(JobsCor.tertiarySystemBackground)
        )
            .byTintColor(RootListPreferences.foldSecondaryTextColor)
            .byBackgroundColor(JobsCor.clear)
            .byContentView {
                $0.byBackgroundColor(JobsCor.clear)
            }
            .byImageView {
                $0
                    .byTintColor(RootListPreferences.foldSecondaryTextColor)
                    .byContentMode(.scaleAspectFit)
            }
            .byAccessoryView(nil)
        if !searchKeyword.isEmpty {
            cell.byContentConfiguration { configuration in
                if let highlightedTitle = SearchResultHighlight.attributedText(title, matching: searchKeyword) {
                    configuration.attributedText = highlightedTitle
                }
                if let highlightedSubtitle = SearchResultHighlight.attributedText(subtitle, matching: searchKeyword) {
                    configuration.secondaryAttributedText = highlightedSubtitle
                } else {
                    configuration.secondaryText = subtitle
                }
            }
        }
        installAnimatedTitleIcon(for: item,
                                 in: cell)
        if pinAccessoryIndex == itemIndex {
            cell
                .byAccessoryType(.none)
                .byAccessoryView(pinAccessoryButton(index: itemIndex))
        } else {
            cell.byAccessoryType(.disclosureIndicator)
        }
        syncTextScrollingState(for: cell)
        return cell
    }

    func tableView(_ tableView: UITableView,
                   heightForRowAt indexPath: IndexPath) -> CGFloat {
        Self.innerRowH
    }
    func tableView(_ tableView: UITableView,
                   willDisplay cell: UITableViewCell,
                   forRowAt indexPath: IndexPath) {
        positionAnimatedTitleIcon(in: cell)
        syncTextScrollingState(for: cell)
    }
    func tableView(_ tableView: UITableView,
                   didEndDisplaying cell: UITableViewCell,
                   forRowAt indexPath: IndexPath) {
        cell
            .byTextLabel {
                $0.byPauseTextScroll()
            }
            .byDetailTextLabel {
                $0.byPauseTextScroll()
            }
        clockIcon(in: cell)?.stop(reset: false)
    }
    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath,
                              animated: true)
        guard let itemIndex = itemIndex(at: indexPath) else {
            return
        }
        onSelectItem?(itemIndex)
    }
}
