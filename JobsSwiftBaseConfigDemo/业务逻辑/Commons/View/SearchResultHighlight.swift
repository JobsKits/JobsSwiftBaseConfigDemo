//
//  SearchResultHighlight.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月24日，星期二.
//  Copyright © 2026 Jobs. All rights reserved.
//

import UIKit
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftBaseDefines  // 基础常量与系统工具

enum SearchResultHighlight {

    static func attributedText(_ text: String,
                               matching keyword: String,
                               suffix: String = "",
                               attributes: [NSAttributedString.Key: Any] = [:]) -> NSAttributedString? {
        guard !keyword.isEmpty,
              let firstMatch = text.range(of: keyword, options: .caseInsensitive, locale: .current) else {
            return nil
        }

        let background = JobsThemeCenter.shared.isDarkMode
            ? UIColor(r: 97, g: 97, b: 97, a: 1)
            : UIColor(r: 146, g: 112, b: 0, a: 1)
        let highlightAttributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: JobsCor.white,
            .backgroundColor: background
        ]
        let result = NSMutableAttributedString(string: text + suffix, attributes: attributes)
        var match: Range<String.Index>? = firstMatch
        while let range = match {
            result.addAttributes(highlightAttributes, range: NSRange(range, in: text))
            match = text.range(of: keyword,
                               options: .caseInsensitive,
                               range: range.upperBound..<text.endIndex,
                               locale: .current)
        }
        return result
    }
}
