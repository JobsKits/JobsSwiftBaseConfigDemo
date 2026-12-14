//
//  JobsAsyncUIKitUIColorPickerViewControllerExampleVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitUIColorPickerViewControllerExampleVC: JobsAsyncUIKitSystemControlVC, UIColorPickerViewControllerDelegate {
    override func viewDidLoad() {
        super.viewDidLoad()
        mountColorPicker()
    }

    private func mountColorPicker() {
        mountAction("选择颜色") { [weak self] _ in
            guard let self else {
                return
            }
            let picker = JobsAsyncUIKitControls.colorPicker()
                .byColor(JobsCor.systemBlue, supportsAlpha: true, delegate: self)
            present(picker, animated: true)
        }
    }

    func colorPickerViewController(_ viewController: UIColorPickerViewController, didSelect color: UIColor, continuously: Bool) {
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0
        if color.getRed(&red, green: &green, blue: &blue, alpha: &alpha) {
            showOutput(String(format: "RGBA %.2f · %.2f · %.2f · %.2f", red, green, blue, alpha))
        }
    }
}

private extension UIColorPickerViewController {
    func byColor(_ color: UIColor, supportsAlpha: Bool, delegate: UIColorPickerViewControllerDelegate) -> Self {
        selectedColor = color
        self.supportsAlpha = supportsAlpha
        self.delegate = delegate
        return self
    }
}
