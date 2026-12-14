//
//  JobsAsyncUIKitUISegmentedControlExample.swift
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
    func showSegment() {
        let specimen = JobsAsyncUIKitControls.segmentedControl(items: options)
            .bySelectedSegmentIndex(1)
            .bySegmentAppearance(tintColor: JobsCor.tertiarySystemBackground, sizesByContent: false)
            .onJobsChange { [weak self] (control: UISegmentedControl) in
                guard let self else {
                    return
                }
                showOutput("期间：\(options[control.selectedSegmentIndex])")
            }
        mount(specimen)
        showOutput("期间：本周")
    }
}

private extension UISegmentedControl {
    func bySegmentAppearance(tintColor: UIColor?, sizesByContent: Bool) -> Self {
        selectedSegmentTintColor = tintColor
        apportionsSegmentWidthsByContent = sizesByContent
        return self
    }
}
