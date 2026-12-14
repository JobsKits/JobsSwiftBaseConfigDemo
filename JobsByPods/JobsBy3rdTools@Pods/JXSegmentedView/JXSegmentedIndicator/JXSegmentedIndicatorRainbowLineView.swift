//
//  JXSegmentedIndicatorRainbowLineView.swift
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
// MARK: - RainbowLine
extension JXSegmentedIndicatorRainbowLineView {

    @discardableResult
    public func byIndicatorColors(_ v: [UIColor]) -> Self {
        indicatorColors = v
        return self
    }
}
#endif
