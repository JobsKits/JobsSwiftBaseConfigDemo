//
//  Demo@跑马灯轮播图.swift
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
import Then                  // 对象初始化配置
import SnapKit               // 自动布局约束
#if canImport(Kingfisher)
import Kingfisher            // 网络图片下载与缓存
#endif
#if canImport(SDWebImage)
import SDWebImage            // 图片加载与动图解码
#endif
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsToast             // 短时提示
import JobsScale             // 界面尺寸与字号适配
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsInheritance       // 页面和控件基类
import JobsMarqueeView       // 滚动文字控件
import JobsSwiftFoundation   // 基础系统框架扩展
import JobsSwiftBaseDefines  // 基础常量与系统工具

/// Demo：13 组 JobsMarqueeView
/// 1. 向上连续滚动
/// 2. 向下连续滚动
/// 3. 向左连续滚动
/// 4. 向右连续滚动
/// 5. 向上间隔滚动
/// 6. 向下间隔滚动
/// 7. 向左间隔滚动
/// 8. 向右间隔滚动
/// 9. 极端：只有 1 个按钮
/// 10. 极端：只有 2 个按钮
/// 11. 本地背景图
/// 12. SDWebImage@背景图
/// 13. Kingfisher@背景图

final class JobsMarqueeDemoVC: BaseVC {

#if DEBUG
    private var coverageOriginalButtonSets: [[UIButton]] = []
    private var coverageTemplateButton: UIButton?
    private lazy var coverageCaseField: UITextField = {
        UITextField.jobsMake { _ in }
            .byAccessibilityIdentifier("jobs.coverage.marquee.caseIndex")
            .byBorderStyle(.roundedRect)
            .byKeyboardType(.numbersAndPunctuation)
            .byReturnKeyType(.done)
            .tr_setText("0".tr)
            .onJobsEvent(.editingDidEndOnExit) { [weak self] (field: UITextField) in
                field.resignFirstResponder()
                self?.applyCoverageMarqueeCase()
            }
    }()
    private lazy var coverageApplyButton: UIButton = {
        UIButton.sys()
            .byAccessibilityIdentifier("jobs.coverage.marquee.apply")
            .tr_setTitle("巡检原按钮 / 显示 clone".tr, for: .normal)
            .onTap { [weak self] _ in
                self?.view.endEditing(true)
                self?.applyCoverageMarqueeCase()
            }
    }()
    private lazy var coverageControls: UIStackView = {
        UIStackView.jobsMake { _ in }
            .byAxis(.horizontal)
            .bySpacing(8)
            .byAddArrangedSubview(coverageCaseField)
            .byAddArrangedSubview(coverageApplyButton)
            .byAddTo(view) { [unowned self] make in
                make.left.right.equalTo(self.view.safeAreaLayoutGuide).inset(12)
                make.bottom.equalTo(self.view.safeAreaLayoutGuide).inset(4)
                make.height.equalTo(40)
            }
    }()
    private lazy var coverageTemplateHost: UIView = {
        UIView.jobsMake { _ in }
            .byAccessibilityIdentifier("jobs.coverage.marquee.templateHost")
            .byBackgroundColor(JobsCor.systemBackground)
            .byAddTo(view) { [unowned self] make in
                make.left.right.equalTo(self.view.safeAreaLayoutGuide).inset(12)
                make.bottom.equalTo(self.coverageControls.snp.top).offset(-4)
                make.height.equalTo(64)
            }
    }()
#endif

