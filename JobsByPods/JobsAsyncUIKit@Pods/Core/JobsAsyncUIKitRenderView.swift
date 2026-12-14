//
//  JobsAsyncUIKitRenderView.swift
//  JobsAsyncUIKit
//  Created by Jobs on 2026年12月3日，星期四.
//

import UIKit

/// 原生视图负责约束、可访问性和提交，位图由后台任务准备。
@MainActor
public final class JobsAsyncUIKitRenderView: UIView {
    public var content: JobsAsyncUIKitContent? {
        didSet {
            updateAccessibility()
            setNeedsAsyncRender()
        }
    }

    public var placeholderColor: UIColor = .clear {
        didSet {
            updatePresentation()
        }
    }

    public var placeholderImage: UIImage? {
        didSet {
            updatePresentation()
        }
    }

    public var renderPriority: JobsAsyncUIKitPriority = .visible {
        didSet {
            guard oldValue != renderPriority, renderState == .pending else {
                return
            }
            setNeedsAsyncRender()
        }
    }

    public var onRenderStateChange: (@MainActor (JobsAsyncUIKitRenderState) -> Void)?
    public private(set) var renderState: JobsAsyncUIKitRenderState = .idle
    public private(set) var renderedImage: CGImage?

    private var generation: UInt64 = 0
    private var geometry: RenderGeometry?
    private var operation: (any RenderCancellation)?
    private var measurementOperation: (any RenderCancellation)?
    private var measurementID: UInt64 = 0
    private var dirty = true
    private let scheduler: any RenderScheduling

    public override init(frame: CGRect) {
        scheduler = RenderScheduler.shared
        super.init(frame: frame)
    }

    public required init?(coder: NSCoder) {
        scheduler = RenderScheduler.shared
        super.init(coder: coder)
    }

    init(frame: CGRect, scheduler: any RenderScheduling) {
        self.scheduler = scheduler
        super.init(frame: frame)
    }

    deinit {
        operation?.cancel()
        measurementOperation?.cancel()
    }

    @discardableResult
    public func byContent(_ content: JobsAsyncUIKitContent?) -> Self {
        self.content = content
        return self
    }

    @discardableResult
    public func byPlaceholderColor(_ color: UIColor) -> Self {
        placeholderColor = color
        return self
    }

    @discardableResult
    public func byPlaceholderImage(_ image: UIImage?) -> Self {
        placeholderImage = image
        return self
    }

    @discardableResult
    public func byRenderPriority(_ priority: JobsAsyncUIKitPriority) -> Self {
        renderPriority = priority
        return self
    }

    @discardableResult
    public func byOnRenderStateChange(_ handler: (@MainActor (JobsAsyncUIKitRenderState) -> Void)?) -> Self {
        onRenderStateChange = handler
        return self
    }

    public func setNeedsAsyncRender() {
        cancelMeasurement()
        invalidate(clearImage: true)
        if content == nil {
            dirty = false
            setState(.idle)
        } else {
            dirty = true
            setNeedsLayout()
            setState(.pending)
        }
    }

    /// 保留配置并停止当前任务。重新请求渲染时可复用同一配置。
    public func cancelRendering() {
        cancelMeasurement()
        invalidate(clearImage: false)
        dirty = false
        setState(.cancelled)
    }

    /// 移除复用前的内容和像素，再配置新的稳定业务 ID 对应内容。
    public func prepareForReuse() {
        onRenderStateChange = nil
        placeholderImage = nil
        content = nil
    }

    /// 在后台测量当前文字。重新配置、离开窗口或发起新测量时取消旧测量。
    public func measureText(maximumWidth: CGFloat, completion: @escaping @MainActor @Sendable (CGSize?) -> Void) {
        cancelMeasurement()
        guard case let .text(text)? = content, maximumWidth > 0, maximumWidth.isFinite else {
            completion(nil)
            return
        }
        let spec = RenderText(spec: text, traits: traitCollection, direction: effectiveUserInterfaceLayoutDirection)
        let scale = window?.screen.scale ?? max(1, traitCollection.displayScale)
        let requestID = measurementID
        measurementOperation = scheduler.submit(priority: renderPriority) { [weak self] operation in
            guard !operation.isCancelled else {
                return
            }
            let size = autoreleasepool {
                RenderPainter.measureText(spec, maximumWidth: maximumWidth, scale: scale)
            }
            DispatchQueue.main.async { [weak self] in
                guard let self, self.measurementID == requestID, !operation.isCancelled else {
                    return
                }
                self.measurementOperation = nil
                completion(size)
            }
        }
    }

