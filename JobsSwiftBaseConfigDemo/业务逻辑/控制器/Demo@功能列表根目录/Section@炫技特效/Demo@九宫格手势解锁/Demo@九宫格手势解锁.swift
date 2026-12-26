//
//  Demo@九宫格手势解锁.swift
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
import JobsToast             // 短时提示
import JobsScale             // 界面尺寸与字号适配
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsInheritance       // 页面和控件基类
import JobsGestureUnlock     // 手势解锁控件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class GestureUnlockDemoVC: BaseVC {

    private enum FlowState {

        case createFirst
        case confirmFirst(temp: GesturePattern)
        case verify
    }

    private var flowState: FlowState = .verify
    private let store = PatternStore()
    private let horizontalInset: CGFloat = 20

    #if DEBUG
    private lazy var coveragePatternStatusLabel: UILabel = {
        UILabel.jobsMake { _ in }
            .byText("initial")
            .byTextColor(JobsCor.clear)
            .byFrame(CGRect(x: 8, y: 106, width: 1, height: 1))
            .byAccessibilityIdentifier("jobs.gesture.pattern.status")
            .byUserInteractionEnabled(false)
            .byAddTo(view)
    }()

    private func recordCoveragePatternStatus(_ status: String) {
        guard ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") else {
            return
        }
        coveragePatternStatusLabel.byText(status)
    }
    #endif

    private lazy var modeControl: UISegmentedControl = {
        UISegmentedControl(items: ["设置/重置".tr,
                                   "验证".tr])
            .byAccessibilityIdentifier("jobs.gesture.pattern.mode")
            .bySelectedSegmentIndex(1)
            .onJobsChange { [weak self] (seg: UISegmentedControl) in
                guard let self else {
                    return
                }
                unlockView.reset()
                if seg.selectedSegmentIndex == 0 {
                    flowState = .createFirst
                    hintLabel.byText("绘制新手势（至少 4 个点）".tr)
                    unlockView.byVisible(YES)
                    unlockView.isInputEnabled = true
                } else {
                    flowState = .verify
                    if store.hasPattern {
                        hintLabel.byText("请输入手势解锁".tr)
                        unlockView.byVisible(YES)
                        unlockView.isInputEnabled = true
                    } else {
                        hintLabel.byText("还没设置手势，先去“设置/重置”".tr)
                        unlockView.byVisible(NO)
                        unlockView.isInputEnabled = false
                    }
                }
            }
            .byAddTo(view) { [unowned self] make in
                make.centerX.equalToSuperview()
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
                }
            }
    }()

    private lazy var hintLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .byAccessibilityIdentifier("jobs.gesture.pattern.hint")
            .byNumberOfLines(0)
            .byTextAlignment(.center)
            .byFont(JobsFont.systemFont(ofSize: 15,
                                        weight: .medium))
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(self.modeControl.snp.bottom).offset(14)
                make.left.equalToSuperview().offset(self.horizontalInset)
                make.right.equalToSuperview().inset(self.horizontalInset)
            }
    }()

    private lazy var unlockView: GestureUnlockView = {
        GestureUnlockView()
            .byAccessibilityIdentifier("jobs.gesture.pattern.canvas")
            .byBackgroundColor(JobsCor.clear)
            .byAddTo(view) { [unowned self] unlock, make in
                make.top.equalTo(self.hintLabel.snp.bottom).offset(16)
                make.centerX.equalTo(view.safeAreaLayoutGuide)
                make.width.equalTo(view.safeAreaLayoutGuide).offset(-50).priority(.high)
                make.height.equalTo(unlock.snp.width)
                make.bottom.lessThanOrEqualTo(view.safeAreaLayoutGuide.snp.bottom).inset(76)
            }
    }()

    private lazy var resetButton: UIButton = {
        UIButton.sys()
            .byAccessibilityIdentifier("jobs.gesture.pattern.reset")
            .byBackgroundColor(JobsCor.systemBlue,
                               for: .normal)
            .tr_setTitle("清除/重来".tr, for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .medium))
            .onTap { [weak self] sender in
                guard let self else {
                    return
                }
                unlockView.reset()
                switch flowState {
            /// 处理 .confirmFirst 分支
                case .confirmFirst:
                    flowState = .createFirst
                    hintLabel.byText("请重新设置手势（至少 4 个点 ）".tr)
                    unlockView.reset()
            /// 未匹配已知分支时执行兜底处理
                default:
                    if store.hasPattern {
                        hintLabel.byText("请输入手势解锁".tr)
                    } else {
                        showInfoHintAndClear("请先设置手势（至少 4 个点）") // ✅ 提示后清痕
                    }
                }
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(self.unlockView.snp.bottom).offset(16)
                make.centerX.equalToSuperview()
                make.height.greaterThanOrEqualTo(44)
                make.width.greaterThanOrEqualTo(140)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "九宫格解锁🔒".tr)
        modeControl.byVisible(YES)
        bindModeAppearance()
        hintLabel.byVisible(YES)
        unlockView.byVisible(YES)
        resetButton.byVisible(YES)
        configureUnlockView()
        refreshStateFromStorage()
        #if DEBUG
        installCoverageComponentControls()
        #endif
    }

    private func bindModeAppearance() {
        JobsThemeCenter.shared.bind(modeControl,
                                    slot: "gestureUnlock.modeAppearance") { object, center in
            guard let control = object as? UISegmentedControl else {
                return
            }
            let selectedBackground = center.isDarkMode
                ? UIColor(hex: "#A8C7FF")
                : UIColor(hex: "#1955A6")
            control.selectedSegmentTintColor = selectedBackground ?? JobsCor.systemBlue
            control
                .byBackgroundColor(center.resolvedColor(.backgroundSecondary))
                .byTitleTextAttributes([.foregroundColor: center.resolvedColor(.textPrimary)], for: .normal)
                .byTitleTextAttributes([.foregroundColor: center.resolvedColor(.backgroundPrimary)], for: .selected)
        }
    }
}
// MARK: - GestureUnlockViewDelegate（分类解耦）
extension GestureUnlockDemoVC: GestureUnlockViewDelegate {