    private let horizontalInset: CGFloat = 16
    private let verticalSpacing: CGFloat = 12
    private let marqueeHeight: CGFloat = 50
    private var allMarquees: [JobsMarqueeView] {
        [upContinuousMarquee,          // 向上连续滚动
         downContinuousMarquee,        // 向下连续滚动
         leftContinuousMarquee,        // 向左连续滚动（典型横向跑马灯）
         rightContinuousMarquee,       // 向右连续滚动
         upFrequencyMarquee,           // 向上间隔滚动（公告@一条一条翻）
         downFrequencyMarquee,         // 向下间隔滚动（公告@一条一条翻）
         leftFrequencyMarquee,         // 向左间隔滚动（轮播图@一屏一页）
         rightFrequencyMarquee,        // 向右间隔滚动（轮播图@一屏一页）
         oneButtonMarquee,             // 极端：只有 1 个按钮
         twoButtonsMarquee,            // 极端：只有 2 个按钮
         localImageButtonsMarquee,     // 本地@背景图
         sdWebImageButtonsMarquee,     // SDWebImage@背景图
         kingfisherImageButtonsMarquee // Kingfisher@背景图
        ]
    }
    /// 所有 JobsMarqueeView 统一加在这个 scrollView 上
    private lazy var scrollView: UIScrollView = { [unowned self] in
        UIScrollView
            .jobsMake { _ in }
            .byShowsVerticalScrollIndicator(YES)
            .byAlwaysBounceVertical(YES)
            .byAddTo(self.view) { [unowned self] make in
                make.top.equalTo(self.gk_navigationBar.snp.bottom)
                make.left.right.bottom.equalToSuperview()
            }
    }()
    // MARK: - 1. 向上连续滚动
    private lazy var upContinuousMarquee: JobsMarqueeView = { [unowned self] in
        JobsMarqueeView()
            .byDirection(.top)
            .byScrollMode(.continuous(speed: 40))
            .byItemSizeMode(.fitContent)   // 典型公告跑马灯
        .byDataSourceButtons([UIButton.sys().byBackgroundColor(JobsCor.systemYellow.withAlphaComponent(0.2),
                                                               for: .normal)
            .tr_setTitle("向上连续 · 公告 1".tr,
                         for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                             weight: .medium))
            .bySubTitle("更多内容 1".tr,
                        for: .normal)
            .bySubTitleColor(JobsCor.secondaryLabel,
                             for: .normal)
            .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                weight: .regular))
            .byImage("megaphone.fill".sysImg,
                     for: .normal)
            .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                              left: 8,
                                              bottom: 4,
                                              right: 8))
            .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                            left: 6,
                                            bottom: 0,
                                            right: -6))
            .byTapSound("Sound.wav")
            .onTap { sender in
                print("🔔 向上连续 · 公告 1 tapped, selected=\(sender.isSelected)")
                sender.title?.toast
            }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                              UIButton.sys().byBackgroundColor(JobsCor.systemYellow.withAlphaComponent(0.2),
                                                               for: .normal)
                                  .tr_setTitle("向上连续 · 公告 2".tr,
                                               for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                  .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                   weight: .medium))
                                  .bySubTitle("更多内容 2".tr,
                                              for: .normal)
                                  .bySubTitleColor(JobsCor.secondaryLabel,
                                                   for: .normal)
                                  .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                      weight: .regular))
                                  .byImage("megaphone.fill".sysImg,
                                           for: .normal)
                                  .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                                    left: 8,
                                                                    bottom: 4,
                                                                    right: 8))
                                  .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                  left: 6,
                                                                  bottom: 0,
                                                                  right: -6))
                                  .byTapSound("Sound.wav")
                                  .onTap { sender in
                                      print("🔔 向上连续 · 公告 2 tapped, selected=\(sender.isSelected)")
                                      sender.title?.toast
                                  }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                              UIButton.sys().byBackgroundColor(JobsCor.systemYellow.withAlphaComponent(0.2),
                                                               for: .normal)
                                  .tr_setTitle("向上连续 · 公告 3".tr,
                                               for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                  .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                   weight: .medium))
                                  .bySubTitle("更多内容 3".tr,
                                              for: .normal)
                                  .bySubTitleColor(JobsCor.secondaryLabel,
                                                   for: .normal)
                                  .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                      weight: .regular))
                                  .byImage("megaphone.fill".sysImg,
                                           for: .normal)
                                  .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                                    left: 8,
                                                                    bottom: 4,
                                                                    right: 8))
                                  .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                  left: 6,
                                                                  bottom: 0,
                                                                  right: -6))
                                  .byTapSound("Sound.wav")
                                  .onTap { sender in
                                      print("🔔 向上连续 · 公告 3 tapped, selected=\(sender.isSelected)")
                                      sender.title?.toast
                                  }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    }])
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAddTo(self.scrollView) { [unowned self] make in
                if #available(iOS 11.0, *) {
                    make.top.equalTo(self.scrollView.contentLayoutGuide.snp.top).offset(10)
                    make.left.equalTo(self.scrollView.frameLayoutGuide.snp.left).offset(self.horizontalInset)
                    make.right.equalTo(self.scrollView.frameLayoutGuide.snp.right).inset(self.horizontalInset)
                } else {
                    make.top.equalTo(self.scrollView.snp.top).offset(10)
                    make.left.equalTo(self.scrollView).offset(self.horizontalInset)
                    make.right.equalTo(self.scrollView).inset(self.horizontalInset)
                }
                make.height.equalTo(self.marqueeHeight)
            }
    }()
    // MARK: - 2. 向下连续滚动
    private lazy var downContinuousMarquee: JobsMarqueeView = { [unowned self] in
        JobsMarqueeView()
            .byDirection(.bottom)
            .byScrollMode(.continuous(speed: 40))
            .byItemSizeMode(.fitContent)
            .byDataSourceButtons([UIButton.sys().byBackgroundColor(JobsCor.systemGreen.withAlphaComponent(0.2),
                                                                   for: .normal)
                .tr_setTitle("向下连续 · 公告 1".tr,
                             for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                 weight: .medium))
                .bySubTitle("更多内容 1".tr,
                            for: .normal)
                .bySubTitleColor(JobsCor.secondaryLabel,
                                 for: .normal)
                .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                    weight: .regular))
                .byImage("arrow.down.circle.fill".sysImg,
                         for: .normal)
                .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                  left: 8,
                                                  bottom: 4,
                                                  right: 8))
                .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                left: 6,
                                                bottom: 0,
                                                right: -6))
                .byTapSound("Sound.wav")
                .onTap { sender in
                    print("🔔 向下连续 · 公告 1 tapped, selected=\(sender.isSelected)")
                    sender.title?.toast
                }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                                  UIButton.sys().byBackgroundColor(JobsCor.systemGreen.withAlphaComponent(0.2),
                                                                   for: .normal)
                                      .tr_setTitle("向下连续 · 公告 2".tr,
                                                   for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                      .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                       weight: .medium))
                                      .bySubTitle("更多内容 2".tr,
                                                  for: .normal)
                                      .bySubTitleColor(JobsCor.secondaryLabel,
                                                       for: .normal)
                                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                          weight: .regular))
                                      .byImage("arrow.down.circle.fill".sysImg,
                                               for: .normal)
                                      .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                                        left: 8,
                                                                        bottom: 4,
                                                                        right: 8))
                                      .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                      left: 6,
                                                                      bottom: 0,
                                                                      right: -6))
                                      .byTapSound("Sound.wav")
                                      .onTap { sender in
                                          print("🔔 向下连续 · 公告 2 tapped, selected=\(sender.isSelected)")
                                          sender.title?.toast
                                      }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                                  UIButton.sys().byBackgroundColor(JobsCor.systemGreen.withAlphaComponent(0.2),
                                                                   for: .normal)
                                      .tr_setTitle("向下连续 · 公告 3".tr,
                                                   for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                      .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                       weight: .medium))
                                      .bySubTitle("更多内容 3".tr,
                                                  for: .normal)
                                      .bySubTitleColor(JobsCor.secondaryLabel,
                                                       for: .normal)
                                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                          weight: .regular))
                                      .byImage("arrow.down.circle.fill".sysImg,
                                               for: .normal)
                                      .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                                        left: 8,
                                                                        bottom: 4,
                                                                        right: 8))
                                      .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                      left: 6,
                                                                      bottom: 0,
                                                                      right: -6))
                                      .byTapSound("Sound.wav")
                                      .onTap { sender in
                                          print("🔔 向下连续 · 公告 3 tapped, selected=\(sender.isSelected)")
                                          sender.title?.toast
                                      }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    }])
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAddTo(self.scrollView) { [unowned self] make in
                make.top.equalTo(self.upContinuousMarquee.snp.bottom).offset(self.verticalSpacing)
                make.left.right.height.equalTo(self.upContinuousMarquee)
            }
    }()
    // MARK: - 3. 向左连续滚动（典型横向跑马灯）
    private lazy var leftContinuousMarquee: JobsMarqueeView = { [unowned self] in
        JobsMarqueeView()
            .byDirection(.left)
            .byScrollMode(.continuous(speed: 60))
            .byItemSizeMode(.fitContent)
            .byDataSourceButtons([UIButton.sys().byBackgroundColor(JobsCor.systemOrange.withAlphaComponent(0.2),
                                                                   for: .normal)
                .tr_setTitle("向左连续 · 公告 1".tr,
                             for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                 weight: .medium))
                .bySubTitle("更多内容 1".tr,
                            for: .normal)
                .bySubTitleColor(JobsCor.secondaryLabel,
                                 for: .normal)
                .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                    weight: .regular))
                .byImage("arrow.left.circle.fill".sysImg,
                         for: .normal)
                .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                  left: 8,
                                                  bottom: 4,
                                                  right: 8))
                .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                left: 6,
                                                bottom: 0,
                                                right: -6))
                .byTapSound("Sound.wav")
                .onTap { sender in
                    print("🔔 向左连续 · 公告 1 tapped, selected=\(sender.isSelected)")
                    sender.title?.toast
                }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                                  UIButton.sys().byBackgroundColor(JobsCor.systemOrange.withAlphaComponent(0.2),
                                                                   for: .normal)
                                      .tr_setTitle("向左连续 · 公告 2".tr,
                                                   for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                      .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                       weight: .medium))
                                      .bySubTitle("更多内容 2".tr,
                                                  for: .normal)
                                      .bySubTitleColor(JobsCor.secondaryLabel,
                                                       for: .normal)
                                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                          weight: .regular))
                                      .byImage("arrow.left.circle.fill".sysImg,
                                               for: .normal)
                                      .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                                        left: 8,
                                                                        bottom: 4,
                                                                        right: 8))
                                      .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                      left: 6,
                                                                      bottom: 0,
                                                                      right: -6))
                                      .byTapSound("Sound.wav")
                                      .onTap { sender in
                                          print("🔔 向左连续 · 公告 2 tapped, selected=\(sender.isSelected)")
                                          sender.title?.toast
                                      }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                                  UIButton.sys().byBackgroundColor(JobsCor.systemOrange.withAlphaComponent(0.2),
                                                                   for: .normal)
                                      .tr_setTitle("向左连续 · 公告 3".tr,
                                                   for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                      .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                       weight: .medium))
                                      .bySubTitle("更多内容 3".tr,
                                                  for: .normal)
                                      .bySubTitleColor(JobsCor.secondaryLabel,
                                                       for: .normal)
                                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                          weight: .regular))
                                      .byImage("arrow.left.circle.fill".sysImg,
                                               for: .normal)
                                      .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                                        left: 8,
                                                                        bottom: 4,
                                                                        right: 8))
                                      .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                      left: 6,
                                                                      bottom: 0,
                                                                      right: -6))
                                      .byTapSound("Sound.wav")
                                      .onTap { sender in
                                          print("🔔 向左连续 · 公告 3 tapped, selected=\(sender.isSelected)")
                                          sender.title?.toast
                                      }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    }])
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAddTo(self.scrollView) { [unowned self] make in
                make.top.equalTo(self.downContinuousMarquee.snp.bottom).offset(self.verticalSpacing)
                make.left.right.height.equalTo(self.upContinuousMarquee)
            }
    }()
    // MARK: - 4. 向右连续滚动
    private lazy var rightContinuousMarquee: JobsMarqueeView = { [unowned self] in
        JobsMarqueeView()
            .byDirection(.right)
            .byScrollMode(.continuous(speed: 60))
            .byItemSizeMode(.fitContent)
            .byDataSourceButtons([UIButton.sys().byBackgroundColor(JobsCor.systemPink.withAlphaComponent(0.2),
                                                                   for: .normal)
                .tr_setTitle("向右连续 · 公告 1".tr,
                             for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                 weight: .medium))
                .bySubTitle("更多内容 1".tr,
                            for: .normal)
                .bySubTitleColor(JobsCor.secondaryLabel,
                                 for: .normal)
                .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                    weight: .regular))
                .byImage("arrow.right.circle.fill".sysImg,
                         for: .normal)
                .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                  left: 8,
                                                  bottom: 4,
                                                  right: 8))
                .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                left: 6,
                                                bottom: 0,
                                                right: -6))
                .byTapSound("Sound.wav")
                .onTap { sender in
                    print("🔔 向右连续 · 公告 1 tapped, selected=\(sender.isSelected)")
                    sender.title?.toast
                }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                                  UIButton.sys().byBackgroundColor(JobsCor.systemPink.withAlphaComponent(0.2),
                                                                   for: .normal)
                                      .tr_setTitle("向右连续 · 公告 2".tr,
                                                   for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                      .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                       weight: .medium))
                                      .bySubTitle("更多内容 2".tr,
                                                  for: .normal)
                                      .bySubTitleColor(JobsCor.secondaryLabel,
                                                       for: .normal)
                                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                          weight: .regular))
                                      .byImage("arrow.right.circle.fill".sysImg,
                                               for: .normal)
                                      .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                                        left: 8,
                                                                        bottom: 4,
                                                                        right: 8))
                                      .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                      left: 6,
                                                                      bottom: 0,
                                                                      right: -6))
                                      .byTapSound("Sound.wav")
                                      .onTap { sender in
                                          print("🔔 向右连续 · 公告 2 tapped, selected=\(sender.isSelected)")
                                          sender.title?.toast
                                      }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                                  UIButton.sys().byBackgroundColor(JobsCor.systemPink.withAlphaComponent(0.2),
                                                                   for: .normal)
                                      .tr_setTitle("向右连续 · 公告 3".tr,
                                                   for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                      .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                       weight: .medium))
                                      .bySubTitle("更多内容 3".tr,
                                                  for: .normal)
                                      .bySubTitleColor(JobsCor.secondaryLabel,
                                                       for: .normal)
                                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                          weight: .regular))
                                      .byImage("arrow.right.circle.fill".sysImg,
                                               for: .normal)
                                      .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                                        left: 8,
                                                                        bottom: 4,
                                                                        right: 8))
                                      .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                      left: 6,
                                                                      bottom: 0,
                                                                      right: -6))
                                      .byTapSound("Sound.wav")
                                      .onTap { sender in
                                          print("🔔 向右连续 · 公告 3 tapped, selected=\(sender.isSelected)")
                                          sender.title?.toast
                                      }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    }])
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAddTo(self.scrollView) { [unowned self] make in
                make.top.equalTo(self.leftContinuousMarquee.snp.bottom).offset(self.verticalSpacing)
                make.left.right.height.equalTo(self.upContinuousMarquee)
            }
    }()
    // MARK: - 5. 向上间隔滚动（公告一条一条翻）
    private lazy var upFrequencyMarquee: JobsMarqueeView = { [unowned self] in
        JobsMarqueeView()
            .byDirection(.top)
            .byScrollMode(.frequency(interval: 1.0))
            .byItemSizeMode(.fillBounds)   // 每页 1 行
        .byDataSourceButtons([UIButton.sys().byBackgroundColor(JobsCor.systemBlue.withAlphaComponent(0.2),
                                                               for: .normal)
            .tr_setTitle("向上间隔 · 公告 1".tr,
                         for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                             weight: .medium))
            .bySubTitle("每 1 秒翻页".tr,
                        for: .normal)
            .bySubTitleColor(JobsCor.secondaryLabel,
                             for: .normal)
            .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                weight: .regular))
            .byImage("arrow.up.square.fill".sysImg,
                     for: .normal)
            .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                              left: 8,
                                              bottom: 4,
                                              right: 8))
            .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                            left: 6,
                                            bottom: 0,
                                            right: -6))
            .byTapSound("Sound.wav")
            .onTap { sender in
                print("🔔 向上间隔 · 公告 1 tapped, selected=\(sender.isSelected)")
                sender.title?.toast
            }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                              UIButton.sys().byBackgroundColor(JobsCor.systemBlue.withAlphaComponent(0.2),
                                                               for: .normal)
                                  .tr_setTitle("向上间隔 · 公告 2".tr,
                                               for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                  .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                   weight: .medium))
                                  .bySubTitle("每 1 秒翻页".tr,
                                              for: .normal)
                                  .bySubTitleColor(JobsCor.secondaryLabel,
                                                   for: .normal)
                                  .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                      weight: .regular))
                                  .byImage("arrow.up.square.fill".sysImg,
                                           for: .normal)
                                  .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                                    left: 8,
                                                                    bottom: 4,
                                                                    right: 8))
                                  .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                  left: 6,
                                                                  bottom: 0,
                                                                  right: -6))
                                  .byTapSound("Sound.wav")
                                  .onTap { sender in
                                      print("🔔 向上间隔 · 公告 2 tapped, selected=\(sender.isSelected)")
                                      sender.title?.toast
                                  }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                              UIButton.sys().byBackgroundColor(JobsCor.systemBlue.withAlphaComponent(0.2),
                                                               for: .normal)
                                  .tr_setTitle("向上间隔 · 公告 3".tr,
                                               for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                  .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                   weight: .medium))
                                  .bySubTitle("每 1 秒翻页".tr,
                                              for: .normal)
                                  .bySubTitleColor(JobsCor.secondaryLabel,
                                                   for: .normal)
                                  .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                      weight: .regular))
                                  .byImage("arrow.up.square.fill".sysImg,
                                           for: .normal)
                                  .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                                    left: 8,
                                                                    bottom: 4,
                                                                    right: 8))
                                  .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                  left: 6,
                                                                  bottom: 0,
                                                                  right: -6))
                                  .byTapSound("Sound.wav")
                                  .onTap { sender in
                                      print("🔔 向上间隔 · 公告 3 tapped, selected=\(sender.isSelected)")
                                      sender.title?.toast
                                  }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    }])
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAddTo(self.scrollView) { [unowned self] make in
                make.top.equalTo(self.rightContinuousMarquee.snp.bottom).offset(self.verticalSpacing * 2)
                make.left.right.height.equalTo(self.upContinuousMarquee)
            }
    }()
    // MARK: - 6. 向下间隔滚动
    private lazy var downFrequencyMarquee: JobsMarqueeView = { [unowned self] in
        JobsMarqueeView()
            .byDirection(.bottom)
            .byScrollMode(.frequency(interval: 1.0))
            .byItemSizeMode(.fillBounds)
            .byDataSourceButtons([UIButton.sys().byBackgroundColor(JobsCor.systemTeal.withAlphaComponent(0.2),
                                                                   for: .normal)
                .tr_setTitle("向下间隔 · 公告 1".tr,
                             for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                 weight: .medium))
                .bySubTitle("每 1 秒翻页".tr,
                            for: .normal)
                .bySubTitleColor(JobsCor.secondaryLabel,
                                 for: .normal)
                .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                    weight: .regular))
                .byImage("arrow.down.square.fill".sysImg,
                         for: .normal)
                .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                  left: 8,
                                                  bottom: 4,
                                                  right: 8))
                .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                left: 6,
                                                bottom: 0,
                                                right: -6))
                .byTapSound("Sound.wav")
                .onTap { sender in
                    print("🔔 向下间隔 · 公告 1 tapped, selected=\(sender.isSelected)")
                    sender.title?.toast
                }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                                  UIButton.sys().byBackgroundColor(JobsCor.systemTeal.withAlphaComponent(0.2),
                                                                   for: .normal)
                                      .tr_setTitle("向下间隔 · 公告 2".tr,
                                                   for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                      .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                       weight: .medium))
                                      .bySubTitle("每 1 秒翻页".tr,
                                                  for: .normal)
                                      .bySubTitleColor(JobsCor.secondaryLabel,
                                                       for: .normal)
                                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                          weight: .regular))
                                      .byImage("arrow.down.square.fill".sysImg,
                                               for: .normal)
                                      .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                                        left: 8,
                                                                        bottom: 4,
                                                                        right: 8))
                                      .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                      left: 6,
                                                                      bottom: 0,
                                                                      right: -6))
                                      .byTapSound("Sound.wav")
                                      .onTap { sender in
                                          print("🔔 向下间隔 · 公告 2 tapped, selected=\(sender.isSelected)")
                                          sender.title?.toast
                                      }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                                  UIButton.sys().byBackgroundColor(JobsCor.systemTeal.withAlphaComponent(0.2),
                                                                   for: .normal)
                                      .tr_setTitle("向下间隔 · 公告 3".tr,
                                                   for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                      .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                       weight: .medium))
                                      .bySubTitle("每 1 秒翻页".tr,
                                                  for: .normal)
                                      .bySubTitleColor(JobsCor.secondaryLabel,
                                                       for: .normal)
                                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                          weight: .regular))
                                      .byImage("arrow.down.square.fill".sysImg,
                                               for: .normal)
                                      .byContentEdgeInsets(UIEdgeInsets(top: 4,
                                                                        left: 8,
                                                                        bottom: 4,
                                                                        right: 8))
                                      .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                      left: 6,
                                                                      bottom: 0,
                                                                      right: -6))
                                      .byTapSound("Sound.wav")
                                      .onTap { sender in
                                          print("🔔 向下间隔 · 公告 3 tapped, selected=\(sender.isSelected)")
                                          sender.title?.toast
                                      }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    }])
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAddTo(self.scrollView) { [unowned self] make in
                make.top.equalTo(self.upFrequencyMarquee.snp.bottom).offset(self.verticalSpacing)
                make.left.right.height.equalTo(self.upContinuousMarquee)
            }
    }()
    // MARK: - 7. 向左间隔滚动（轮播图：一屏一页）
    private lazy var leftFrequencyMarquee: JobsMarqueeView = { [unowned self] in
        JobsMarqueeView()
            .byDirection(.left)
            .byScrollMode(.frequency(interval: 1.5))
            .byItemSizeMode(.fillBounds)   // 轮播图：一页一个按钮
        .byDataSourceButtons([UIButton.sys().byBackgroundColor(JobsCor.systemPurple.withAlphaComponent(0.2),
                                                               for: .normal)
            .tr_setTitle("向左间隔 · Banner 1".tr,
                         for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                             weight: .medium))
            .bySubTitle("轮播图左滑".tr,
                        for: .normal)
            .bySubTitleColor(JobsCor.secondaryLabel,
                             for: .normal)
            .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                weight: .regular))
            .byImage("rectangle.portrait.on.rectangle.portrait".sysImg,
                     for: .normal)
            .byContentEdgeInsets(UIEdgeInsets(top: 8,
                                              left: 12,
                                              bottom: 8,
                                              right: 12))
            .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                            left: 8,
                                            bottom: 0,
                                            right: -8))
            .byTapSound("Sound.wav")
            .onTap { sender in
                print("🔔 向左间隔 · Banner 1 tapped, selected=\(sender.isSelected)")
                sender.title?.toast
            }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                              UIButton.sys().byBackgroundColor(JobsCor.systemPurple.withAlphaComponent(0.2),
                                                               for: .normal)
                                  .tr_setTitle("向左间隔 · Banner 2".tr,
                                               for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                  .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                   weight: .medium))
                                  .bySubTitle("轮播图左滑".tr,
                                              for: .normal)
                                  .bySubTitleColor(JobsCor.secondaryLabel,
                                                   for: .normal)
                                  .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                      weight: .regular))
                                  .byImage("rectangle.portrait.on.rectangle.portrait".sysImg,
                                           for: .normal)
                                  .byContentEdgeInsets(UIEdgeInsets(top: 8,
                                                                    left: 12,
                                                                    bottom: 8,
                                                                    right: 12))
                                  .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                  left: 8,
                                                                  bottom: 0,
                                                                  right: -8))
                                  .byTapSound("Sound.wav")
                                  .onTap { sender in
                                      print("🔔 向左间隔 · Banner 2 tapped, selected=\(sender.isSelected)")
                                      sender.title?.toast
                                  }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                              UIButton.sys().byBackgroundColor(JobsCor.systemPurple.withAlphaComponent(0.2),
                                                               for: .normal)
                                  .tr_setTitle("向左间隔 · Banner 3".tr,
                                               for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                  .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                   weight: .medium))
                                  .bySubTitle("轮播图左滑".tr,
                                              for: .normal)
                                  .bySubTitleColor(JobsCor.secondaryLabel,
                                                   for: .normal)
                                  .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                      weight: .regular))
                                  .byImage("rectangle.portrait.on.rectangle.portrait".sysImg,
                                           for: .normal)
                                  .byContentEdgeInsets(UIEdgeInsets(top: 8,
                                                                    left: 12,
                                                                    bottom: 8,
                                                                    right: 12))
                                  .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                  left: 8,
                                                                  bottom: 0,
                                                                  right: -8))
                                  .byTapSound("Sound.wav")
                                  .onTap { sender in
                                      print("🔔 向左间隔 · Banner 3 tapped, selected=\(sender.isSelected)")
                                      sender.title?.toast
                                  }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    }])
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAddTo(self.scrollView) { [unowned self] make in
                make.top.equalTo(self.downFrequencyMarquee.snp.bottom).offset(self.verticalSpacing)
                make.left.right.height.equalTo(self.upContinuousMarquee)
            }
    }()
    // MARK: - 8. 向右间隔滚动（轮播图）
    private lazy var rightFrequencyMarquee: JobsMarqueeView = { [unowned self] in
        JobsMarqueeView()
            .byDirection(.right)
            .byScrollMode(.frequency(interval: 1.5))
            .byItemSizeMode(.fillBounds)
            .byDataSourceButtons([UIButton.sys().byBackgroundColor(JobsCor.systemIndigo.withAlphaComponent(0.2),
                                                                   for: .normal)
                .tr_setTitle("向右间隔 · Banner 1".tr,
                             for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                 weight: .medium))
                .bySubTitle("轮播图右滑".tr,
                            for: .normal)
                .bySubTitleColor(JobsCor.secondaryLabel,
                                 for: .normal)
                .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                    weight: .regular))
                .byImage("rectangle.portrait.on.rectangle.portrait".sysImg,
                         for: .normal)
                .byContentEdgeInsets(UIEdgeInsets(top: 8,
                                                  left: 12,
                                                  bottom: 8,
                                                  right: 12))
                .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                left: 8,
                                                bottom: 0,
                                                right: -8))
                .byTapSound("Sound.wav")
                .onTap { sender in
                    print("🔔 向右间隔 · Banner 1 tapped, selected=\(sender.isSelected)")
                    sender.title?.toast
                }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                                  UIButton.sys().byBackgroundColor(JobsCor.systemIndigo.withAlphaComponent(0.2),
                                                                   for: .normal)
                                      .tr_setTitle("向右间隔 · Banner 2".tr,
                                                   for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                      .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                       weight: .medium))
                                      .bySubTitle("轮播图右滑".tr,
                                                  for: .normal)
                                      .bySubTitleColor(JobsCor.secondaryLabel,
                                                       for: .normal)
                                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                          weight: .regular))
                                      .byImage("rectangle.portrait.on.rectangle.portrait".sysImg,
                                               for: .normal)
                                      .byContentEdgeInsets(UIEdgeInsets(top: 8,
                                                                        left: 12,
                                                                        bottom: 8,
                                                                        right: 12))
                                      .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                      left: 8,
                                                                      bottom: 0,
                                                                      right: -8))
                                      .byTapSound("Sound.wav")
                                      .onTap { sender in
                                          print("🔔 向右间隔 · Banner 2 tapped, selected=\(sender.isSelected)")
                                          sender.title?.toast
                                      }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                                  UIButton.sys().byBackgroundColor(JobsCor.systemIndigo.withAlphaComponent(0.2),
                                                                   for: .normal)
                                      .tr_setTitle("向右间隔 · Banner 3".tr,
                                                   for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                      .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                       weight: .medium))
                                      .bySubTitle("轮播图右滑".tr,
                                                  for: .normal)
                                      .bySubTitleColor(JobsCor.secondaryLabel,
                                                       for: .normal)
                                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                          weight: .regular))
                                      .byImage("rectangle.portrait.on.rectangle.portrait".sysImg,
                                               for: .normal)
                                      .byContentEdgeInsets(UIEdgeInsets(top: 8,
                                                                        left: 12,
                                                                        bottom: 8,
                                                                        right: 12))
                                      .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                      left: 8,
                                                                      bottom: 0,
                                                                      right: -8))
                                      .byTapSound("Sound.wav")
                                      .onTap { sender in
                                          print("🔔 向右间隔 · Banner 3 tapped, selected=\(sender.isSelected)")
                                          sender.title?.toast
                                      }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    }])
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAddTo(self.scrollView) { [unowned self] make in
                make.top.equalTo(self.leftFrequencyMarquee.snp.bottom).offset(self.verticalSpacing)
                make.left.right.height.equalTo(self.upContinuousMarquee)
            }
    }()
    // MARK: - 9. 极端：只有 1 个按钮
    private lazy var oneButtonMarquee: JobsMarqueeView = { [unowned self] in
        JobsMarqueeView()
            .byDirection(.left)
            .byScrollMode(.continuous(speed: 40))
            .byItemSizeMode(.fillBounds)   // 视图宽度 == 按钮宽度，内部会复制到至少 3 个
        .byDataSourceButtons([
                UIButton.sys()
                    .byBackgroundColor(JobsCor.systemRed.withAlphaComponent(0.2),
                                       for: .normal)
                    .tr_setTitle("极端 · 只有 1 个按钮".tr, for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                    .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                     weight: .medium))
                    .bySubTitle("测试少量数据源".tr,
                                for: .normal)
                    .bySubTitleColor(JobsCor.secondaryLabel,
                                     for: .normal)
                    .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                        weight: .regular))
                    .byImage("1.circle.fill".sysImg,
                             for: .normal)
                    .byContentEdgeInsets(UIEdgeInsets(top: 8,
                                                      left: 12,
                                                      bottom: 8,
                                                      right: 12))
                    .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                    left: 8,
                                                    bottom: 0,
                                                    right: -8))
                    .byTapSound("Sound.wav")
                    .onTap { sender in
                print("🔴 极端 1 个按钮 tapped, selected=\(sender.isSelected)")
                sender.title?.toast
            }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
