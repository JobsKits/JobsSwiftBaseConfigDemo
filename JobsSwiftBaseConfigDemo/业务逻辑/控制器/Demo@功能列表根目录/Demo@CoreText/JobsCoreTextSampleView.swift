//
//  JobsCoreTextSampleView.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月24日，星期二.
//

import UIKit
import CoreText
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsCoreTextSampleView: UIView {

    private let padding: CGFloat = 18
    private let iconSide: CGFloat = 22
    private var includesAttachment = false
    private var narrowColumn = false
    private var drawsBaselines = false
    private var measuredWidth: CGFloat = 0

    func show(attachment: Bool, narrowColumn: Bool, baselines: Bool) {
        includesAttachment = attachment
        self.narrowColumn = narrowColumn
        drawsBaselines = baselines
        isAccessibilityElement = true
        accessibilityLabel = "排版预览".tr
        accessibilityValue = sampleText
        invalidateIntrinsicContentSize()
        setNeedsDisplay()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        if measuredWidth != bounds.width {
            measuredWidth = bounds.width
            invalidateIntrinsicContentSize()
            setNeedsDisplay()
        }
    }

    override var intrinsicContentSize: CGSize {
        let framesetter = CTFramesetterCreateWithAttributedString(exampleText)
        let size = CTFramesetterSuggestFrameSizeWithConstraints(framesetter, CFRange(location: 0, length: 0),
                                                                nil, CGSize(width: columnWidth, height: .greatestFiniteMagnitude), nil)
        return CGSize(width: UIView.noIntrinsicMetric, height: max(154, ceil(size.height) + padding * 2 + 8))
    }

    private var columnWidth: CGFloat {
        let viewWidth = measuredWidth > 0 ? measuredWidth : 320
        let width = max(1, viewWidth - padding * 2)
        return narrowColumn ? width * 0.64 : width
    }

    private var sampleText: String {
        return includesAttachment
            ? "图标与文字共享同一条基线。缩窄栏宽，留意 Core Text 如何让图片和文字一起换行。".tr
            : "当绘制区域变窄，Core Text 会重新选择换行位置。同一段文字的字体不变，行数和基线却会随栏宽改变。".tr
    }

    private var exampleText: NSAttributedString {
        let font = UIFontMetrics.default.scaledFont(for: .systemFont(ofSize: 17))
        let color = JobsThemeCenter.shared.resolvedColor(.textPrimary)
        let paragraph = NSMutableParagraphStyle()
        paragraph.lineSpacing = 6
        let text = NSMutableAttributedString(string: sampleText, attributes: [
            .font: font,
            .paragraphStyle: paragraph,
            NSAttributedString.Key(kCTForegroundColorAttributeName as String): color.cgColor
        ])
        if includesAttachment {
            var callbacks = CTRunDelegateCallbacks(
                version: kCTRunDelegateVersion1,
                dealloc: { _ in },
                getAscent: { _ in 22 },
                getDescent: { _ in 0 },
                getWidth: { _ in 28 }
            )
            if let delegate = CTRunDelegateCreate(&callbacks, nil) {
                let placeholder = NSAttributedString(string: "\u{FFFC}", attributes: [
                    NSAttributedString.Key(kCTRunDelegateAttributeName as String): delegate
                ])
                text.insert(placeholder, at: 0)
            }
        }
        return text
    }

    override func draw(_ rect: CGRect) {
        super.draw(rect)
        guard let context = UIGraphicsGetCurrentContext(), bounds.height > padding * 2 else {
            return
        }

        let height = bounds.height
        let area = CGRect(x: padding, y: padding, width: columnWidth, height: height - padding * 2)
        let framesetter = CTFramesetterCreateWithAttributedString(exampleText)
        let frame = CTFramesetterCreateFrame(framesetter, CFRange(location: 0, length: 0), CGPath(rect: area, transform: nil), nil)
        let accent = UIColor(hex: JobsThemeCenter.shared.isDarkMode ? "#77D8C4" : "#0D6259") ?? .systemTeal
        context.saveGState()
        context.textMatrix = .identity
        context.translateBy(x: 0, y: height)
        context.scaleBy(x: 1, y: -1)
        context.setStrokeColor(accent.withAlphaComponent(0.52).cgColor)
        context.setLineWidth(1 / max(1, contentScaleFactor))
        context.stroke(area.insetBy(dx: -4, dy: -4))
        var imageFrame: CGRect?
        let lines = CTFrameGetLines(frame) as? [CTLine] ?? []
        for (index, line) in lines.enumerated() {
            var origin = CGPoint.zero
            CTFrameGetLineOrigins(frame, CFRange(location: index, length: 1), &origin)
            let baseline = origin.y + area.minY
            if drawsBaselines {
                context.setLineDash(phase: 0, lengths: [3,
                                                        3])
                context.move(to: CGPoint(x: area.minX, y: baseline))
                context.addLine(to: CGPoint(x: area.maxX, y: baseline))
                context.strokePath()
            }
            if includesAttachment && imageFrame == nil {
                imageFrame = attachmentFrame(line: line,
                                             origin: origin,
                                             area: area,
                                             baseline: baseline,
                                             height: height)
            }
        }
        context.setLineDash(phase: 0, lengths: [])
        CTFrameDraw(frame, context)
        context.restoreGState()

        if let imageFrame {
            UIImage(systemName: "photo.fill")?.withTintColor(accent, renderingMode: .alwaysOriginal).draw(in: imageFrame)
        }
    }

    private func attachmentFrame(line: CTLine,
                                 origin: CGPoint,
                                 area: CGRect,
                                 baseline: CGFloat,
                                 height: CGFloat) -> CGRect? {
        let runs = CTLineGetGlyphRuns(line) as? [CTRun] ?? []
        for run in runs {
            let attributes = CTRunGetAttributes(run) as NSDictionary
            if attributes[kCTRunDelegateAttributeName as String] != nil {
                let offset = CTLineGetOffsetForStringIndex(line, CTRunGetStringRange(run).location, nil)
                return CGRect(x: origin.x + area.minX + offset,
                              y: height - baseline - iconSide,
                              width: iconSide,
                              height: iconSide)
            }
        }
        return nil
    }
}
