//
//  JobsAsyncUIKitUIBackgroundExtensionViewExample.swift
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
    func showExtendedBackground() {
        if #available(iOS 26.0, *) {
            let image = JobsAsyncUIKitControls.imageView()
                .byImage(UIImage(data: AsyncMomentsContent.image(at: 1)))
                .byContentMode(.scaleAspectFill)
                .byClipsToBounds()
            let extensionView = JobsAsyncUIKitControls.backgroundExtensionView()
                .byContentView(image, automaticallyPlaced: false)
            image.snp.makeConstraints { make in
                make.center.equalToSuperview()
                make.width.equalToSuperview().multipliedBy(0.62)
                make.height.equalToSuperview().multipliedBy(0.65)
            }
            mount(extensionView, height: 220)
        } else {
            showAvailability("iOS 26+")
        }
    }
}

@available(iOS 26.0, *)
private extension UIBackgroundExtensionView {
    func byContentView(_ view: UIView, automaticallyPlaced: Bool) -> Self {
        automaticallyPlacesContentView = automaticallyPlaced
        contentView = view
        return self
    }
}
