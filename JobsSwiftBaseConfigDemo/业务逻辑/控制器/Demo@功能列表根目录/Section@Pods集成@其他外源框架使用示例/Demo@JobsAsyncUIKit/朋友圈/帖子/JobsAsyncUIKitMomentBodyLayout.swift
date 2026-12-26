//
//  JobsAsyncUIKitMomentBodyLayout.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import CoreText
import Foundation

struct JobsAsyncUIKitMomentBodyLayout: Sendable {
    struct Font: @unchecked Sendable {
        nonisolated let value: CTFont
    }

    let text: String
    let height: CGFloat
    let actionText: String?
    let actionFrame: CGRect?

    nonisolated static func make(text: String, font: Font, width: CGFloat, expanded: Bool) -> Self {
        let source = text.trimmingCharacters(in: .whitespacesAndNewlines)
        let original = makeFrame(text: source, font: font, width: width)
        let collapsedLineCount = 3
        let originalLines = lines(in: original.frame)
        guard originalLines.count > collapsedLineCount else {
            return result(text: source, action: nil, layout: original)
        }

        if expanded {
            let action = "收起"
            let fullText = source + "\u{00a0}" + action
            let inline = result(text: fullText, action: action, layout: makeFrame(text: fullText, font: font, width: width))
            if inline.actionFrame != nil {
                return inline
            }
            let wrapped = source + "\n" + action
            return result(text: wrapped, action: action, layout: makeFrame(text: wrapped, font: font, width: width))
        }

        let action = "显示"
        let lastLine = CTLineGetStringRange(originalLines[collapsedLineCount - 1])
        let sourceUTF16 = source.utf16
        let end = sourceUTF16.index(sourceUTF16.startIndex, offsetBy: lastLine.location + lastLine.length)
        // Core Text reports UTF-16 offsets. Removing Character values keeps emoji and combined glyphs intact.
        var prefix = String(source[..<end]).trimmingCharacters(in: .whitespacesAndNewlines)
        while !Task.isCancelled {
            let visible = prefix + "…\u{00a0}" + action
            let candidate = makeFrame(text: visible, font: font, width: width)
            let candidateLines = lines(in: candidate.frame)
            if prefix.isEmpty || (candidateLines.count <= collapsedLineCount
                && actionIsOnLastLine(visible, action: action, lastLine: candidateLines.last)) {
                return result(text: visible, action: action, layout: candidate)
            }
            prefix.removeLast()
        }
        return result(text: source, action: nil, layout: original)
    }

    nonisolated private static func makeFrame(text: String, font: Font, width: CGFloat) -> (frame: CTFrame, height: CGFloat) {
        var wrapping = CTLineBreakMode.byCharWrapping
        var direction = CTWritingDirection.leftToRight
        let paragraph = withUnsafePointer(to: &wrapping) { wrappingPointer in
            withUnsafePointer(to: &direction) { directionPointer in
                CTParagraphStyleCreate([CTParagraphStyleSetting(spec: .lineBreakMode,
                                                                valueSize: MemoryLayout<CTLineBreakMode>.size,
                                                                value: wrappingPointer),
                                        CTParagraphStyleSetting(spec: .baseWritingDirection,
                                                                valueSize: MemoryLayout<CTWritingDirection>.size,
                                                                value: directionPointer)], 2)
            }
        }
        let attributes = [
            NSAttributedString.Key(kCTFontAttributeName as String): font.value,
            NSAttributedString.Key(kCTParagraphStyleAttributeName as String): paragraph
        ] as [NSAttributedString.Key: Any]
        let attributed = NSAttributedString(string: text, attributes: attributes)
        let setter = CTFramesetterCreateWithAttributedString(attributed)
        let size = CTFramesetterSuggestFrameSizeWithConstraints(
            setter, CFRange(), nil, CGSize(width: width, height: .greatestFiniteMagnitude), nil
        )
        let height = ceil(size.height + CTFontGetAscent(font.value) + CTFontGetDescent(font.value))
        let path = CGPath(rect: CGRect(x: 0, y: 0, width: width, height: height), transform: nil)
        return (CTFramesetterCreateFrame(setter, CFRange(), path, nil), height)
    }

    nonisolated private static func result(text: String, action: String?, layout: (frame: CTFrame, height: CGFloat)) -> Self {
        let frameLines = lines(in: layout.frame)
        guard let line = frameLines.last else {
            return Self(text: text, height: 1, actionText: nil, actionFrame: nil)
        }
        var origin = CGPoint.zero
        CTFrameGetLineOrigins(layout.frame, CFRange(location: frameLines.count - 1, length: 1), &origin)
        var ascent: CGFloat = 0
        var descent: CGFloat = 0
        CTLineGetTypographicBounds(line, &ascent, &descent, nil)
        let baseline = layout.height - origin.y
        let height = ceil(baseline + descent + 2)
        guard let action, actionIsOnLastLine(text, action: action, lastLine: line) else {
            return Self(text: text, height: height, actionText: nil, actionFrame: nil)
        }
        let end = text.utf16.count
        let start = CTLineGetOffsetForStringIndex(line, end - action.utf16.count, nil)
        let finish = CTLineGetOffsetForStringIndex(line, end, nil)
        let frame = CGRect(x: origin.x + min(start, finish),
                           y: baseline - ascent,
                           width: abs(finish - start),
                           height: ascent + descent)
        return Self(text: text, height: height, actionText: action, actionFrame: frame)
    }

    nonisolated private static func lines(in frame: CTFrame) -> [CTLine] {
        CTFrameGetLines(frame) as? [CTLine] ?? []
    }

    nonisolated private static func actionIsOnLastLine(_ text: String, action: String, lastLine: CTLine?) -> Bool {
        guard let lastLine else {
            return false
        }
        let range = CTLineGetStringRange(lastLine)
        let end = text.utf16.count
        return range.location <= end - action.utf16.count && range.location + range.length >= end
    }
}
