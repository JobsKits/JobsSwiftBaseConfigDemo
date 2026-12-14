//
//  JobsAsyncUIKitUIDatePickerExample.swift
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

extension JobsAsyncUIKitInputControlVC {
    func showDatePicker() {
        let today = Date()
        let picker = JobsAsyncUIKitControls.datePicker()
            .byDatePickerMode(.dateAndTime)
            .byPreferredDatePickerStyle(.compact)
            .byCalendar(.current)
            .byLocale(.current)
            .byTimeZone(.current)
            .byMinimumDate(today.addingTimeInterval(-86_400))
            .byMaximumDate(today.addingTimeInterval(7 * 86_400))
            .byMinuteInterval(5)
            .byDate(today)
            .onJobsChange { [weak self] (picker: UIDatePicker) in
                self?.showOutput(picker.date.formatted(date: .abbreviated, time: .shortened))
            }
        mount(picker)
        showOutput(today.formatted(date: .abbreviated, time: .shortened))
    }
}
