//
//  JobsAsyncUIKitUIViewControllerExample.swift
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

extension JobsAsyncUIKitControllerSampleVC {
    func showPlainController() {
        let child = makePage("UIViewController 子页面")
        let button = JobsAsyncUIKitControls.button(type: .system)
            .byConfiguration(UIButton.Configuration.tinted().byTitle("切换子页面的背景"))
            .onTap { [weak child, weak self] _ in
                guard let child else {
                    return
                }
                let alternate = child.view.backgroundColor == JobsCor.tertiarySystemBackground
                child.view.byBackgroundColor(alternate ? JobsCor.secondarySystemBackground : JobsCor.tertiarySystemBackground)
                self?.showOutput(alternate ? "辅助背景" : "第三级背景")
            }
        mountViewportChild(child, accessory: button)
    }
}
