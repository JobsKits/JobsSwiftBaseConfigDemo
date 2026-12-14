//
//  JobsIconfontGlyphDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年7月25日，星期六.
//

import UIKit
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsByUIKit           // UIKit 控件与配置封装
import JobsIconfont          // 图标字体资源
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsIconfontGlyphDemoVC: BaseVC {

    private let glyphs = JobsIconfontGlyph.allCases

    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .insetGrouped)
            .byDataSource(self)
            .byDelegate(self)
            .byRowHeight(64)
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
        if #available(iOS 17.0, *) {
            registerForTraitChanges([UITraitDisplayScale.self]) { (controller: JobsIconfontGlyphDemoVC, _: UITraitCollection) in
                controller.tableView.byReloadData()
            }
        }
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: title ?? "Icon Font / Unicode / UIImage".tr)
        tableView.byVisible(true)
    }
}

extension JobsIconfontGlyphDemoVC: UITableViewDataSource,
                                   UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        glyphs.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let glyph = glyphs[indexPath.row]
        return tableView
            .byDequeueReusableCell(withType: UITableViewCell.self,
                                   for: indexPath)
            .byListConfig {
                $0
                    .byImage(
                JobsIconfont.shared.iconImage(glyph,
                                              size: CGSize(width: 38, height: 38),
                                              color: JobsCor.systemIndigo,
                                              traitCollection: tableView.traitCollection)
            )
                    .byText(glyph.title)
                    .bySecondaryText("语义枚举 → UILabel / UIButton / UIImage")
                    .byTextFont(JobsFont.systemFont(ofSize: 16,
                                                    weight: .semibold))
                    .bySecondaryFont(JobsFont.systemFont(ofSize: 12,
                                                         weight: .regular))
            }
    }
}
