//
//  JobsAsyncUIKitUIColorWellExample.swift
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
    func showColorWell() {
        let colorSample = JobsAsyncUIKitControls.view()
            .byBackgroundColor(JobsCor.systemTeal)
            .byCornerRadius(10)
        let well = JobsAsyncUIKitControls.colorWell()
            .byColor(JobsCor.systemTeal, title: "标记颜色", supportsAlpha: true)
            .onJobsChange { [weak self, weak colorSample] (well: UIColorWell) in
                colorSample?.byBackgroundColor(well.selectedColor ?? JobsCor.secondarySystemBackground)
                self?.showOutput("已应用标记颜色")
            }
        mount(well, height: 54)
        mount(colorSample, height: 44)
        showOutput("点按选择颜色")
    }
}

private extension UIColorWell {
    func byColor(_ color: UIColor, title: String, supportsAlpha: Bool) -> Self {
        self.title = title
        self.supportsAlpha = supportsAlpha
        selectedColor = color
        return self
    }
}
