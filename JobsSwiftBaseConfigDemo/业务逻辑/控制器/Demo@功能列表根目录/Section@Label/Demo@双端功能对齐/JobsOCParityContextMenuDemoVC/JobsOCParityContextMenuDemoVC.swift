//
//  JobsOCParityContextMenuDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年7月24日，星期五.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
import Jobsl10n              // 界面本地化
#endif
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsToast             // 短时提示
import JobsByUIKit           // UIKit 控件与配置封装
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsContextMenuDemoVC: BaseVC {

    private let venues = ["DG體育",
                          "DG真人",
                          "DG電子",
                          "DG彩票",
                          "DG棋牌",
                          "DA電子"]

    private var selectedIndex = 0

    private lazy var headerLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("選擇場館".tr)
            .byFont(JobsFont.boldSystemFont(ofSize: 18))
            .byTextColor(JobsCor.label)
            .byTextAlignment(.center)
            .byBackgroundColor(JobsCor.clear)
    }()

    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .insetGrouped)
            .byDataSource(self)
            .byDelegate(self)
            .byRowHeight(58)
            .byScrollEnabled(false)
            .byBackgroundColor(JobsCor.systemGroupedBackground)
            .byTableFooterView(UIView.jobsMake { _ in })
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(gk_navigationBar.snp.bottom)
                make.left.right.bottom.equalToSuperview()
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemGroupedBackground)
        jobsSetupGKNav(title: "3D Touch / Context Menu".tr)
        tableView.byVisible(YES)
    }
}

extension JobsContextMenuDemoVC: UITableViewDataSource,
                                 UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        venues.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let reuseIdentifier = "JobsContextMenuCell"
        let cell = tableView.dequeueReusableCell(withIdentifier: reuseIdentifier)
            ?? UITableViewCell(style: .default,
                               reuseIdentifier: reuseIdentifier)
        let rowBackground = JobsCor.secondarySystemGroupedBackground
        cell.contentView.byBackgroundColor(rowBackground)

        return cell
            .byAccessibilityIdentifier("jobs.cell-context-menu.row.\(indexPath.row)")
            .byText(venues[indexPath.row])
            .byTitleFont(JobsFont.systemFont(ofSize: 16))
            .byTitleCor(JobsCor.label)
            .byAccessoryType(indexPath.row == selectedIndex ? .checkmark : .disclosureIndicator)
            .byTintColor(JobsCor.systemRed)
            .bySelectionStyle(.none)
            .byBackgroundColor(rowBackground)
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        selectedIndex = indexPath.row
        tableView.byReloadData()
    }

    func tableView(_ tableView: UITableView,
                   viewForHeaderInSection section: Int) -> UIView? {
        headerLabel
    }

    func tableView(_ tableView: UITableView,
                   heightForHeaderInSection section: Int) -> CGFloat {
        54
    }

    func tableView(_ tableView: UITableView,
                   contextMenuConfigurationForRowAt indexPath: IndexPath,
                   point: CGPoint) -> UIContextMenuConfiguration? {
        UIContextMenuConfiguration(identifier: indexPath as NSIndexPath,
                                   previewProvider: {
            JobsContextMenuPreviewVC(row: indexPath.row)
        },
                                   actionProvider: { _ in
            let action1 = UIAction(title: "Action 1",
                                   image: "1.circle".sysImg) { _ in
                "Action 1 · \(self.venues[indexPath.row])".toast
            }
            let action2 = UIAction(title: "Action 2",
                                   image: "2.circle".sysImg) { _ in
                "Action 2 · \(self.venues[indexPath.row])".toast
            }
            return UIMenu(title: self.venues[indexPath.row],
                          children: [action1,
                                     action2])
        })
    }
}

private final class JobsContextMenuPreviewVC: BaseVC {

    private let row: Int

    private lazy var previewLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .byText("Preview for row \(row)")
            .byAccessibilityIdentifier("jobs.cell-context-menu.preview")
            .byFont(JobsFont.boldSystemFont(ofSize: 18))
            .byTextColor(JobsCor.label)
            .byTextAlignment(.center)
            .byNumberOfLines(0)
            .byAddTo(view) { make in
                make.center.equalToSuperview()
                make.left.right.equalToSuperview().inset(16)
            }
    }()

    init(row: Int) {
        self.row = row
        super.init(nibName: nil,
                   bundle: nil)
        preferredContentSize = CGSize(width: 220,
                                      height: 160)
    }

    required init?(coder: NSCoder) {
        nil
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view
            .byBackgroundColor(JobsCor.systemBackground)
            .byCornerRadius(14)
        previewLabel.byVisible(YES)
    }
}
