//
//  JobsAsyncUIKitUITabBarExampleVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitUITabBarExampleVC: JobsAsyncUIKitSystemControlVC, UITabBarDelegate {
    override func viewDidLoad() {
        super.viewDidLoad()
        mountTabBar()
    }

    private func mountTabBar() {
        let main = JobsAsyncUIKitControls.tabBarItem(title: "首页", image: "house".sysImg)
        let account = JobsAsyncUIKitControls.tabBarItem(title: "我的", image: "person.crop.circle".sysImg)
        let bar = JobsAsyncUIKitControls.tabBar()
            .byItems([main,
                      account], selected: main, delegate: self)
        mount(bar, height: 52)
        showOutput("已选中：首页")
    }

    func tabBar(_ tabBar: UITabBar, didSelect item: UITabBarItem) {
        showOutput("已选中：\(item.title ?? "")")
    }
}

private extension UITabBar {
    func byItems(_ items: [UITabBarItem], selected: UITabBarItem, delegate: UITabBarDelegate) -> Self {
        setItems(items, animated: false)
        selectedItem = selected
        self.delegate = delegate
        return self
    }
}
