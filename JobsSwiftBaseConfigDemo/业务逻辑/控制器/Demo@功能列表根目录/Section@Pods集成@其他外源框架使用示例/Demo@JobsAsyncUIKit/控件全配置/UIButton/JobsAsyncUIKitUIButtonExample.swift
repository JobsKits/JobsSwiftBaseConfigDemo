//
//  JobsAsyncUIKitUIButtonExample.swift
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
    func showButton() {
        let normal = UIButton.Configuration.filled()
            .byTitle("收藏")
            .byImage("star".sysImg)
            .byImagePadding(8)
        let selected = UIButton.Configuration.tinted()
            .byTitle("取消收藏")
            .byImage("star.fill".sysImg)
            .byImagePadding(8)
        let specimen = JobsAsyncUIKitControls.button(type: .system)
            .byConfiguration(normal)
            .onTap { [weak self] button in
                let isSelected = !button.isSelected
                button.bySelected(isSelected)
                    .byConfiguration(isSelected ? selected : normal)
                self?.showOutput(isSelected ? "已收藏" : "未收藏")
            }
        mount(specimen)
        showOutput("未收藏")
    }
}
