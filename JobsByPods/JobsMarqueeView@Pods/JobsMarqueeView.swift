//
//  JobsMarqueeView.swift
//  JobsMarqueeView
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import ObjectiveC
import SnapKit               // 自动布局约束
#if canImport(SDWebImage)
import SDWebImage            // 图片加载与动图解码
#endif
#if canImport(Kingfisher)
import Kingfisher            // 网络图片下载与缓存
#endif
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftTimer        // 计时器封装
import JobsSwiftBaseDefines  // 基础常量与系统工具

/// 统一「跑马灯」&「轮播图」的视图组件
/// 数据源：`[UIButton]`
/// 滚动载体：内部 `UIScrollView` + 若干个按钮副本

public final class JobsMarqueeView: UIView {

    // ================================== ScrollMode ==================================
    /// 滚动模式
    public enum ScrollMode {

        /// 按频率滚动（间隔滚动）：interval = 每次触发时间（秒）
        case frequency(interval: TimeInterval)
        /// 一直滚动（连续滚动）：speed = 每秒滚动的点数（pt/s）
        case continuous(speed: CGFloat)
    }
    // ================================== ItemSizeMode ==================================
    /// item 尺寸模式
    /// - fitContent: 使用按钮本身内容尺寸（跑马灯）
    /// - fillBounds: 每个按钮尺寸 = JobsMarqueeView 的宽/高（轮播图）
    public enum ItemSizeMode {

        case fitContent
        case fillBounds
    }

    private struct Metrics {

        static let defaultFrequency: TimeInterval = 1.0
        static let defaultContinuousSpeed: CGFloat = 40.0  // pt/s
        static let continuousInterval: TimeInterval = 1.0 / 60.0 // 60fps
        static let maximumContinuousFrameDuration: TimeInterval = 1.0 / 30.0
    }
    // ================================== Public Properties ==================================
    /// 滚动模式（默认：连续向左滚动）
    public var scrollMode: ScrollMode = .continuous(speed: Metrics.defaultContinuousSpeed) {
        didSet {
            handleScrollModeChanged()
        }
    }
    /// 滚动方向（默认水平向左）
    public var direction: JobsDirection = .left {
        didSet {
            needsRebuildContent = true
            setNeedsLayout()
        }
    }
    /// item 尺寸模式（默认：fitContent 跑马灯）
    public var itemSizeMode: ItemSizeMode = .fitContent {
        didSet {
            needsRebuildContent = true
            setNeedsLayout()
            applyManualScrollConfig()
        }
    }
    /// 数据源：按钮数组
    public var dataSourceButtons: [UIButton] = [] {
        didSet {
            needsRebuildContent = true
            setNeedsLayout()
        }
    }
    /// 按频率滚动时使用的定时器内核（默认 GCD）
    public var timerKindForFrequency: JobsTimerKind = .gcd {
        didSet {
            resetTimerIfNeeded()
        }
    }
    /// 连续滚动时使用的定时器内核（默认 CADisplayLink）
    public var timerKindForContinuous: JobsTimerKind = .displayLink {
        didSet {
            resetTimerIfNeeded()
        }
    }
    public var isRunning: Bool {
        timer?.isRunning ?? false
    }
    // ================================== Manual Scroll ==================================
    /// 是否允许手动拖拽滚动（默认 false：完全由定时器驱动）
    /// - Note:
    ///   - 拖拽开始 -> pause()
    ///   - 拖拽结束/减速结束 -> resume()（仅当拖拽前正在运行）
    ///   - 在 `itemSizeMode == .fillBounds` 下会自动开启 `isPagingEnabled`，体验更像轮播图
    public var isManualScrollEnabled: Bool = false {
        didSet {
            applyManualScrollConfig()
        }
    }
    // ================================== ScrollView ==================================
    private lazy var scrollView: UIScrollView = {
        UIScrollView
            .jobsMake { _ in }
            .byShowsHorizontalScrollIndicator(false)
            .byShowsVerticalScrollIndicator(false)
            .byBounces(false)
            .byPagingEnabled(false)
            .byScrollEnabled(false) // 默认全程由 JobsSwiftTimer 驱动（开启 isManualScrollEnabled 后会打开）
        .byScrollsToTop(false)
    }()
    // ================================== PageControl (iOS/tvOS only) ==================================
    public enum PageControlPosition {

