//
//  JobsAsyncUIKitUIActivityViewControllerExampleVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitUIActivityViewControllerExampleVC: JobsAsyncUIKitSystemControlVC {
    override func viewDidLoad() {
        super.viewDidLoad()
        mountShareSheet()
    }

    private func mountShareSheet() {
        mountAction("分享示例文字") { [weak self] button in
            let sheet = JobsAsyncUIKitControls.shareSheet(items: ["JobsAsyncUIKit"])
                .byPopoverSource(button)
                .byCompletionWithItemsHandler { [weak self] _, finished, _, _ in
                    Task { @MainActor in
                        self?.showOutput(finished ? "已分享" : "已关闭分享面板")
                    }
                }
            self?.present(sheet, animated: true)
        }
    }
}

private extension UIActivityViewController {
    func byPopoverSource(_ view: UIView) -> Self {
        popoverPresentationController?.bySourceView(view)
            .bySourceRect(view.bounds)
        return self
    }

    func byCompletionWithItemsHandler(_ handler: @escaping CompletionWithItemsHandler) -> Self {
        completionWithItemsHandler = handler
        return self
    }
}
