//
//  HollowOverlayView.swift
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
import JobsByQuartzCore      // 图层与动画封装
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class HollowOverlayView: UIView {

#if DEBUG
    private var isCoverageRun: Bool {
        ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route")
    }

    override var isAccessibilityElement: Bool {
        get {
            isCoverageRun || super.isAccessibilityElement
        }
        set {
            super.isAccessibilityElement = newValue
        }
    }

    override var accessibilityIdentifier: String? {
        get {
            isCoverageRun ? "jobs.coverage.hollow.hole" : super.accessibilityIdentifier
        }
        set {
            super.accessibilityIdentifier = newValue
        }
    }

    /// 手势只接收洞附近的触摸，巡检坐标也以真实洞区域为准。
    override var accessibilityFrame: CGRect {
        get {
            guard isCoverageRun else {
                return super.accessibilityFrame
            }
            return UIAccessibility.convertToScreenCoordinates(holeRect,
                                                               in: self)
        }
        set {
            super.accessibilityFrame = newValue
        }
    }

    override var accessibilityValue: String? {
        get {
            isCoverageRun ? NSCoder.string(for: holeRect) : super.accessibilityValue
        }
        set {
            super.accessibilityValue = newValue
        }
    }
#endif

    enum HoleShape {

        case oval
        case roundedRect(CGFloat)
    }
    var holeRect: CGRect = .zero {
        didSet {
            setNeedsLayout()
        }
    }
    var holeShape: HoleShape = .oval {
        didSet {
            setNeedsLayout()
        }
    }
    private let shapeLayer: CAShapeLayer = {
        CAShapeLayer
            .jobsMake { _ in }
            .byFillRule(.evenOdd)
    }()
    /// 半透明遮罩颜色
    var overlayColor: UIColor = JobsCor.white.withAlphaComponent(0.5) {
        didSet {
            shapeLayer.byFillColor(overlayColor)
        }
    }
    /// 是否允许拖动镂空区域
    var enableDrag: Bool = true {
        didSet {
            panGR.byEnabled(enableDrag)
        }
    }
    /// 允许从“洞的边缘外扩多少范围”开始拖（避免整屏拦截手势）
    var dragPadding: CGFloat = 30
    private lazy var panGR: UIPanGestureRecognizer = {
        UIPanGestureRecognizer
            .byConfig { [unowned self] gr in
                guard self.enableDrag else {
                    return
                }
                guard let pan = gr as? UIPanGestureRecognizer else {
                    return
                }
                let location = pan.location(in: self)
                let hotArea = self.holeRect.insetBy(dx: -self.dragPadding,
                                                    dy: -self.dragPadding)
                guard hotArea.contains(location) else {
                    pan.setTranslation(.zero,
                                       in: self)
                    return
                }
                let t = pan.translation(in: self)
                if pan.state == .changed {
                    self.moveHole(by: t)
                    pan.setTranslation(.zero,
                                       in: self)
                } else if pan.state == .ended {
            // 想要的回调/埋点可以写这里
                }
            }
            .byMinTouches(1)
            .byMaxTouches(2)
            .byCancelsTouchesInView(true)
    }()

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override init(frame: CGRect) {
        super.init(frame: frame)
        // 要能拖动：必须能接收手势
        isUserInteractionEnabled = true
        self.byBackgroundColor(JobsCor.clear)
        layer.addSublayer(shapeLayer)
        shapeLayer.byFillColor(overlayColor)
        jobs_addGesture(panGR)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        shapeLayer.byFrame(bounds)
        let path = UIBezierPath.make(rect: bounds)
        let holePath: UIBezierPath
        switch holeShape {
        /// 处理 .oval 分支
        case .oval:
            holePath = UIBezierPath.make(ovalIn: holeRect)
        /// 处理 .roundedRect 分支
        case .roundedRect(let radius):
            holePath = UIBezierPath.make(roundedRect: holeRect,
                                         cornerRadius: radius)
        }
        path
            .byAppend(holePath)
            .byUsesEvenOddFillRule(true)
        shapeLayer.byPath(path.cgPath)
    }
    // 关键：只在“洞附近”吃掉触摸，其它区域放行给下面的 scrollView 等
    override func point(inside point: CGPoint,
                        with event: UIEvent?) -> Bool {
        guard enableDrag else {
            return false
        }
        return holeRect.insetBy(dx: -dragPadding,
                                dy: -dragPadding).contains(point)
    }
}

extension HollowOverlayView : UIGestureRecognizerDelegate {

    override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        guard enableDrag else {
            return false
        }
        let p = gestureRecognizer.location(in: self)
        return holeRect.insetBy(dx: -dragPadding,
                                dy: -dragPadding).contains(p)
    }
}

extension HollowOverlayView {

    private func moveHole(by translation: CGPoint) {
        var r = holeRect
        r.origin.x += translation.x
        r.origin.y += translation.y
        let minX = bounds.minX
        let minY = bounds.minY
        let maxX = bounds.maxX - r.width
        let maxY = bounds.maxY - r.height
        r.origin.x = min(max(r.origin.x,minX),
                         maxX)
        r.origin.y = min(max(r.origin.y,minY),
                         maxY)
        holeRect = r
    }
}
// MARK: - HollowOverlayView@DSL
extension HollowOverlayView {

    @discardableResult
    func byHoleRect(_ rect: CGRect) -> Self {
        holeRect = rect
        return self
    }

    @discardableResult
    func byHoleRect(x: CGFloat,
                    y: CGFloat,
                    w: CGFloat,
                    h: CGFloat) -> Self {
        holeRect = CGRect(x: x,
                          y: y,
                          width: w,
                          height: h)
        return self
    }

    @discardableResult
    func byHoleShape(_ shape: HoleShape) -> Self {
        holeShape = shape
        return self
    }

    @discardableResult
    func byOverlayColor(_ color: UIColor,
                        alpha: CGFloat? = nil) -> Self {
        let slot = "HollowOverlayView.overlayColor"
        if let key = color.jobsThemeColorKey {
            JobsThemeCenter.shared.bind(self,
                                        slot: slot) { object, center in
                guard let overlayView = object as? HollowOverlayView else {
                    return
                }
                let resolvedColor = center.resolvedColor(key)
                overlayView.overlayColor = alpha.map {
                    resolvedColor.withAlphaComponent($0)
                } ?? resolvedColor
            }
            return self
        }
        JobsThemeCenter.shared.unbind(self,
                                      slot: slot)
        overlayColor = alpha.map {
            color.withAlphaComponent($0)
        } ?? color
        return self
    }

    @discardableResult
    func byEnableDrag(_ enable: Bool) -> Self {
        enableDrag = enable
        return self
    }

    @discardableResult
    func byDragPadding(_ padding: CGFloat) -> Self {
        dragPadding = padding
        return self
    }
}
