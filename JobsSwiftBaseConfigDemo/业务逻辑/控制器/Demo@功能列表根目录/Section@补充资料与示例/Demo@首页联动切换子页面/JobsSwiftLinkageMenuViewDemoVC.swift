//
//  JobsSwiftLinkageMenuViewDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年6月27日，星期六.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
import Jobsl10n                  // 界面本地化
#endif
import SnapKit                   // 自动布局约束
import GKNavigationBarSwift      // 自定义导航栏与页面转场
import JobsToast                 // 短时提示
import JobsByUIKit               // UIKit 控件与配置封装
import JobsSwiftDSL              // 链式配置扩展
import JobsInheritance           // 页面和控件基类
import JobsSwiftBaseDefines      // 基础常量与系统工具
import JobsSwiftLinkageMenuView  // 联动菜单组件

final class JobsSwiftLinkageMenuViewDemoVC: BaseVC {

    private enum LayoutMode: Int {

        case fixedMenu
        case fixedContent
        case ratio
    }

    private var linkageView: JobsSwiftLinkageMenuView?
    private let menuTitles = ["日常.1",
                              "新人.1",
                              "电子.1",
                              "体育.1",
                              "棋牌.1",
                              "真人.1",
                              "捕鱼.1",
                              "钱包教程.1"]

    private lazy var modeControl: UISegmentedControl = {
        let control = UISegmentedControl(items: ["菜单固定",
                                                 "内容固定",
                                                 "比例"])
        control
            .bySelectedSegmentIndex(LayoutMode.fixedMenu.rawValue)
            .byAddTarget(self,
                         action: #selector(modeChanged(_:)),
                         for: .valueChanged)
        return control
    }()

    private lazy var callbackLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("当前菜单：日常.1".tr)
            .byAccessibilityIdentifier("jobs.linkage.mode.status")
            .byTextColor(JobsCor.label)
            .byFont(JobsFont.preferredFont(forTextStyle: .subheadline))
            .byAdjustsFontForContentSizeCategory()
            .byNumberOfLines(0)
            .byLineBreakMode(.byWordWrapping)
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "首页联动切换子页面".tr)
        mountControls()
        rebuildLinkageView()
    }

    private func mountControls() {
        modeControl.byAddTo(view)
        callbackLabel.byAddTo(view)
        modeControl.snp.makeConstraints { [unowned self] make in
            make.left.right.equalToSuperview().inset(16)
            if view.jobs_hasVisibleTopBar() {
                make.top.equalTo(gk_navigationBar.snp.bottom).offset(12)
            } else {
                make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(12)
            }
            make.height.greaterThanOrEqualTo(34)
        }
        callbackLabel.snp.makeConstraints { make in
            make.left.right.equalToSuperview().inset(16)
            make.top.equalTo(modeControl.snp.bottom).offset(8)
        }
    }

    private func rebuildLinkageView() {
        linkageView?.removeFromSuperview()
        let config = JobsSwiftLinkageMenuViewConfig()
        config.defaultMenuItemHeight = 78
        config.menuItemHeightMap = [4: 96]
        config.indicatorWidth = 4
        config.indicatorHeight = 56
        config.minimumMenuWidth = 88
        config.fitsMenuTitleHeight = true
        switch LayoutMode(rawValue: modeControl.selectedSegmentIndex) ?? .fixedMenu {
        /// 处理 .fixedMenu 分支
        case .fixedMenu:
            config.menuWidth = 96
        /// 处理 .fixedContent 分支
        case .fixedContent:
            config.contentWidth = 260
        /// 处理 .ratio 分支
        case .ratio:
            config.menuRatio = 0.26
        }
        config.menuClickBlock = { [weak self] payload in
            self?.callbackLabel.byText("当前菜单：\(payload.item.title)")
        }
        config.noContentClickBlock = { [weak self] payload in
            let text = "点击了没有内容区的菜单：\(payload.item.title)"
            self?.callbackLabel.byText(text)
            text.toast
        }
        let linkage = JobsSwiftLinkageMenuView(menuItems: makeMenuItems(),
                                               contentViews: makeContentViews(),
                                               config: config)
        linkage.byAddTo(view) { [unowned self] make in
            make.leading.trailing.bottom.equalTo(view.safeAreaLayoutGuide)
            make.top.equalTo(callbackLabel.snp.bottom).offset(8)
        }
        linkageView = linkage
        JobsThemeCenter.shared.bind(linkage,
                                    slot: "linkageMenuPalette") { object, theme in
            guard let linkage = object as? JobsSwiftLinkageMenuView else {
                return
            }
            linkage.config.menuBackgroundColor = theme.resolvedColor(.backgroundSecondary)
            linkage.config.contentBackgroundColor = theme.resolvedColor(.backgroundGrouped)
            linkage.config.normalTintColor = theme.resolvedColor(.textPrimary)
            linkage.config.selectedTintColor = HomeLinkageAppearance.accent(theme)
            linkage.config.selectedBackgroundColor = HomeLinkageAppearance.selection(theme)
            linkage.config.lineColor = theme.resolvedColor(.backgroundGroupedTertiary)
            linkage.refreshAppearance()
        }
    }

    private func makeMenuItems() -> [JobsSwiftLinkageMenuItem] {
        menuTitles.map {
            JobsSwiftLinkageMenuItem(title: $0,
                                     image: "star".sysImg,
                                     selectedImage: "star.fill".sysImg)
        }
    }

    private func makeContentViews() -> [UIView?] {
        menuTitles.dropLast().map {
            ActivityListView(sectionTitle: "活动".tr,
                             menuTitle: $0)
        }
    }

    @objc private func modeChanged(_ sender: UISegmentedControl) {
        rebuildLinkageView()
    }
}

