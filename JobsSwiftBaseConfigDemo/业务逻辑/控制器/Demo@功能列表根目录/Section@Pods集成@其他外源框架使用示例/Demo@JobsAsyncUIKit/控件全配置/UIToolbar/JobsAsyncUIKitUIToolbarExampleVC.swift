//
//  JobsAsyncUIKitUIToolbarExampleVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitUIToolbarExampleVC: JobsAsyncUIKitSystemControlVC {
    override func viewDidLoad() {
        super.viewDidLoad()
        mountToolbar()
    }

    private func mountToolbar() {
        let toolbar = JobsAsyncUIKitControls.toolbar().byItems([JobsAsyncUIKitControls.barButtonItem(systemItem: .rewind).onTap { [weak self] _ in
            self?.showOutput("工具条：上一项")
        },
                                                                JobsAsyncUIKitControls.barButtonItem(systemItem: .flexibleSpace),
                                                                JobsAsyncUIKitControls.barButtonItem(systemItem: .fastForward).onTap { [weak self] _ in
                                                                    self?.showOutput("工具条：下一项")
                                                                },])
        mount(toolbar, height: 44)
    }
}
