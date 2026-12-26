//
//  JobsAsyncUIKitSnapshot.swift
//  JobsAsyncUIKit
//  Created by Jobs on 2026年12月3日，星期四.
//

import UIKit
import CoreText

struct RenderGeometry: Equatable, Sendable {
    let pixelWidth: Int
    let pixelHeight: Int
    let scale: CGFloat

    init?(size: CGSize, scale: CGFloat) {
        guard size.width.isFinite,
              size.height.isFinite,
              scale.isFinite,
              scale > 0,
              size.width > 0,
              size.height > 0 else {
            return nil
        }

        let width = ceil(size.width * scale)
        let height = ceil(size.height * scale)
        guard width <= 8_192,
              height <= 8_192,
              width * height <= 16_777_216 else {
            return nil
        }

        pixelWidth = Int(width)
        pixelHeight = Int(height)
        self.scale = scale
    }

    var rect: CGRect {
        CGRect(x: 0, y: 0, width: CGFloat(pixelWidth) / scale, height: CGFloat(pixelHeight) / scale)
    }
}

struct RenderText: Sendable {
    // Core Text 字体不可变，可跨线程共享。桥接保留系统字体实例及其字重。
    struct Font: @unchecked Sendable {
        let value: CTFont
    }

    struct Run: Sendable {
        let range: NSRange
        let font: Font
        let color: CGColor
    }

    let string: String
    let runs: [Run]
    let fallbackFont: Font
    let fallbackColor: CGColor
    let alignment: CTTextAlignment
    let writingDirection: CTWritingDirection
    let lineBreakMode: NSLineBreakMode
    let numberOfLines: Int
    let insets: UIEdgeInsets

    @MainActor
    init(spec: JobsAsyncUIKitText, traits: UITraitCollection, direction: UIUserInterfaceLayoutDirection) {
        let metrics = UIFontMetrics(forTextStyle: spec.textStyle)
        func resolveFont(_ font: UIFont) -> Font {
            let base = font as CTFont
            guard spec.adjustsFontForContentSizeCategory else {
                return Font(value: base)
            }
            let size = metrics.scaledValue(for: CTFontGetSize(base), compatibleWith: traits)
            return Font(value: CTFontCreateCopyWithAttributes(base, size, nil, nil))
        }

        let baseFont = resolveFont(spec.font)
        let baseColor = spec.color.resolvedColor(with: traits).cgColor
        var resolvedRuns: [Run] = []
        if let attributedText = spec.attributedText {
            attributedText.enumerateAttributes(in: NSRange(location: 0, length: attributedText.length)) {
                attributes, range, _ in
                let font = (attributes[.font] as? UIFont).map(resolveFont) ?? baseFont
                let color = (attributes[.foregroundColor] as? UIColor)?.resolvedColor(with: traits).cgColor ?? baseColor
                resolvedRuns.append(Run(range: range, font: font, color: color))
            }
        }
        string = spec.attributedText?.string ?? spec.text
        runs = resolvedRuns
        fallbackFont = baseFont
        fallbackColor = baseColor
        switch spec.alignment {
        case .left:
            alignment = .left
        case .right:
            alignment = .right
        case .center:
            alignment = .center
        case .justified:
            alignment = .justified
        default:
            alignment = .natural
        }
        writingDirection = direction == .rightToLeft ? .rightToLeft : .leftToRight
        numberOfLines = max(0, spec.numberOfLines)
        lineBreakMode = spec.lineBreakMode
        insets = spec.insets
    }

    func makeAttributedString() -> NSAttributedString {
        var alignment = alignment
        var direction = writingDirection
        var wrapping: CTLineBreakMode = .byWordWrapping
        switch lineBreakMode {
        case .byClipping:
            wrapping = .byClipping
        case .byCharWrapping:
            wrapping = .byCharWrapping
        default:
            break
        }

        let paragraph = withUnsafePointer(to: &alignment) { alignmentPointer in
            withUnsafePointer(to: &direction) { directionPointer in
                withUnsafePointer(to: &wrapping) { wrappingPointer in
                    CTParagraphStyleCreate([CTParagraphStyleSetting(spec: .alignment,
                                                                    valueSize: MemoryLayout<CTTextAlignment>.size,
                                                                    value: alignmentPointer),
                                            CTParagraphStyleSetting(spec: .baseWritingDirection,
                                                                    valueSize: MemoryLayout<CTWritingDirection>.size,
                                                                    value: directionPointer),
                                            CTParagraphStyleSetting(spec: .lineBreakMode,
                                                                    valueSize: MemoryLayout<CTLineBreakMode>.size,
                                                                    value: wrappingPointer),], 3)
                }
            }
        }

        let fontKey = NSAttributedString.Key(kCTFontAttributeName as String)
        let colorKey = NSAttributedString.Key(kCTForegroundColorAttributeName as String)
        let text = NSMutableAttributedString(string: string, attributes: [
            fontKey: fallbackFont.value,
            colorKey: fallbackColor,
            NSAttributedString.Key(kCTParagraphStyleAttributeName as String): paragraph,
        ])
        for run in runs {
            text.addAttributes([fontKey: run.font.value, colorKey: run.color], range: run.range)
        }
        return text
    }
}

struct RenderShape: Sendable {
    enum PathCommand: Sendable {
        case move(CGPoint)
        case line(CGPoint)
        case quadratic(control: CGPoint, end: CGPoint)
        case cubic(first: CGPoint, second: CGPoint, end: CGPoint)
        case close
    }

    let fillColor: CGColor
    let gradientEndColor: CGColor?
    let strokeColor: CGColor
    let lineWidth: CGFloat
    let cornerRadius: CGFloat
    let path: [PathCommand]?

    @MainActor
    init(spec: JobsAsyncUIKitShape, traits: UITraitCollection) {
        fillColor = spec.fillColor.resolvedColor(with: traits).cgColor
        gradientEndColor = spec.gradientEndColor?.resolvedColor(with: traits).cgColor
        strokeColor = spec.strokeColor.resolvedColor(with: traits).cgColor
        lineWidth = max(0, spec.lineWidth)
        cornerRadius = max(0, spec.cornerRadius)
        if let source = spec.path {
            var commands: [PathCommand] = []
            source.applyWithBlock { elementPointer in
                let element = elementPointer.pointee
                switch element.type {
                case .moveToPoint:
                    commands.append(.move(element.points[0]))
                case .addLineToPoint:
                    commands.append(.line(element.points[0]))
                case .addQuadCurveToPoint:
                    commands.append(.quadratic(control: element.points[0], end: element.points[1]))
                case .addCurveToPoint:
                    commands.append(.cubic(first: element.points[0], second: element.points[1], end: element.points[2]))
                case .closeSubpath:
                    commands.append(.close)
                @unknown default:
                    break
                }
            }
            path = commands
        } else {
            path = nil
        }
    }
}

enum RenderContent: Sendable {
    case text(RenderText)
    case image(Data, JobsAsyncUIKitImageMode, Bool)
    case shape(RenderShape)
}
