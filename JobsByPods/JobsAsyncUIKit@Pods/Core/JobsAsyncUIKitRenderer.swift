//
//  JobsAsyncUIKitRenderer.swift
//  JobsAsyncUIKit
//  Created by Jobs on 2026年12月3日，星期四.
//

import UIKit
import ImageIO
import CoreText
import Foundation
import CoreGraphics

protocol RenderCancellation: Sendable {
    var isCancelled: Bool { get }
    func cancel()
}

extension Operation: RenderCancellation {}

protocol RenderScheduling: Sendable {
    func submit(priority: JobsAsyncUIKitPriority,
                work: @escaping @Sendable (any RenderCancellation) -> Void) -> any RenderCancellation
}

final class RenderScheduler: Sendable {
    static let shared = RenderScheduler()

    private let visibleQueue = makeQueue(name: "visible", qos: .userInitiated, capacity: 2)
    private let prefetchQueue = makeQueue(name: "prefetch", qos: .utility, capacity: 1)

    private static func makeQueue(name: String, qos: QualityOfService, capacity: Int) -> OperationQueue {
        let queue = OperationQueue()
        queue.name = "JobsAsyncUIKit.\(name)"
        queue.qualityOfService = qos
        queue.maxConcurrentOperationCount = capacity
        return queue
    }
}

extension RenderScheduler: RenderScheduling {
    func submit(priority: JobsAsyncUIKitPriority,
                work: @escaping @Sendable (any RenderCancellation) -> Void) -> any RenderCancellation {
        let operation = BlockOperation()
        operation.addExecutionBlock { [weak operation] in
            guard let operation, !operation.isCancelled else {
                return
            }
            work(operation)
        }
        switch priority {
        case .visible:
            visibleQueue.addOperation(operation)
        case .prefetch:
            prefetchQueue.addOperation(operation)
        }
        return operation
    }
}

enum RenderPainter {
    static func measureText(_ spec: RenderText, maximumWidth: CGFloat, scale: CGFloat) -> CGSize? {
        let horizontalInsets = spec.insets.left + spec.insets.right
        let verticalInsets = spec.insets.top + spec.insets.bottom
        let contentWidth = maximumWidth - horizontalInsets
        guard maximumWidth.isFinite, contentWidth > 0, scale.isFinite, scale > 0 else {
            return nil
        }
        guard !spec.string.isEmpty else {
            return CGSize(width: max(0, horizontalInsets), height: max(0, verticalInsets))
        }

        let attributedText = spec.makeAttributedString()
        let setter = CTFramesetterCreateWithAttributedString(attributedText)
        let proposed = CTFramesetterSuggestFrameSizeWithConstraints(
            setter, CFRange(location: 0, length: 0), nil,
            CGSize(width: contentWidth, height: .greatestFiniteMagnitude), nil
        )
        var contentHeight = proposed.height
        if spec.numberOfLines > 0, contentHeight > 0 {
            let pathHeight = ceil(contentHeight) + 2
            let path = CGPath(rect: CGRect(x: 0, y: 0, width: contentWidth, height: pathHeight), transform: nil)
            let frame = CTFramesetterCreateFrame(setter, CFRange(location: 0, length: 0), path, nil)
            if let lines = CTFrameGetLines(frame) as? [CTLine], lines.count > spec.numberOfLines {
                let lastVisibleIndex = spec.numberOfLines - 1
                var origin = CGPoint.zero
                CTFrameGetLineOrigins(frame, CFRange(location: lastVisibleIndex, length: 1), &origin)
                var descent: CGFloat = 0
                CTLineGetTypographicBounds(lines[lastVisibleIndex], nil, &descent, nil)
                contentHeight = pathHeight - origin.y + descent
            }
        }
        return CGSize(width: min(maximumWidth, ceil((proposed.width + horizontalInsets) * scale) / scale),
                      height: ceil((contentHeight + verticalInsets) * scale) / scale)
    }

