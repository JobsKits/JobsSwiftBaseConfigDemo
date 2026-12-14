//
//  JobsAsyncUIKitUITextViewExample.swift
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

extension JobsAsyncUIKitInputControlVC: UITextViewDelegate {
    func showTextView() {
        let specimen = JobsAsyncUIKitControls.textView()
            .byText("可编辑的多行文本。\n输入后查看下方字数。")
            .byFont(JobsFont.preferredFont(forTextStyle: .body))
            .byTextColor(JobsCor.label)
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(12)
            .byTextContainerInset(UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12))
            .byDelegate(self)
            .byEditable(true)
            .bySelectable(true)
        mount(specimen, height: 130)
        textViewDidChange(specimen)
    }

    func textViewDidChange(_ textView: UITextView) {
        showOutput("字数：\(textView.text.count)")
    }
}
