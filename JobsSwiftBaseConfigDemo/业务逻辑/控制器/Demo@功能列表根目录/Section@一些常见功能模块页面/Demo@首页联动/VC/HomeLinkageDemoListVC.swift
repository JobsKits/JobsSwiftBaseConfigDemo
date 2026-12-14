//
//  HomeLinkageDemoListVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年7月8日，星期三.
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
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class HomeLinkageDemoListVC: BaseVC {

    private enum Row: Int,
                      CaseIterable {

        case cashback
        case linkageMenu
        var title: String {
            switch self {
            /// 处理 .cashback 分支
            case .cashback:
                return "🏠 首页联动"
            /// 处理 .linkageMenu 分支
            case .linkageMenu:
                return "🧭 首页联动切换子页面 @Pod"
            }
        }
        var subtitle: String? {
            switch self {
            /// 处理 .cashback 分支
            case .cashback:
                return "JXSegmentedView 页签联动示例"
            /// 处理 .linkageMenu 分支
            case .linkageMenu:
                return nil
            }
        }
        var vcType: UIViewController.Type {
            switch self {
            /// 处理 .cashback 分支
            case .cashback:
                return CashbackRootVC.self
            /// 处理 .linkageMenu 分支
            case .linkageMenu:
                return JobsSwiftLinkageMenuViewDemoVC.self
            }
        }
    }

    private lazy var tableView: UITableView = {
        let table = UITableView(frame: .zero,
                    style: .insetGrouped)
            .byAccessibilityIdentifier("jobs.list.HomeLinkageDemoListVC")
        table.jobs_emptyAutoDisabled = true
        return table
            .byDataSource(self)
            .byDelegate(self)
            .bySeparatorStyle(.singleLine)
            .byRowHeight(UITableView.automaticDimension)
            .byEstimatedRowHeight(72)
            .byBackgroundColor(JobsCor.systemGroupedBackground)
            .byRegisterCell(UITableViewCell.self)
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(gk_navigationBar.snp.bottom).offset(10)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
                }
                make.left.right.bottom.equalToSuperview()
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "首页联动".tr)
        tableView.byVisible(YES)
        JobsThemeCenter.shared.bind(tableView,
                                    slot: "linkageRoutes") { object, _ in
            guard let table = object as? UITableView, table.window != nil else {
                return
            }
            table.byReloadData()
        }
    }
}
// MARK: - UITableViewDataSource, UITableViewDelegate
extension HomeLinkageDemoListVC: UITableViewDataSource,
                                 UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        Row.allCases.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let row = Row.allCases[indexPath.row]
        return tableView
            .byDequeueReusableCell(withType: UITableViewCell.self,
                                   for: indexPath)
            .byAccessoryType(.disclosureIndicator)
            .byAccessibilityIdentifier("jobs.route.HomeLinkageDemoListVC.\(row)")
            .byListConfig {
                $0
                    .byText(row.title)
                    .bySecondaryText(row.subtitle)
                    .byTextFont(JobsFont.preferredFont(forTextStyle: .headline))
                    .byTextLines(0)
                    .byTextLineBreakMode(.byWordWrapping)
                    .byTextAdjustsFontSizeToFitWidth(false)
                    .byTextColor(JobsCor.label)
                    .bySecondaryColor(HomeLinkageAppearance.supportingText(JobsThemeCenter.shared))
                    .bySecondaryFont(JobsFont.preferredFont(forTextStyle: .subheadline))
                    .bySecondaryLineBreakMode(.byWordWrapping)
                    .bySecondaryLines(0)
                    .byPrimarySecondaryVerticalPadding(4)
            }
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath,
                              animated: true)
        Row.allCases[indexPath.row].vcType.init()
            .byPush(self)
    }
}

// Semantic pairs shared by the two linkage examples.
enum HomeLinkageAppearance {

    static func accent(_ theme: JobsThemeCenter) -> UIColor {
        UIColor(hex: theme.isDarkMode ? 0xFFC58E : 0x853C00)
    }

    static func selection(_ theme: JobsThemeCenter) -> UIColor {
        UIColor(hex: theme.isDarkMode ? 0x482D1B : 0xFFF1DF)
    }

    static func card(_ theme: JobsThemeCenter) -> UIColor {
        UIColor(hex: theme.isDarkMode ? 0x302639 : 0xF4ECFA)
    }

    static func supportingText(_ theme: JobsThemeCenter) -> UIColor {
        UIColor(hex: theme.isDarkMode ? 0xD0C4D8 : 0x594B65)
    }

    static func style(card: UIView,
                      badge: UIView,
                      supportingText: UILabel) {
        let theme = JobsThemeCenter.shared
        theme.bind(card,
                   slot: "linkageCard") { object, current in
            (object as? UIView)?.byBackgroundColor(self.card(current))
        }
        theme.bind(badge,
                   slot: "linkageBadge") { object, current in
            (object as? UIView)?.byBackgroundColor(selection(current))
        }
        theme.bind(supportingText,
                   slot: "linkageSupportingText") { object, current in
            (object as? UILabel)?.byTextColor(self.supportingText(current))
        }
    }

    static func style(icon: UIImageView) {
        JobsThemeCenter.shared.bind(icon,
                                    slot: "linkageIcon") { object, current in
            (object as? UIImageView)?.byTintColor(accent(current))
        }
    }
}
