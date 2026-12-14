//
//  JobsAsyncUIKitDemoAppearance.swift
//  JobsSwiftBaseConfigDemo
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

@MainActor
enum JobsAsyncUIKitDemoAppearance {

    /// Configurations and bitmap snapshots keep a concrete color after creation.
    @discardableResult
    static func bind<View: UIView>(
        _ view: View,
        slot: String,
        apply: @escaping (View, JobsThemeCenter) -> Void
    ) -> View {
        JobsThemeCenter.shared.bind(view, slot: slot) { object, center in
            guard let view = object as? View else {
                return
            }
            apply(view, center)
        }
        return view
    }

    static func renderView() -> JobsAsyncUIKitRenderView {
        return bind(JobsAsyncUIKitControls.renderView(), slot: "asyncDemo.placeholder") { view, center in
            view.byPlaceholderColor(center.resolvedColor(.backgroundSecondary))
        }
    }
}
