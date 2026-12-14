//
//  JobsAsyncUIKitUIPasteControlExample.swift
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
    func showPasteControl() {
        if #available(iOS 16.0, *) {
            let field = makeTextField("文本粘贴目标")
            let configuration = UIPasteControl.Configuration()
                .byAppearance(displayMode: .iconAndLabel, background: JobsCor.systemIndigo, foreground: JobsCor.white)
            let paste = JobsAsyncUIKitControls.pasteControl(configuration: configuration)
                .byTarget(field)
            mount(field)
            mount(paste, height: 48)
        } else {
            showAvailability("iOS 16+")
        }
    }
}

@available(iOS 16.0, *)
private extension UIPasteControl.Configuration {
    func byAppearance(displayMode: UIPasteControl.DisplayMode, background: UIColor, foreground: UIColor) -> Self {
        self.displayMode = displayMode
        baseBackgroundColor = background
        baseForegroundColor = foreground
        return self
    }
}

@available(iOS 16.0, *)
private extension UIPasteControl {
    func byTarget(_ target: UIPasteConfigurationSupporting) -> Self {
        self.target = target
        return self
    }
}
