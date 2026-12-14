//
//  JobsAsyncUIKitUIPickerViewExample.swift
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

extension JobsAsyncUIKitInputControlVC: UIPickerViewDataSource, UIPickerViewDelegate {
    func showPicker() {
        let picker = JobsAsyncUIKitControls.pickerView()
            .byDataSource(self as UIPickerViewDataSource?)
            .byDelegate(self as UIPickerViewDelegate?)
            .bySelectRow(1, inComponent: 0, animated: false)
        mount(picker, height: 174)
        showOutput("期间：本周")
    }

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return options.count
    }

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return options[row]
    }

    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        showOutput("期间：\(options[row])")
    }
}
