//
//  JobsAsyncUIKitUISplitViewControllerExample.swift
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
    func showSplitController() {
        let split = JobsAsyncUIKitControls.splitViewController(style: .doubleColumn)
            .byDisplayMode(.oneBesideSecondary, behavior: .tile)
            .byViewController(makePage("主栏"), for: .primary)
            .byViewController(makePage("详情栏"), for: .secondary)
            .byViewController(makePage("紧凑视图"), for: .compact)
        let button = JobsAsyncUIKitControls.button(type: .system)
            .byConfiguration(UIButton.Configuration.tinted().byTitle("显示详情栏"))
            .onTap { [weak split] _ in
                split?.show(.secondary)
            }
        mountViewportChild(split, accessory: button)
    }
}

private extension UISplitViewController {
    func byDisplayMode(_ mode: DisplayMode, behavior: SplitBehavior) -> Self {
        preferredDisplayMode = mode
        preferredSplitBehavior = behavior
        return self
    }

    func byViewController(_ controller: UIViewController, for column: Column) -> Self {
        setViewController(controller, for: column)
        return self
    }
}
