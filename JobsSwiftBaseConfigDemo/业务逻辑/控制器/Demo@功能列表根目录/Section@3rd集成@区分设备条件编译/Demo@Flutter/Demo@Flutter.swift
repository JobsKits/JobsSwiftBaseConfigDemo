//
//  Demo@Flutter.swift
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
import Jobsl10n              // 界面本地化
import JobsScale             // 界面尺寸与字号适配
import JobsToast             // 短时提示
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsSwiftTools        // 通用应用工具
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class FlutterDemoVC: BaseVC {

    private lazy var exampleButton: UIButton = {
        UIButton.sys()
            .byBackgroundColor(JobsCor.systemBlue, for: .normal)
            .tr_setTitle("显示".tr, for: .normal)
            .byTitleColor(JobsCor.white, for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16, weight: .medium))
            .onTap { [weak self] _ in
                self?.showFlutter()
            }
            .byAddTo(view) { [unowned self] make in
                make.centerX.equalToSuperview()
                make.centerY.equalTo(self.view.safeAreaLayoutGuide.snp.centerY)
                make.height.equalTo(56)
                make.width.greaterThanOrEqualTo(240.w)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "Swift ➤ Flutter")
        exampleButton.accessibilityIdentifier = "jobs.flutter.show"
        exampleButton.byVisible(YES)
    }

    private func showFlutter() {
        exampleButton.isEnabled = false
        FlutterBridge.shared.presentFlutter(from: self,
                                            arguments: ["prefill": "hello from iOS"],
                                            configure: { flutterVC in
            flutterVC.byModalPresentationStyle(.fullScreen)
        }) { [weak self] payload in
            guard let self else {
                return
            }
            exampleButton.isEnabled = true
            if payload["status"] as? String == "error" {
                NSLog("Flutter Demo opening failed: %@", payload["reason"] as? String ?? "unknown")
                JobsToast.show(text: "强制展现页面失败,请检查控制台".tr, in: view.window)
            } else if let data = payload["data"] as? FlutterBridge.Payload,
                      let text = data["text"] as? String, !text.isEmpty {
                JobsToast.show(text: text, in: view.window)
            }
        }
    }
}
