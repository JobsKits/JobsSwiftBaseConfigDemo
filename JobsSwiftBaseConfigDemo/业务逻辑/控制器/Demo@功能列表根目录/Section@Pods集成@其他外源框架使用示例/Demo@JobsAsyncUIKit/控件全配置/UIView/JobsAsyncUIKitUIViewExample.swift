//
//  JobsAsyncUIKitUIViewExample.swift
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
    func configureShape() {
        nativeView.byBackgroundColor(variant ? JobsCor.systemIndigo : JobsCor.systemTeal)
            .byCornerRadius(variant ? 6 : 18)
        let path = CGMutablePath()
        path.move(to: CGPoint(x: 22, y: 58))
        path.addQuadCurve(to: CGPoint(x: 158, y: 18), control: CGPoint(x: 92, y: 1))
        path.addLine(to: CGPoint(x: 188, y: 60))
        path.closeSubpath()
        let description = variant ? "自定义渐变路径 · 描边" : "渐变圆角矩形 · 描边"
        specimen.byContent(.shape(.init(fillColor: JobsCor.systemTeal,
                                        gradientEndColor: JobsCor.systemIndigo,
                                        strokeColor: JobsCor.label,
                                        lineWidth: 1.5,
                                        cornerRadius: 18,
                                        path: variant ? path : nil)))
            .byIsAccessibilityElement(true)
            .byAccessibilityTraits(.image)
            .byAccessibilityLabel(description)
        showOutput(description)
    }
}
