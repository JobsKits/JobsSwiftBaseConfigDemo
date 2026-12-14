//
//  Demo@SwiftEntryKit.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
import Jobsl10n              // 界面本地化
#endif
import SnapKit               // 自动布局约束
import SwiftEntryKit         // 浮层与提示入口
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsScale             // 界面尺寸与字号适配
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

// MARK: - 内置消息工厂（颜色用 EKColor 包装）
private func makeMessageView(title: String,
                             desc: String,
                             systemImage: String,
                             foregroundColor: EKColor = .standardContent,
                             displayMode: EKAttributes.DisplayMode = .inferred) -> UIView {
    let titleLabel = EKProperty.LabelContent(text: title,
                                             style: .init(font: JobsFont.boldSystemFont(ofSize: 16),
                                                          color: foregroundColor,
                                                          displayMode: displayMode))
    let descLabel = EKProperty.LabelContent(text: desc,
                                            style: .init(font: JobsFont.systemFont(ofSize: 14),
                                                         color: foregroundColor.with(alpha: 0.72),
                                                         displayMode: displayMode))
    let image = EKProperty.ImageContent(image: systemImage.sysImg,
                                        displayMode: displayMode,
                                        tint: foregroundColor)
    let simple = EKSimpleMessage(image: image,
                                 title: titleLabel,
                                 description: descLabel)
    let notification = EKNotificationMessage(simpleMessage: simple)
    return EKNotificationMessageView(with: notification)
}

final class SwiftEntryKitDemoVC: BaseVC {