        /// 左下
        case leftBottom
        /// 底部居中（默认）
        case bottomCenter
        /// 右下
        case rightBottom
    }
    /// 是否启用 PageControl（默认 false）
    public var isPageControlEnabled: Bool = false {
        didSet {
            let _ = pageControl
            pageControl.byHidden(!isPageControlEnabled)
            if isPageControlEnabled {
                installDefaultPageControlConstraintsIfNeeded()
                updatePageControlPages()
                updatePageControlCurrentPage()
            }
        }
    }
    /// 模式配置（不设置则默认 bottomCenter）
    public var pageControlPosition: PageControlPosition = .bottomCenter {
        didSet {
            updatePageControlConstraintsIfNeeded()
        }
    }
    /// 手动配置约束：外界传入闭包即可完全自定义（覆盖 pageControlPosition）
    /// ⚠️ SnapKit 版本：外界在闭包内用 pc.snp.remakeConstraints(...)
    public var pageControlConstraintsProvider: ((UIPageControl, JobsMarqueeView) -> Void)? {
        didSet {
            updatePageControlConstraintsIfNeeded()
        }
    }
    /// 懒加载点语法：独立对象，但挂在 JobsMarqueeView 上
    public private(set) lazy var pageControl: UIPageControl = {
        UIPageControl
            .jobsMake { _ in }
            .byHidden(true)
            .byUserInteractionEnabled(false)
            .byAddTo(self)
    }()
    private var realPageCount: Int {
        dataSourceButtons.count
    }
    // ================================== Internal State ==================================
    private var internalButtons: [UIButton] = []
    private var needsRebuildContent = false
    private var lastBoundsSize: CGSize = .zero
    /// 一个英文字符在系统按钮字体下的最小尺寸 S1/S2
    private var minButtonSize: CGSize = JobsMarqueeView.computeMinButtonSize()
    /// 离散滚动时每一步的位移（横向=宽度, 纵向=高度）
    private var stepLength: CGFloat = 0
    /// 连续滚动的速度（pt/s）
    private var continuousSpeed: CGFloat = Metrics.defaultContinuousSpeed
    /// 连续滚动定时器 tick 间隔
    private var continuousInterval: TimeInterval = Metrics.continuousInterval
    /// 连续滚动中一组原始数据对应的真实长度
    private var continuousLoopLength: CGFloat = 0
    /// 上一次连续滚动 tick 的时间戳，用真实帧间隔计算位移
    private var lastContinuousTickTimestamp: CFTimeInterval?
    /// 按频率滚动的触发间隔
    private var frequencyInterval: TimeInterval = Metrics.defaultFrequency
    /// JobsSwiftTimer
    private var timer: JobsSwiftTimerProtocol?
    /// 手动拖拽时：记录拖拽开始前的运行状态（用于决定是否需要 resume）
    private var shouldResumeAfterUserInteraction: Bool = false
    // ================================== Init ==================================
    public override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }

    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        commonInit()
    }

    private func commonInit() {
        clipsToBounds = true
        scrollView
            .byAddTo(self)
            .byDelegate(self)
        applyManualScrollConfig()
    }
    // ================================== Layout ==================================
    public override func layoutSubviews() {
        super.layoutSubviews()
        scrollView.byFrame(bounds)
        guard bounds.width > 0, bounds.height > 0 else {
            return
        }
        if bounds.size != lastBoundsSize || needsRebuildContent {
            lastBoundsSize = bounds.size
            rebuildContent()
        }
        if isPageControlEnabled {
            updatePageControlCurrentPage()
        }
    }
    // ================================== Rebuild Content ==================================
    /// 重建内部按钮 & contentSize
    private func rebuildContent() {
        needsRebuildContent = false
        scrollView.layer.removeAllAnimations()
        scrollView.contentOffset = .zero
        scrollView.subviews.forEach {
            $0.removeFromSuperview()
        }
        internalButtons.removeAll()
        continuousLoopLength = 0
        lastContinuousTickTimestamp = nil
        guard !dataSourceButtons.isEmpty else {
            scrollView.byContentSize(bounds.size)
            if isPageControlEnabled {
                updatePageControlPages()
                updatePageControlConstraintsIfNeeded()
                updatePageControlCurrentPage()
                pageControl.byHidden(false)
            }
            return
        }
        let isHorizontal = direction.isHorizontal
        minButtonSize = JobsMarqueeView.computeMinButtonSize()
        let source = dataSourceButtons
        let sourceCount = source.count
        let targetCount: Int
        let viewportLength = isHorizontal ? bounds.width : bounds.height
        let estimatedItemLength: CGFloat
        switch itemSizeMode {
        /// 处理 .fitContent 分支
        case .fitContent:
            estimatedItemLength = isHorizontal ? minButtonSize.width : minButtonSize.height
        /// 处理 .fillBounds 分支
        case .fillBounds:
            estimatedItemLength = viewportLength
        }
        let minimumVisibleCount = max(1,
                                      Int(ceil(viewportLength / max(estimatedItemLength,1.0))))
        if isContinuousScrollMode {
            /// 连续滚动至少保留一个完整可视区和一组完整副本，归位前后才是同一画面。
            let minimumItemCount = minimumVisibleCount + sourceCount
            let minimumCycleCount = Int(
                ceil(CGFloat(minimumItemCount) / CGFloat(sourceCount))
            )
            targetCount = max(2,
                              minimumCycleCount) * sourceCount
        } else {
            switch itemSizeMode {
            /// 处理 .fitContent 分支
            case .fitContent:
                targetCount = max(minimumVisibleCount,
                                  sourceCount)
            /// 处理 .fillBounds 分支
            case .fillBounds:
                targetCount = max(3,
                                  sourceCount + 1)
            }
        }
        internalButtons = buildButtons(from: source,
                                       targetCount: targetCount)
        var contentWidth: CGFloat = 0
        var contentHeight: CGFloat = 0
        if isHorizontal {
            var x: CGFloat = 0
            for (index, button) in internalButtons.enumerated() {
                button.sizeToFit()
                var size = button.bounds.size
                size.width  = max(size.width,
                                  minButtonSize.width)
                size.height = bounds.height
                if itemSizeMode == .fillBounds {
                    size.width = bounds.width
                }
                button
                    .byFrame(CGRect(x: x,
                                    y: 0,
                                    width: size.width,
                                    height: size.height))
                    .byAddTo(scrollView)
                x += size.width
                if index + 1 == sourceCount {
                    continuousLoopLength = x
                }
            }
            contentWidth = max(bounds.width,
                               x)
            contentHeight = bounds.height
        } else {
            var y: CGFloat = 0
            for (index, button) in internalButtons.enumerated() {
                button.sizeToFit()
                var size = button.bounds.size
                size.height = max(size.height,
                                  minButtonSize.height)
                size.width  = bounds.width
                if itemSizeMode == .fillBounds {
                    size.height = bounds.height
                }
                button
                    .byFrame(CGRect(x: 0,
                                    y: y,
                                    width: size.width,
                                    height: size.height))
                    .byAddTo(scrollView)
                y += size.height
                if index + 1 == sourceCount {
                    continuousLoopLength = y
                }
            }
            contentHeight = max(bounds.height,
                                y)
            contentWidth = bounds.width
        }
        scrollView.byContentSize(CGSize(width: contentWidth, height: contentHeight))
        if itemSizeMode == .fillBounds {
            stepLength = isHorizontal ? bounds.width : bounds.height
        } else {
            stepLength = isHorizontal ? minButtonSize.width : minButtonSize.height
        }
        var initialOffset = CGPoint.zero
        if isContinuousScrollMode, continuousLoopLength > 0 {
            switch direction {
            /// 向左从第一组数据起点开始
            case .left:
                break
            /// 向右从第二组同画面起点开始，避免首帧跳到尾部
            case .right:
                initialOffset.x = continuousLoopLength
            /// 向上从第一组数据起点开始
            case .top:
                break
            /// 向下从第二组同画面起点开始，避免首帧跳到尾部
            case .bottom:
                initialOffset.y = continuousLoopLength
            }
        }
        scrollView.contentOffset = initialOffset
        if isPageControlEnabled {
            updatePageControlPages()
            updatePageControlConstraintsIfNeeded()
            updatePageControlCurrentPage()
            pageControl.byHidden(false)
        }
    }
    // ================================== Manual Scroll Helpers ==================================
    private func applyManualScrollConfig() {
        scrollView.byScrollEnabled(isManualScrollEnabled)
        // 轮播图模式：paging 体验更自然
        scrollView.byPagingEnabled(isManualScrollEnabled && (itemSizeMode == .fillBounds))
    }
    /// 手动拖拽结束后：如果是轮播图（fillBounds），对齐到最近页
    @MainActor
    private func snapToNearestPageIfNeeded(completion: (() -> Void)? = nil) {
        guard isManualScrollEnabled else {
            completion?()
            return
        }
        guard itemSizeMode == .fillBounds else {
            completion?()
            return
        }
        guard realPageCount > 0, stepLength > 0 else {
            completion?()
            return
        }
        let isHorizontal = direction.isHorizontal
        let rawOffset = isHorizontal ? scrollView.contentOffset.x : scrollView.contentOffset.y
        let maxOffset = isHorizontal
            ? max(0,
                  scrollView.contentSize.width - scrollView.bounds.width)
            : max(0,
                  scrollView.contentSize.height - scrollView.bounds.height)
        // 最后一页是复制的「第 0 页」，到尾部就直接无动画跳回 0
        if rawOffset >= maxOffset - 0.5 {
            scrollView.contentOffset = .zero
            if isPageControlEnabled {
                updatePageControlCurrentPage()
            }
            completion?()
            return
        }
        var page = Int(round(rawOffset / stepLength))
        page = max(0,
                   min(realPageCount - 1,
                       page))
        var target = scrollView.contentOffset
        if isHorizontal {
            target.x = CGFloat(page) * stepLength
        } else {
            target.y = CGFloat(page) * stepLength
        }
        UIView.jobsAnimateWithCompletion(0.25,
                                         animations: {
            self.scrollView.contentOffset = target
        },
                                         completion: { _ in
            if self.isPageControlEnabled {
                self.updatePageControlCurrentPage()
            }
            completion?()
        })
    }
    // ================================== Public Controls ==================================
    public func start() {
        guard !dataSourceButtons.isEmpty else {
            return
        }
        lastContinuousTickTimestamp = nil
        if timer == nil {
            createTimer()
        }
        timer?.start()
    }

    public func pause() {
        lastContinuousTickTimestamp = nil
        timer?.pause()
    }

    public func resume() {
        lastContinuousTickTimestamp = nil
        timer?.resume()
    }
    /// 确保自动滚动定时器处于运行状态（用于手动拖拽结束后恢复）
    /// - Note:
    ///   - 某些 timer 内核在 pause 之后，resume 可能不会重新进入 running（取决于实现）
    ///   - 因此这里做一次兜底：能 resume 就 resume；否则直接 start
    private func ensureAutoScrollRunning() {
        guard !dataSourceButtons.isEmpty else {
            return
        }
        lastContinuousTickTimestamp = nil
        if timer == nil {
            createTimer()
        }
        if timer?.isRunning == true {
            timer?.resume()
        } else {
            timer?.start()
        }
    }

    public func stop() {
        lastContinuousTickTimestamp = nil
        timer?.stop()
        timer = nil
    }
    // ================================== Timer Core ==================================
    private func resetTimerIfNeeded() {
        lastContinuousTickTimestamp = nil
        timer?.stop()
        timer = nil
    }

    private func handleScrollModeChanged() {
        switch scrollMode {
        /// 处理 .frequency 分支
        case .frequency(let interval):
            frequencyInterval = max(0.01,
                                    interval)
        /// 处理 .continuous 分支
        case .continuous(let speed):
            continuousSpeed = max(0,
                                  speed)
        }
        resetTimerIfNeeded()
    }

    private func createTimer() {
        switch scrollMode {
        /// 处理 .frequency 分支
        case .frequency:
            let config = JobsSwiftTimerConfig(interval: frequencyInterval,
                                              repeats: true,
                                              tolerance: 0.0,
                                              queue: .main,
                                              runLoop: .main,
                                              runLoopMode: .common,
                                              pauseInBackground: true,
                                              autoManageAppState: true)
            timer = JobsTimer(kind: timerKindForFrequency,
                              config: config) { [weak self] in
                onMainImmediateOrAsync(self) { marqueeView in
                    marqueeView.tickFrequency()
                }
            }
        /// 处理 .continuous 分支
        case .continuous:
            let config = JobsSwiftTimerConfig(interval: continuousInterval,
                                              repeats: true,
                                              tolerance: 0.0,
                                              queue: .main,
                                              runLoop: .main,
                                              runLoopMode: .common,
                                              pauseInBackground: true,
                                              autoManageAppState: true)
            timer = JobsTimer(kind: timerKindForContinuous,
                              config: config) { [weak self] in
                onMainImmediateOrAsync(self) { marqueeView in
                    marqueeView.tickContinuous()
                }
            }
        }
    }
    // ================================== Tick: Frequency ==================================
    @MainActor
    private func tickFrequency() {
        guard !internalButtons.isEmpty, stepLength > 0 else {
            return
        }
        let current = scrollView.contentOffset
        let maxOffsetX = max(0,
                             scrollView.contentSize.width  - scrollView.bounds.width)
        let maxOffsetY = max(0,
                             scrollView.contentSize.height - scrollView.bounds.height)
        var target = current
        var needResetAfterAnimation = false
        var resetOffset = current
        switch direction {
        /// 处理 .left 分支
        case .left:
            guard maxOffsetX > 0 else {
                return
            }
            let next = current.x + stepLength
            if itemSizeMode == .fillBounds {
                if next >= maxOffsetX {
                    target.x = maxOffsetX
                    resetOffset.x = 0
                    needResetAfterAnimation = true
                } else {
                    target.x = next
                }
            } else {
                target.x = (next > maxOffsetX) ? 0 : next
            }
        /// 处理 .right 分支
        case .right:
            guard maxOffsetX > 0 else {
                return
            }
            let next = current.x - stepLength
            if itemSizeMode == .fillBounds {
                if next <= 0 {
                    target.x = 0
                    resetOffset.x = maxOffsetX
                    needResetAfterAnimation = true
                } else {
                    target.x = next
                }
            } else {
                target.x = (next < 0) ? maxOffsetX : next
            }
        /// 处理 .top 分支
        case .top:
            guard maxOffsetY > 0 else {
                return
            }
            let next = current.y + stepLength
            if itemSizeMode == .fillBounds {
                if next >= maxOffsetY {
                    target.y = maxOffsetY
                    resetOffset.y = 0
                    needResetAfterAnimation = true
                } else {
                    target.y = next
                }
            } else {
                target.y = (next > maxOffsetY) ? 0 : next
            }
        /// 处理 .bottom 分支
        case .bottom:
            guard maxOffsetY > 0 else {
                return
            }
            let next = current.y - stepLength
            if itemSizeMode == .fillBounds {
                if next <= 0 {
                    target.y = 0
                    resetOffset.y = maxOffsetY
                    needResetAfterAnimation = true
                } else {
                    target.y = next
                }
            } else {
                target.y = (next < 0) ? maxOffsetY : next
            }
        }
        UIView.jobsAnimateWithCompletion(0.25,
                                         animations: {
            self.scrollView.contentOffset = target
        },
                                         completion: { finished in
            guard finished else {
                return
            }
            if needResetAfterAnimation {
                self.scrollView.contentOffset = resetOffset
            }
            if self.isPageControlEnabled {
                self.updatePageControlCurrentPage()
            }
        })
    }
    // ================================== Tick: Continuous ==================================
    @MainActor
    private func tickContinuous() {
        guard !internalButtons.isEmpty, continuousLoopLength > 0 else {
            return
        }
        let currentTimestamp = CACurrentMediaTime()
        guard let previousTimestamp = lastContinuousTickTimestamp else {
            lastContinuousTickTimestamp = currentTimestamp
            return
        }
        lastContinuousTickTimestamp = currentTimestamp
        let elapsed = min(max(currentTimestamp - previousTimestamp,
                              0),
                          Metrics.maximumContinuousFrameDuration)
        let distance = CGFloat(elapsed) * continuousSpeed
        guard distance > 0 else {
            return
        }
        var offset = scrollView.contentOffset
        switch direction {
        /// 处理 .left 分支
        case .left:
            offset.x = normalizedContinuousOffset(offset.x + distance)
        /// 处理 .right 分支
        case .right:
            offset.x = normalizedContinuousOffset(offset.x - distance)
        /// 处理 .top 分支
        case .top:
            offset.y = normalizedContinuousOffset(offset.y + distance)
        /// 处理 .bottom 分支
        case .bottom:
            offset.y = normalizedContinuousOffset(offset.y - distance)
        }
        scrollView.contentOffset = offset
        if isPageControlEnabled {
            updatePageControlCurrentPage()
        }
    }
    // ================================== Utils ==================================
    private static func computeMinButtonSize() -> CGSize {
        #if os(OSX)
        return CGSize(width: 10,
                      height: 10)
        #else
        let font = JobsFont.systemFont(ofSize: UIFont.buttonFontSize)
        let text = "A" as NSString
        let size = text.size(withAttributes: [.font: font])
        return size
        #endif
    }

    private var isContinuousScrollMode: Bool {
        switch scrollMode {
        /// 处理 .frequency 分支
        case .frequency:
            return false
        /// 处理 .continuous 分支
        case .continuous:
            return true
        }
    }

    private func normalizedContinuousOffset(_ offset: CGFloat) -> CGFloat {
        guard continuousLoopLength > 0 else {
            return 0
        }
        let remainder = offset.truncatingRemainder(dividingBy: continuousLoopLength)
        return remainder >= 0 ? remainder : remainder + continuousLoopLength
    }

    private func buildButtons(from source: [UIButton],
                              targetCount: Int) -> [UIButton] {
        guard !source.isEmpty else {
            return []
        }
        var result: [UIButton] = []
        var index = 0
        while result.count < targetCount {
            let template = source[index % source.count]
            let clone = cloneButton(from: template)
            result.append(clone)
            index += 1
        }
        return result
    }

    private func cloneButton(from source: UIButton) -> UIButton {
        let button = UIButton.sys()
        button.jobs_isClone = true
        var copiesConfiguration = false
        // 0) 先处理 iOS15+ configuration（放最前，避免后续把字体/样式冲掉）
        if #available(iOS 15.0, *) {
            if let cfg = source.configuration {
                copiesConfiguration = true
                button.byConfiguration(cfg)
            // 如果你希望 clone 的配置更新策略和 source 一致，可以打开：
            // button.automaticallyUpdatesConfiguration = source.automaticallyUpdatesConfiguration
            }
        } else {
            // iOS14-：拷贝 legacy inset
            button
                .byContentEdgeInsets(source.contentEdgeInsets)
                .byTitleEdgeInsets(source.titleEdgeInsets)
                .byImageEdgeInsets(source.imageEdgeInsets)
        }
        // 1) 复制常用状态下的 title / attributedTitle / color / image / backgroundImage
        let states: [UIControl.State] = [.normal,
                                         .highlighted,
                                         .selected,
                                         .disabled]
        for st in states {
            if let title = source.title(for: st) {
                button.byTitle(title,
                               for: st)
            }
            // ✅ 写法1：iOS15+ 且 source 有 configuration 时，不拷贝 legacy attributedTitle
            if #available(iOS 15.0, *) {
                if source.configuration == nil {
                    if let att = source.attributedTitle(for: st) {
                        button.byAttributedTitle(att,
                                                 for: st)
                    }
                }
            } else {
                if let att = source.attributedTitle(for: st) {
                    button.byAttributedTitle(att,
                                             for: st)
                }
            }
            // Configuration 已携带实际前景色；旧 titleColor 此时常返回默认蓝色，不能覆盖复制后的样式。
            if !copiesConfiguration, let color = source.titleColor(for: st) {
                button.byTitleColor(color,
                                    for: st)
            }
            if let image = source.image(for: st) {
                button.byImage(image,
                               for: st)
            }
            if let bgImage = source.backgroundImage(for: st) {
                button.byBackgroundImage(bgImage,
                                         for: st)
            }
        }
        // 2) 背景色（按你的原逻辑只拷 normal）
        if let bgColor = source.backgroundColor {
            button.byBackgroundColor(bgColor,
                                     for: .normal)
        }
        // 3) 对齐/布局相关
        button
            .byContentHorizontalAlignment(source.contentHorizontalAlignment)
            .byContentVerticalAlignment(source.contentVerticalAlignment)
            .bySemanticContentAttribute(source.semanticContentAttribute)
            .byTintColor(source.tintColor)
        // 4) layer 外观
        button
            .byCornerRadius(source.layer.cornerRadius)
            .byMasksToBounds(source.layer.masksToBounds)
            .byBorderWidth(source.layer.borderWidth)
        button.layer.byBorderCGColor(source.layer.borderColor)
        // 5) 网络背景图只沿用源按钮实际选择的加载器，避免两个框架争抢同一背景状态
        #if canImport(Kingfisher)
        if source.kf_bgURL != nil {
            source.kf_cloneBackground(to: button,
                                      for: .normal,
                                      allowNetworkIfMissing: true)
        } else if source.jobs_bgURL != nil {
            #if canImport(SDWebImage)
            source.sd_cloneBackground(to: button,
                                      for: .normal,
                                      allowNetworkIfMissing: true)
            #endif
        }
        #elseif canImport(SDWebImage)
        if source.jobs_bgURL != nil {
            source.sd_cloneBackground(to: button,
                                      for: .normal,
                                      allowNetworkIfMissing: true)
        }
        #endif
        // ✅ 6) 字体一定最后刷（关键！）
        for st in states {
            if let f = source.jobs_titleFont(for: st) {
                button.byTitleFont(f,
                                   for: st)
            }
        }
        // ✅ 7) iOS15+ 强制触发一次配置更新（让 DSL 的 update handler / transformer 生效）
        button.byUpdateConfig()
        var hasTapTarget = false
        for target in source.allTargets {
            for event in [UIControl.Event.touchUpInside,
                          .touchDown,
                          .touchUpOutside,
                          .touchCancel,
                          .valueChanged,
                          .primaryActionTriggered] {
                guard let actions = source.actions(forTarget: target,
                                                   forControlEvent: event) else {
                    continue
                }
                for action in actions {
                    button.byAddTarget(target,
                                       action: Selector(action),
                                       for: event)
                    if event == .touchUpInside {
                        hasTapTarget = true
                    }
                }
            }
        }
        if #available(iOS 14.0, *), !hasTapTarget {
            button.onTap { [weak source] _ in
                source?.performTap()
            }
        }
        if let recognizers = source.gestureRecognizers {
            for recognizer in recognizers {
                guard let lp = recognizer as? UILongPressGestureRecognizer else {
                    continue
                }
                let cloneGR = UILongPressGestureRecognizer.jobsMake { _ in }
                cloneGR.minimumPressDuration    = lp.minimumPressDuration
                cloneGR.numberOfTapsRequired    = lp.numberOfTapsRequired
                cloneGR.numberOfTouchesRequired = lp.numberOfTouchesRequired
                cloneGR.allowableMovement       = lp.allowableMovement
                cloneGR.cancelsTouchesInView    = lp.cancelsTouchesInView
                cloneGR.delaysTouchesBegan      = lp.delaysTouchesBegan
                cloneGR.delaysTouchesEnded      = lp.delaysTouchesEnded
                cloneGR.byEnabled(lp.isEnabled)
                if let sleeve = objc_getAssociatedObject(lp,
                                                         &kJobsUIButtonLongPressSleeveKey) {
                    cloneGR.addTarget(sleeve,
                                      action: NSSelectorFromString("invoke:"))
                    objc_setAssociatedObject(cloneGR,
                                             &kJobsUIButtonLongPressSleeveKey,
                                             sleeve,
                                             .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
                }
                button.addGestureRecognizer(cloneGR)
            }
        }
        return button
    }
}
// MARK: - UIScrollViewDelegate (Manual Drag)
extension JobsMarqueeView: UIScrollViewDelegate {

