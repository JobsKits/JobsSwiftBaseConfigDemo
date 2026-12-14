//
//  JobsAsyncUIKitUIInputViewExample.swift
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
    func showCustomInput() {
        let keypad = JobsAsyncUIKitControls.inputView(style: .keyboard)
            .byAllowsSelfSizing(true)
            .byMakeConstraints { make in
                make.height.equalTo(130)
            }
        let field = makeTextField("点按打开自定义键盘")
            .byInputView(keypad)
        JobsAsyncUIKitControls.button(type: .system)
            .byConfiguration(UIButton.Configuration.filled().byTitle("插入 Jobs"))
            .onTap { [weak field] _ in
                field?.insertText("Jobs")
            }
            .byAddTo(keypad) { make in
                make.center.equalToSuperview()
                make.height.greaterThanOrEqualTo(44)
            }
        mount(field)
    }
}

private extension UIInputView {
    func byAllowsSelfSizing(_ enabled: Bool) -> Self {
        allowsSelfSizing = enabled
        return self
    }
}
