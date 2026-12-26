//
//  JobsAsyncUIKitDemoVC.swift
//  JobsSwiftBaseConfigDemo
//  Created by Jobs on 2026年12月3日，星期四.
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
import JobsAsyncUIKit        // 异步界面组件
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitDemoVC: BaseVC, UITableViewDataSource, UITableViewDelegate {
    private let entries = [("控件全配置", "jobs.asyncUIKit.controls", "slider.horizontal.3"),
                           ("朋友圈", "jobs.asyncUIKit.moments", "rectangle.stack"),]

    private lazy var list = JobsAsyncUIKitControls.tableView()
        .byDataSource(self)
        .byDelegate(self)
        .byRowHeight(60)
        .byBackgroundColor(JobsCor.systemBackground)

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "JobsAsyncUIKit")
        view.byBackgroundColor(JobsCor.systemBackground)
        list.byAddTo(view) { make in
            make.leading.trailing.bottom.equalTo(self.view.safeAreaLayoutGuide)
            make.top.equalTo(self.view.jobs_hasVisibleTopBar()
                             ? self.gk_navigationBar.snp.bottom
                             : self.view.safeAreaLayoutGuide.snp.top)
        }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        entries.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let entry = entries[indexPath.row]
        return JobsAsyncUIKitControls.tableCell()
            .byText(entry.0)
            .byImage(entry.2.sysImg)
            .byTitleFont(JobsFont.preferredFont(forTextStyle: .body))
            .byTitleCor(JobsCor.label)
            .byAccessibilityIdentifier(entry.1)
            .byAccessoryType(.disclosureIndicator)
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        switch indexPath.row {
        case 0:
            JobsAsyncUIKitControlCatalogVC().byPush(self)
        case 1:
            JobsAsyncUIKitMomentsVC().byPush(self)
        default:
            break
        }
    }
}