#if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
            }
            ])
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAddTo(self.scrollView) { [unowned self] make in
                make.top.equalTo(self.rightFrequencyMarquee.snp.bottom).offset(self.verticalSpacing * 2)
                make.left.right.height.equalTo(self.upContinuousMarquee)
            }
    }()
    // MARK: - 10. 极端：只有 2 个按钮
    private lazy var twoButtonsMarquee: JobsMarqueeView = { [unowned self] in
        JobsMarqueeView()
            .byDirection(.left)
            .byScrollMode(.continuous(speed: 40))
            .byItemSizeMode(.fillBounds)
            .byDataSourceButtons([UIButton.sys().byBackgroundColor(JobsCor.systemRed.withAlphaComponent(0.2),
                                                                   for: .normal)
                .tr_setTitle("极端 · 按钮 1/2".tr,
                             for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                 weight: .medium))
                .bySubTitle("测试 2 个按钮".tr,
                            for: .normal)
                .bySubTitleColor(JobsCor.secondaryLabel,
                                 for: .normal)
                .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                    weight: .regular))
                .byImage("2.circle.fill".sysImg,
                         for: .normal)
                .byContentEdgeInsets(UIEdgeInsets(top: 8,
                                                  left: 12,
                                                  bottom: 8,
                                                  right: 12))
                .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                left: 8,
                                                bottom: 0,
                                                right: -8))
                .byTapSound("Sound.wav")
                .onTap { sender in
                    print("🔴 极端 2 个按钮 · 1 tapped, selected=\(sender.isSelected)")
                    sender.title?.toast
                },
                                  UIButton.sys().byBackgroundColor(JobsCor.systemRed.withAlphaComponent(0.2),
                                                                   for: .normal)
                                      .tr_setTitle("极端 · 按钮 2/2".tr,
                                                   for: .normal)
                    .byTitleColor(JobsCor.label,
                                  for: .normal)
                                      .byTitleFont(JobsFont.systemFont(ofSize: 14,
                                                                       weight: .medium))
                                      .bySubTitle("测试 2 个按钮".tr,
                                                  for: .normal)
                                      .bySubTitleColor(JobsCor.secondaryLabel,
                                                       for: .normal)
                                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11,
                                                                          weight: .regular))
                                      .byImage("2.circle.fill".sysImg,
                                               for: .normal)
                                      .byContentEdgeInsets(UIEdgeInsets(top: 8,
                                                                        left: 12,
                                                                        bottom: 8,
                                                                        right: 12))
                                      .byTitleEdgeInsets(UIEdgeInsets(top: 0,
                                                                      left: 8,
                                                                      bottom: 0,
                                                                      right: -8))
                                      .byTapSound("Sound.wav")
                                      .onTap { sender in
                                          print("🔴 极端 2 个按钮 · 2 tapped, selected=\(sender.isSelected)")
                                          sender.title?.toast
                                      }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    }])
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAddTo(self.scrollView) { [unowned self] make in
                make.top.equalTo(self.oneButtonMarquee.snp.bottom).offset(self.verticalSpacing)
                make.left.right.height.equalTo(self.upContinuousMarquee)
            }
    }()
    // MARK: - 11. 本地@背景图
    private lazy var localImageButtonsMarquee: JobsMarqueeView = {  [unowned self] in
        JobsMarqueeView()
            .byDirection(.left)
            .byScrollMode(.frequency(interval: 1.0))
            .byItemSizeMode(.fillBounds)
            .byManualScrollEnabled(true)   // ✅ 开启手动拖拽
        .byDataSourceButtons([UIButton.sys().byImage("唐老鸭".img,
                                                     for: .normal)
            .byContentEdgeInsets(UIEdgeInsets(top: 8,
                                              left: 12,
                                              bottom: 8,
                                              right: 12))
            .byTapSound("Sound.wav")
            .onTap { sender in
                print("🔴 极端 本地图 · 唐老鸭 tapped, selected=\(sender.isSelected)")
                "点击了唐老鸭".tr.toast
            }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                              UIButton.sys().byImage("米老鼠".img,
                                                     for: .normal)
                                  .byContentEdgeInsets(UIEdgeInsets(top: 8,
                                                                    left: 12,
                                                                    bottom: 8,
                                                                    right: 12))
                                  .byTapSound("Sound.wav")
                                  .onTap { sender in
                                      print("🔴 极端 本地图 · 米老鼠 tapped, selected=\(sender.isSelected)")
                                      "点击了米老鼠".tr.toast
                                  }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                              UIButton.sys().byImage("迪斯尼".img,
                                                     for: .normal)
                                  .byContentEdgeInsets(UIEdgeInsets(top: 8,
                                                                    left: 12,
                                                                    bottom: 8,
                                                                    right: 12))
                                  .byTapSound("Sound.wav")
                                  .onTap { sender in
                                      print("🔴 极端 本地图 · 迪斯尼 tapped, selected=\(sender.isSelected)")
                                      "点击了迪斯尼".tr.toast
                                  }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    }])
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAddTo(self.scrollView) { [unowned self] make in
                make.top.equalTo(self.twoButtonsMarquee.snp.bottom).offset(self.verticalSpacing)
                make.left.right.height.equalTo(self.upContinuousMarquee)
            }
            .then { v in
            //                v.pageControlPosition = .bottomCenter   // 默认（不写也行）
            //                v.pageControlPosition = .leftBottom
                v.pageControlPosition = .rightBottom
                v.isPageControlEnabled = true
                v.pageControl.jobs_setIndicatorImageURLs(normalURL: URL(string: "https://picsum.photos/seed/dot_normal/18/18"),
                                                         currentURL: URL(string: "https://picsum.photos/seed/dot_current/18/18"),
                                                         fallbackNormal: "circle".sysImg,
                                                         fallbackCurrent: "circle.fill".sysImg)
            }
    }()
    // MARK: - 12. SDWebImage@背景图
    private lazy var sdWebImageButtonsMarquee: JobsMarqueeView = { [unowned self] in
        JobsMarqueeView()
            .byDirection(.left)
            .byScrollMode(.frequency(interval: 1.0))
            .byItemSizeMode(.fillBounds)
            .byManualScrollEnabled(true)   // ✅ 开启手动拖拽
        .byDataSourceButtons([UIButton.sys().byBorderColor(JobsCor.systemGray3)
            .byTitle("我是UIButton主标题@SDWebImage".tr)
            .bySubTitle("我是UIButton副标题@SDWebImage".tr)
            .sd_imageURL("https://picsum.photos/seed/jobs-marquee-sd-1/900/180")
                    .sd_placeholderImage("唐老鸭".img)
                    .sd_options([.retryFailed,
                                 .highPriority,
                                 .scaleDownLargeImages])
                    .sd_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
                .byTapSound("Sound.wav")
            .onTap { sender in
                print("🔴 SDWebImage@背景图 1 tapped, selected=\(sender.isSelected)")
                "点击了SDWebImage@背景图".tr.toast
            }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                              UIButton.sys().byBorderColor(JobsCor.systemGray3)
                                  .byTitle("我是UIButton主标题@SDWebImage".tr)
                                  .bySubTitle("我是UIButton副标题@SDWebImage".tr)
                                  .sd_imageURL("https://picsum.photos/seed/jobs-marquee-sd-2/900/180")
                    .sd_placeholderImage("米老鼠".img)
                    .sd_options([.retryFailed,
                                 .highPriority,
                                 .scaleDownLargeImages])
                    .sd_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
                .byTapSound("Sound.wav")
                                  .onTap { sender in
                                      print("🔴 SDWebImage@背景图 2 tapped, selected=\(sender.isSelected)")
                                      "点击了SDWebImage@背景图".tr.toast
                                  }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                              UIButton.sys().byBorderColor(JobsCor.systemGray3)
                                  .byTitle("我是UIButton主标题@SDWebImage".tr)
                                  .bySubTitle("我是UIButton副标题@SDWebImage".tr)
                                  .sd_imageURL("https://picsum.photos/seed/jobs-marquee-sd-3/900/180")
                    .sd_placeholderImage("迪斯尼".img)
                    .sd_options([.retryFailed,
                                 .highPriority,
                                 .scaleDownLargeImages])
                    .sd_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
                .byTapSound("Sound.wav")
                                  .onTap { sender in
                                      print("🔴 SDWebImage@背景图 3 tapped, selected=\(sender.isSelected)")
                                      "点击了SDWebImage@背景图".tr.toast
                                  }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    }])
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAddTo(self.scrollView) { [unowned self] make in
                make.top.equalTo(self.localImageButtonsMarquee.snp.bottom).offset(self.verticalSpacing)
                make.left.right.height.equalTo(self.upContinuousMarquee)
            }
            .then { v in
            //                v.pageControlPosition = .bottomCenter   // 默认（不写也行）
            //                v.pageControlPosition = .leftBottom
                v.pageControlPosition = .rightBottom
                v.isPageControlEnabled = true
                v.pageControl.jobs_setIndicatorImageURLs(normalURL: URL(string: "https://picsum.photos/seed/dot_normal/18/18"),
                                                         currentURL: URL(string: "https://picsum.photos/seed/dot_current/18/18"),
                                                         fallbackNormal: "circle".sysImg,
                                                         fallbackCurrent: "circle.fill".sysImg)
            }
    }()
    // MARK: - 13. Kingfisher@背景图
    private lazy var kingfisherImageButtonsMarquee: JobsMarqueeView = { [unowned self] in
        JobsMarqueeView()
            .byDirection(.left)
            .byScrollMode(.frequency(interval: 1.0))
            .byItemSizeMode(.fillBounds)
            .byManualScrollEnabled(true)   // ✅ 开启手动拖拽
        .byDataSourceButtons ([UIButton.sys().byTitle("我是UIButton主标题@Kingfisher".tr)
            .byTitleColor(JobsCor.red)
            .bySubTitle("我是UIButton副标题@Kingfisher".tr)
            .bySubTitleColor(JobsCor.yellow)
            .kf_imageURL("https://picsum.photos/seed/jobs-marquee-kf-1/900/180")
                    .kf_placeholderImage("唐老鸭".img)
                    .kf_options([.processor(DownsamplingImageProcessor(size: CGSize(width: 500,
                                                                                    height: 200))),
                                 .cacheOriginalImage,
                                 .transition(.fade(0.25)),
                                 .retryStrategy(DelayRetryStrategy(maxRetryCount: 2,
                                                                   retryInterval: .seconds(1)))])
                    .kf_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
                .byTapSound("Sound.wav")
            .onTap { sender in
                print("🔴 Kingfisher@背景图 1 tapped, selected=\(sender.isSelected)")
                "点击了Kingfisher@背景图".tr.toast
            }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                               UIButton.sys().byTitle("我是UIButton主标题@Kingfisher".tr)
                                   .byTitleColor(JobsCor.red)
                                   .bySubTitle("我是UIButton副标题@Kingfisher".tr)
                                   .bySubTitleColor(JobsCor.yellow)
                                   .kf_imageURL("https://picsum.photos/seed/jobs-marquee-kf-2/900/180")
                    .kf_placeholderImage("唐老鸭".img)
                    .kf_options([.processor(DownsamplingImageProcessor(size: CGSize(width: 500,
                                                                                    height: 200))),
                                 .cacheOriginalImage,
                                 .transition(.fade(0.25)),
                                 .retryStrategy(DelayRetryStrategy(maxRetryCount: 2,
                                                                   retryInterval: .seconds(1)))])
                    .kf_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
                .byTapSound("Sound.wav")
                                   .onTap { sender in
                                       print("🔴 Kingfisher@背景图 2 tapped, selected=\(sender.isSelected)")
                                       "点击了Kingfisher@背景图".tr.toast
                                   }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },
                               UIButton.sys().byTitle("我是UIButton主标题@Kingfisher".tr)
                                   .byTitleColor(JobsCor.red)
                                   .bySubTitle("我是UIButton副标题@Kingfisher".tr)
                                   .bySubTitleColor(JobsCor.yellow)
                                   .kf_imageURL("https://picsum.photos/seed/jobs-marquee-kf-3/900/180")
                    .kf_placeholderImage("唐老鸭".img)
                    .kf_options([.processor(DownsamplingImageProcessor(size: CGSize(width: 500,
                                                                                    height: 200))),
                                 .cacheOriginalImage,
                                 .transition(.fade(0.25)),
                                 .retryStrategy(DelayRetryStrategy(maxRetryCount: 2,
                                                                   retryInterval: .seconds(1)))])
                    .kf_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
                .byTapSound("Sound.wav")
                                   .onTap { sender in
                                       print("🔴 Kingfisher@背景图 3 tapped, selected=\(sender.isSelected)")
                                       "点击了Kingfisher@背景图".tr.toast
                                   }
                    .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                        if gr.state == .began {
                    btn.byAlpha(0.6)
                    print("长按开始 on \(btn)")
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                    print("长按结束")
                }
                        #if DEBUG
                jobsCoverageMarqueeLongPressState(btn,
                                                  gr)
#endif
                    },])
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAddTo(self.scrollView) { [unowned self] make in
                make.top.equalTo(self.sdWebImageButtonsMarquee.snp.bottom).offset(self.verticalSpacing)
                make.left.right.height.equalTo(self.upContinuousMarquee)
            // 🔚 最后一条封底，决定 scrollView.contentSize.height
                if #available(iOS 11.0, *) {
                    make.bottom.equalTo(self.scrollView.contentLayoutGuide.snp.bottom).inset(20)
                } else {
                    make.bottom.equalTo(self.scrollView.snp.bottom).inset(20)
                }
            }
            .then { v in
            //                v.pageControlPosition = .bottomCenter   // 默认（不写也行）
            //                v.pageControlPosition = .leftBottom
                v.pageControlPosition = .rightBottom
                v.isPageControlEnabled = true
                v.pageControl.jobs_setIndicatorImageURLs(normalURL: URL(string: "https://picsum.photos/seed/dot_normal/18/18"),
                                                         currentURL: URL(string: "https://picsum.photos/seed/dot_current/18/18"),
                                                         fallbackNormal: "circle".sysImg,
                                                         fallbackCurrent: "circle.fill".sysImg)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "JobsMarqueeView",
                       rightButtons: [UIButton.sys().byImage("play.circle.fill".sysImg,
                                                             for: .normal)
                           .byImage("play.circle.fill".sysImg,
                                    for: .selected)
                           .onTap { [weak self] sender in
                               guard let self = self else {
                    return
                }
                               sender.byToggleSelected()
                               self.allMarquees.forEach {
                                   $0.resume()
                               }
                           },
                                      UIButton.sys().byImage("pause.circle.fill".sysImg,
                                                             for: .normal)
                                          .byImage("pause.circle.fill".sysImg,
                                                   for: .selected)
                                          .onTap { [weak self] sender in
                                              guard let self = self else {
                    return
                }
                                              sender.byToggleSelected()
                                              self.allMarquees.forEach {
                                                  $0.pause()
                                              }
                                          }])
        /// JobsMarqueeView@跑马灯
        upContinuousMarquee.byVisible(YES)
        downContinuousMarquee.byVisible(YES)
        leftContinuousMarquee.byVisible(YES)
        rightContinuousMarquee.byVisible(YES)
        upFrequencyMarquee.byVisible(YES)
        downFrequencyMarquee.byVisible(YES)
        leftFrequencyMarquee.byVisible(YES)
        rightFrequencyMarquee.byVisible(YES)
        oneButtonMarquee.byVisible(YES)
        twoButtonsMarquee.byVisible(YES)
        /// JobsMarqueeView@轮播图 & 图片
        localImageButtonsMarquee.byVisible(YES)
        sdWebImageButtonsMarquee.byVisible(YES)
        kingfisherImageButtonsMarquee.byVisible(YES)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
