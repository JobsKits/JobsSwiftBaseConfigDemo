//
//  JobsAsyncUIKitUISwitchExample.swift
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

extension JobsAsyncUIKitInputControlVC {
    func showSwitch() {
        let specimen = JobsAsyncUIKitControls.toggle()
            .byOn(true)
            .byOnTintColor(JobsCor.systemTeal)
            .byThumbTintColor(JobsCor.white)
            .byAccessibilityLabel("离线缓存")
            .onJobsChange { [weak self] (control: UISwitch) in
                self?.showOutput(control.isOn ? "离线缓存开启" : "离线缓存关闭")
            }
        mount(JobsAsyncUIKitControls.stackView(arrangedSubviews: [specimen,
                                                                  JobsAsyncUIKitControls.view()]))
        showOutput("离线缓存开启")
    }
}
