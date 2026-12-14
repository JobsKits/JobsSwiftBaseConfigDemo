//
//  Demo@BMPlayer.swift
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
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class BMPlayerDemoVC: BaseVC {

    private enum Row: Int,
                      CaseIterable {

        case local, remote, feed, float
        var title: String {
            switch self {
            /// 处理 .local 分支
            case .local:
                return "本地视频：welcome_video.mp4（单独播放）".tr
            /// 处理 .remote 分支
            case .remote:
                return "网络视频：中国频道优先 · 多信号源可切换（单独播放）".tr
            /// 处理 .feed 分支
            case .feed:
                return "抖音风：列表预览 → 详情页独立播放".tr
            /// 处理 .float 分支
            case .float:
                return "悬浮窗口播放（直播）".tr
            }
        }
    }

    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .insetGrouped)
            .byThemeBackground(.backgroundGrouped)
            .byAccessibilityIdentifier("jobs.list.BMPlayerDemoVC")
            .byDataSource(self)
            .byDelegate(self)
            .byRegisterCell(UITableViewCell.self)
            .byNoContentInsetAdjustment()
            .bySeparatorStyle(.singleLine)
            .byNoSectionHeaderTopPadding()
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
            title: "BMPlayer"
        )
        tableView.byVisible(YES)
    }
}

extension BMPlayerDemoVC : UITableViewDataSource,
                           UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        Row.allCases.count
    }
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        tableView
            .byDequeueReusableCell(withType: UITableViewCell.self,
                                   for: indexPath)
            .byText(Row(rawValue: indexPath.row)?.title)
            .byAccessibilityIdentifier("jobs.route.BMPlayerDemoVC.\(Row.allCases[indexPath.row])")
            .byAccessoryType(.disclosureIndicator)
            .byThemeBackground(.backgroundGroupedSecondary)
            .byTitleCor(JobsCor.label)
            .onResult { _ in
            }
    }
    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath,
                              animated: true)
        switch Row(rawValue: indexPath.row)! {
        /// 处理 .remote 分支
        case .remote:
            PlayerRemoteVC()
                .byPush(self)
        /// 处理 .feed 分支
        case .feed:
            FeedListVC()
                .byPush(self)
        #if canImport(BMPlayer)
        /// 处理 .local 分支
        case .local:
            PlayerLocalVC()
                .byPush(self)
        /// 处理 .float 分支
        case .float:
            JobsLiveFloatPlayer.shared.showRemoteLive()
        #endif
        }
    }
}