#if DEBUG
        if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") {
            allMarquees.forEach { $0.stop() }
            if coverageOriginalButtonSets.isEmpty {
                coverageOriginalButtonSets = allMarquees.map { $0.dataSourceButtons }
                let inset = scrollView.contentInset
                scrollView.byContentInset(UIEdgeInsets(top: inset.top,
                                                        left: inset.left,
                                                        bottom: inset.bottom + 130,
                                                        right: inset.right))
            }
            coverageControls.byVisible(YES)
            coverageTemplateHost.byVisible(YES)
            applyCoverageMarqueeCase()
            return
        }
#endif
        allMarquees.forEach {
            $0.start()
        }
    }

#if DEBUG
    private func applyCoverageMarqueeCase() {
        guard ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route"),
              view.window != nil,
              let requested = Int(coverageCaseField.text ?? "") else {
            return
        }
        let cases = coverageOriginalButtonSets.enumerated().flatMap { group, buttons in
            buttons.indices.map { (group, $0) }
        }
        guard cases.indices.contains(requested) else {
            return
        }
        let (group, item) = cases[requested]
        let sourceButtons = coverageOriginalButtonSets[group]
        let original = sourceButtons[item]
        coverageTemplateButton?.removeFromSuperview()
        coverageTemplateButton = original
        original
            .byAccessibilityIdentifier("jobs.coverage.marquee.template")
            .byAddTo(coverageTemplateHost) { make in
                make.edges.equalToSuperview()
            }
        let marquee = allMarquees[group]
        let rotated = Array(sourceButtons[item...]) + Array(sourceButtons[..<item])
        marquee.byDataSourceButtons(rotated)
        view.layoutIfNeeded()
        marquee.layoutIfNeeded()
        allMarquees.forEach { $0.stop() }
        let frame = marquee.convert(marquee.bounds, to: scrollView)
        scrollView.scrollRectToVisible(frame, animated: false)
        view.layoutIfNeeded()
        // 只给真实可见 clone 挂定位锚点；不为 clone 另装替代业务的回调。
        func buttons(in view: UIView) -> [UIButton] {
            view.subviews.flatMap { child in
                (child as? UIButton).map { [$0] } ?? buttons(in: child)
            }
        }
        let candidates = buttons(in: marquee).filter { button in
            button.byAccessibilityIdentifier(nil)
            let rect = button.convert(button.bounds, to: marquee)
            return button.title(for: .normal) == original.title(for: .normal) &&
                   rect.intersects(marquee.bounds) && !button.isHidden && button.alpha > 0
        }
        let visible = candidates.sorted { lhs, rhs in
            let a = lhs.convert(lhs.bounds, to: marquee).intersection(marquee.bounds)
            let b = rhs.convert(rhs.bounds, to: marquee).intersection(marquee.bounds)
            if a.width * a.height != b.width * b.height {
                return a.width * a.height > b.width * b.height
            }
            return a.minX + a.minY < b.minX + b.minY
        }
        if let clone = visible.first {
            clone.byAccessibilityIdentifier("jobs.coverage.marquee.clone")
            let recognizerCount = (clone.gestureRecognizers ?? []).filter {
                $0 is UILongPressGestureRecognizer && $0.isEnabled
            }.count
            clone.accessibilityValue = "gr:unobserved;enabledRecognizers:\(recognizerCount)"
        }
        original.accessibilityValue = "gr:unobserved"
        view.bringSubviewToFront(coverageTemplateHost)
        view.bringSubviewToFront(coverageControls)
    }
#endif

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        allMarquees.forEach {
            $0.stop()
        }
    }
}

#if DEBUG
@MainActor
private func jobsCoverageMarqueeLongPressState(_ button: UIButton,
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
