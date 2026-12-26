//
//  RebatePageVC.swift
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
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsInheritance       // 页面和控件基类
import JobsSwiftRefresher    // 列表刷新工具
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class RebatePageVC: BaseVC,
                          JXSegmentedListContainerViewListDelegate {

    // 左侧菜单数据（与截图一致顺序，默认选中“棋牌.5”）
    private let menuItems: [LeftMenuItem] = [.init(icon: "star",
                                                   title: "日常.5".tr),
                                             .init(icon: "star",
                                                   title: "新人.5".tr),
                                             .init(icon: "star",
                                                   title: "电子.5".tr),
                                             .init(icon: "star",
                                                   title: "体育.5".tr),
                                             .init(icon: "star.fill",
                                                   title: "棋牌.5".tr),
                                             .init(icon: "star",
                                                   title: "真人.5".tr),
                                             .init(icon: "star",
                                                   title: "捕鱼.5".tr),
                                             .init(icon: "star",
                                                   title: "钱包教程.5".tr)]

    var items: [String] = (1 ... 5).map {
        "返水 - 棋牌.5 活动 \($0)"
    }
    // 左侧菜单（灰底、右侧细分隔线）
    private lazy var menuView: LeftMenuView = {
        LeftMenuView(items: menuItems,
                     defaultIndex: 4)
            .onSelectionChanged { [weak self] _ in
                self?.reloadForMenu()
            }
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(8)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(8)
                }
                make.leading.bottom.equalTo(view.safeAreaLayoutGuide)
                make.width.equalTo(108)
            }
    }()

    // 右侧列表（紫色卡片）
    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .plain)
            .byAccessibilityIdentifier("jobs.linkage.page.rebate")
            .byDataSource(self)
            .byDelegate(self)
            .byRegisterCell(CashbackCardCell.self)
            .byRowHeight(UITableView.automaticDimension)
            .byEstimatedRowHeight(94)
            .byNoContentInsetAdjustment()
            .bySeparatorStyle(.none)
            .byNoSectionHeaderTopPadding()
            .byBackgroundColor(JobsCor.systemGroupedBackground)
            .byEmptyButtonProvider { [unowned self] in
                UIButton.sys()
                    .tr_setTitle("暂无数据".tr, for: .normal)
                    .bySubTitle("点我填充示例数据".tr,
                                for: .normal)
                    .byImage("tray".sysImg,
                             for: .normal)
                    .byImagePlacement(.top)
                    .onTap { [weak self] _ in
                        guard let self else {
                            return
                        }
                        self.items = (1 ... 5).map {
                            "返水 - \(self.menuView.currentTitle) 活动 \($0)"
                        }
                        self.tableView.reloadData()
                    }
            }
            .byRefreshHeader(component: JobsDefaultHeader(),
                             container: self,
                             trigger: 66) { [weak self] in
                guard let self else {
                    return
                }
                onMainAsync(self) { vc in
                    try? await Task.sleep(nanoseconds: 800_000_000)
                    self.items = (1 ... 5).map {
                        "返水 - \(self.menuView.currentTitle) 活动 \($0)"
                    }
                    self.tableView.byReloadData()
                    self.tableView.switchRefreshHeader(to: .normal)
                }
            }
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(8)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(8)
                }
                make.leading.equalTo(menuView.snp.trailing)
                make.trailing.bottom.equalTo(view.safeAreaLayoutGuide)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        menuView.byVisible(YES)
        tableView.byVisible(YES)
    }

    private func reloadForMenu() {
        items = (1 ... 5).map {
            "返水 - \(menuView.currentTitle) 活动 \($0)"
        }
        tableView.reloadData()
    }

    // JXSegmented
    func listView() -> UIView {
        view
    }
}
// 协议放分类
extension RebatePageVC: UITableViewDataSource,
                        UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        items.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: CashbackCardCell = tableView.byDequeueReusableCell(withType: CashbackCardCell.self,
                                                                     for: indexPath)
        cell.configure(title: items[indexPath.row],
                       subtitle: "神秘彩金等你来拿".tr)
        return cell
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath,
                              animated: true)
    }
}
