//
//  JobsAsyncUIKitUICalendarViewExample.swift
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
    func showCalendar() {
        if #available(iOS 16.0, *) {
            let now = Date()
            let calendar = JobsAsyncUIKitControls.calendarView()
                .byCalendar(.current, locale: .current)
                .byAvailableDateRange(DateInterval(start: now.addingTimeInterval(-30 * 86_400),
                                                   end: now.addingTimeInterval(60 * 86_400)))
                .bySelectionBehavior(UICalendarSelectionSingleDate(delegate: self))
            mount(calendar)
            showOutput("选择日期")
        } else {
            showAvailability("iOS 16+")
        }
    }
}

@available(iOS 16.0, *)
private extension UICalendarView {
    func byCalendar(_ calendar: Calendar, locale: Locale) -> Self {
        self.calendar = calendar
        self.locale = locale
        return self
    }

    func byAvailableDateRange(_ range: DateInterval) -> Self {
        availableDateRange = range
        return self
    }

    func bySelectionBehavior(_ selection: UICalendarSelection) -> Self {
        selectionBehavior = selection
        return self
    }
}
