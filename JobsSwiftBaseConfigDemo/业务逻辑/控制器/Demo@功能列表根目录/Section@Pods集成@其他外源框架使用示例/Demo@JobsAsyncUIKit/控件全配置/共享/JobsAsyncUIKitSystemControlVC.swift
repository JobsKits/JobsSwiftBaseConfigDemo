//
//  JobsAsyncUIKitSystemControlVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

class JobsAsyncUIKitSystemControlVC: JobsAsyncUIKitControlExampleVC {
    static func make(control: JobsAsyncUIKitCatalogControl) -> JobsAsyncUIKitControlExampleVC {
        switch control {
        /// UINavigationBar 的独立示例。
        case .navigationBar:
            return JobsAsyncUIKitUINavigationBarExampleVC(control: control)
        /// UITabBar 的独立示例。
        case .tabBar:
            return JobsAsyncUIKitUITabBarExampleVC(control: control)
        /// UIToolbar 的独立示例。
        case .toolbar:
            return JobsAsyncUIKitUIToolbarExampleVC(control: control)
        /// UIBarButtonItem 的独立示例。
        case .barButton:
            return JobsAsyncUIKitUIBarButtonItemExampleVC(control: control)
        /// UITabBarItem 的独立示例。
        case .tabBarItem:
            return JobsAsyncUIKitUITabBarItemExampleVC(control: control)
        /// UISearchController 的独立示例。
        case .searchController:
            return JobsAsyncUIKitUISearchControllerExampleVC(control: control)
        /// UIAlertController 的独立示例。
        case .alert:
            return JobsAsyncUIKitUIAlertControllerExampleVC(control: control)
        /// UIActivityViewController 的独立示例。
        case .activityController:
            return JobsAsyncUIKitUIActivityViewControllerExampleVC(control: control)
        /// UIColorPickerViewController 的独立示例。
        case .colorPicker:
            return JobsAsyncUIKitUIColorPickerViewControllerExampleVC(control: control)
        /// UIFontPickerViewController 的独立示例。
        case .fontPicker:
            return JobsAsyncUIKitUIFontPickerViewControllerExampleVC(control: control)
        /// UIImagePickerController 的独立示例。
        case .imagePicker:
            return JobsAsyncUIKitUIImagePickerControllerExampleVC(control: control)
        /// UIDocumentPickerViewController 的独立示例。
        case .documentPicker:
            return JobsAsyncUIKitUIDocumentPickerViewControllerExampleVC(control: control)
        /// 目录只向此入口派发系统条栏和面板。
        default:
            return JobsAsyncUIKitControlExampleVC(control: control)
        }
    }

    func mountAction(_ title: String, action: @escaping (UIButton) -> Void) {
        mount(JobsAsyncUIKitControls.button()
            .byTitle(title)
            .byAccessibilityIdentifier("jobs.asyncUIKit.controls.example.action")
            .onTap(action), height: 44)
    }
}
