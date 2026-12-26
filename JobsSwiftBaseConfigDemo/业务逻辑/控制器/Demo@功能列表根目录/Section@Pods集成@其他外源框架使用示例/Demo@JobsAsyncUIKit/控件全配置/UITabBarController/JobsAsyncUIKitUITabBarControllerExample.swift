//
//  JobsAsyncUIKitUITabBarControllerExample.swift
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
    func showTabController() {
        let overview = makePage("概览内容")
            .byTabBarItem(JobsAsyncUIKitControls.tabBarItem(title: "概览", image: "square.grid.2x2".sysImg))
        let projects = JobsAsyncUIKitControls.tabBarItem(title: "项目", image: "list.bullet".sysImg)
            .byBadgeValue("2")
        let items = makePage("项目内容")
            .byTabBarItem(projects)
        let tabs = JobsAsyncUIKitControls.tabBarController()
            .byViewControllers([overview,
                                items])
            .bySelectedIndex(0)
            .byTabBarTintColor(JobsCor.systemIndigo)
        mountViewportChild(tabs)
    }
}

private extension UIViewController {
    func byTabBarItem(_ item: UITabBarItem) -> Self {
        tabBarItem = item
        return self
    }
}
