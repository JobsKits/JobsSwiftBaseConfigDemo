//
//  JobsMeCenterVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
import JobsViewPush          // 页面跳转与导航
#endif
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsToast             // 短时提示
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsMeCenterVC: BaseVC {

    enum Row: Int,
              CaseIterable {

        case userInfo
        case crashLog
        case recent
        case settings
        case about
        var title: String {
            switch self {
            /// 处理 .userInfo 分支
            case .userInfo:
                return "用户信息".tr
            /// 处理 .crashLog 分支
            case .crashLog:
                return "崩溃日志".tr
            /// 最近使用复用首页真实注册表。
            case .recent:
                return "最近使用".tr
            /// 处理 .settings 分支
            case .settings:
                return "设置".tr
            /// 处理 .about 分支
            case .about:
                return "关于".tr
            }
        }
        var symbolName: String {
            switch self {
            /// 处理 .userInfo 分支
            case .userInfo:
                return "person.text.rectangle"
            /// 处理 .crashLog 分支
            case .crashLog:
                return "exclamationmark.triangle"
            /// 最近使用。
            case .recent:
                return "clock.arrow.circlepath"
            /// 处理 .settings 分支
            case .settings:
                return "gearshape"
            /// 处理 .about 分支
            case .about:
                return "info.circle"
            }
        }
    }

    private var showsInstallationHeader = false

    convenience init(showsInstallationHeader: Bool) {
        self.init()
        self.showsInstallationHeader = showsInstallationHeader
    }

    private static let installationDateText: String? = {
        // Documents is created with the app's data container and survives ordinary updates.
        guard let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first,
              let date = (try? documents.resourceValues(forKeys: [.creationDateKey]))?.creationDate else {
            return nil
        }
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy.MM.dd HH:mm:ss"
        return formatter.string(from: date)
    }()

    private lazy var headerView: UIView = {
        // UITableView sizes its header from its frame; SnapKit lays out the contents.
        UIView
            .jobsMake { _ in }
            .byFrame(CGRect(x: 0, y: 0, width: view.bounds.width, height: 110))
            .byAutoresizingMask(.flexibleWidth)
    }()

    private lazy var appIconView: UIImageView = {
        UIImageView
            .jobsMake { _ in }
            .byContentMode(.scaleAspectFit)
            .byCornerRadius(12)
            .byClipsToBounds(true)
            .byAddTo(headerView) { make in
                make.top.equalToSuperview().offset(16)
                make.centerX.equalToSuperview()
                make.width.height.equalTo(52)
            }
    }()

    private lazy var installationDateLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .byText(Self.installationDateText)
            .byFont(.monospacedDigitSystemFont(ofSize: 12, weight: .regular))
            .byTextColor(JobsCor.secondaryLabel)
            .byTextAlignment(.center)
            .byAdjustsFontSizeToFitWidth(true)
            .byMinimumScaleFactor(0.75)
            .byAccessibilityIdentifier("jobs.drawer.installationDate")
            .byAddTo(headerView) { [unowned self] make in
                make.top.equalTo(self.appIconView.snp.bottom).offset(8)
                make.left.right.equalToSuperview().inset(12)
            }
    }()

    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .plain)
            .byDataSource(self)
            .byDelegate(self)
            .byRegisterCell(UITableViewCell.self)
            .bySeparatorStyle(.none)
            .byRowHeight(64)
            .byEstimatedRowHeight(0)
            .byEstimatedSectionHeaderHeight(0)
            .byEstimatedSectionFooterHeight(0)
            .bySectionHeaderTopPadding(0)
            .byShowsVerticalScrollIndicator(false)
            .byShowsHorizontalScrollIndicator(false)
            .byContentInsetAdjustmentBehavior(.never)
            .byBackgroundColor(JobsCor.clear)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(self.view.safeAreaLayoutGuide.snp.top)
                make.left.right.equalToSuperview()
                make.bottom.equalTo(self.view.safeAreaLayoutGuide.snp.bottom)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        if showsInstallationHeader {
            _ = installationDateLabel
            tableView.byTableHeaderView(headerView)
        }
        tableView.byVisible(YES)
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        if showsInstallationHeader {
            let option = JobsMotionAppIconOption.option(matching: UIApplication.shared.jobsAlternateIconName)
            appIconView.byImage(option.previewAssetName.img)
        }
    }
}

extension JobsMeCenterVC: UITableViewDataSource,
                          UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        Row.allCases.count
    }
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let row = Row(rawValue: indexPath.row)!
        return tableView
            .byDequeueReusableCell(withType: UITableViewCell.self,
                                   for: indexPath)
            .byText(row.title)
            .byAccessibilityIdentifier("JobsMeCenter.\(row)")
            .byImage(row.symbolName.sysImg.withRenderingMode(.alwaysTemplate))
            .byAccessoryType(.disclosureIndicator)
            .byBackgroundColor(JobsCor.clear)
            .byContentView {
                $0.byBackgroundColor(JobsCor.clear)
            }
            .byTitleCor(JobsCor.label)
            .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                             weight: .regular))
            .byImageView {
                $0.byTintColor(JobsCor.systemBlue)
            }
            .byBackgroundConfiguration { backgroundConfiguration in
                backgroundConfiguration.backgroundColor = JobsCor.clear
                backgroundConfiguration.cornerRadius = 0
            }
    }
    func tableView(_ tableView: UITableView,
                   heightForRowAt indexPath: IndexPath) -> CGFloat {
        64
    }
    func tableView(_ tableView: UITableView,
                   heightForHeaderInSection section: Int) -> CGFloat {
        CGFloat.leastNormalMagnitude
    }
    func tableView(_ tableView: UITableView,
                   heightForFooterInSection section: Int) -> CGFloat {
        CGFloat.leastNormalMagnitude
    }
    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath,
                              animated: true)
        switch Row(rawValue: indexPath.row)! {
        /// 处理 .userInfo 分支
        case .userInfo:
            JobsSwiftUserInfoVC()
                .byPush(self)
        /// 处理 .crashLog 分支
        case .crashLog:
            CrashLogDemoVC()
                .byPush(self)
        /// 最近使用真实页面。
        case .recent:
            let registry = findDemoRegistry(in: view.window?.rootViewController)
            RootRecentDemosVC()
                .byCatalogProvider { [weak registry] in
                    registry?.recentDemoItems() ?? []
                }
                .byPush(self)
        /// 通过抽屉的主导航栈打开与首页菜单相同的设置页。
        case .settings:
            RootListSettingsVC()
                .byPush(self)
            return
        /// 显示关于入口的提示。
        case .about:
            "关于".tr.toast
        // AboutVC().byPush(self)
        }
        jobsSideDrawer?.closeDrawer(animated: true)
    }

    private func findDemoRegistry(in controller: UIViewController?) -> RootListVC? {
        guard let controller else {
            return nil
        }
        if let root = controller as? RootListVC {
            return root
        }
        for child in controller.children {
            if let root = findDemoRegistry(in: child) {
                return root
            }
        }
        return nil
    }
}
