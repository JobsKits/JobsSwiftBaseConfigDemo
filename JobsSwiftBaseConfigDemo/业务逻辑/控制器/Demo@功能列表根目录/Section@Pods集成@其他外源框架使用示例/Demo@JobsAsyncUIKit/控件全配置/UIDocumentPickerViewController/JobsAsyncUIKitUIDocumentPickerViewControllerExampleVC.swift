//
//  JobsAsyncUIKitUIDocumentPickerViewControllerExampleVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import UniformTypeIdentifiers
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitUIDocumentPickerViewControllerExampleVC: JobsAsyncUIKitSystemControlVC, UIDocumentPickerDelegate {
    override func viewDidLoad() {
        super.viewDidLoad()
        mountDocumentPicker()
    }

    private func mountDocumentPicker() {
        mountAction("打开文件选择器") { [weak self] _ in
            guard let self else {
                return
            }
            let picker = JobsAsyncUIKitControls.documentPicker(types: [.item], asCopy: true)
                .byAllowsMultipleSelection(false)
                .byDelegate(self)
            present(picker, animated: true)
        }
    }

    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        if let url = urls.first {
            showOutput("已选择：\(url.lastPathComponent)")
        }
    }
}
