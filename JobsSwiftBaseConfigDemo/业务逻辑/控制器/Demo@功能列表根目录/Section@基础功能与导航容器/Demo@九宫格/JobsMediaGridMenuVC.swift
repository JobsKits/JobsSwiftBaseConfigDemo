//
//  JobsMediaGridMenuVC.swift
//  JobsSwiftBaseConfigDemo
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

final class JobsMediaGridMenuVC: BaseVC,
                                 UITableViewDataSource,
                                 UITableViewDelegate {

    private let entries: [(title: String, identifier: String, page: JobsMediaGridDemoVC.Type)] = [("UIKit 九宫格", "jobs.mediaGrid.menu.native", JobsMediaGridDemoVC.self),
                                                                                                  ("JobsAsyncUIKit 九宫格", "jobs.mediaGrid.menu.async", JobsAsyncMediaGridDemoVC.self),]

    private lazy var list = JobsAsyncUIKitControls.tableView(style: .insetGrouped)
        .byDataSource(self)
        .byDelegate(self)
        .byRowHeight(UITableView.automaticDimension)
        .byEstimatedRowHeight(56)
        .byBackgroundColor(JobsCor.systemGroupedBackground)
        .byRegisterCellOnID(CellCls: UITableViewCell.self, ID: "MediaGridEntry")
        .byAccessibilityIdentifier("jobs.mediaGrid.menu")

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "九宫格")
        view.byBackgroundColor(JobsCor.systemGroupedBackground)
        list.byAddTo(view) { make in
            make.leading.trailing.bottom.equalTo(self.view.safeAreaLayoutGuide)
            make.top.equalTo(self.view.jobs_hasVisibleTopBar()
                ? self.gk_navigationBar.snp.bottom : self.view.safeAreaLayoutGuide.snp.top)
        }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return entries.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let entry = entries[indexPath.row]
        return tableView.dequeueReusableCell(withIdentifier: "MediaGridEntry", for: indexPath)
            .byContentConfiguration(UIListContentConfiguration.cell()
                .byText(entry.title)
                .byImage("square.grid.3x3".sysImg)
                .byTextLines(0))
            .byAccessoryType(.disclosureIndicator)
            .byAccessibilityIdentifier(entry.identifier)
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        entries[indexPath.row].page.init().byPush(self)
    }
}
