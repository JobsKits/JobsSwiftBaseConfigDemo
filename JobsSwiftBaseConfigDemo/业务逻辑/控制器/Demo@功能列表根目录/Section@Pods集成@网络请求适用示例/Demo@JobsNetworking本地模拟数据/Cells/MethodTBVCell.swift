//
//  MethodTBVCell.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class MethodTBVCell: UITableViewCell {

    @discardableResult
    func byData(_ item: MethodDemoItem) -> Self {
        byText("\(item.methodType.title) Demo")
            .bySecondaryText("\(item.path)\n\(item.subTitle)")
            .byTitleCor(JobsCor.label)
            .byDetailTitleCor(JobsCor.secondaryLabel)
            .byAccessoryType(.disclosureIndicator)
            .byBackgroundColor(JobsCor.secondarySystemGroupedBackground)
    }

    // TODO: The legacy class method has no table view context; use cellSizeByData(_:in:) for sizing.
    @available(*, deprecated, message: "Use cellSizeByData(_:in:) with the table view.")
    static func cellSizeByData(_ data: Any?) -> CGSize {
        return CGSize(width: JobsDisplay.bounds().width,
                      height: 88)
    }

    static func cellSizeByData(_ data: Any?,
                               in view: UIView) -> CGSize {
        return CGSize(width: view.bounds.width,
                      height: 88)
    }
}
