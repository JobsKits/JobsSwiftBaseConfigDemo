//
//  Demo@UIButton上背景色 ➤ state.swift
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
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具
/// Demo：演示 byBackgroundColor 在不同 state 下的效果（通过 isEnabled 切换 disabled）
/// - 重点：给 .normal / .disabled / .highlighted / .selected 分别设置背景色
/// - 交互：
///   1) “切换 isEnabled” 按钮：控制主按钮 enabled/disabled（看 disabled 背景色）
///   2) 点主按钮：切换 selected（看 selected 背景色）
///   3) 长按主按钮：进入 highlighted（看 highlighted 背景色）

final class UIButtonBackgroundColorDemoVC: BaseVC {

    // MARK: - UI
    private lazy var exampleButton: UIButton = {
        UIButton.sys()
            .byTitle("Hi",
                     for: .normal)
            .tr_setTitle("Selected（再点切回）".tr, for: .selected)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .semibold))
        /// ✅ 核心：按 state 设置背景色
        .byTitleColor(JobsCor.black,
                      for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .disabled)
            .byBackgroundColor(JobsCor.systemGreen,
                               for: .normal)
            .byBackgroundColor(JobsCor.systemGray,
                               for: .disabled)
            .byAddTo(view) { [unowned self] make in
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(50)
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
                }
            }
            .byCornerRadius(12)
            .byMasksToBounds(true)
    }()

    private lazy var toggleEnabledButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("切换 isEnabled".tr, for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                             weight: .medium))
            .byBackgroundColor(JobsCor.systemBlue,
                               for: .normal)
            .byBackgroundColor(JobsCor.systemBlue.withAlphaComponent(0.7),
                               for: .highlighted)
            .byCornerRadius(10)
            .byMasksToBounds(true)
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                self.exampleButton.byEnabled(self.exampleButton.jobs_effectiveState == .disabled)
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(self.exampleButton.snp.bottom).offset(16)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(44)
            }
    }()
    // MARK: - Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "根据不同的UIButton.state，设置不同的背景色".tr)
        exampleButton.byVisible(YES)
        toggleEnabledButton.byVisible(YES)
    }
}
