//
//  JobsAsyncUIKitUIFontPickerViewControllerExampleVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitUIFontPickerViewControllerExampleVC: JobsAsyncUIKitSystemControlVC, UIFontPickerViewControllerDelegate {
    override func viewDidLoad() {
        super.viewDidLoad()
        mountFontPicker()
    }

    private func mountFontPicker() {
        mountAction("选择字体") { [weak self] _ in
            guard let self else {
                return
            }
            let configuration = UIFontPickerViewController.Configuration()
                .byIncludeFaces(true)
            let picker = JobsAsyncUIKitControls.fontPicker(configuration: configuration)
                .byDelegate(self)
            present(picker, animated: true)
        }
    }

    func fontPickerViewControllerDidPickFont(_ viewController: UIFontPickerViewController) {
        if let font = viewController.selectedFontDescriptor {
            showOutput("已选择：\(font.postscriptName)")
        }
    }
}

private extension UIFontPickerViewController.Configuration {
    func byIncludeFaces(_ enabled: Bool) -> Self {
        includeFaces = enabled
        return self
    }
}

private extension UIFontPickerViewController {
    func byDelegate(_ delegate: UIFontPickerViewControllerDelegate) -> Self {
        self.delegate = delegate
        return self
    }
}
