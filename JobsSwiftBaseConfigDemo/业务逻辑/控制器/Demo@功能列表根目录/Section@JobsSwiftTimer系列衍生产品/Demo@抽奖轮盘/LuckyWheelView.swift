//
//  LuckyWheelView.swift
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
import SnapKit               // 自动布局约束
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftTimer        // 计时器封装
import JobsImageTools        // 图片处理工具
import JobsByQuartzCore      // 图层与动画封装
import JobsSwiftBaseDefines  // 基础常量与系统工具
/// 扇形圆盘 + 中央按钮（按钮用 Jobs 封装 API）
/// 旋转动画用 JobsSwiftTimer（displayLink 内核） + ScrollDecelerator 实现 UIScrollView 式减速
/// 支持:
/// 1. 中央按钮点击减速旋转
/// 2. 扇形短按 / 长按
/// 3. 手势拖动旋转 + 松手后减速
/// 4. 每个扇形文字整体对准圆心
/// 5. 每个扇形文字外侧有一个圆形 ImageView（用 placeholderImage 渲染）

final class LuckyWheelView: UIView {

    enum PointerDirection {

        case up
        case down
        case left
        case right
    }
    // MARK: - 配置 ==============================
    /// “指针”所在方向（默认正上方）
    var pointerDirection: PointerDirection = .up
    /// 完整 Segment 模型（推荐使用）
    var segments: [LuckyWheelSegment] = [] {
        didSet {
            setNeedsLayout()
        }
    }
    /// 仅背景色（向下兼容）：设置 colors 会自动生成 segments
    var colors: [UIColor] {
        get {
            segments.map {
                $0.backgroundColor ?? JobsCor.clear
            }
        }
        set {
            segments = newValue.map {
                LuckyWheelSegment(backgroundColor: $0)
            }
        }
    }
    /// 旋转持续时间（秒，近似控制）
    var spinDuration: TimeInterval = 3.0
    /// 自定义初始角速度（单位：rad/s）
    /// - 如果不为 nil，则优先使用这个值，而不是通过 spinDuration 反推
    /// - 数值越大，甩得越猛，转得越久
    var customInitialVelocity: CGFloat?
    /// 是否允许手势拖动旋转（默认 true）
    var isPanRotationEnabled: Bool = true {
        didSet {
            panGesture.byEnabled(isPanRotationEnabled)
        }
    }
    /// 减速率（默认 UIScrollView.normal）
    /// 值越接近 1，减速越慢、转得越久
    private var decelerationRate: CGFloat = UIScrollView.DecelerationRate.normal.rawValue
    /// 认为“停下”的角速度阈值（rad/s）
    /// 越小，最后拖尾越久
    private var stopThreshold: CGFloat = 0.05
    // MARK: - 子视图 ==============================
    /// 真正画轮盘的盘面 view（我们只旋转它）
    private let plateView = UIView.jobsMake { _ in }
    /// 中央按钮（用的 UIButton DSL）
    private lazy var centerButton: UIButton = {
        UIButton.sys()
        /// 背景色
        .byBackgroundColor(JobsCor.systemGreen,
                           for: .normal)
        /// 普通标题
        .tr_setTitle("点我\n抽奖".tr, for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .medium))
            .byCornerRadius(30)
            .byMasksToBounds(true)
        /// 点击声音
        .byTapSound("Sound.wav")
        /// 点按事件：走统一的旋转逻辑
        .onTap { [weak self] btn in
                guard let self else {
                    return
                }
                onMainAsync(self) { vc in
                    self.startSpinWithScrollLikeDeceleration()
                }
                btn.playTapBounce(haptic: .light)
            }
        /// 长按反馈（按钮自身的视觉反馈）
        .byAccessibilityIdentifier("jobs.coverage.wheel.longPress.0")
        .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                if gr.state == .began {
                    btn.byAlpha(0.6)
                } else if gr.state == .ended || gr.state == .cancelled {
                    btn.byAlpha(1.0)
                }
#if DEBUG
                jobsCoverageLuckyWheelDemoVCLongPressState(btn,
                                               gr)
#endif
            }
            .byAddTo(self) { make in
                make.center.equalToSuperview()
                make.width.equalTo(60)
                make.height.equalTo(60)
            }
    }()
    // MARK: - 绘制相关 ==============================
    private var sliceLayers: [CAShapeLayer] = []
    private var segmentLabels: [UILabel] = []
    private var segmentImageViews: [UIImageView] = []
    // MARK: - 旋转状态 / JobsSwiftTimer ====================
    private var currentAngle: CGFloat = 0              // 当前盘面角度（rad）
    private var decelerator: ScrollDecelerator?
    private var timer: JobsSwiftTimerProtocol?
    private let timerInterval: CGFloat = 1.0 / 60.0
    // MARK: - 手势状态 ================================
    /// 使用的封装创建 Pan 手势
    private lazy var panGesture: UIPanGestureRecognizer = {
        let gr = UIPanGestureRecognizer
            .byConfig { [weak self] gr in
                guard let self,
                      let pan = gr as? UIPanGestureRecognizer else {
                    return
                }
                self.handlePan(pan)
            }
            .byMinTouches(1)
            .byMaxTouches(2)
            .byCancelsTouchesInView(true)
        self.jobs_addGesture(gr)
        return gr
    }()
    /// 扇形点击（Tap）
    private lazy var tapRecognizer: UITapGestureRecognizer = {
        let gr = UITapGestureRecognizer
            .byConfig { [weak self] gr in
                guard let self,
                      let tap = gr as? UITapGestureRecognizer else {
                    return
                }
                self.handleSegmentTap(tap)
            }
            .byTaps(1)
            .byTouches(1)
            .byCancelsTouchesInView(false)  // 不拦截中心按钮触摸
        self.jobs_addGesture(gr)
        return gr
    }()
    /// 扇形长按（LongPress）
    private lazy var longPressRecognizer: UILongPressGestureRecognizer = {
        let gr = UILongPressGestureRecognizer
            .byConfig { [weak self] gr in
                guard let self,
                      let lp = gr as? UILongPressGestureRecognizer else {
                    return
                }
                self.handleSegmentLongPress(lp)
            }
            .byMinDuration(0.5)
            .byMovement(12)
            .byTouches(1)
        self.jobs_addGesture(gr)
        return gr
    }()
    /// Pan 拖动计算用
    private var lastTouchAngle: CGFloat = 0
    private var lastTouchTimestamp: CFTimeInterval = 0
    private var angularVelocityFromPan: CGFloat = 0
    // MARK: - Segment 交互（点击 / 长按） ===============
    /// 短按（停止）回调：返回命中的扇形模型
    private var segmentTapHandler: ((LuckyWheelSegment) -> Void)?
    /// 长按回调：返回命中的扇形模型 + 手势
    private var segmentLongPressHandler: ((LuckyWheelSegment, UILongPressGestureRecognizer) -> Void)?