    func gestureUnlockViewDidBeginInput(_ view: GestureUnlockView) {
    // 可按需清理提示
    }
    func gestureUnlockView(_ view: GestureUnlockView,
                           didComplete pattern: GesturePattern) {
        // ✅ 长度不足：提示完成后清除之前手势痕迹
        guard pattern.indices.count >= view.configuration.minimumPatternLength else {
            #if DEBUG
            recordCoveragePatternStatus("minimumLength")
            #endif
            toastErrorAndClear("至少连接 \(view.configuration.minimumPatternLength) 个点")
            return
        }
        switch flowState {
        /// 处理 .createFirst 分支
        case .createFirst:
            flowState = .confirmFirst(temp: pattern)
            view.showSelected()
            hintLabel.byText("请再绘制一次进行确认".tr)
            #if DEBUG
            recordCoveragePatternStatus("confirmRequired")
            #endif
            delayedReset()
        /// 处理 .confirmFirst 分支
        case .confirmFirst(let temp):
            if temp == pattern {
                store.save(pattern: pattern)
                view.showSelected()
                hintLabel.byText("设置成功 ✅ 现在可以用它解锁了".tr)
                flowState = .verify
                modeControl.bySelectedSegmentIndex(1)
                #if DEBUG
                recordCoveragePatternStatus("created")
                #endif
                delayedReset()
            } else {
                flowState = .createFirst
                #if DEBUG
                recordCoveragePatternStatus("confirmMismatch")
                #endif
                // ✅ 两次不一致：提示完成后清除之前手势痕迹
                toastErrorAndClear("两次不一致，请重新设置")
            }
        /// 处理 .verify 分支
        case .verify:
            guard store.hasPattern else {
                #if DEBUG
                recordCoveragePatternStatus("missingPattern")
                #endif
                "还没设置手势，先去“设置/重置”".tr.toast
                unlockView.reset() // 防止残留（即使理论上此时应该不可输入）
                return
            }
            if store.verify(pattern: pattern) {
                view.showSelected()
                hintLabel.byText("解锁成功 ✅".tr)
                #if DEBUG
                recordCoveragePatternStatus("verified")
                #endif
                delayedReset()
            } else {
                #if DEBUG
                recordCoveragePatternStatus("verificationFailed")
                #endif
                // ✅ 手势错误：提示完成后清除之前手势痕迹
                toastErrorAndClear("手势错误")
            }
        }
    }
}

