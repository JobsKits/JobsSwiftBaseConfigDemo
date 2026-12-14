//
//  JXSegmentedIndicatorDoubleLineView.swift
//  JobsBy3rdTools
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif

#if canImport(JXSegmentedView)
import JXSegmentedView  // 分页分段控件
// MARK: - DoubleLine
extension JXSegmentedIndicatorDoubleLineView {

    /// 双线指示器：最细时的线宽比例（0~1）
    @discardableResult
    public func byMinLineWidthPercent(_ v: CGFloat) -> Self {
        minLineWidthPercent = v
        return self
    }
}
#endif
