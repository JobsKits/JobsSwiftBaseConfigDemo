//
//  JobsButtonCoverCellDemoListVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年7月24日，星期五.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsScale             // 界面尺寸与字号适配
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsButtonCoverCellDemoListVC: BaseVC {

    private enum Row: Int,
                      CaseIterable {

        case tableView
        case collectionView

        var title: String {
            switch self {
            /// 处理 UITableViewCell 表现形式
            case .tableView:
                return "UITableViewCell 形式".tr
            /// 处理 UICollectionViewCell 表现形式
            case .collectionView:
                return "UICollectionViewCell 形式".tr
            }
        }

        var subtitle: String {
            switch self {
            /// 说明 UITableViewCell 的整面按钮覆盖效果
            case .tableView:
                return "按钮完整覆盖 UITableViewCell，Cell 负责列表排布".tr
            /// 说明 UICollectionViewCell 的整面按钮覆盖效果
            case .collectionView:
                return "按钮完整覆盖 UICollectionViewCell，Cell 负责网格排布".tr
            }
        }

        var vcType: UIViewController.Type {
            switch self {
            /// 跳转 UITableViewCell 具体 Demo
            case .tableView:
                return BtnFullOnTBVCellDemoVC.self
            /// 跳转 UICollectionViewCell 具体 Demo
            case .collectionView:
                return BtnFullOnCVCellDemoVC.self
            }
        }
    }

    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .insetGrouped)
            .byAccessibilityIdentifier("jobs.list.JobsButtonCoverCellDemoListVC")
            .byDataSource(self)
            .byDelegate(self)
            .bySeparatorStyle(.singleLine)
            .byNoContentInsetAdjustment()
            .byNoSectionHeaderTopPadding()
            .byRowHeight(UITableView.automaticDimension)
            .byEstimatedRowHeight(56)
            .byRegisterCell(UITableViewCell.self)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(gk_navigationBar.snp.bottom)
                make.leading.trailing.bottom.equalTo(view.safeAreaLayoutGuide)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "按钮完全覆盖".tr)
        gk_navTitleView = UIStackView(arrangedSubviews: [UILabel.jobsMake { _ in }
            .tr_setText("按钮完全覆盖".tr)
                .byFont(JobsFont.systemFont(ofSize: 17,
                                            weight: .semibold))
            .byThemeTextColor(.textPrimary),
                                                         UILabel.jobsMake { _ in }
                                                             .byText("UITableViewCell / UICollectionViewCell")
                                                             .byTextAlignment(.center)
                                                             .byFont(JobsFont.systemFont(ofSize: 11,
                                                                                         weight: .medium))
                                                             .byAdjustsFontSizeToFitWidth(true)
                                                             .byMinimumScaleFactor(0.65)
                                                             .byThemeTextColor(.textSecondary),])
        .byAxis(.vertical)
        .byAlignment(.center)
        .bySpacing(1)
        tableView.tableHeaderView = UIView(frame: CGRect(x: 0, y: 0, width: 1, height: 16))
        tableView.byVisible(YES)
    }
}
// MARK: —— UITableViewDataSource, UITableViewDelegate
extension JobsButtonCoverCellDemoListVC: UITableViewDataSource,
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
            .byAccessibilityIdentifier("jobs.route.JobsButtonCoverCellDemoListVC.\(row)")
            .byListConfig {
                $0
                    .byText(row.title)
                    .bySecondaryText(row.subtitle)
                    .byTextFont(JobsFont.systemFont(ofSize: 17,
                                                    weight: .semibold))
                    .bySecondaryFont(JobsFont.systemFont(ofSize: 13,
                                                         weight: .regular))
                    .bySecondaryLines(0)
            }
            .byContentConfiguration { configuration in
                configuration.directionalLayoutMargins.top = 7
                configuration.directionalLayoutMargins.bottom = 7
                configuration.textToSecondaryTextVerticalPadding = 2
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
