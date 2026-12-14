//
//  JobsAsyncUIKitUILabelExample.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

extension JobsAsyncUIKitControlsVC {
    func configureText() {
        let text = "长文本排版 · 👩🏽‍💻 · Cafe\u{0301}\n多行截断、系统字级与右向文字 العربية"
        let richText = variant
        nativeLabel.byText(text)
            .byTextAlignment(richText ? .right : .left)
            .byLineBreakMode(richText ? .byTruncatingMiddle : .byTruncatingTail)
        JobsAsyncUIKitDemoAppearance.bind(nativeLabel, slot: "asyncDemo.label") { label, center in
            if richText {
                label.byAttributedString(NSAttributedString(string: text, attributes: [
                    .font: JobsFont.boldSystemFont(ofSize: 20),
                    .foregroundColor: center.resolvedColor(.textPrimary)
                ]))
            }
        }
        JobsAsyncUIKitDemoAppearance.bind(specimen, slot: "asyncDemo.label") { view, center in
            let foreground = center.resolvedColor(.textPrimary)
            let styled = richText ? NSAttributedString(string: text, attributes: [
                .font: JobsFont.boldSystemFont(ofSize: 20),
                .foregroundColor: foreground
            ]) : nil
            view.byContent(.text(.init(text: text,
                                       attributedText: styled,
                                       font: JobsFont.systemFont(ofSize: 19),
                                       color: foreground,
                                       alignment: richText ? .right : .left,
                                       lineBreakMode: richText ? .byTruncatingMiddle : .byTruncatingTail,
                                       numberOfLines: 2,
                                       insets: UIEdgeInsets(top: 12, left: 14, bottom: 12, right: 14),
                                       adjustsFontForContentSizeCategory: true,
                                       textStyle: .body)))
        }
        showOutput(variant ? "富文本 · 右对齐 · 中间截断" : "系统字级 · 左对齐 · 行尾截断")
    }
}