    public func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        guard isManualScrollEnabled else {
            return
        }
        // 拖拽开始：暂停定时器（仅记录“拖拽前是否在跑”）
        shouldResumeAfterUserInteraction = isRunning
        if shouldResumeAfterUserInteraction {
            pause()
        }
    }

    public func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard isManualScrollEnabled else {
            return
        }
        if isPageControlEnabled {
            updatePageControlCurrentPage()
        }
    }

    public func scrollViewDidEndDragging(_ scrollView: UIScrollView,
                                         willDecelerate decelerate: Bool) {
        guard isManualScrollEnabled else {
            return
        }
        // 没有减速：直接视为结束
        if !decelerate {
            finishUserInteraction()
        }
    }

    public func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        guard isManualScrollEnabled else {
            return
        }
        finishUserInteraction()
    }

    private func finishUserInteraction() {
        DispatchQueue.main.async {
            self.snapToNearestPageIfNeeded {
                if self.shouldResumeAfterUserInteraction {
                    self.ensureAutoScrollRunning()
                }
                self.shouldResumeAfterUserInteraction = false
            }
        }
    }
}
// MARK: - DSL
extension JobsMarqueeView {

    @discardableResult
    public func byDirection(_ direction: JobsDirection) -> Self {
        self.direction = direction
        return self
    }