#if DEBUG
    private var coverageSegmentEvents: [Int: String] = [:]
    private var coverageLongPressBegan: Set<Int> = []

    private var isCoverageRun: Bool {
        ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route")
    }

    /// 保留中心按钮和每个扇形的可访问性，容器不吞掉真实子控件。
    private final class CoverageSegmentLabel: UILabel {

        weak var wheel: LuckyWheelView?
        var segmentIndex = 0

        override var isAccessibilityElement: Bool {
            get {
                wheel?.isCoverageRun == true || super.isAccessibilityElement
            }
            set {
                super.isAccessibilityElement = newValue
            }
        }

        override var accessibilityIdentifier: String? {
            get {
                guard wheel?.isCoverageRun == true else {
                    return super.accessibilityIdentifier
                }
                return "jobs.coverage.wheel.segment.\(segmentIndex)"
            }
            set {
                super.accessibilityIdentifier = newValue
            }
        }

        override var accessibilityLabel: String? {
            get {
                guard let wheel, wheel.isCoverageRun else {
                    return super.accessibilityLabel
                }
                return wheel.coverageSegmentEvents[segmentIndex] ?? super.accessibilityLabel
            }
            set {
                super.accessibilityLabel = newValue
            }
        }

        override var accessibilityValue: String? {
            get {
                guard let wheel, wheel.isCoverageRun else {
                    return super.accessibilityValue
                }
                return String(describing: wheel.currentAngle)
            }
            set {
                super.accessibilityValue = newValue
            }
        }
    }
#endif
    // MARK: - Init ==============================
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        commonInit()
    }
    // MARK: - Layout / Draw ==============================
    override func layoutSubviews() {
        super.layoutSubviews()
        rebuildSlices()
        bringSubviewToFront(centerButton)   // 再保险一次
    }
}

extension LuckyWheelView {

