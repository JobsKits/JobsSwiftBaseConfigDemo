//
//  JobsAsyncUIKitUINavigationControllerExample.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import SnapKit               // 自动布局约束
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

extension JobsAsyncUIKitControllerSampleVC {
    func showNavigationController() {
        mount(JobsAsyncUIKitControls.button(type: .system)
            .byConfiguration(UIButton.Configuration.tinted().byTitle("打开导航示例"))
            .byAccessibilityIdentifier("jobs.asyncUIKit.controls.navigation.open")
            .onTap { [weak self] _ in
                self?.presentNavigationExample()
            })
        showOutput("打开独立导航栈，体验推入与返回。")
    }

    func presentNavigationExample() {
        let first = makePage("导航根页面")
        let navigation = JobsAsyncUIKitControls.navigationController(root: first)
            .byPrefersLargeTitles(false)
            .byToolbarHidden(true)
            .byModalPresentationStyle(.fullScreen)
            .byView { view in
                view.byAccessibilityIdentifier("jobs.asyncUIKit.controls.specimen.UINavigationController")
            }

        let detail = makePage("导航详情", identifier: "jobs.asyncUIKit.controls.navigation.detail")
            .byRightBarButtonItem(closeNavigationItem(for: navigation))
        let next = JobsAsyncUIKitControls.barButtonItem(title: "推入下一页")
            .byAccessibilityIdentifier("jobs.asyncUIKit.controls.navigation.push")
            .byPrimaryAction(UIAction(title: "推入下一页") { [weak navigation, weak first] _ in
                guard let navigation, let first else {
                    return
                }
                navigation.byViewControllersByAnimated([first,
                                                        detail])
            })
        first.byNavigationItems(left: closeNavigationItem(for: navigation), right: next)
        present(navigation, animated: true)
    }

    func closeNavigationItem(for navigation: UINavigationController) -> UIBarButtonItem {
        return JobsAsyncUIKitControls.barButtonItem(systemItem: .close)
            .byAccessibilityLabel("关闭导航示例")
            .byAccessibilityIdentifier("jobs.asyncUIKit.controls.navigation.close")
            .byPrimaryAction(UIAction(title: "关闭导航示例") { [weak navigation] _ in
                navigation?.dismiss(animated: true)
            })
    }
}

private extension UINavigationController {
    func byPrefersLargeTitles(_ enabled: Bool) -> Self {
        navigationBar.byPrefersLargeTitles(enabled)
        return self
    }
}

private extension UIViewController {
    @discardableResult
    func byNavigationItems(left: UIBarButtonItem, right: UIBarButtonItem) -> Self {
        navigationItem.leftBarButtonItem = left
        return byRightBarButtonItem(right)
    }
}

private extension UIBarButtonItem {
    func byAccessibilityLabel(_ label: String?) -> Self {
        accessibilityLabel = label
        return self
    }

    func byAccessibilityIdentifier(_ identifier: String?) -> Self {
        accessibilityIdentifier = identifier
        return self
    }

    func byPrimaryAction(_ action: UIAction?) -> Self {
        primaryAction = action
        return self
    }
}