    @discardableResult
    public func byScrollMode(_ mode: ScrollMode) -> Self {
        self.scrollMode = mode
        return self
    }

    @discardableResult
    public func byItemSizeMode(_ mode: ItemSizeMode) -> Self {
        self.itemSizeMode = mode
        return self
    }

    @discardableResult
    public func byDataSourceButtons(_ buttons: [UIButton]) -> Self {
        self.dataSourceButtons = buttons
        return self
    }

    @discardableResult
    public func byManualScrollEnabled(_ enabled: Bool) -> Self {
        self.isManualScrollEnabled = enabled
        return self
    }
}
// MARK: - PageControl Core (SnapKit)
private extension JobsMarqueeView {

    func installDefaultPageControlConstraintsIfNeeded() {
        updatePageControlConstraintsIfNeeded()
    }

    func updatePageControlConstraintsIfNeeded() {
        guard isPageControlEnabled else {
            return
        }
        if let manual = pageControlConstraintsProvider {
            manual(pageControl,
                   self)
            return
        }
        let paddingX: CGFloat = 0
        let paddingY: CGFloat = 0
        // ✅ 关键：给一个按页数计算的最小宽度，避免被压缩到只剩 1 个点
        let dotDiameter: CGFloat = 10
        let dotSpacing: CGFloat = 6
        let pages = max(1,
                        pageControl.numberOfPages)
        let minWidth = CGFloat(pages) * dotDiameter + CGFloat(max(0,
                                                                  pages - 1)) * dotSpacing
        pageControl.snp.remakeConstraints { make in
            make.height.greaterThanOrEqualTo(10.h).priority(.required)
            make.width.greaterThanOrEqualTo(minWidth).priority(.required)
            make.width.lessThanOrEqualToSuperview().priority(.required)
            switch pageControlPosition {
            /// 处理 .leftBottom 分支
            case .leftBottom:
                make.leading.equalToSuperview().offset(paddingX)
                make.bottom.equalToSuperview().inset(paddingY).priority(.required)
            /// 处理 .bottomCenter 分支
            case .bottomCenter:
                make.centerX.equalToSuperview()
                make.bottom.equalToSuperview().inset(paddingY).priority(.required)
            /// 处理 .rightBottom 分支
            case .rightBottom:
                make.trailing.equalToSuperview().inset(paddingX)
                make.bottom.equalToSuperview().inset(paddingY).priority(.required)
            }
        }
    }

