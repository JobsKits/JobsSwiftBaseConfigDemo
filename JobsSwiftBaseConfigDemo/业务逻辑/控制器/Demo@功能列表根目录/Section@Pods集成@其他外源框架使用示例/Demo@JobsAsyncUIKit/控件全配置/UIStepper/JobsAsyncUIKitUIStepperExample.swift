//
//  JobsAsyncUIKitUIStepperExample.swift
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
    func showStepper() {
        let specimen = JobsAsyncUIKitControls.stepper()
            .byMinimumValue(0)
            .byMaximumValue(10)
            .byStepValue(1)
            .byValue(2)
            .byContinuous(true)
            .byAutorepeat(true)
            .byWraps(false)
            .byAccessibilityLabel("显示数量")
            .onJobsChange { [weak self] (control: UIStepper) in
                self?.showOutput("数量 \(Int(control.value))")
            }
        mount(JobsAsyncUIKitControls.stackView(arrangedSubviews: [specimen,
                                                                  JobsAsyncUIKitControls.view()]))
        showOutput("数量 2")
    }
}
