//
//  Demo@UITableView.swift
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

final class EmptyTableViewDemoVC: BaseVC {

    // ================================== 数据源 & 状态 ==================================
    private var items: [String] = []                 // 初始为空 -> 触发空态
    private var isPullRefreshing = false
    private var isLoadingMore = false
    // ================================== UI：TableView ==================================
    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .insetGrouped)
            .byDataSource(self)
            .byDelegate(self)
            .byRegisterCell(UITableViewCell.self)
            .byNoContentInsetAdjustment()
            .bySeparatorStyle(.singleLine)
            .byNoSectionHeaderTopPadding()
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
                        self.items = (1 ... 10).map {
                            "Row \($0)"
                        }
                        self.tableView.reloadData()   // ✅ reload 后会自动评估空态，无需再手动调用
                    }
            // 可选：不满意默认居中 -> 自定义布局
            .byEmptyLayout { btn, make, host in
                        make.centerX.equalTo(host)
                        make.centerY.equalTo(host).offset(-40)
                        make.leading.greaterThanOrEqualTo(host).offset(16)
                        make.trailing.lessThanOrEqualTo(host).inset(16)
                        make.width.lessThanOrEqualTo(host).multipliedBy(0.9)
                    }
            }
        //            .byContentInset(UIEdgeInsets(
        //                top: UIApplication.jobsSafeTopInset + 30,
        //                left: 0,
        //                bottom: 0,
        //                right: 0
        //            ))
        .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
                    make.left.right.bottom.equalToSuperview()
                } else {
                    make.edges.equalToSuperview()
                }
            }
    }()
    // ================================== 生命周期 ==================================
    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "UITableView@空态刷新".tr,
                       rightButtons: [UIButton.sys()
                    .tr_setTitle("空数据刷新".tr,
                                 for: .normal)
                    .byTitleFont(JobsFont.systemFont(ofSize: 8,
                                                     weight: .medium))
                           /// 按钮图片@图文关系
                           .byImagePlacement(.top)
                           .byImage("trash.circle".sysImg,
                                    for: .normal)
                           .byImage("trash.circle.fill".sysImg,
                                    for: .selected)
                           /// 事件触发@点按
                           .onTap { [weak self] sender in
                               guard let self else {
                    return
                }
                               sender.byToggleSelected()
                               print("🛑 手动停止刷新")
                               items.removeAll()
                               tableView.byReloadData()
                               updateFooterAvailability()
                               tableView.byReloadEmptyViewAuto()
                           }
                    .byAdd({ make in
                        make.size.equalTo(CGSize(width: 70,
                                                 height: 44))
                    }),
                                      UIButton.sys()
                    .tr_setTitle("数据刷新".tr,
                                 for: .normal)
                    .byTitleFont(JobsFont.systemFont(ofSize: 8,
                                                     weight: .medium))
                                          /// 按钮图片@图文关系
                                          .byImagePlacement(.top)
                                          .byImage("arrow.clockwise.circle".sysImg,
                                                   for: .normal)
                                          .byImage("arrow.clockwise.circle.fill".sysImg,
                                                   for: .selected)
                                          /// 事件触发@点按
                                          .onTap { [weak self] sender in
                                              guard let self else {
                    return
                }
                                              sender.byToggleSelected()
                                              if items.isEmpty {
                    items = (1 ... 12).map {
                        "Row \($0)"
                    }
                } else {
                    let base = items.count
                    items += (1 ... 6).map {
                        "Row \(base + $0)"
                    }
                }
                                              tableView.byReloadData()
                                              updateFooterAvailability()
                                              tableView.byReloadEmptyViewAuto()
                                          }
                    .byAdd({ make in
                        make.size.equalTo(CGSize(width: 60,
                                                 height: 44))
                    })])
        tableView.byVisible(true)
    }
    /// Footer 可用性（示例实现）
    private func updateFooterAvailability() {
        // 这里仅打印，避免耦合第三方；可替换为 noticeNoMoreData()/resetNoMoreData() 等
        if items.count >= 30 {
            print("🚫 没有更多数据了（示例）")
        } else {
            print("✅ 允许继续上拉加载（示例）")
        }
    }
}
// ================================== UITableViewDataSource & UITableViewDelegate ==================================
extension EmptyTableViewDemoVC : UITableViewDataSource,
                                 UITableViewDelegate {

    func numberOfSections(in tableView: UITableView) -> Int {
        1
    }
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        items.count
    }
    // 先确保注册：tableView.byRegisterCell(UITableViewCell.self)
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        tableView
            .byDequeueReusableCell(withType: UITableViewCell.self,
                                   for: indexPath)
            .byText(items[indexPath.row])
            .bySecondaryText("Section \(indexPath.section) · Row \(indexPath.row)")
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        print("✅ didSelect Row: \(indexPath.row)")
        tableView.deselectRow(at: indexPath,
                              animated: true)
    }
}
