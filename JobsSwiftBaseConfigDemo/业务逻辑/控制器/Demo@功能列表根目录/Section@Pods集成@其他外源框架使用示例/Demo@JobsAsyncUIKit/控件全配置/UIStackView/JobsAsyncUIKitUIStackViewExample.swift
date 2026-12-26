//
//  JobsAsyncUIKitUIStackViewExample.swift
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

extension JobsAsyncUIKitContainerDemoVC {
    func showStack() {
        let specimen = JobsAsyncUIKitControls.stackView(arrangedSubviews: [makeLabel("一"),
                                                                           makeLabel("二"),
                                                                           makeLabel("三")])
        .byAxis(.horizontal)
        .byDistribution(.fillEqually)
        .bySpacing(12)
        .byAccessibilityIdentifier(specimenPrefix + control.rawValue)
        mount(specimen, height: 60)
        mount(JobsAsyncUIKitControls.button(type: .system)
            .byConfiguration(UIButton.Configuration.tinted().byTitle("切换排列方向"))
            .onTap { [weak specimen, weak self] _ in
                guard let specimen else {
                    return
                }
                let axis: NSLayoutConstraint.Axis = specimen.axis == .horizontal ? .vertical : .horizontal
                specimen.byAxis(axis)
                self?.showOutput(axis == .horizontal ? "水平排列" : "垂直排列")
            })
        showOutput("水平排列")
    }
}
