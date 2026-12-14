//
//  JobsAsyncUIKitUIScrollViewExample.swift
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
    func showScrollableContent() {
        let scroll = JobsAsyncUIKitControls.scrollView()
            .byAlwaysBounceVertical(true)
            .byShowsHorizontalScrollIndicator(false)
            .byShowsVerticalScrollIndicator(true)
            .byBackgroundColor(JobsCor.systemBackground)
            .byAccessibilityIdentifier(specimenPrefix + control.rawValue)
        let content = JobsAsyncUIKitControls.stackView()
            .byAxis(.vertical)
            .bySpacing(10)
            .byAddTo(scroll) { make in
                make.edges.equalTo(scroll.contentLayoutGuide).inset(12)
                make.width.equalTo(scroll.frameLayoutGuide).offset(-24)
            }
        for index in 1...14 {
            let item = makeLabel("内容 \(index)")
            content.byAddArrangedSubview(item)
            item.snp.makeConstraints { make in
                make.height.equalTo(46)
            }
        }
        mountViewport(scroll)
    }
}
