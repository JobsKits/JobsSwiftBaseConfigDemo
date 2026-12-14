//
//  JobsAsyncUIKitUIPageControlExample.swift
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
    func showPageControl() {
        let page = JobsAsyncUIKitControls.pageControl()
            .byNumberOfPages(5)
            .byCurrentPage(1)
            .byCurrentPageIndicatorTintColor(JobsCor.systemIndigo)
            .byPageIndicatorTintColor(JobsCor.systemGray)
            .byBackgroundStyle(.prominent)
            .byAllowsContinuousInteraction(true)
            .onJobsChange { [weak self] (view: UIPageControl) in
                self?.showOutput("第 \(view.currentPage + 1) / \(view.numberOfPages) 页")
            }
        mount(page, height: 50)
        showOutput("第 2 / 5 页")
    }
}

private extension UIPageControl {
    func byBackgroundStyle(_ style: BackgroundStyle) -> Self {
        backgroundStyle = style
        return self
    }

    func byAllowsContinuousInteraction(_ enabled: Bool) -> Self {
        allowsContinuousInteraction = enabled
        return self
    }
}
