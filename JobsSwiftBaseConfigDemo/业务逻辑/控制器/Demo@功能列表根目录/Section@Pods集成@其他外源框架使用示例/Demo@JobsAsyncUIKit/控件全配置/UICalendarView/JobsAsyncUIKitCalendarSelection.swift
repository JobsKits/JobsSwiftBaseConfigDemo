//
//  JobsAsyncUIKitCalendarSelection.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit

@available(iOS 16.0, *)
extension JobsAsyncUIKitInputControlVC: UICalendarSelectionSingleDateDelegate {
    func dateSelection(_ selection: UICalendarSelectionSingleDate, didSelectDate dateComponents: DateComponents?) {
        if let date = dateComponents?.date {
            showOutput(date.formatted(date: .long, time: .omitted))
        } else {
            showOutput("选择日期")
        }
    }
}
