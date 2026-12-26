//
//  Demo@按钮.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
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
import JobsTextTools         // 文本布局与处理
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class UIButtonDemoVC: BaseVC {

    // 滚动容器
    private lazy var scroll: UIScrollView = {
        UIScrollView
            .jobsMake { _ in }
            .byAccessibilityIdentifier("jobs.coverage.UIButtonDemoVC.scroll")
            .byAlwaysBounceVertical(true)
            .byShowsVerticalScrollIndicator(true)
            .byContentInsetAdjustmentBehavior(.automatic)   // iOS 11+
        .byKeyboardDismissMode(.onDrag)
    }()
    // 用垂直栈统一承载所有演示按钮，便于扩展/复制
    private lazy var stack: UIStackView = {
        return UIStackView
            .jobsMake { _ in }
            .byAxis(.vertical)
            .byAlignment(.fill)
            .bySpacing(12)
            .byDistribution(.equalSpacing)
    }()
    private var demoButtons: [UIButton] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "UIButton")
        gk_navTitleView = UIStackView.jobsMake { _ in }
            .byAxis(.vertical)
            .byAlignment(.center)
            .bySpacing(1)
            .byAddArrangedSubview(UILabel.jobsMake { _ in }
                .byText("UIButton")
                .byFont(JobsFont.systemFont(ofSize: 17, weight: .semibold))
                .byThemeTextColor(.textPrimary))
            .byAddArrangedSubview(UILabel.jobsMake { _ in }
                .tr_setText("语法糖 Demo".tr)
                .byFont(JobsFont.systemFont(ofSize: 12, weight: .medium))
                .byTextAlignment(.center)
                .byAdjustsFontSizeToFitWidth(true)
                .byMinimumScaleFactor(0.74)
                .byThemeTextColor(.textSecondary))
        setupLayout()
        buildDemos()
    }
}

extension UIButtonDemoVC {

