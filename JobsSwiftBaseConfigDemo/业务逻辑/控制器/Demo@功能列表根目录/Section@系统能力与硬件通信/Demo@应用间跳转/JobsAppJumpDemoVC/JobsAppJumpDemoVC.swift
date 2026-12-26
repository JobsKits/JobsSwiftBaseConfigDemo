//
//  JobsAppJumpDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月23日，星期一.
//

import UIKit
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftTimer        // 计时器封装
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAppJumpDemoVC: BaseVC, UITableViewDataSource, UITableViewDelegate {
    private typealias Destination = (name: String, scheme: String)

    private let destinations: [Destination] = [("OC", "jobsocdemo"),
                                               ("SwiftUI", "jobsswiftuidemo"),
                                               ("Flutter", "jobsflutterdemo")]

    private lazy var tableView: UITableView = {
        UITableView.jobsMake { _ in }
            .byAccessibilityIdentifier("jobs.appJump.list")
            .byDataSource(self)
            .byDelegate(self)
            .byRegisterCell(UITableViewCell.self)
            .byRowHeight(56)
            .byNoSectionHeaderTopPadding()
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(self.gk_navigationBar.snp.bottom)
                make.left.right.bottom.equalTo(self.view.safeAreaLayoutGuide)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "应用间跳转".tr)
        tableView.byVisible(true)
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        RootListPreferences.applyThemeChrome(to: self,
                                             backgroundColor: RootListPreferences.pageBackgroundColor)
        tableView
            .byBackgroundColor(RootListPreferences.pageBackgroundColor)
            .bySeparatorColor(RootListPreferences.separatorColor)
            .byReloadData()
    }

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return destinations.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let destination = destinations[indexPath.row]
        return tableView
            .byDequeueReusableCell(withType: UITableViewCell.self,
                                   for: indexPath)
            .byText(title(for: destination))
            .byTitleCor(RootListPreferences.primaryTextColor)
            .byBackgroundColor(RootListPreferences.cardBackgroundColor)
            .byAccessibilityIdentifier("jobs.appJump." + destination.scheme)
            .byAccessoryType(.disclosureIndicator)
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        tableView.byDeselectRow(indexPath, animated: true)
        let destination = destinations[indexPath.row]
        "\(destination.scheme)://launch".open { [weak self] result in
            guard result != .opened,
                  let self,
                  self.viewIfLoaded?.window != nil,
                  self.presentedViewController == nil else {
                return
            }
            UIAlertController.makeAlert("无法打开 %@".tr(self.title(for: destination)),
                                        "请确认目标 App 已安装。".tr)
                .byAddOK("确定".tr)
                .byPresent(self)
        }
    }

    private func title(for destination: Destination) -> String {
        return "%@ 项目".tr(destination.name)
    }
}
