//
//  JobsAsyncUIKitUIListContentViewExample.swift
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
    func showListContent() {
        let config = UIListContentConfiguration.subtitleCell()
            .byText("主标题")
            .bySecondaryText("副标题 · UIListContentConfiguration")
            .byImage("list.bullet.rectangle".sysImg)
            .byTintColor(JobsCor.systemIndigo)
            .byTextLines(0)
            .bySecondaryLines(0)
            .bySecondaryLineBreakMode(.byCharWrapping)
            .byPrimarySecondaryVerticalPadding(3)
            .byDirectionalLayoutMargins(NSDirectionalEdgeInsets(top: 12, leading: 14, bottom: 12, trailing: 14))
        let contentView = JobsAsyncUIKitControls.listContentView(configuration: config)
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(12)
        mount(JobsAsyncUIKitDemoAppearance.bind(contentView, slot: "asyncDemo.list") { view, center in
            let foreground = center.resolvedColor(.textPrimary)
            view.configuration = config
                .byTextColor(foreground)
                .bySecondaryColor(foreground.withAlphaComponent(0.68))
        })
    }
}
