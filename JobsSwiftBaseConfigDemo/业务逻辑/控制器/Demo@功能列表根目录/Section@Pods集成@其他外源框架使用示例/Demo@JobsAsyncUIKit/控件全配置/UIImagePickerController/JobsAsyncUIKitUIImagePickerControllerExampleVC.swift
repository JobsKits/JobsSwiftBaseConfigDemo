//
//  JobsAsyncUIKitUIImagePickerControllerExampleVC.swift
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

final class JobsAsyncUIKitUIImagePickerControllerExampleVC: JobsAsyncUIKitSystemControlVC, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    override func viewDidLoad() {
        super.viewDidLoad()
        mountImagePicker()
    }

    private func mountImagePicker() {
        mountAction("打开系统相册") { [weak self] _ in
            guard let self else {
                return
            }
            guard UIImagePickerController.isSourceTypeAvailable(.photoLibrary) else {
                showOutput("当前设备的相册不可用")
                return
            }
            let picker = JobsAsyncUIKitControls.imagePicker()
                .bySourceType(.photoLibrary)
                .byMediaTypes([UTType.image.identifier])
                .byAllowsEditing(false)
                .byDelegate(self as UIImagePickerControllerDelegate & UINavigationControllerDelegate)
                .byModalPresentationStyle(.formSheet)
            present(picker, animated: true)
        }
    }

    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
        if let image = info[.originalImage] as? UIImage {
            showOutput("已选择图片 \(Int(image.size.width)) × \(Int(image.size.height))")
        }
        picker.dismiss(animated: true)
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
    }
}