    private func setupLayout() {
        // 1) 加入 ScrollView
        scroll.byAddTo(view)
        scroll.snp.makeConstraints { make in
            make.top.equalTo(gk_navigationBar.snp.bottom).offset(10.h)
            make.left.right.bottom.equalTo(view.safeAreaLayoutGuide)
        }
        // 2) 将 stack 放入 ScrollView，并用 contentLayoutGuide/ frameLayoutGuide 约束
        stack.byAddTo(scroll)
        stack.snp.makeConstraints { make in
            // 内容四边贴 contentLayoutGuide
            make.top.equalTo(scroll.contentLayoutGuide.snp.top).offset(16)
            make.left.equalTo(scroll.contentLayoutGuide.snp.left).offset(16)
            make.right.equalTo(scroll.contentLayoutGuide.snp.right).inset(16)
            make.bottom.equalTo(scroll.contentLayoutGuide.snp.bottom).inset(16)
            // 宽度跟随可视区域，确保只垂直滚动
            make.width.equalTo(scroll.frameLayoutGuide.snp.width).offset(-32)
        }
    }
    // MARK: - 构建所有示例（动态按钮统一进入属性数组，保留后续修改入口）
    private func buildDemos() {
        // 1) 基础链式：标题 / 颜色 / 字体 / 图片 / 背景图
        do {
            let btnBasic = UIButton.sys()
                .byTitle(numbered(1, "1) 基础链式：Title / Color / Font / Image / BG".tr))
                .byTitleColor(JobsCor.white)
                .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                                 weight: .medium))
                .byBackgroundColor(JobsCor.systemBlue)
                .byContentEdgeInsets(UIEdgeInsets(top: 10,
                                                  left: 12,
                                                  bottom: 10,
                                                  right: 12))
                .onTap { _ in
                    print("基础链式 tapped")
                }
            if #available(iOS 13.0, *) {
                _ = btnBasic
                    .byImage("bolt.fill".sysImg,
                             for: .normal)
                    .byTintColor(JobsCor.white)
                    .for(.normal)
                    .preferredSymbolConfiguration(UIImage.SymbolConfiguration(pointSize: 14,
                                                                              weight: .semibold))
            }
            addDemoButton(btnBasic)
        }
        // 2) 按 state 的链式代理：for(.highlighted).title(...) / 背景色
        do {
            let btnState = UIButton.sys()
                .byTitle(numbered(2, "2) StateProxy：Normal / Highlighted"),
                         for: .normal)
                .byTitleColor(JobsCor.white,
                              for: .normal)
                .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                                 weight: .medium))
                .byBackgroundColor(JobsCor.systemIndigo,
                                   for: .normal)
                .byContentEdgeInsets(UIEdgeInsets(top: 10,
                                                  left: 12,
                                                  bottom: 10,
                                                  right: 12))
                .onTap { _ in
                    print("StateProxy tapped")
                }
            btnState
                .for(.highlighted).title(numbered(2, "2) Highlighted 标题"))
                .for(.highlighted).titleColor(JobsCor.yellow)
                .for(.highlighted).backgroundColor(JobsCor.systemPurple)
            addDemoButton(btnState)
        }
        // 3) 背景色兜底：iOS15+ 走 configuration；其它/非 normal state 用 1×1 背景图
        do {
            let btnBG = UIButton.sys()
                .byTitle(numbered(3, "3) 背景色兜底（Normal / Disabled）".tr))
                .byTitleColor(JobsCor.white)
                .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                                 weight: .medium))
                .byBackgroundColor(JobsCor.systemTeal,
                                   for: .normal)
                .byContentEdgeInsets(UIEdgeInsets(top: 10,
                                                  left: 12,
                                                  bottom: 10,
                                                  right: 12))
                .onTap { btn in
                    btn.byEnabled(btn.jobs_effectiveState == .disabled)
                }
            btnBG.for(.disabled).backgroundColor(JobsCor.systemGray)
            addDemoButton(btnBG)
        }
        // 4) 内容内边距：byContentInsets / byContentEdgeInsets（兼容 iOS15-）
        do {
            let btnInsets = UIButton.sys()
                .byTitle(numbered(4, "4) ContentInsets / EdgeInsets（左右 24）".tr))
                .byTitleColor(JobsCor.white)
                .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                                 weight: .medium))
                .byBackgroundColor(JobsCor.systemGreen)
            _ = btnInsets.byContentInsets(NSDirectionalEdgeInsets(top: 8,
                                                                  leading: 24,
                                                                  bottom: 8,
                                                                  trailing: 24))
            addDemoButton(btnInsets)
        }
        // 5) 图片与标题的相对位置：byImagePlacement(.leading/.trailing/.top/.bottom) + padding
        do {
            let btnPlacement = UIButton.sys()
                .byTitle(numbered(5, "5) imagePlacement = .trailing, padding=8"))
                .byTitleColor(JobsCor.white)
                .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                                 weight: .medium))
                .byBackgroundColor(JobsCor.systemOrange)
                .byContentEdgeInsets(UIEdgeInsets(top: 8,
                                                  left: 12,
                                                  bottom: 8,
                                                  right: 12))
            if #available(iOS 13.0, *) {
                _ = btnPlacement
                    .byImage("arrow.right.circle.fill".sysImg,
                             for: .normal)
                    .byTintColor(JobsCor.white)
            }
            _ = btnPlacement.byImagePlacement(.trailing,
                                              padding: 8)
            addDemoButton(btnPlacement)
        }
        // 6) 副标题（iOS15+）：bySubtitle；低版本退化为主标题换行
        do {
            let btnSubtitle = UIButton.sys()
                .byTitle(numbered(6, "6) 主标题".tr))
                .byTitleColor(JobsCor.white)
                .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                                 weight: .semibold))
                .byBackgroundColor(JobsCor.systemPink)
                .byContentEdgeInsets(UIEdgeInsets(top: 10,
                                                  left: 12,
                                                  bottom: 10,
                                                  right: 12))
                .bySubTitle("副标题：iOS15+ 走 configuration.subtitle".tr)
                .bySubTitleColor(JobsCor.white)
                .bySubTitleFont(JobsFont.systemFont(ofSize: 12))
            addDemoButton(btnSubtitle)
        }
        // 7) 菜单（iOS14+）：byMenu + byShowsMenuAsPrimaryAction
        do {
            let btnMenu = UIButton.sys()
                .byTitle(numbered(7, "7) 菜单作为主动作（点我弹出）".tr))
                .byTitleColor(JobsCor.white)
                .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                                 weight: .medium))
                .byBackgroundColor(JobsCor.systemBrown)
                .byContentEdgeInsets(UIEdgeInsets(top: 10,
                                                  left: 12,
                                                  bottom: 10,
                                                  right: 12))
            if #available(iOS 14.0, *) {
                let items: [UIAction] = [UIAction.make(title: "复制".tr,
                                                       image: "doc.on.doc".sysImg) { _ in
                    print("复制")
                },
                                         UIAction.make(title: "分享".tr,
                                                       image: "square.and.arrow.up".sysImg) { _ in
                                             print("分享")
                                         },
                                         UIAction.make(title: "删除".tr,
                                                       image: "trash".sysImg,
                                                       attributes: .destructive) { _ in
                                             print("删除")
                                         }]
                _ = btnMenu
                    .byMenu(UIMenu.make(title: "操作".tr,
                                        children: items))
                    .byShowsMenuAsPrimaryAction(true)
            }
            addDemoButton(btnMenu)
        }
        // 8) 指针交互（iOS13.4+）：byPointerInteractionEnabled
        do {
            let btnPointer = UIButton.sys()
                .byTitle(numbered(8, "8) Pointer Interaction（iPad/悬停设备）".tr))
                .byTitleColor(JobsCor.white)
                .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                                 weight: .medium))
                .byBackgroundColor(JobsCor.systemCyan)
                .byContentEdgeInsets(UIEdgeInsets(top: 10,
                                                  left: 12,
                                                  bottom: 10,
                                                  right: 12))
                .onTap { _ in
                    print("Pointer tapped")
                }
            if #available(iOS 13.4, *) {
                _ = btnPointer.byPointerInteractionEnabled(true)
            }
            addDemoButton(btnPointer)
        }
        // 9) Role（iOS14+）
        do {
            let btnRole = UIButton.sys()
                .byTitle(numbered(9, "9) Role = .destructive（删除）".tr))
                .byTitleColor(JobsCor.white)
                .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                                 weight: .semibold))
                .byBackgroundColor(JobsCor.systemRed)
                .byContentEdgeInsets(UIEdgeInsets(top: 10,
                                                  left: 12,
                                                  bottom: 10,
                                                  right: 12))
                .onTap { _ in
                    print("Destructive tapped")
                }
            if #available(iOS 14.0, *) {
                _ = btnRole.byRole(.destructive)
            }
            addDemoButton(btnRole)
        }
        // 10) 主动作切换 selected（iOS15+）
        do {
            let btnToggle = UIButton.sys()
                .tr_setTitle(numbered(10, "10) 点击切换 selected".tr), for: .normal)
                .byTitleColor(JobsCor.white,
                              for: .normal)
                .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                                 weight: .medium))
                .byBackgroundColor(JobsCor.systemMint,
                                   for: .normal)
                .byContentEdgeInsets(UIEdgeInsets(top: 10,
                                                  left: 12,
                                                  bottom: 10,
                                                  right: 12))
                .for(.selected).title(numbered(10, "10) ✅ 已选择"))
                .for(.selected).backgroundColor(JobsCor.systemGreen)
            if #available(iOS 15.0, *) {
                _ = btnToggle.byChangesSelectionAsPrimaryAction(true)
            } else {
                _ = btnToggle.onTap { b in
                    b.byToggleSelected()
                }
            }
            addDemoButton(btnToggle)
        }
        // 11) Configuration Update（iOS15+）
        do {
            let btnUpdate = UIButton.sys()
                .byTitle(numbered(11, "11) configurationUpdateHandler：高亮时降透明".tr))
                .byTitleColor(JobsCor.white)
                .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                                 weight: .medium))
                .byBackgroundColor(JobsCor.systemBlue)
                .byContentEdgeInsets(UIEdgeInsets(top: 10,
                                                  left: 12,
                                                  bottom: 10,
                                                  right: 12))
            if #available(iOS 15.0, *) {
                _ = btnUpdate
                    .byAutomaticallyUpdatesConfiguration(true)
                    .byConfigurationUpdateHandler { btn in
                        btn
                            .byConfiguration(
                        (btn.configuration ?? .filled())
                            .byBaseForegroundColor(JobsCor.white)
                            .byBaseBackgroundColor(JobsCor.systemBlue)
                    )
                            .byAlpha(btn.jobs_effectiveState == .highlighted ? 0.6 : 1.0)
                    }
            }
            addDemoButton(btnUpdate)
        }
        // 12) 旋转动画：startRotating / stopRotating + 防连点
        do {
            let btnRotate = UIButton.sys()
                .byTitle(numbered(12, "12) 旋转动画（点击切换）".tr))
                .byTitleColor(JobsCor.white)
                .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                                 weight: .medium))
                .byBackgroundColor(JobsCor.systemPurple)
                .byContentEdgeInsets(UIEdgeInsets(top: 10,
                                                  left: 12,
                                                  bottom: 10,
                                                  right: 12))
                .onTap { [weak self] b in
                    guard self != nil else {
                        return
                    }
                    b.disableAfterClick(interval: 0.25)
                    if b.isRotating() {
                        _ = b.stopRotating(resetTransformOnStop: true)
                        print("停止旋转")
                    } else {
                        _ = b.startRotating(duration: 0.9,
                                            scope: .imageView,
                                            clockwise: true)
                        print("开始旋转")
                    }
                }
            if #available(iOS 13.0, *) {
                _ = btnRotate
                    .byImage("arrow.2.circlepath.circle.fill".sysImg,
                             for: .normal)
                    .byTintColor(JobsCor.white)
            }
            addDemoButton(btnRotate)
        }
        // 13) 长按事件
        do {
            let btnLong = UIButton.sys()
                .byTitle(numbered(13, "13) 长按 0.8s 触发（含手势对象回调）".tr))
                .byTitleColor(JobsCor.white)
                .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                                 weight: .medium))
                .byBackgroundColor(JobsCor.systemGray)
                .byContentEdgeInsets(UIEdgeInsets(top: 10,
                                                  left: 12,
                                                  bottom: 10,
                                                  right: 12))
                .byAccessibilityIdentifier("jobs.coverage.button.longPress.0")
                .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                    if gr.state == .began {
                        btn.byAlpha(0.7)
                        print("长按开始 on \(btn)")
                    }
                    else if gr.state == .ended || gr.state == .cancelled {
                        btn.byAlpha(1.0)
                        print("长按结束")
                    }
