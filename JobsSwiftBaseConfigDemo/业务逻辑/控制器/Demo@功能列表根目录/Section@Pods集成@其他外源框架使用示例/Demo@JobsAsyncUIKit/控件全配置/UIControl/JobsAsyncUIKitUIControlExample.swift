//
//  JobsAsyncUIKitUIControlExample.swift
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
    func showControl() {
        let surface = JobsAsyncUIKitControls.control()
            .byBackgroundColor(JobsCor.systemIndigo)
            .byCornerRadius(12)
            .byIsAccessibilityElement(true)
            .byAccessibilityLabel("改变交互区状态")
            .byAccessibilityTraits(.button)
            .onJobsTap { [weak self] (surface: UIControl) in
                surface.isSelected.toggle()
                surface.byBackgroundColor(surface.isSelected ? JobsCor.systemTeal : JobsCor.systemIndigo)
                self?.showOutput(surface.isSelected ? "已选中" : "未选中")
            }
        JobsAsyncUIKitControls.label()
            .byText("点按交互区")
            .byTextColor(JobsCor.white)
            .byTextAlignment(.center)
            .byUserInteractionEnabled(false)
            .byAddTo(surface) { make in
                make.edges.equalToSuperview()
            }
        mount(surface, height: 60)
        showOutput("未选中")
    }
}
