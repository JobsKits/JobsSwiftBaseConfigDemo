//
//  JobsAsyncUIKitUISliderExample.swift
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
    func showSlider() {
        let specimen = JobsAsyncUIKitControls.slider()
            .byMinimumValue(0)
            .byMaximumValue(100)
            .byValue(40)
            .byMinimumTrackTintColor(JobsCor.systemTeal)
            .byMaximumTrackTintColor(JobsCor.secondarySystemBackground)
            .byThumbTintColor(JobsCor.systemIndigo)
            .byContinuous(true)
            .byAccessibilityLabel("预览亮度")
            .onJobsChange { [weak self] (control: UISlider) in
                self?.showOutput("亮度 \(Int(control.value))%")
            }
        mount(specimen, height: 44)
        showOutput("亮度 40%")
    }
}

private extension UISlider {
    func byContinuous(_ enabled: Bool) -> Self {
        isContinuous = enabled
        return self
    }
}
