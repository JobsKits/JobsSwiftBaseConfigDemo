//
//  JobsAsyncUIKitUIImageViewExample.swift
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
    func configureImage() {
        let data = AsyncMomentsContent.image(at: variant ? 1 : 0)
        nativeImage.byImage(UIImage(data: data))
            .byContentMode(variant ? .scaleAspectFit : .scaleAspectFill)
        let description = variant ? "等比完整显示 · 允许放大 · 预取优先级" : "等比填充 · 禁止放大 · 可见区优先级"
        specimen.byRenderPriority(variant ? .prefetch : .visible)
            .byContent(.image(.init(data: data,
                                    mode: variant ? .aspectFit : .aspectFill,
                                    allowsUpscaling: variant)))
            .byIsAccessibilityElement(true)
            .byAccessibilityTraits(.image)
            .byAccessibilityLabel(description)
        showOutput(description)
    }
}