#if DEBUG
                jobsCoverageUIButtonDemoVCLongPressState(btn,
                                               gr)
#endif
            }
            addDemoButton(btnLong)
        }
        // 14) onTap 统一封装（UIAction / addTarget 兜底）
        do {
            let btnAction = UIButton.sys()
                .byTitle(numbered(14, "14) onTap：iOS14+走UIAction，低版本走 addAction 兜底".tr))
                .byTitleColor(JobsCor.white)
                .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                                 weight: .medium))
                .byBackgroundColor(JobsCor.systemBlue)
                .byContentEdgeInsets(UIEdgeInsets(top: 10,
                                                  left: 12,
                                                  bottom: 10,
                                                  right: 12))
                .onTap { _ in
                    print("onTap 统一入口（内部已区分 iOS14+ / 低版本）")
                }
            addDemoButton(btnAction)
        }
        // 15) per-state Symbol 配置
        do {
            let btnSymbol = UIButton.sys()
                .byTitle(numbered(15, "15) per-state Symbol 配置（Normal/Highlighted）".tr))
                .byTitleColor(JobsCor.white)
                .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                                 weight: .medium))
                .byBackgroundColor(JobsCor.systemOrange)
                .byContentEdgeInsets(UIEdgeInsets(top: 10,
                                                  left: 12,
                                                  bottom: 10,
                                                  right: 12))
            if #available(iOS 13.0, *) {
                _ = btnSymbol
                    .byImage("star.fill".sysImg,
                             for: .normal)
                    .byTintColor(JobsCor.white)
                    .for(.normal).preferredSymbolConfiguration(.init(pointSize: 16,
                                                                     weight: .regular))
                    .for(.highlighted).preferredSymbolConfiguration(.init(pointSize: 20,
                                                                          weight: .bold))
            }
            addDemoButton(btnSymbol)
        }
        // 16) 富文本主/副标题（一个入参 = NSAttributedString）
        do {
            let btnRich = UIButton.sys()
                .byBackgroundColor(JobsCor.systemBlue)
                .byContentEdgeInsets(UIEdgeInsets(top: 10,
                                                  left: 14,
                                                  bottom: 10,
                                                  right: 14))
                .byRichTitle(JobsRichText.make([JobsRichRun(.text("⑯ ¥99")).font(JobsFont.systemFont(ofSize: 18,
                                                                                                     weight: .semibold)).color(JobsCor.systemRed),
                                                JobsRichRun(.text(" /月")).font(JobsFont.systemFont(ofSize: 16)).color(JobsCor.white)]))         // ✅ 主标题富文本：一个入参
            .byRichSubTitle(JobsRichText.make([JobsRichRun(.text("原价 ")).font(JobsFont.systemFont(ofSize: 12)).color(JobsCor.white.withAlphaComponent(0.8)),
                                               JobsRichRun(.text("¥199")).font(JobsFont.systemFont(ofSize: 12,
                                                                                                   weight: .medium)).color(JobsCor.systemYellow)]))        // ✅ 副标题富文本：一个入参
            .onTap { _ in
                    print("富文本主/副 tapped")
                }
            addDemoButton(btnRich)
        }
    }

    private func numbered(_ number: Int, _ localizedTitle: String) -> String {
        let prefixes = ["①",
                        "②",
                        "③",
                        "④",
                        "⑤",
                        "⑥",
                        "⑦",
                        "⑧",
                        "⑨",
                        "⑩",
                        "⑪",
                        "⑫",
                        "⑬",
                        "⑭",
                        "⑮",
                        "⑯"]
        let oldPrefix = "\(number)) "
        let title = localizedTitle.hasPrefix(oldPrefix)
            ? String(localizedTitle.dropFirst(oldPrefix.count))
            : localizedTitle
        return prefixes[number - 1] + " " + title
    }

    private func addDemoButton(_ button: UIButton) {
        demoButtons.append(button)
        stack.addArrangedSubview(button)
    }
}

#if DEBUG
@MainActor
private func jobsCoverageUIButtonDemoVCLongPressState(_ button: UIButton,
                                          _ gesture: UILongPressGestureRecognizer) {
    guard ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") else {
        return
    }
    if gesture.state == .began, button.alpha < 1 {
        button.byAccessibilityLabel("longPress:began")
    } else if gesture.state == .ended {
        let completed = button.accessibilityLabel == "longPress:began" && button.alpha == 1
        button.byAccessibilityLabel(completed ? "longPress:completed" : "longPress:invalidLifecycle")
    } else if gesture.state == .cancelled || gesture.state == .failed {
        button.byAccessibilityLabel("longPress:cancelled")
    }
}
#endif
