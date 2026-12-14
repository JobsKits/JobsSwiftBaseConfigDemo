//
//  MosaicDemoListVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年6月30日，星期二.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsScale             // 界面尺寸与字号适配
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class MosaicDemoListVC: BaseVC {

    private enum Row: Int,
                      CaseIterable {

        case wholeImage
        case brush
        var title: String {
            switch self {
            /// 处理 .wholeImage 分支
            case .wholeImage:
                return "整图粗细马赛克"
            /// 处理 .brush 分支
            case .brush:
                return "手势涂抹马赛克"
            }
        }
        var subtitle: String {
            switch self {
            /// 处理 .wholeImage 分支
            case .wholeImage:
                return "右侧拖动开关控制马赛克块大小，图片经 SDWebImage 封装加载"
            /// 处理 .brush 分支
            case .brush:
                return "右上角开关开启后，手指划过的位置局部马赛克，图片经 Kingfisher 封装加载"
            }
        }
        var vcType: UIViewController.Type {
            switch self {
            /// 处理 .wholeImage 分支
            case .wholeImage:
                return MosaicWholeImageDemoVC.self
            /// 处理 .brush 分支
            case .brush:
                return MosaicBrushDemoVC.self
            }
        }
    }

    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .insetGrouped)
            .byThemeBackground(.backgroundGrouped)
            .byAccessibilityIdentifier("jobs.list.MosaicDemoListVC")
            .byDataSource(self)
            .byDelegate(self)
            .bySeparatorStyle(.singleLine)
            .byRowHeight(86.h)
            .byRegisterCell(UITableViewCell.self)
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(gk_navigationBar.snp.bottom)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
                }
                make.left.right.bottom.equalToSuperview()
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "打马赛克".tr)
        tableView.byVisible(true)
    }
}
// MARK: - UITableViewDataSource, UITableViewDelegate
extension MosaicDemoListVC: UITableViewDataSource,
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
            .byAccessibilityIdentifier("jobs.route.MosaicDemoListVC.\(row)")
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
            .byThemeBackground(.backgroundGroupedSecondary)
            .byTitleCor(JobsCor.label)
            .byDetailTitleCor(JobsCor.secondaryLabel)
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath,
                              animated: true)
        Row.allCases[indexPath.row].vcType.init()
            .byPush(self)
    }
}