extension GestureUnlockDemoVC {

    #if DEBUG
    private func installCoverageComponentControls() {
        guard ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") else {
            return
        }
        let patterns: [(String, String, [Int])] = [("A", "组件图案 A", [0,
                                                                    2,
                                                                    5,
                                                                    5]),
                                                   ("B", "组件图案 B", [0,
                                                                    6,
                                                                    7,
                                                                    7]),
                                                   ("short", "组件短图案", [0,
                                                                       1])]
        let buttons = patterns.map { key, title, indices in
            UIButton.sys()
                .byTitle(title, for: .normal)
                .byTitleFont(JobsFont.systemFont(ofSize: 11))
                .byAccessibilityIdentifier("jobs.component.pattern.\(key)")
                .onTap { [weak self] _ in
                    self?.unlockView.debugReplayNodeSequence(indices)
                }
        }
        UIStackView.jobsMake { _ in }
            .byAxis(.horizontal)
            .byDistribution(.fillEqually)
            .bySpacing(8)
            .byAddArrangedSubviews(buttons)
            .byAddTo(view) { [unowned self] make in
                make.left.right.equalTo(self.view.safeAreaLayoutGuide).inset(12)
                make.bottom.equalTo(self.view.safeAreaLayoutGuide).inset(2)
                make.height.equalTo(30)
            }
    }
    #endif

    private func configureUnlockView() {
        var config = GestureUnlockConfiguration()
        config.gridDimension = 3
        config.minimumPatternLength = 4
        config.hapticsEnabled = true
        unlockView.configuration = config
        unlockView.delegate = self
    }

    private func refreshStateFromStorage() {
        if store.hasPattern {
            flowState = .verify
            hintLabel.byText("请输入手势解锁".tr)
            modeControl.bySelectedSegmentIndex(1)
            unlockView.byVisible(YES)
            unlockView.isInputEnabled = true
            unlockView.reset()
        } else {
            flowState = .createFirst
            modeControl.bySelectedSegmentIndex(0)
            unlockView.byVisible(YES)
            unlockView.isInputEnabled = true
            showInfoHintAndClear("请先设置手势（至少 4 个点）".tr) // ✅ 提示后清痕
        }
    }
    // MARK: - Trace Helpers
    private func clearGestureTrace(after delay: TimeInterval = 0.65) {
        DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
            self?.unlockView.reset()
        }
    }
    /// toast + 显示错误态 + 提示结束后清痕
    private func toastErrorAndClear(_ text: String,
                                    clearAfter delay: TimeInterval = 0.65) {
        unlockView.showError()
        #if DEBUG
        if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") {
            hintLabel.byText(text)
        }
        #endif
        text.toast
        clearGestureTrace(after: delay)
    }
    /// 状态提示：立即清痕（避免残留）
    private func showInfoHintAndClear(_ text: String) {
        hintLabel.byText(text)
        unlockView.reset()
    }
    /// 成功提示：保留短暂展示，再清痕
    private func delayedReset() {
        clearGestureTrace(after: 0.65)
    }
}
