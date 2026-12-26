//
//  Demo@打开模块.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
//

import UIKit
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsToast             // 短时提示
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftOpen         // 链接和系统页面跳转
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsOpenDemoVC: BaseVC {
    private lazy var introLabel = UILabel.jobsMake {
        $0.byText("通过 JobsOpen 统一入口打开外部 URL。".tr)
            .byNumberOfLines(0)
            .byFont(JobsFont.preferredFont(forTextStyle: .body))
            .byTextColor(JobsCor.secondaryLabel)
            .byAdjustsFontForContentSizeCategory(true)
    }

    private lazy var appleButton = UIButton.sys()
        .tr_setTitle("打开 Apple 官网".tr, for: .normal)
        .byTitleColor(JobsCor.white, for: .normal)
        .byBackgroundColor(JobsCor.systemBlue)
        .byCornerRadius(10)
        .onTap { [weak self] _ in
            self?.openAddress("https://www.apple.com")
        }

    private lazy var urlField: UITextField = {
        let field = UITextField.jobsMake { _ in }
        field.placeholder = "输入或粘贴 URL".tr
        field.borderStyle = .roundedRect
        field.keyboardType = .URL
        field.autocorrectionType = .no
        field.autocapitalizationType = .none
        field.accessibilityIdentifier = "jobs.open.address"
        field.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        return field
    }()

    private lazy var openButton = UIButton.sys()
        .tr_setTitle("打开".tr, for: .normal)
        .byTitleColor(JobsCor.systemBlue, for: .normal)
        .byAccessibilityIdentifier("jobs.open.submit")
        .onTap { [weak self] _ in
            guard let self else { return }
            openAddress(urlField.text ?? "")
        }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "统一打开外部 URL".tr)
        installURLControls()
    }

    private func installURLControls() {
        let row = UIStackView(arrangedSubviews: [urlField,
                                                 openButton])
            .byAxis(.horizontal)
            .bySpacing(8)
        let stack = UIStackView(arrangedSubviews: [introLabel,
                                                   appleButton,
                                                   row])
            .byAxis(.vertical)
            .bySpacing(14)
        stack.byAddTo(view) { [unowned self] make in
            make.top.equalTo(gk_navigationBar.snp.bottom).offset(18)
            make.leading.trailing.equalTo(view.safeAreaLayoutGuide).inset(18)
        }
        appleButton.snp.makeConstraints { make in
            make.height.greaterThanOrEqualTo(48)
        }
        row.snp.makeConstraints { make in
            make.height.greaterThanOrEqualTo(44)
        }
        openButton.snp.makeConstraints { make in
            make.width.greaterThanOrEqualTo(56)
        }
        openButton.setContentCompressionResistancePriority(.required, for: .horizontal)
    }

    private func openAddress(_ address: String) {
        view.endEditing(true)
        let input = address.trimmingCharacters(in: .whitespacesAndNewlines)
        let components = URLComponents(string: input)
        let url = components?.scheme == nil ? String.makeURL(from: input) : components?.url
        guard let url else {
            "无法打开这个 URL".tr.toast
            return
        }
        JobsOpen.shared.open(JobsOpenConfiguration(url: url, mode: .externalBrowser) { success in
            if !success {
                "无法打开这个 URL".tr.toast
            }
        })
    }
}