    private func commonInit() {
        self.byBackgroundColor(JobsCor.clear)
        clipsToBounds = false
        /// 盘面铺满整个 LuckyWheelView
        plateView
            .byAddTo(self)
            .byBackgroundColor(JobsCor.clear)
        plateView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        /// 触发 lazy，完成 jobs_addGesture 绑定
        panGesture.byEnabled(YES)
        tapRecognizer.byEnabled(YES)
        longPressRecognizer.byEnabled(YES)
        /// Tap / LongPress 与 Pan 冲突时，让 Pan 优先（拖动优先）
        tapRecognizer.require(toFail: panGesture)
        longPressRecognizer.require(toFail: panGesture)
        // 确保按钮创建并在最上
        centerButton.byVisible(YES)
        bringSubviewToFront(centerButton)
    }

    private func rebuildSlices() {
        sliceLayers.forEach {
            $0.removeFromSuperlayer()
        }
        sliceLayers.removeAll()
        // 清掉旧的文字 label / 图片
        segmentLabels.forEach {
            $0.removeFromSuperview()
        }
        segmentLabels.removeAll()
        segmentImageViews.forEach {
            $0.removeFromSuperview()
        }
        segmentImageViews.removeAll()
        guard !segments.isEmpty,
              plateView.bounds.width > 0,
              plateView.bounds.height > 0 else {
            return
        }
        let bounds = plateView.bounds
        let center = CGPoint(x: bounds.midX,
                             y: bounds.midY)
        let radius = min(bounds.width,
                         bounds.height) / 2
        let count = segments.count
        let anglePerSlice = 2 * CGFloat.pi / CGFloat(count)
        for (index, segment) in segments.enumerated() {
            let startAngle = -CGFloat.pi / 2 + CGFloat(index) * anglePerSlice
            let endAngle = startAngle + anglePerSlice
            // 扇形路径
            let path = UIBezierPath.make()
                .byMove(to: center)
                .byAddArc(withCenter: center,
                          radius: radius,
                          startAngle: startAngle,
                          endAngle: endAngle,
                          clockwise: true)
                .byClose()
            let layer = CAShapeLayer
                .jobsMake { _ in }
                .byPath(path.cgPath)
                .byFillColor(segment.backgroundColor)
            plateView.layer.addSublayer(layer)
            sliceLayers.append(layer)
            // ==== 文本：整体“对准圆心” ===========================
            let midAngle = (startAngle + endAngle) / 2
            if let attr = makeSegmentAttributedText(for: segment) {
                #if DEBUG
                let label = CoverageSegmentLabel.jobsMake { label in
                    label.wheel = self
                    label.segmentIndex = index
                }
                #else
                let label = UILabel.jobsMake { _ in }
                #endif
                label
                    .byNumberOfLines(0)
                    .byTextAlignment(.center)
                    .byBgCor(JobsCor.clear)
                    .byAttributedString(attr)
                // 文本中心在扇形中线、偏内一点
                let textRadius = radius * 0.55
                let textCenter = CGPoint(x: center.x + cos(midAngle) * textRadius,
                                         y: center.y + sin(midAngle) * textRadius)
                // 先算一下所需大小
                let maxTextWidth: CGFloat = anglePerSlice * radius * 0.5
                let maxTextHeight: CGFloat = radius * 1.4
                let maxSize = CGSize(width: maxTextWidth,
                                     height: maxTextHeight)
                let rect = attr.boundingRect(with: maxSize,
                                             options: [.usesLineFragmentOrigin, .usesFontLeading],
                                             context: nil)
                let w = min(maxTextWidth,
                            ceil(rect.width))
                let h = min(maxTextHeight,
                            ceil(rect.height))
                label
                    .byBounds(CGRect(x: 0,
                                     y: 0,
                                     width: w,
                                     height: h))
                    .byCenter(textCenter)
                // 让 label 的纵向轴沿着圆心连线方向
                let rotation = midAngle - CGFloat.pi / 2
                label
                    .byTransform(CGAffineTransform(rotationAngle: rotation))
                    .byAddTo(plateView)
                segmentLabels.append(label)
            }
            // ==== 图片：文字外侧的圆形 ImageView ===================
            if let placeholder = segment.placeholderImage,
               let url = segment.imageURLString {
                // 图片中心比文字更靠外圈一点
                let imageRadius = radius * 0.8
                let imageCenter = CGPoint(x: center.x + cos(midAngle) * imageRadius,
                                          y: center.y + sin(midAngle) * imageRadius)
                let imageSize = radius * 0.22
                let imageView = UIImageView
                    .jobsMake { _ in }
                    .jobs_setImage(url,
                                   fallback: placeholder,
                                   shimmerConfig: nil,
                                   preferredLoader: .automatic,
                                   targetSize: CGSize(width: imageSize, height: imageSize))
                    .byContentMode(.scaleAspectFill)
                    .byClipsToBounds(YES)
                    .byBounds(CGRect(x: 0,
                                     y: 0,
                                     width: imageSize,
                                     height: imageSize))
                    .byCenter(imageCenter)
                    .byCornerRadius(imageSize / 2.0)
                    .byAddTo(plateView)
                segmentImageViews.append(imageView)
            }
        }
        // 中心点方便观察
        let dotRadius: CGFloat = 3
        let dotPath = UIBezierPath.make(ovalIn: CGRect(x: center.x - dotRadius,
                                                       y: center.y - dotRadius,
                                                       width: dotRadius * 2,
                                                       height: dotRadius * 2))
        let dotLayer = CAShapeLayer
            .jobsMake { _ in }
            .byPath(dotPath.cgPath)
            .byFillColor(JobsCor.white)
        plateView.layer.addSublayer(dotLayer)
        sliceLayers.append(dotLayer)
    }

