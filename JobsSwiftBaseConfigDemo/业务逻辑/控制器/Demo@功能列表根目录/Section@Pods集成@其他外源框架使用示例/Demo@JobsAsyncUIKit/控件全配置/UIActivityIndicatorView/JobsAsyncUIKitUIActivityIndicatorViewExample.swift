//
//  JobsAsyncUIKitUIActivityIndicatorViewExample.swift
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

extension JobsAsyncUIKitDisplayControlVC {
    func showActivity() {
        mount(indicator, height: 52)
        indicator.startAnimating()
        mount(JobsAsyncUIKitControls.button(type: .system)
            .byConfiguration(UIButton.Configuration.tinted().byTitle("切换动画"))
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                if indicator.isAnimating {
                    indicator.stopAnimating()
                } else {
                    indicator.startAnimating()
                }
                showOutput(indicator.isAnimating ? "正在加载" : "动画停止")
            })
        showOutput("正在加载")
    }
}
