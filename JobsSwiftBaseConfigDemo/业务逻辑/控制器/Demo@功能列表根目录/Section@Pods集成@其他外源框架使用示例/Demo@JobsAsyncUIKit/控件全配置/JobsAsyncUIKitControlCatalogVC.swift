//
//  JobsAsyncUIKitControlCatalogVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitControlCatalogVC: BaseVC, UITableViewDataSource, UITableViewDelegate {
    private enum Destination {
        case containers, display, input, list, system
    }

    private let sections: [(String, Destination, [JobsAsyncUIKitCatalogControl])] = [("容器与页面", .containers, [.table,
                                                                                                             .scroll,
                                                                                                             .collection,
                                                                                                             .navigation,
                                                                                                             .controller,
                                                                                                             .tabController,
                                                                                                             .splitController,
                                                                                                             .pageController,
                                                                                                             .stack,
                                                                                                             .tableController,
                                                                                                             .collectionController]),
                                                                                     ("文本与展示", .display, [.view,
                                                                                                          .label,
                                                                                                          .image,
                                                                                                          .visualEffect,
                                                                                                          .activity,
                                                                                                          .progress,
                                                                                                          .pageControl,
                                                                                                          .listContent,
                                                                                                          .unavailable,
                                                                                                          .backgroundExtension,
                                                                                                          .networkImage]),
                                                                                     ("输入与选择", .input, [.control,
                                                                                                        .button,
                                                                                                        .toggle,
                                                                                                        .slider,
                                                                                                        .stepper,
                                                                                                        .segment,
                                                                                                        .textField,
                                                                                                        .textView,
                                                                                                        .searchBar,
                                                                                                        .picker,
                                                                                                        .datePicker,
                                                                                                        .colorWell,
                                                                                                        .calendar,
                                                                                                        .paste,
                                                                                                        .inputView]),
                                                                                     ("列表组件", .list, [.tableCell,
                                                                                                      .tableHeader,
                                                                                                      .collectionCell,
                                                                                                      .listCell,
                                                                                                      .collectionReusable,
                                                                                                      .refresh]),
                                                                                     ("条栏与系统面板", .system, [.navigationBar,
                                                                                                           .tabBar,
                                                                                                           .toolbar,
                                                                                                           .barButton,
                                                                                                           .tabBarItem,
                                                                                                           .searchController,
                                                                                                           .alert,
                                                                                                           .activityController,
                                                                                                           .colorPicker,
                                                                                                           .fontPicker,
                                                                                                           .imagePicker,
                                                                                                           .documentPicker])]

    private var collapsedSections: Set<Int> = []
    private var sectionHeaders: [Int: UIButton] = [:]
    private let reuseIdentifier = "JobsAsyncUIKitCatalogCell"
    private lazy var catalog = JobsAsyncUIKitControls.tableView(style: .insetGrouped)
        .byDataSource(self)
        .byDelegate(self)
        .byRowHeight(UITableView.automaticDimension)
        .byEstimatedRowHeight(54)
        .byBackgroundColor(JobsCor.systemGroupedBackground)
        .byRegisterCellOnID(CellCls: UITableViewCell.self, ID: reuseIdentifier)
        .byAccessibilityIdentifier("jobs.asyncUIKit.controlsPage")

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "控件全配置")
        view.byBackgroundColor(JobsCor.systemGroupedBackground)
        catalog.byAddTo(view) { make in
            make.leading.trailing.bottom.equalTo(self.view.safeAreaLayoutGuide)
            make.top.equalTo(self.view.jobs_hasVisibleTopBar()
                ? self.gk_navigationBar.snp.bottom : self.view.safeAreaLayoutGuide.snp.top)
        }
    }

    func numberOfSections(in tableView: UITableView) -> Int {
        return sections.count
    }

    func tableView(_ tableView: UITableView,
                   heightForHeaderInSection section: Int) -> CGFloat {
        return max(44, JobsFont.preferredFont(forTextStyle: .body).lineHeight + 16)
    }

    func tableView(_ tableView: UITableView,
                   viewForHeaderInSection section: Int) -> UIView? {
        if let header = sectionHeaders[section] {
            return header
        }
        let title = sections[section].0
        let header = JobsAsyncUIKitControls.button()
            .byConfiguration(UIButton.Configuration.plain()
                .byTitle(title)
                .byImagePlacement(.trailing)
                .byImagePadding(10)
                .byContentInsets(NSDirectionalEdgeInsets(top: 8, leading: 20, bottom: 8, trailing: 20)))
            .byContentHorizontalAlignment(.fill)
            .byAccessibilityLabel(title)
            .byAccessibilityTraits([.button, .header])
            .byAccessibilityIdentifier("jobs.asyncUIKit.controls.section.\(section)")
            .onTap { [weak self] header in
                self?.toggleSection(section, header: header)
            }
        updateSectionHeader(header, collapsed: collapsedSections.contains(section))
        sectionHeaders[section] = JobsAsyncUIKitDemoAppearance.bind(header, slot: "asyncDemo.sectionHeader") { header, center in
            let foreground = center.resolvedColor(.textPrimary)
            header.byConfiguration(header.configuration?.byBaseForegroundColor(foreground))
        }
        return header
    }

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return collapsedSections.contains(section) ? 0 : sections[section].2.count
    }

    private func toggleSection(_ section: Int,
                               header: UIButton) {
        let offset = catalog.contentOffset
        let headerPosition = catalog.rectForHeader(inSection: section).minY - offset.y
        let collapsed = collapsedSections.insert(section).inserted
        if !collapsed {
            collapsedSections.remove(section)
        }

        // 批量插删仍可能留下行快照，直接重载并保留点按标题的屏内位置。
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        defer {
            CATransaction.commit()
        }
        UIView.jobsPerformWithoutAnimation {
            updateSectionHeader(header, collapsed: collapsed)
            catalog.byReloadData()
                .byLayoutIfNeeded()

            let top = -catalog.adjustedContentInset.top
            let bottom = max(top, catalog.contentSize.height - catalog.bounds.height + catalog.adjustedContentInset.bottom)
            let anchoredY = catalog.rectForHeader(inSection: section).minY - headerPosition
            catalog.byContentOffsetBy(CGPoint(x: offset.x, y: max(top, min(anchoredY, bottom))))
                .byLayoutIfNeeded()
        }
    }

    private func updateSectionHeader(_ header: UIButton,
                                     collapsed: Bool) {
        let symbol = collapsed ? "chevron.forward" : "chevron.down"
        header.byConfiguration(header.configuration?.byImage(symbol.sysImg))
            .byAccessibilityValue(collapsed ? "已收起" : "已展开")
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let section = sections[indexPath.section]
        let control = section.2[indexPath.row]
        let subtitle = control.availabilityNote
        let appearance: UIListContentConfiguration = subtitle == nil ? .cell() : .subtitleCell()
        let content = appearance
            .byText(control.rawValue)
            .bySecondaryText(subtitle)
            .byImage(icon(for: control, in: section.1).sysImg)
            .byTintColor(JobsCor.systemIndigo)
            .byImageReservedLayoutSize(CGSize(width: 26, height: 22))
            .byTextLines(0)
            .byTextLineBreakMode(.byCharWrapping)
            .bySecondaryLines(0)
            .byPrimarySecondaryVerticalPadding(3)
        let cell = tableView.dequeueReusableCell(withIdentifier: reuseIdentifier, for: indexPath)
            .byAccessoryType(.disclosureIndicator)
            .byAccessibilityIdentifier(control.itemIdentifier)
        return JobsAsyncUIKitDemoAppearance.bind(cell, slot: "asyncDemo.list") { cell, center in
            let foreground = center.resolvedColor(.textPrimary)
            cell.byContentConfiguration(content
                .byTextColor(foreground)
                .bySecondaryColor(foreground.withAlphaComponent(0.68)))
        }
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let section = sections[indexPath.section]
        let control = section.2[indexPath.row]
        switch section.1 {
        case .containers:
            switch control {
            case .controller, .navigation, .tabController, .splitController, .pageController:
                JobsAsyncUIKitControllerSampleVC(control: control).byPush(self)
            default:
                JobsAsyncUIKitContainerDemoVC(control: control).byPush(self)
            }
        case .display:
            switch control {
            case .view, .label, .image, .networkImage:
                JobsAsyncUIKitControlsVC(control: control).byPush(self)
            default:
                JobsAsyncUIKitDisplayControlVC(control: control).byPush(self)
            }
        case .input:
            JobsAsyncUIKitInputControlVC(control: control).byPush(self)
        case .list:
            JobsAsyncUIKitContainerDemoVC(control: control).byPush(self)
        case .system:
            JobsAsyncUIKitSystemControlVC.make(control: control).byPush(self)
        }
    }

    private func icon(for control: JobsAsyncUIKitCatalogControl, in destination: Destination) -> String {
        switch control {
        case .table:
            return "list.bullet"
        case .scroll:
            return "arrow.up.and.down.text.horizontal"
        case .collection:
            return "square.grid.2x2"
        case .navigation:
            return "rectangle.stack"
        case .controller:
            return "rectangle"
        case .label:
            return "textformat"
        case .image, .networkImage:
            return "photo"
        default:
            switch destination {
            case .containers:
                return "square.on.square"
            case .display:
                return "eyes"
            case .input:
                return "slider.horizontal.3"
            case .list:
                return "list.bullet.rectangle"
            case .system:
                return "macwindow"
            }
        }
    }
}
