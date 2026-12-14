//
//  JobsAsyncUIKitUIVisualEffectViewExample.swift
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
    func showMaterial() {
        let sample = JobsAsyncUIKitControls.imageView()
            .byImage(UIImage(data: AsyncMomentsContent.image(at: 0)))
            .byContentMode(.scaleAspectFill)
            .byClipsToBounds()
        mount(sample, height: 216)
        let effect = JobsAsyncUIKitControls.effectView(effect: UIBlurEffect(style: .systemMaterial))
            .byAddTo(sample) { make in
                make.leading.trailing.bottom.equalToSuperview()
                make.height.equalTo(56)
            }
        JobsAsyncUIKitControls.label()
            .byText("自适应系统材质")
            .byTextColor(JobsCor.label)
            .byTextAlignment(.center)
            .byAddTo(effect.contentView) { make in
                make.edges.equalToSuperview()
            }
    }
}
