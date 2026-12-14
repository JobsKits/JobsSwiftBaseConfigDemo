//
//  JobsAsyncUIKitContent.swift
//  JobsAsyncUIKit
//  Created by Jobs on 2026年12月3日，星期四.
//

import UIKit

public enum JobsAsyncUIKitPriority: Sendable {
    case visible
    case prefetch
}

public enum JobsAsyncUIKitRenderState: Equatable, Sendable {
    case idle
    case pending
    case displayed
    case cancelled
    case failed
}

public enum JobsAsyncUIKitImageMode: Sendable {
    case aspectFit
    case aspectFill
    case stretch
}

public struct JobsAsyncUIKitText {
    public var text: String
    public var attributedText: NSAttributedString?
    public var font: UIFont
    public var color: UIColor
    public var alignment: NSTextAlignment
    public var lineBreakMode: NSLineBreakMode
    public var numberOfLines: Int
    public var insets: UIEdgeInsets
    /// 使用基础字号生成自适应快照。传入已随系统字号缩放的字体时设为 false。
    public var adjustsFontForContentSizeCategory: Bool
    public var textStyle: UIFont.TextStyle

    public init(text: String,
                attributedText: NSAttributedString? = nil,
                font: UIFont = .systemFont(ofSize: 17),
                color: UIColor = .label,
                alignment: NSTextAlignment = .natural,
                lineBreakMode: NSLineBreakMode = .byTruncatingTail,
                numberOfLines: Int = 0,
                insets: UIEdgeInsets = .zero,
                adjustsFontForContentSizeCategory: Bool = true,
                textStyle: UIFont.TextStyle = .body) {
        self.text = text
        self.attributedText = attributedText
        self.font = font
        self.color = color
        self.alignment = alignment
        self.lineBreakMode = lineBreakMode
        self.numberOfLines = numberOfLines
        self.insets = insets
        self.adjustsFontForContentSizeCategory = adjustsFontForContentSizeCategory
        self.textStyle = textStyle
    }
}

public struct JobsAsyncUIKitImage {
    public var data: Data
    public var mode: JobsAsyncUIKitImageMode
    public var allowsUpscaling: Bool

    public init(data: Data,
                mode: JobsAsyncUIKitImageMode = .aspectFill,
                allowsUpscaling: Bool = true) {
        self.data = data
        self.mode = mode
        self.allowsUpscaling = allowsUpscaling
    }
}

public struct JobsAsyncUIKitShape {
    public var fillColor: UIColor
    public var gradientEndColor: UIColor?
    public var strokeColor: UIColor
    public var lineWidth: CGFloat
    public var cornerRadius: CGFloat
    public var path: CGPath?

    /// 路径使用 UIKit 坐标和点单位。
    public init(fillColor: UIColor,
                gradientEndColor: UIColor? = nil,
                strokeColor: UIColor = .clear,
                lineWidth: CGFloat = 0,
                cornerRadius: CGFloat = 0,
                path: CGPath? = nil) {
        self.fillColor = fillColor
        self.gradientEndColor = gradientEndColor
        self.strokeColor = strokeColor
        self.lineWidth = lineWidth
        self.cornerRadius = cornerRadius
        self.path = path
    }
}

public enum JobsAsyncUIKitContent {
    case text(JobsAsyncUIKitText)
    case image(JobsAsyncUIKitImage)
    case shape(JobsAsyncUIKitShape)
}
