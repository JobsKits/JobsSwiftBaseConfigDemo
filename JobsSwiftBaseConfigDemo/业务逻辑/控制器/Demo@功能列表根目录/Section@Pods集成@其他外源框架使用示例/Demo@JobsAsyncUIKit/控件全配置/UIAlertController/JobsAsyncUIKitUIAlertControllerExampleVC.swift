//
//  JobsAsyncUIKitUIAlertControllerExampleVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitUIAlertControllerExampleVC: JobsAsyncUIKitSystemControlVC {
    override func viewDidLoad() {
        super.viewDidLoad()
        mountAlert()
    }

    private func mountAlert() {
        mountAction("打开提示") { [weak self] _ in
            guard let self else {
                return
            }
            let alert = JobsAsyncUIKitControls.alert(title: "UIKit 提示", message: "请选择一项操作")
                .byAddCancel()
                .byAddOK("确认") { [weak self] _, _ in
                    self?.showOutput("已确认")
                }
            present(alert, animated: true)
        }
    }
}