    private func makeSegmentAttributedText(for segment: LuckyWheelSegment) -> NSAttributedString? {
        if let attr = segment.attributedText {
            return attr
        }
        guard let text = segment.text, !text.isEmpty else {
            return nil
        }
        return NSAttributedString(string: text,
                                  attributes: [
                .font: segment.textFont ?? JobsFont.systemFont(ofSize: 12,
                                                               weight: .medium),
                .foregroundColor: segment.textColor ?? JobsCor.black
            ])
    }
    // MARK: - Segment 命中计算 ===========================
    private func segmentIndex(_ point: CGPoint) -> Int? {
        guard !segments.isEmpty,
              plateView.bounds.width > 0,
              plateView.bounds.height > 0
        else {
            return nil
        }
        let bounds = self.bounds
        let center = CGPoint(x: bounds.midX,
                             y: bounds.midY)
        let radius = min(bounds.width,
                         bounds.height) / 2
        let dx = point.x - center.x
        let dy = point.y - center.y
        let distance = hypot(dx,
                             dy)
        if distance > radius {
            return nil
        }
        let touchAngle = atan2(dy,
                               dx)
        var angle0 = touchAngle - currentAngle
        let twoPi = 2 * CGFloat.pi
        while angle0 < 0 {
            angle0 += twoPi
        }
        while angle0 >= twoPi {
            angle0 -= twoPi
        }
        let startFromTop: CGFloat = -CGFloat.pi / 2
        var relative = angle0 - startFromTop
        while relative < 0 {
            relative += twoPi
        }
        while relative >= twoPi {
            relative -= twoPi
        }
        let count = segments.count
        let anglePerSlice = twoPi / CGFloat(count)
        let idx = Int(relative / anglePerSlice)
        if idx >= 0 && idx < count {
            return idx
        } else {
            return nil
        }
    }
    // MARK: - Segment 手势回调 ===========================
    private func handleSegmentTap(_ gr: UITapGestureRecognizer) {
        guard gr.state == .ended else {
            return
        }
        guard timer == nil else {
            return
        }
        let point = gr.location(in: self)
        if centerButton.frame.contains(point) {
            return
        }
        guard let index = segmentIndex(point),
              index >= 0, index < segments.count else {
            return
        }
        let segment = segments[index]
        segmentTapHandler?(segment)
#if DEBUG
        if isCoverageRun, segmentTapHandler != nil {
            coverageSegmentEvents[index] = "segmentTap:completed"
        }
#endif
    }

