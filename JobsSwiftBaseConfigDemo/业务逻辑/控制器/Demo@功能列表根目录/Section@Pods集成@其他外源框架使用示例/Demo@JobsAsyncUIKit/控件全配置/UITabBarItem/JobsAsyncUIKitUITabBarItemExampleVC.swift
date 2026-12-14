//
//  JobsAsyncUIKitUITabBarItemExampleVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitUITabBarItemExampleVC: JobsAsyncUIKitSystemControlVC {
    override func viewDidLoad() {
        super.viewDidLoad()
        mountTabBarItem()
    }

    private func mountTabBarItem() {
        let inbox = JobsAsyncUIKitControls.tabBarItem(title: "收件箱",
                                                     image: "envelope".sysImg,
                                                     selectedImage: "envelope.fill".sysImg)
            .byBadgeValue("3")
        let bar = JobsAsyncUIKitControls.tabBar()
            .byItems([inbox])
        mount(bar, height: 52)
        mountAction("清除角标") { [weak self] _ in
            inbox.byBadgeValue(nil)
            self?.showOutput("角标已清除")
        }
    }
}

extension UITabBarItem {
    @discardableResult
    func byBadgeValue(_ value: String?) -> Self {
        badgeValue = value
        return self
    }
}

private extension UITabBar {
    func byItems(_ items: [UITabBarItem]) -> Self {
        setItems(items, animated: false)
        return self
    }
}