    private lazy var stack: UIStackView = {
        UIStackView
            .jobsMake { _ in }
            .byAxis(.vertical)
            .byAlignment(.fill)
            .byDistribution(.fill)
            .bySpacing(10)
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
                    make.left.right.equalToSuperview().inset(16)
                    make.bottom.lessThanOrEqualTo(view.safeAreaLayoutGuide.snp.bottom).inset(10)
                } else {
                    make.edges.equalTo(view.safeAreaLayoutGuide).inset(16)
                }
            }
    }()

    private lazy var btnTopBanner: UIButton = {
        UIButton.sys()
            .tr_setTitle("顶部 Banner（2s 自动消失）".tr, for: .normal)
            .onTap { [weak self] (_: UIButton) in
                let anim = EKAttributes.animTranslationInOut
                var attr = EKAttributes()
                    .byPosition(.top)
                    .byDuration(2)
                    .byBackground(.visualEffect(style: .standard))
                    .byScreen(.color(color: EKColor(JobsCor.clear)))
                    .byCorner(radius: 14)
                    .byShadow()
                    .byHaptic(.success)
                    .byAbsorbTouches(false)
                    .byDisplayMode(.inferred)
                    .byStatusBar(.inferred)
                    .byWindow(level: .normal)
                    .byEntrance(anim.entrance)
                    .byExit(anim.exit)
                SwiftEntryKit.display(entry: makeMessageView(title: "已完成".tr,
                                                             desc: "数据保存成功",
                                                             systemImage: "checkmark.circle.fill"),
                                      using: attr)
            }
    }()

    private lazy var btnCenterToast: UIButton = {
        UIButton.sys()
            .tr_setTitle("中心 Toast（缩放进入）".tr, for: .normal)
            .onTap { [weak self] (_: UIButton) in
                let anim = EKAttributes.animScaleInFadeOut
                var attr = EKAttributes()
                    .bySize(width: .constant(value: 340.w),
                            height: .constant(value: 270.h))
                    .byPosition(.center)
                    .byDuration(1.6)
                    .byBackground(.color(color: .standardBackground))
                    .byScreen(.color(color: EKColor(JobsCor.clear)))
                    .byCorner(radius: 12)
                    .byHaptic(.warning)
                    .byAbsorbTouches(false)
                    .byDisplayMode(.inferred)
                    .byStatusBar(.inferred)
                    .byEntrance(anim.entrance)
                    .byExit(anim.exit)
                SwiftEntryKit.display(entry: makeMessageView(title: "提示".tr,
                                                             desc: "中心 Toast",
                                                             systemImage: "bolt.fill"),
                                      using: attr)
            }
    }()

    private lazy var btnBottomSheet: UIButton = {
        UIButton.sys()
            .tr_setTitle("底部半高 Sheet（可拖动&键盘避让）".tr, for: .normal)
            .onTap { [weak self] (_: UIButton) in
                let anim = EKAttributes.animTranslationInOut
                var attr = EKAttributes()
                    .byPosition(.bottom)
                    .byDuration(.infinity)
                    .byBackground(.color(color: .standardBackground))
                    .byScreen(.color(color: EKColor(UIColor(gray: 0,
                                                            alpha: 0.35))))
                    .byCorner(radius: 18,
                              edges: .top(radius: 18))
                    .byShadow()
                    .byAbsorbTouches(true)       // 点击遮罩关闭
            .byScrollable(swipeable: true)
                    .byDisplayMode(.inferred)
                    .byStatusBar(.inferred)
                    .byKeyboardAvoiding(.bind(offset: .init(bottom: 10,
                                                            screenEdgeResistance: 20)))
                    .byEntrance(anim.entrance)
                    .byExit(anim.exit)
                    .bySize(width:  EKAttributes.PositionConstraints.Edge.offset(value: 0),
                            height: EKAttributes.PositionConstraints.Edge.ratio(value: 0.45))
                SwiftEntryKit.display(entry: SheetContentView(),
                                      using: attr)
            }
    }()

    private lazy var btnFullscreen: UIButton = {
        UIButton.sys()
            .tr_setTitle("全屏公告（点遮罩关闭）".tr, for: .normal)
            .onTap { [weak self] (_: UIButton) in
                guard let self else {
                    return
                }
                label.byVisible(YES)
                let anim = EKAttributes.animScaleInFadeOut
                var attr = EKAttributes()
                    .byPosition(.center)
                    .byDuration(.infinity)
                    .byBackground(.color(color: EKColor(JobsCor.clear)))
                    .byScreen(.color(color: EKColor(UIColor(gray: 0,
                                                            alpha: 0.6))))
                    .byEntryInteraction(.dismiss)     // 已有的 DSL
            .byScreenInteraction(.dismiss)    // 已有的 DSL
            .byDisplayMode(.dark)
                    .byStatusBar(.light)
                    .byWindow(level: .alerts)
                    .byEntrance(anim.entrance)
                    .byExit(anim.exit)
            // 全屏
                var c = attr.positionConstraints
                c.size = EKAttributes.PositionConstraints.Size(width:  .offset(value: 0),
                                                               height: .offset(value: 0))
                attr.positionConstraints = c
                SwiftEntryKit.display(entry: container,
                                      using: attr)
            }
    }()

    private lazy var btnCenterConfirmToast: UIButton = {
        UIButton.sys()
            .tr_setTitle("中心 Toast（确认按钮关闭）".tr, for: .normal)
            .onTap { [weak self] (_: UIButton) in
                let anim = EKAttributes.animScaleInFadeOut
                var attr = EKAttributes()
                    .bySize(width: .constant(value: 340.w),
                            height: .constant(value: 270.h))
                    .byPosition(.center)
                    .byDuration(.infinity)  // 交互型：不自动消失
            // 统一交给 EK 控制外观
            .byBackground(.color(color: .standardBackground))
                    .byCorner(radius: 14)
                    .byShadow()
            // 外部点击无效，必须点按钮
            .byEntryInteraction(.absorbTouches)
                    .byScreenInteraction(.forward)
            // 给一点儿半透明遮罩增强聚焦，但不响应关闭
            .byScreen(.color(color: EKColor(UIColor(gray: 0,
                                                    alpha: 0.15))))
                    .byDisplayMode(.inferred)
                    .byStatusBar(.inferred)
                    .byEntrance(anim.entrance)
                    .byExit(anim.exit)
                SwiftEntryKit.display(entry: ConfirmToastView().onConfirm {
                    SwiftEntryKit.dismiss()
                },
                                      using: attr)
            }
    }()

    private lazy var btnQueue: UIButton = {
        UIButton.sys()
            .tr_setTitle("队列与优先级（先排队，再插队）".tr, for: .normal)
            .onTap { [weak self] (_: UIButton) in
                func enqueue(_ title: String,
                             priority: EKAttributes.Precedence.Priority = .normal) {
                    let anim = EKAttributes.animTranslationInOut
                    var a = EKAttributes()
                        .byPosition(.top)
                        .byDuration(1.2)
                        .byBackground(.visualEffect(style: .standard))
                        .byCorner(radius: 12)
                        .byShadow()
                        .byQueue(priority: priority,
                                 dropEnqueuedEntries: false)
                        .byHaptic(.success)
                        .byEntrance(anim.entrance)
                        .byExit(anim.exit)
                    SwiftEntryKit.display(entry: makeMessageView(title: title,
                                                                 desc: "队列演示",
                                                                 systemImage: "list.bullet"),
                                          using: a)
                }
                enqueue("普通 #1")
                enqueue("普通 #2")
                enqueue("普通 #3")
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                    let anim = EKAttributes.animTranslationInOut
                    var a = EKAttributes()
                        .byPosition(.top)
                        .byDuration(1.8)
                        .byBackground(.color(color: EKColor(JobsCor.systemYellow)))
                        .byCorner(radius: 12)
                        .byQueue(priority: .max,
                                 dropEnqueuedEntries: false)
                        .byHaptic(.success)
                        .byEntrance(anim.entrance)
                        .byExit(anim.exit)
                    SwiftEntryKit.display(entry: makeMessageView(title: "⚡️ 高优先级覆盖".tr,
                                                                 desc: "precedence.override",
                                                                 systemImage: "bolt.fill",
                                                                 foregroundColor: .black),
                                          using: a)
                }
            }
    }()

    private lazy var btnStatusBar: UIButton = {
        UIButton.sys()
            .tr_setTitle("状态栏样式切换（light/dark）".tr, for: .normal)
            .onTap { [weak self] (_: UIButton) in
                let t = EKAttributes.animTranslationInOut
                var a1 = EKAttributes()
                    .byPosition(.top)
                    .byDuration(1.4)
                    .byBackground(.color(color: EKColor(JobsCor.systemBlue)))
                    .byCorner(radius: 12)
                    .byStatusBar(.light)
                    .byHaptic(.success)
                    .byEntrance(t.entrance)
                    .byExit(t.exit)
                SwiftEntryKit.display(entry: makeMessageView(title: "状态栏：Light".tr,
                                                             desc: "statusBar = .light",
                                                             systemImage: "sun.max.fill",
                                                             foregroundColor: .white),
                                      using: a1)
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                    let tt = EKAttributes.animTranslationInOut
                    var a2 = EKAttributes()
                        .byPosition(.top)
                        .byDuration(1.4)
                        .byBackground(.color(color: EKColor(JobsCor.systemGray6)))
                        .byCorner(radius: 12)
                        .byDisplayMode(.light)
                        .byStatusBar(.dark)
                        .byHaptic(.warning)
                        .byEntrance(tt.entrance)
                        .byExit(tt.exit)
                    SwiftEntryKit.display(entry: makeMessageView(title: "状态栏：Dark".tr,
                                                                 desc: "statusBar = .dark",
                                                                 systemImage: "moon.fill",
                                                                 foregroundColor: .black,
                                                                 displayMode: .light),
                                          using: a2)
                }
            }
    }()

    private lazy var btnDismissAll: UIButton = {
        UIButton.sys()
            .tr_setTitle("手动关闭所有".tr, for: .normal)
            .onTap { (_: UIButton) in
                SwiftEntryKit.dismiss(.all,
                                      with: nil)
            }
    }()

    private lazy var container: UIView = {
        UIView
            .jobsMake { _ in }
            .byBackgroundColor(JobsCor.black.withAlphaComponent(0.88))
    }()

    private lazy var label: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("📢 这是一则全屏公告\n点空白可关闭".tr)
            .byTextAlignment(.center)
            .byFont(JobsFont.boldSystemFont(ofSize: 22))
            .byNumberOfLines(0)
            .byTextColor(JobsCor.white)
            .byAddTo(container) { make in
                make.center.equalToSuperview()
                make.left.right.equalToSuperview().inset(24)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "SwiftEntryKit 全展示".tr)
        [btnTopBanner,
            btnCenterToast,
            btnBottomSheet,
            btnFullscreen,
            btnCenterConfirmToast,
            btnQueue,
            btnStatusBar,
            btnDismissAll].forEach {
            stack.addArrangedSubview($0)
        }
    }
}