    private func handleSegmentLongPress(_ gr: UILongPressGestureRecognizer) {
        guard timer == nil else {
            return
        }
        let point = gr.location(in: self)
        if centerButton.frame.contains(point) {
            return
        }
        guard let index = segmentIndex(point),
              index >= 0, index < segments.count else {
            return
        }
        let segment = segments[index]
        segmentLongPressHandler?(segment,
                                 gr)
#if DEBUG
        guard isCoverageRun, segmentLongPressHandler != nil else {
            return
        }
        switch gr.state {
        /// 原回调确实收到了长按开始。
        case .began:
            coverageLongPressBegan.insert(index)
            coverageSegmentEvents[index] = "segmentLongPress:began"
        /// 只有同一扇形收到完整生命周期才算完成。
        case .ended:
            let completed = coverageLongPressBegan.remove(index) != nil
            coverageSegmentEvents[index] = completed ? "segmentLongPress:completed" : "segmentLongPress:invalidLifecycle"
        /// 取消保留为取消，不能伪装成完成。
        case .cancelled, .failed:
            coverageLongPressBegan.remove(index)
            coverageSegmentEvents[index] = "segmentLongPress:cancelled"
        /// 中间状态不替代原处理逻辑。
        default:
            break
        }
#endif
    }
    // MARK: - 手势拖动旋转 ===============================
    private func handlePan(_ gesture: UIPanGestureRecognizer) {
        if !isPanRotationEnabled {
            return
        }
        if timer != nil {
            return
        }
        let center = CGPoint(x: bounds.midX,
                             y: bounds.midY)
        let location = gesture.location(in: self)
        if gesture.state == .began,
           centerButton.frame.contains(location) {
            return
        }
        let dx = location.x - center.x
        let dy = location.y - center.y
        let angle = atan2(dy,
                          dx)
        let now = CACurrentMediaTime()
        switch gesture.state {
        /// 处理 .began 分支
        case .began:
            lastTouchAngle = angle
            lastTouchTimestamp = now
            angularVelocityFromPan = 0
        /// 处理 .changed 分支
        case .changed:
            var step = angle - lastTouchAngle
            let pi = CGFloat.pi
            if step > pi {
                step -= 2 * pi
            }
            if step < -pi {
                step += 2 * pi
            }
            currentAngle += step
            plateView.byTransform(CGAffineTransform(rotationAngle: currentAngle))
            let dt = now - lastTouchTimestamp
            if dt > 0 {
                angularVelocityFromPan = step / CGFloat(dt)
            }
            lastTouchAngle = angle
            lastTouchTimestamp = now
        /// 合并处理 .ended、.cancelled、.failed 分支
        case .ended, .cancelled, .failed:
            let v = angularVelocityFromPan
            angularVelocityFromPan = 0
            if abs(v) > 0.1 {
                onMainAsync(self) { vc in
                    self.startSpinWithScrollLikeDeceleration(initialVelocity: v)
                }
            }
        /// 未匹配已知分支时执行兜底处理
        default:
            break
        }
    }
    // MARK: - 旋转逻辑（JobsSwiftTimer + UIScrollView 减速） ========
    /// 外部也可以直接调用这个方法来启动
    @MainActor
    func startSpinWithScrollLikeDeceleration(initialVelocity: CGFloat? = nil) {
        let v0: CGFloat
        if let v = initialVelocity {
            v0 = v
        } else if let v = customInitialVelocity {
            v0 = v
        } else {
            v0 = velocityForTargetDuration(spinDuration)
        }
        centerButton.bySelected(true)
        decelerator = ScrollDecelerator(velocity: v0,
                                        decelerationRate: decelerationRate)
        /// 旋转中重复启动只重置减速器，继续复用已有 Timer
        guard timer == nil else {
            return
        }
        // ✅ displayLink 属于非 GCD 内核：JobsSwiftTimer 强制主线程 + RunLoop.main（默认就是 .main）:contentReference[oaicite:0]{index=0}
        let config = JobsSwiftTimerConfig(interval: TimeInterval(timerInterval),
                                          repeats: true,
                                          tolerance: 0,
                                          queue: .main,
                                          runLoop: .main,
                                          runLoopMode: .common)
        // ✅ 正确创建方式：直接 new JobsTimer（你项目里没有 JobsTimerFactory）:contentReference[oaicite:1]{index=1}
        let t = JobsTimer(kind: .displayLink,
                          config: config) { [weak self] in
            // ✅ tick 回调是 @Sendable：显式切回 MainActor，才能触碰 UIKit / self
            guard let self else {
                return
            }
            onMainAsync(self) { vc in
                self.tickTimer()
            }
        }
        timer = t
        t.start()
    }

    private func velocityForTargetDuration(_ duration: TimeInterval) -> CGFloat {
        let T = max(0.1,
                    min(duration,6.0))
        let d = decelerationRate
        let eps = stopThreshold
        let denom = pow(d,
                        1000 * T)
        if denom < 1e-4 {
            return eps / 1e-4
        } else {
            return eps / denom
        }
    }

