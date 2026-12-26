//
//  Demo@首页联动.swift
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
import SnapKit               // 自动布局约束
import JXSegmentedView       // 分页分段控件
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsSwiftTools        // 通用应用工具
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class CashbackRootVC: BaseVC {

    // MARK: - Data
    private let segments = ["活动".tr,
                            "任务".tr,
                            "VIP".tr,
                            "利息宝".tr,
                            "返水".tr]
    private let segmentRouteIDs = ["activity",
                                   "task",
                                   "vip",
                                   "interest",
                                   "rebate"]
    // MARK: - Segment DataSource（懒加载 + 链式）
    private lazy var segmentedDataSource: JXSegmentedTitleDataSource = {
        JXSegmentedTitleDataSource()
            .byTitles(segments)
            .byTitleNormalColor(JobsCor.secondaryLabel)
            .byTitleSelectedColor(HomeLinkageAppearance.accent(JobsThemeCenter.shared))
            .byTitleNormalFont(JobsFont.systemFont(ofSize: 16,
                                                   weight: .regular))
            .byTitleSelectedFont(JobsFont.systemFont(ofSize: 16,
                                                     weight: .semibold))
            .byTitleColorGradientEnabled(true)
        // 推荐：用 CoreText 测宽，规避 NSString/AttributedString 在少数环境下的崩
        .byWidthForTitle { [unowned self] title in
                jobsCTTextWidth(title,
                                font: segmentedDataSource.titleNormalFont,
                                traitCollection: traitCollection)
            }
    }()
    // MARK: - Indicator（懒加载 + 链式）
    private lazy var indicator: JXSegmentedIndicatorLineView = {
        JXSegmentedIndicatorLineView()
            .byIndicatorWidth(28)
            .byIndicatorHeight(3)
            .byIndicatorColor(HomeLinkageAppearance.accent(JobsThemeCenter.shared))
            .byVerticalOffset(3)
            .byLineStyle(.normal)
    }()
    // MARK: - SegmentedView（懒加载 + 链式）
    private lazy var segmentedView: JXSegmentedView = {
        JXSegmentedView()
            .byDataSource(segmentedDataSource)
            .byDelegate(self)
            .byIndicators([indicator])
            .byContentEdgeInsets(left: JXSegmentedViewAutomaticDimension,
                                 right: JXSegmentedViewAutomaticDimension)
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
                }
                make.leading.trailing.equalToSuperview()
                make.height.equalTo(44)
            }
    }()
    // 顶部分隔线
    private lazy var segmentedHairline: UIView = {
        UIView
            .jobsMake { _ in }
            .byBackgroundColor(JobsCor.separator)
            .byAddTo(segmentedView) { make in
                make.bottom.leading.trailing.equalToSuperview()
                make.height.equalTo(0.5)
            }
    }()
    // MARK: - ListContainer（懒加载 + 链式）
    private lazy var listContainer: JXSegmentedListContainerView = {
        JXSegmentedListContainerView.make(dataSource: self)             // 工厂方法
        .byPagingEnabled(true)
            .byBounces(false)
            .byShowsIndicators(horizontal: false,
                               vertical: false)
            .byNeverAdjustContentInset()
            .byBind(to: segmentedView,
                    defaultIndex: 4)                  // 绑定并设置默认选中“返水”
        .byAddTo(view) { [unowned self] make in
                make.top.equalTo(segmentedView.snp.bottom)
                make.leading.trailing.bottom.equalToSuperview()
            }
    }()
    // MARK: - Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "示例 · 返水页签".tr)
        // 触发懒加载
        segmentedView.byVisible(YES)
        segmentedHairline.byVisible(YES)
        listContainer.byVisible(YES)
        JobsThemeCenter.shared.bind(self,
                                    slot: "cashbackTabs") { object, theme in
            guard let controller = object as? CashbackRootVC else {
                return
            }
            let accent = HomeLinkageAppearance.accent(theme)
            controller.segmentedDataSource
                .byTitleNormalColor(theme.resolvedColor(.textPrimary))
                .byTitleSelectedColor(accent)
            controller.indicator.byIndicatorColor(accent)
            if controller.view.window != nil {
                controller.segmentedView.reloadDataWithoutListContainer()
            }
        }
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        for index in segmentRouteIDs.indices {
            segmentedView.collectionView.cellForItem(at: IndexPath(item: index, section: 0))?
                .byAccessibilityIdentifier("jobs.linkage.segment.\(segmentRouteIDs[index])")
        }
    }
}
// MARK: - JXSegmentedViewDelegate
extension CashbackRootVC: JXSegmentedViewDelegate {}
// MARK: - JXSegmentedListContainerViewDataSource
extension CashbackRootVC: JXSegmentedListContainerViewDataSource {

    func numberOfLists(in listContainerView: JXSegmentedListContainerView) -> Int {
        segments.count
    }

    func listContainerView(_ listContainerView: JXSegmentedListContainerView,
                           initListAt index: Int) -> JXSegmentedListContainerViewListDelegate {
        if index == 4 {
            return RebatePageVC()
        } else {
            return PlaceholderListVC(title: segments[index],
                                     routeID: segmentRouteIDs[index])
        }
    }
}
