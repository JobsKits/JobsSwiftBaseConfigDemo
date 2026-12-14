//
//  JobsAsyncUIKitUIProgressViewExample.swift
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
    func showProgress() {
        mount(progress)
        mount(JobsAsyncUIKitControls.button(type: .system)
            .byConfiguration(UIButton.Configuration.tinted().byTitle("前进 20%"))
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                let next: Float = progress.progress >= 1 ? 0 : min(1, progress.progress + 0.2)
                progress.byProgressByAnimated(next)
                showOutput("进度 \(Int((next * 100).rounded()))%")
            })
        showOutput("进度 40%")
    }
}