    static func makeImage(content: RenderContent,
                          geometry: RenderGeometry,
                          isCancelled: () -> Bool) -> CGImage? {
        guard !isCancelled(),
              let context = CGContext(data: nil,
                                      width: geometry.pixelWidth,
                                      height: geometry.pixelHeight,
                                      bitsPerComponent: 8,
                                      bytesPerRow: 0,
                                      space: CGColorSpace(name: CGColorSpace.sRGB) ?? CGColorSpaceCreateDeviceRGB(),
                                      bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else {
            return nil
        }

        context.scaleBy(x: geometry.scale, y: geometry.scale)
        switch content {
        case let .text(spec):
            drawText(spec, in: geometry.rect, context: context, isCancelled: isCancelled)
        case let .image(data, mode, allowsUpscaling):
            guard drawImage(data, mode: mode, allowsUpscaling: allowsUpscaling,
                            geometry: geometry, context: context, isCancelled: isCancelled) else {
                return nil
            }
        case let .shape(spec):
            drawShape(spec, in: geometry.rect, context: context)
        }
        return isCancelled() ? nil : context.makeImage()
    }

    private static func drawText(_ spec: RenderText,
                                 in rect: CGRect,
                                 context: CGContext,
                                 isCancelled: () -> Bool) {
        let textRect = CGRect(x: spec.insets.left,
                              y: spec.insets.bottom,
                              width: rect.width - spec.insets.left - spec.insets.right,
                              height: rect.height - spec.insets.top - spec.insets.bottom)
        guard textRect.width > 0, textRect.height > 0, !spec.string.isEmpty else {
            return
        }

        let text = spec.makeAttributedString()
        let setter = CTFramesetterCreateWithAttributedString(text)
        let path = CGPath(rect: textRect, transform: nil)
        let frame = CTFramesetterCreateFrame(setter, CFRange(location: 0, length: 0), path, nil)
        guard let lines = CTFrameGetLines(frame) as? [CTLine], !lines.isEmpty else {
            return
        }

        let lineCount = spec.numberOfLines == 0 ? lines.count : min(lines.count, spec.numberOfLines)
        var origins = Array(repeating: CGPoint.zero, count: lineCount)
        CTFrameGetLineOrigins(frame, CFRange(location: 0, length: lineCount), &origins)
        context.textMatrix = .identity
        context.clip(to: textRect)
        for index in 0..<lineCount {
            guard !isCancelled() else {
                return
            }
            let line = lines[index]
            let lineRange = CTLineGetStringRange(line)
            let hasRemainder = lineRange.location + lineRange.length < text.length
            var lineToDraw = line
            var origin = CGPoint(x: textRect.minX + origins[index].x, y: textRect.minY + origins[index].y)
            if index == lineCount - 1, hasRemainder,
               let truncated = truncatedLine(spec: spec, text: text, range: lineRange, width: textRect.width) {
                lineToDraw = truncated
                let offset = CTLineGetPenOffsetForFlush(truncated, flushFactor(spec), Double(textRect.width))
                origin.x = textRect.minX + offset
            }
            context.textPosition = origin
            CTLineDraw(lineToDraw, context)
        }
    }

    private static func flushFactor(_ spec: RenderText) -> CGFloat {
        switch spec.alignment {
        case .center:
            return 0.5
        case .right:
            return 1
        case .natural:
            return spec.writingDirection == .rightToLeft ? 1 : 0
        default:
            return 0
        }
    }

    private static func truncatedLine(spec: RenderText,
                                      text: NSAttributedString,
                                      range: CFRange,
                                      width: CGFloat) -> CTLine? {
        let truncation: CTLineTruncationType
        switch spec.lineBreakMode {
        case .byTruncatingHead:
            truncation = .start
        case .byTruncatingMiddle:
            truncation = .middle
        case .byTruncatingTail:
            truncation = .end
        default:
            return nil
        }
        let attributes = text.attributes(at: range.location, effectiveRange: nil)
        let ellipsis = NSAttributedString(string: "…", attributes: attributes)
        let token = CTLineCreateWithAttributedString(ellipsis)
        let candidate = NSMutableAttributedString(
            attributedString: text.attributedSubstring(from: NSRange(location: range.location,
                                                                    length: text.length - range.location))
        )
        let fullRange = NSRange(location: 0, length: candidate.length)
        candidate.mutableString.replaceOccurrences(of: "\n", with: " ", options: [], range: fullRange)
        let fullLine = CTLineCreateWithAttributedString(candidate)
        return CTLineCreateTruncatedLine(fullLine, Double(width), truncation, token) ?? token
    }

    private static func drawImage(_ data: Data,
                                  mode: JobsAsyncUIKitImageMode,
                                  allowsUpscaling: Bool,
                                  geometry: RenderGeometry,
                                  context: CGContext,
                                  isCancelled: () -> Bool) -> Bool {
        guard !isCancelled(),
              let source = CGImageSourceCreateWithData(data as CFData, [kCGImageSourceShouldCache: false] as CFDictionary),
              let properties = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [CFString: Any],
              let width = (properties[kCGImagePropertyPixelWidth] as? NSNumber)?.doubleValue,
              let height = (properties[kCGImagePropertyPixelHeight] as? NSNumber)?.doubleValue,
              width > 0, height > 0 else {
            return false
        }

        let orientation = (properties[kCGImagePropertyOrientation] as? NSNumber)?.intValue ?? 1
        let rotated = (5...8).contains(orientation)
        let sourceWidth = rotated ? height : width
        let sourceHeight = rotated ? width : height
        let widthRatio = Double(geometry.pixelWidth) / sourceWidth
        let heightRatio = Double(geometry.pixelHeight) / sourceHeight
        let downsampleRatio: Double
        switch mode {
        case .aspectFit:
            downsampleRatio = min(widthRatio, heightRatio)
        case .aspectFill, .stretch:
            downsampleRatio = max(widthRatio, heightRatio)
        }

        let largestSourceDimension = max(sourceWidth, sourceHeight)
        let maxDimension = Int(min(4_096, max(1, ceil(largestSourceDimension * min(1, downsampleRatio)))))
        let options: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceThumbnailMaxPixelSize: maxDimension,
            kCGImageSourceShouldCacheImmediately: true,
        ]
        guard !isCancelled(),
              let image = CGImageSourceCreateThumbnailAtIndex(source, 0, options as CFDictionary),
              !isCancelled() else {
            return false
        }

        var targetWidth = Double(geometry.pixelWidth)
        var targetHeight = Double(geometry.pixelHeight)
        switch mode {
        case .aspectFit, .aspectFill:
            let factor = allowsUpscaling ? downsampleRatio : min(1, downsampleRatio)
            targetWidth = sourceWidth * factor
            targetHeight = sourceHeight * factor
        case .stretch:
            if !allowsUpscaling {
                targetWidth = min(targetWidth, sourceWidth)
                targetHeight = min(targetHeight, sourceHeight)
            }
        }

        let displayWidth = CGFloat(targetWidth) / geometry.scale
        let displayHeight = CGFloat(targetHeight) / geometry.scale
        let box = geometry.rect
        context.interpolationQuality = .high
        context.draw(image, in: CGRect(x: box.midX - displayWidth / 2,
                                        y: box.midY - displayHeight / 2,
                                        width: displayWidth,
                                        height: displayHeight))
        return true
    }

