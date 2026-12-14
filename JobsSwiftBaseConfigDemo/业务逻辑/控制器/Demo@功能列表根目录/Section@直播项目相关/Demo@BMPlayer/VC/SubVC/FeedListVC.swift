//
//  FeedListVC.swift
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
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class FeedListVC: BaseVC,
                        UITableViewDataSource,
                        UITableViewDelegate {

    private var allItems: [FeedItem] = []
    private var items: [FeedItem] = []
    private var page = 1
    private let pageSize = 10
    private var isPullRefreshing = false
    private var isLoadingMore    = false

    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .insetGrouped)
            .byThemeBackground(.backgroundGrouped)
            .byDataSource(self)
            .byDelegate(self)
            .byRegisterCell(FeedListCell.self)
            .byNoContentInsetAdjustment()
            .bySeparatorStyle(.singleLine)
            .byNoSectionHeaderTopPadding()
        // 空态按钮（点击加载首屏）
        .byEmptyButtonProvider { [unowned self] in
                UIButton.sys()
                    .tr_setTitle("暂无数据".tr, for: .normal)
                    .byAccessibilityIdentifier("jobs.feed.loadSamples")
                    .bySubTitle("点我加载本地示例数据".tr,
                                for: .normal)
                    .byImage("tray".sysImg,
                             for: .normal)
                    .byImagePlacement(.top)
                    .onTap { [weak self] _ in
                        self?.reloadFromJSON()
                    }
                    .byEmptyLayout { _, make, host in
                        make.centerX.equalTo(host)
                        make.centerY.equalTo(host).offset(-40)
                        make.leading.greaterThanOrEqualTo(host).offset(16)
                        make.trailing.lessThanOrEqualTo(host).inset(16)
                        make.width.lessThanOrEqualTo(host).multipliedBy(0.9)
                    }
            }
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
                    make.left.right.bottom.equalToSuperview()
                } else {
                    make.edges.equalToSuperview()
                }
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(
            title: "信息流预览".tr
        )
        tableView.byVisible(YES)
    }

    private func reloadFromJSON() {
        allItems = FeedModel.loadAll()
        page = 1
        items = FeedModel.page(all: allItems,
                               page: page,
                               pageSize: pageSize)
        tableView.byReloadData()
        updateFooterAvailability()
        tableView.byReloadEmptyViewAuto()
    }

    fileprivate func updateFooterAvailability() {
        if items.count >= allItems.count && !items.isEmpty {
        /// TODO
        }
    }
    // MARK: DataSource / Delegate
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        items.count
    }
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.byDequeueReusableCell(withType: FeedListCell.self,
                                                   for: indexPath)
        cell.fill(items[indexPath.row])
        return cell.byAccessibilityIdentifier("jobs.feed.item.\(indexPath.row)")
    }
    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        PlayerDetailVC(item: items[indexPath.row])
            .byPush(self)
    }
}
