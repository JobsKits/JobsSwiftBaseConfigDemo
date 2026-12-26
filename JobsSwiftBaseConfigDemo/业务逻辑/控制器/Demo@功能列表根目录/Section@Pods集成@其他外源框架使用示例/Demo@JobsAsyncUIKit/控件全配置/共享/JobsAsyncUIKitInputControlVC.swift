//
//  JobsAsyncUIKitInputControlVC.swift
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

final class JobsAsyncUIKitInputControlVC: JobsAsyncUIKitControlExampleVC {
    let options = ["当天",
                   "本周",
                   "本月"]

    override func viewDidLoad() {
        super.viewDidLoad()
        switch control {
        case .control:
            showControl()
        case .button:
            showButton()
        case .toggle:
            showSwitch()
        case .slider:
            showSlider()
        case .stepper:
            showStepper()
        case .segment:
            showSegment()
        case .textField:
            showTextField()
        case .textView:
            showTextView()
        case .searchBar:
            showSearchBar()
        case .picker:
            showPicker()
        case .datePicker:
            showDatePicker()
        case .colorWell:
            showColorWell()
        case .calendar:
            showCalendar()
        case .paste:
            showPasteControl()
        case .inputView:
            showCustomInput()
        default:
            break
        }
    }

    func makeTextField(_ placeholder: String) -> UITextField {
        return JobsAsyncUIKitControls.textField()
            .byPlaceholder(placeholder)
            .byBorderStyle(.roundedRect)
            .byFont(JobsFont.preferredFont(forTextStyle: .body))
            .byTextColor(JobsCor.label)
            .byAutocorrectionType(.no)
            .byAutocapitalizationType(.none)
            .byClearButtonMode(.whileEditing)
            .byReturnKeyType(.done)
            .byEnablesReturnKeyAutomatically(true)
            .onJobsEvent(.editingChanged) { [weak self] (field: UITextField) in
                self?.showOutput("字数：\(field.text?.count ?? 0)")
            }
            .onJobsEvent(.editingDidEndOnExit) { (field: UITextField) in
                field.resignFirstResponder()
            }
    }
}