private final class ActivityListView: UIView {

    init(sectionTitle: String,
         menuTitle: String) {
        super.init(frame: .zero)
        byBackgroundColor(JobsCor.systemGroupedBackground)
        let scrollView = UIScrollView
            .jobsMake { _ in }
            .byContentInsetAdjustmentBehavior(.never)
            .byAccessibilityIdentifier("jobs.linkage.mode.content")
            .byAddTo(self) { make in
                make.edges.equalToSuperview()
            }
        let cards = UIStackView
            .jobsMake { _ in }
            .byAxis(.vertical)
            .bySpacing(10)
            .byAddTo(scrollView) { make in
                make.edges.equalTo(scrollView.contentLayoutGuide).inset(12)
                make.width.equalTo(scrollView.frameLayoutGuide).offset(-24)
            }
        for index in 1 ... 5 {
            cards.byAddArrangedSubview(makeCard(title: "\(sectionTitle) - \(menuTitle) \(sectionTitle) \(index)"))
        }
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func makeCard(title: String) -> UIView {
        let card = UIView
            .jobsMake { _ in }
            .byCornerRadius(16)
        let badge = UIView
            .jobsMake { _ in }
            .byCornerRadius(9)
            .byAddTo(card) { make in
                make.leading.equalToSuperview().offset(12)
                make.centerY.equalToSuperview()
                make.size.equalTo(36)
                make.top.greaterThanOrEqualToSuperview().offset(12).priority(.high)
                make.bottom.lessThanOrEqualToSuperview().inset(12).priority(.high)
            }
        let icon = UIImageView
            .jobsMake { _ in }
            .byImage("envelope.fill".sysImg)
            .byContentMode(.scaleAspectFit)
            .byAddTo(badge) { make in
                make.center.equalToSuperview()
                make.size.equalTo(19)
            }
        let titleLabel = UILabel
            .jobsMake { _ in }
            .byText(title)
            .byTextColor(JobsCor.label)
            .byFont(JobsFont.preferredFont(forTextStyle: .headline))
            .byAdjustsFontForContentSizeCategory()
            .byNumberOfLines(0)
            .byLineBreakMode(.byWordWrapping)
        let subtitle = UILabel
            .jobsMake { _ in }
            .tr_setText("神秘彩金等你来拿".tr)
            .byFont(JobsFont.preferredFont(forTextStyle: .subheadline))
            .byAdjustsFontForContentSizeCategory()
            .byNumberOfLines(0)
            .byLineBreakMode(.byWordWrapping)
        UIStackView
            .jobsMake { _ in }
            .byAxis(.vertical)
            .bySpacing(5)
            .addArrangedSubviews(titleLabel, subtitle)
            .byAddTo(card) { make in
                make.leading.equalTo(badge.snp.trailing).offset(10)
                make.trailing.equalToSuperview().inset(12)
                make.top.bottom.equalToSuperview().inset(12)
            }
        HomeLinkageAppearance.style(card: card,
                                    badge: badge,
                                    supportingText: subtitle)
        HomeLinkageAppearance.style(icon: icon)
        return card
    }
}
