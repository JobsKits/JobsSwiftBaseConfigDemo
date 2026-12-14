//
//  JobsAsyncUIKitUIContentUnavailableViewExample.swift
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
    func showUnavailable() {
        if #available(iOS 17.0, *) {
            let config = UIContentUnavailableConfiguration.empty()
                .byContent(title: "暂无记录", subtitle: "连接数据后，记录会出现在这里。", image: "tray".sysImg)
            mount(JobsAsyncUIKitControls.contentUnavailableView(configuration: config), height: 280)
        } else {
            showAvailability("iOS 17+")
        }
    }
}

@available(iOS 17.0, *)
private extension UIContentUnavailableConfiguration {
    func byContent(title: String, subtitle: String, image: UIImage?) -> Self {
        var configuration = self
        configuration.text = title
        configuration.secondaryText = subtitle
        configuration.image = image
        return configuration
    }
}