    func updatePageControlPages() {
        guard isPageControlEnabled else {
            return
        }
        pageControl
            .byNumberOfPages(max(0,realPageCount))
            .byCurrentPage(0)
        pageControl.setNeedsLayout()
        pageControl.layoutIfNeeded()
        pageControl.jobs_applyIndicatorImagesIfNeeded()
    }

    func updatePageControlCurrentPage() {
        guard isPageControlEnabled else {
            return
        }
        guard realPageCount > 0, stepLength > 0 else {
            pageControl.byCurrentPage(0)
            pageControl.jobs_applyIndicatorImagesIfNeeded()
            return
        }
        let isHorizontal = direction.isHorizontal
        let rawOffset = isHorizontal ? scrollView.contentOffset.x : scrollView.contentOffset.y
        let maxOffset = isHorizontal
            ? max(0,
                  scrollView.contentSize.width - scrollView.bounds.width)
            : max(0,
                  scrollView.contentSize.height - scrollView.bounds.height)
        var page = Int(round(rawOffset / stepLength))
        if itemSizeMode == .fillBounds {
            if rawOffset >= maxOffset - 0.5 {
                page = 0
            } else {
                page = max(0,
                           min(realPageCount - 1,
                               page))
            }
        } else {
            page = max(0,
                       min(realPageCount - 1,
                           page))
        }
        pageControl.byCurrentPage(page)
        pageControl.jobs_applyIndicatorImagesIfNeeded()
    }
}
