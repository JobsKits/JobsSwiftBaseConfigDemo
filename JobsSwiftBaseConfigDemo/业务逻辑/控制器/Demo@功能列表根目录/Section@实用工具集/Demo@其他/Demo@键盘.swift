//
//  Demo@键盘.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
import Jobsl10n                // 界面本地化
#endif
import SnapKit                 // 自动布局约束
import GKNavigationBarSwift    // 自定义导航栏与页面转场
import IQKeyboardManagerSwift  // 键盘避让管理
import JobsScale               // 界面尺寸与字号适配
import JobsByUIKit             // UIKit 控件与配置封装
import JobsSwiftDSL            // 链式配置扩展
import JobsTextTools           // 文本布局与处理
import JobsInheritance         // 页面和控件基类
import JobsSwiftBaseDefines    // 基础常量与系统工具

final class KeyboardDemoVC: BaseVC {

    // 输入框
    private lazy var textField: UITextField = {
        UITextField
            .jobsMake { _ in }
            .byReadableDemoPlaceholder("请输入文字，弹出键盘试试")
            .byAccessibilityIdentifier("jobs.keyboard.input")
            .byBorderStyle(.roundedRect)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(gk_navigationBar.snp.bottom).offset(80.h)
                make.left.right.equalToSuperview().inset(20)
                make.height.equalTo(44)
            }
    }()
    // 底部工具栏（跟随键盘上移）
    private lazy var bottomBar: UIView = {
        UIView
            .jobsMake { _ in }
            .byBackgroundColor(JobsCor.systemGray6)
            .byAddTo(view) { [unowned self] make in
                make.left.right.equalToSuperview()
                make.height.equalTo(60)
                make.bottom.equalTo(view.keyboardLayoutGuide.snp.top)
            }
    }()

    private lazy var label: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("我是底部栏，会跟随键盘上移".tr)
            .byTextColor(JobsCor.secondaryLabel)
            .byTextAlignment(.center)
            .byAddTo(bottomBar) { make in
                make.edges.equalToSuperview()
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        disableIQKeyboardDistanceHandling()
        jobsSetupGKNav(
            title: "Keyboard Height Demo"
        )
        textField.byVisible(YES)
        bottomBar.byVisible(YES)
        label.byVisible(YES)
    }
}

private extension KeyboardDemoVC {

    /// 该页交给 keyboardLayoutGuide 跟踪键盘，避免根视图被额外平移。
    func disableIQKeyboardDistanceHandling() {
        let manager = IQKeyboardManager.shared
        let currentType = ObjectIdentifier(KeyboardDemoVC.self)
        guard !manager.disabledDistanceHandlingClasses.contains(where: {
            ObjectIdentifier($0) == currentType
        }) else {
            return
        }
        manager.disabledDistanceHandlingClasses.append(KeyboardDemoVC.self)
    }
}
