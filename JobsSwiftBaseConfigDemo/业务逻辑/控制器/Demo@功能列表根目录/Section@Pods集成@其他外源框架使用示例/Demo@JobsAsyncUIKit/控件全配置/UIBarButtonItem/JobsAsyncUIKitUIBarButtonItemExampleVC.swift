//
//  JobsAsyncUIKitUIBarButtonItemExampleVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitUIBarButtonItemExampleVC: JobsAsyncUIKitSystemControlVC {
    override func viewDidLoad() {
        super.viewDidLoad()
        mountBarButtonItem()
    }

    private func mountBarButtonItem() {
        let item = JobsAsyncUIKitControls.barButtonItem(title: "保存", style: .done).onTap { [weak self] _ in
            self?.showOutput("保存操作已触发")
        }
        mount(JobsAsyncUIKitControls.toolbar().byItems([JobsAsyncUIKitControls.barButtonItem(systemItem: .flexibleSpace),
                                                        item]), height: 44)
    }
}
