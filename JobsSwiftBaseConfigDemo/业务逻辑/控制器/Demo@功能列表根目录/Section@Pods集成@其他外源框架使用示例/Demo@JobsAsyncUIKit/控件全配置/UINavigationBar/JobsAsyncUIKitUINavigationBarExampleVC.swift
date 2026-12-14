//
//  JobsAsyncUIKitUINavigationBarExampleVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitUINavigationBarExampleVC: JobsAsyncUIKitSystemControlVC {
    override func viewDidLoad() {
        super.viewDidLoad()
        mountNavigationBar()
    }

    private func mountNavigationBar() {
        let details = JobsAsyncUIKitControls.barButtonItem(title: "详情")
            .onTap { [weak self] _ in
                self?.showOutput("导航栏的详情操作已触发")
            }
        let item = JobsAsyncUIKitControls.navigationItem(title: "原生导航栏")
            .byRightBarButtonItem(details)
        let bar = JobsAsyncUIKitControls.navigationBar()
            .byItems([item], animated: false)
        mount(bar, height: 44)
    }
}

private extension UINavigationItem {
    func byRightBarButtonItem(_ item: UIBarButtonItem?) -> Self {
        rightBarButtonItem = item
        return self
    }
}