    private func cancelMeasurement() {
        measurementID &+= 1
        measurementOperation?.cancel()
        measurementOperation = nil
    }

    public override func didMoveToWindow() {
        super.didMoveToWindow()
        guard content != nil else {
            return
        }
        if window == nil {
            cancelRendering()
        } else {
            setNeedsAsyncRender()
        }
    }

    public override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        guard let previousTraitCollection, content != nil else {
            return
        }
        let traits = traitCollection
        if traits.hasDifferentColorAppearance(comparedTo: previousTraitCollection)
            || traits.preferredContentSizeCategory != previousTraitCollection.preferredContentSizeCategory
            || traits.layoutDirection != previousTraitCollection.layoutDirection
            || traits.displayScale != previousTraitCollection.displayScale {
            setNeedsAsyncRender()
        }
    }

    public override func layoutSubviews() {
        super.layoutSubviews()
        guard let content else {
            return
        }
        let scale = window?.screen.scale ?? max(1, traitCollection.displayScale)
        let nextGeometry = RenderGeometry(size: bounds.size, scale: scale)
        if geometry != nextGeometry {
            invalidate(clearImage: true)
            geometry = nextGeometry
            dirty = renderState != .cancelled
        }
        guard let nextGeometry, dirty else {
            return
        }
        dirty = false
        submit(snapshot(content), geometry: nextGeometry)
    }

    private func snapshot(_ content: JobsAsyncUIKitContent) -> RenderContent {
        switch content {
        case let .text(text):
            return .text(RenderText(spec: text, traits: traitCollection,
                                    direction: effectiveUserInterfaceLayoutDirection))
        case let .image(image):
            return .image(image.data, image.mode, image.allowsUpscaling)
        case let .shape(shape):
            return .shape(RenderShape(spec: shape, traits: traitCollection))
        }
    }

    private func submit(_ content: RenderContent, geometry: RenderGeometry) {
        let requestGeneration = generation
        setState(.pending)
        guard generation == requestGeneration else {
            return
        }
        operation = scheduler.submit(priority: renderPriority) { [weak self] operation in
            let bitmap = autoreleasepool {
                RenderPainter.makeImage(content: content, geometry: geometry) {
                    operation.isCancelled
                }
            }
            guard !operation.isCancelled else {
                return
            }
            DispatchQueue.main.async { [weak self] in
                guard let self, self.generation == requestGeneration, !operation.isCancelled else {
                    return
                }
                self.operation = nil
                self.renderedImage = bitmap
                self.updatePresentation()
                self.setState(bitmap == nil ? .failed : .displayed)
            }
        }
    }

    private func invalidate(clearImage: Bool) {
        generation &+= 1
        operation?.cancel()
        operation = nil
        if clearImage {
            renderedImage = nil
        }
        updatePresentation()
    }

    private func updatePresentation() {
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        layer.contentsGravity = .resize
        layer.contentsScale = geometry?.scale ?? 1
        layer.contents = renderedImage ?? placeholderImage?.cgImage
        layer.backgroundColor = renderedImage == nil ? placeholderColor.resolvedColor(with: traitCollection).cgColor : nil
        CATransaction.commit()
    }

    private func updateAccessibility() {
        if case let .text(text) = content {
            let label = text.attributedText?.string ?? text.text
            accessibilityLabel = label
            isAccessibilityElement = !label.isEmpty
            accessibilityTraits = .staticText
        } else {
            accessibilityLabel = nil
            isAccessibilityElement = false
            accessibilityTraits = []
        }
    }

    private func setState(_ state: JobsAsyncUIKitRenderState) {
        guard state != renderState else {
            return
        }
        renderState = state
        onRenderStateChange?(state)
    }
}
