//
//  HUDHelper.swift
//  JobsBy3rdTools
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftBaseTools    // 基础工具封装
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class HUDHelper {

    static let shared = HUDHelper()
    private var hudWindow: UIWindow?

    private init() {}

    func show(_ message: String,
              duration: TimeInterval = 2.0) {
        guard let window = jobsGetMainWindow() else {
            return
        }
        let label = UILabel
            .jobsMake { _ in }
            .byText(message)
            .byTextColor(JobsCor.white)
            .byFont(.systemFont(ofSize: 15))
            .byTextAlignment(.center)
            .byBackgroundColor(UIColor(white: 0,
                                       alpha: 0.8))
            .byCornerRadius(10)
            .byNumberOfLines(0)
            .byAlpha(0)
        let padding: CGFloat = 20
        let maxSize = CGSize(width: window.frame.width - 2 * padding,
                             height: window.frame.height)
        var size = label.sizeThatFits(maxSize)
        size.width += 2 * padding
        size.height += 2 * padding
        label.byFrame(CGRect(x: (window.frame.width - size.width) / 2,
                             y: (window.frame.height - size.height) / 2,
                             width: size.width,
                             height: size.height))
        label.byAddTo(window)
        UIView.animate(withDuration: 0.3,
                       animations: {
            label.byAlpha(1)
        }) { _ in
            UIView.animate(withDuration: 0.3,
                           delay: duration,
                           options: [],
                           animations: {
                label.byAlpha(0)
            }) { _ in
                label.removeFromSuperview()
            }
        }
    }
}