    private static func drawShape(_ spec: RenderShape, in rect: CGRect, context: CGContext) {
        let lineWidth = min(spec.lineWidth, min(rect.width, rect.height) / 2)
        let inset = rect.insetBy(dx: lineWidth / 2, dy: lineWidth / 2)
        let radius = min(spec.cornerRadius, min(inset.width, inset.height) / 2)
        let path = spec.path.map(makePath) ?? CGPath(roundedRect: inset, cornerWidth: radius, cornerHeight: radius, transform: nil)
        context.translateBy(x: 0, y: rect.height)
        context.scaleBy(x: 1, y: -1)
        context.addPath(path)
        if let endColor = spec.gradientEndColor,
           let gradient = CGGradient(colorsSpace: CGColorSpace(name: CGColorSpace.sRGB),
                                     colors: [spec.fillColor,
                                              endColor] as CFArray,
                                     locations: [0,
                                                 1]) {
            context.saveGState()
            context.clip()
            context.drawLinearGradient(gradient, start: CGPoint(x: 0, y: rect.minY),
                                       end: CGPoint(x: 0, y: rect.maxY), options: [])
            context.restoreGState()
        } else {
            context.setFillColor(spec.fillColor)
            context.fillPath()
        }
        if lineWidth > 0 {
            context.addPath(path)
            context.setLineWidth(lineWidth)
            context.setStrokeColor(spec.strokeColor)
            context.strokePath()
        }
    }

    private static func makePath(_ commands: [RenderShape.PathCommand]) -> CGPath {
        let path = CGMutablePath()
        for command in commands {
            switch command {
            case let .move(point):
                path.move(to: point)
            case let .line(point):
                path.addLine(to: point)
            case let .quadratic(control, end):
                path.addQuadCurve(to: end, control: control)
            case let .cubic(first, second, end):
                path.addCurve(to: end, control1: first, control2: second)
            case .close:
                path.closeSubpath()
            }
        }
        return path
    }

}