    @MainActor
    private func tickTimer() {
        guard var dec = decelerator else {
            stopSpin()
            return
        }
        let dt = timerInterval
        let deltaAngle = dec.step(dt: dt)
        decelerator = dec
        currentAngle += deltaAngle
        plateView.byTransform(CGAffineTransform(rotationAngle: currentAngle))
        if dec.isStopped(threshold: stopThreshold) {
            stopSpin()
            print("✅ 减速结束，最终角度 = \(currentAngle)")
            if let idx = currentSegmentIndex(pointerDirection),
               idx >= 0, idx < segments.count {
                let segment = segments[idx]
                segmentTapHandler?(segment)
            }
        }
    }

    @MainActor
    func stopSpin() {
        timer?.stop()
        timer = nil
        decelerator = nil
        centerButton.bySelected(false)
    }

    private func currentSegmentIndex(_ direction: PointerDirection) -> Int? {
        guard !segments.isEmpty,
              bounds.width > 0,
              bounds.height > 0 else {
            return nil
        }
        let center = CGPoint(x: bounds.midX,
                             y: bounds.midY)
        let radius = min(bounds.width,
                         bounds.height) / 2
        let inset: CGFloat = 1
        let point: CGPoint
        switch direction {
        /// 处理 .up 分支
        case .up:
            point = CGPoint(x: center.x,
                            y: center.y - radius + inset)
        /// 处理 .down 分支
        case .down:
            point = CGPoint(x: center.x,
                            y: center.y + radius - inset)
        /// 处理 .left 分支
        case .left:
            point = CGPoint(x: center.x - radius + inset,
                            y: center.y)
        /// 处理 .right 分支
        case .right:
            point = CGPoint(x: center.x + radius - inset,
                            y: center.y)
        }
        return segmentIndex(point)
    }
}
// MARK: - LuckyWheelView 点语法 DSL ===================
extension LuckyWheelView {

    @discardableResult
    func byPointerDirection(_ direction: PointerDirection) -> Self {
        self.pointerDirection = direction
        return self
    }

    @discardableResult
    func byColors(_ colors: [UIColor]) -> Self {
        self.colors = colors
        return self
    }

    @discardableResult
    func bySegments(_ segments: [LuckyWheelSegment]) -> Self {
        self.segments = segments
        return self
    }

    @discardableResult
    func bySpinDuration(_ duration: TimeInterval) -> Self {
        self.spinDuration = duration
        return self
    }

    @discardableResult
    func byInitialVelocity(_ velocity: CGFloat) -> Self {
        self.customInitialVelocity = velocity
        return self
    }

    @discardableResult
    func byDecelerationRate(_ rate: UIScrollView.DecelerationRate) -> Self {
        self.decelerationRate = rate.rawValue
        return self
    }

    @discardableResult
    func byDecelerationRateRaw(_ raw: CGFloat) -> Self {
        self.decelerationRate = raw
        return self
    }

    @discardableResult
    func byStopThreshold(_ threshold: CGFloat) -> Self {
        self.stopThreshold = threshold
        return self
    }

    @discardableResult
    func byPanRotationEnabled(_ enabled: Bool) -> Self {
        self.isPanRotationEnabled = enabled
        return self
    }

    @discardableResult
    func onSegmentTap(_ handler: @escaping (LuckyWheelSegment) -> Void) -> Self {
        self.segmentTapHandler = handler
        return self
    }

    @discardableResult
    func onSegmentLongPress(_ handler: @escaping (LuckyWheelSegment, UILongPressGestureRecognizer) -> Void) -> Self {
        self.segmentLongPressHandler = handler
        return self
    }
}

#if DEBUG
@MainActor
private func jobsCoverageLuckyWheelDemoVCLongPressState(_ button: UIButton,
                                          _ gesture: UILongPressGestureRecognizer) {
    guard ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") else {
        return
    }
    if gesture.state == .began, button.alpha < 1 {
        button.byAccessibilityLabel("longPress:began")
    } else if gesture.state == .ended {
        let completed = button.accessibilityLabel == "longPress:began" && button.alpha == 1
        button.byAccessibilityLabel(completed ? "longPress:completed" : "longPress:invalidLifecycle")
    } else if gesture.state == .cancelled || gesture.state == .failed {
        button.byAccessibilityLabel("longPress:cancelled")
    }
}
#endif
