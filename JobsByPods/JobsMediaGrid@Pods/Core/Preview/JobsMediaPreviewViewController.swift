//
//  JobsMediaPreviewViewController.swift
//  JobsMediaGrid
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import AVFoundation
import JobsSwiftDSL  // 链式配置扩展

/// 图片、动图和视频共用一个全屏分页浏览器。
public final class JobsMediaPreviewViewController: UIViewController,
                                                   UIScrollViewDelegate,
                                                   UIGestureRecognizerDelegate {

    public typealias Loader = @MainActor (JobsMediaGridItem) async throws -> JobsMediaGridItem

    public var onDismiss: (() -> Void)?
    private let items: [JobsMediaGridItem]
    private let loader: Loader?
    private var pages: [Int: JobsMediaPreviewPage] = [:]
    private var currentIndex: Int
    private var pageSize = CGSize.zero
    private var isMuted = true
    private var isPlaying = false
    private var isVisible = false
    private var isClosing = false

    private lazy var backdrop: UIView = {
        let view = UIView()
        view.backgroundColor = .black
        return view
    }()

    private lazy var pager: UIScrollView = {
        let scroll = UIScrollView()
        scroll.isPagingEnabled = true
        scroll.showsHorizontalScrollIndicator = false
        scroll.showsVerticalScrollIndicator = false
        scroll.alwaysBounceVertical = false
        scroll.contentInsetAdjustmentBehavior = .never
        scroll.semanticContentAttribute = .forceLeftToRight
        scroll.delegate = self
        scroll.accessibilityIdentifier = "jobs.mediaGrid.preview.pager"
        scroll.panGestureRecognizer.require(toFail: dismissPan)
        return scroll
    }()

    private lazy var pageDots: [UIImageView] = items.map { _ in
        let dot = UIImageView()
        dot.tintColor = .white
        dot.contentMode = .scaleAspectFit
        NSLayoutConstraint.activate([dot.widthAnchor.constraint(equalToConstant: 9),
                                     dot.heightAnchor.constraint(equalToConstant: 9),])
        return dot
    }

    private lazy var indicator: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        view.layer.cornerRadius = 16
        view.isAccessibilityElement = true
        view.accessibilityIdentifier = "jobs.mediaGrid.preview.indicator"
        view.accessibilityLabel = "媒体页码"
        view.isHidden = pageDots.isEmpty
        let row = UIStackView(arrangedSubviews: pageDots)
        row.spacing = 8
        row.semanticContentAttribute = .forceLeftToRight
        row.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(row)
        NSLayoutConstraint.activate([row.leadingAnchor.constraint(equalTo: view.leadingAnchor,
                                                                  constant: 12),
                                     row.trailingAnchor.constraint(equalTo: view.trailingAnchor,
                                                                   constant: -12),
                                     row.centerYAnchor.constraint(equalTo: view.centerYAnchor),])
        return view
    }()

    private lazy var closeButton = makeButton(
        symbol: "xmark",
        label: "关闭预览",
        identifier: "jobs.mediaGrid.preview.close",
        action: #selector(close)
    )
    private lazy var muteButton = makeButton(
        symbol: "speaker.slash.fill",
        label: "打开视频声音",
        identifier: "jobs.mediaGrid.preview.mute",
        action: #selector(toggleMute)
    )
    private lazy var playbackButton = makeButton(
        symbol: "pause.fill",
        label: "暂停视频",
        identifier: "jobs.mediaGrid.preview.playback",
        action: #selector(togglePlayback)
    )

    private lazy var dismissPan = UIPanGestureRecognizer
        .byConfig { [weak self] (gesture: UIPanGestureRecognizer) in
            self?.panToClose(gesture)
        }
        .byMaxTouches(1)
        .byDelegate(self)

    public init(
        items: [JobsMediaGridItem],
        initialIndex: Int = 0,
        loader: Loader? = nil
    ) {
        self.items = Array(items.prefix(9))
        self.loader = loader
        currentIndex = min(max(0, initialIndex), max(0, self.items.count - 1))
        super.init(nibName: nil, bundle: nil)
        modalPresentationStyle = .overFullScreen
        modalTransitionStyle = .crossDissolve
        modalPresentationCapturesStatusBarAppearance = true
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("Use init(items:initialIndex:)")
    }

    public override var prefersStatusBarHidden: Bool {
        return true
    }

    public override var prefersHomeIndicatorAutoHidden: Bool {
        return true
    }

    public override func viewDidLoad() {
        super.viewDidLoad()
        view.accessibilityIdentifier = "jobs.mediaGrid.preview"
        view.accessibilityViewIsModal = true
        view.addGestureRecognizer(dismissPan)

        for child in [backdrop,
                      pager,
                      indicator,
                      closeButton,
                      muteButton,
                      playbackButton] {
            child.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(child)
        }
        NSLayoutConstraint.activate([backdrop.topAnchor.constraint(equalTo: view.topAnchor),
                                     backdrop.bottomAnchor.constraint(equalTo: view.bottomAnchor),
                                     backdrop.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                                     backdrop.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                                     pager.topAnchor.constraint(equalTo: view.topAnchor),
                                     pager.bottomAnchor.constraint(equalTo: view.bottomAnchor),
                                     pager.leadingAnchor.constraint(equalTo: view.leadingAnchor),
                                     pager.trailingAnchor.constraint(equalTo: view.trailingAnchor),
                                     closeButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor,
                                                                      constant: 12),
                                     closeButton.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                                                                          constant: 16),
                                     muteButton.topAnchor.constraint(equalTo: closeButton.topAnchor),
                                     muteButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                                                                          constant: -16),
                                     playbackButton.topAnchor.constraint(equalTo: closeButton.topAnchor),
                                     playbackButton.trailingAnchor.constraint(equalTo: muteButton.leadingAnchor,
                                                                              constant: -8),
                                     indicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                                     indicator.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor,
                                                                       constant: -14),
                                     indicator.heightAnchor.constraint(equalToConstant: 32),])
        updateIndicator()
        updateVideoButtons()
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(playbackEnded(_:)),
            name: AVPlayerItem.didPlayToEndTimeNotification,
            object: nil
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(pausePlayback),
            name: UIApplication.willResignActiveNotification,
            object: nil
        )
    }

    public override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let size = pager.bounds.size
        guard size.width > 0, size.height > 0, size != pageSize else {
            return
        }
        pageSize = size
        pager.contentSize = CGSize(width: size.width * CGFloat(items.count), height: size.height)
        pager.contentOffset = CGPoint(x: size.width * CGFloat(currentIndex), y: 0)
        loadPages(around: currentIndex)
        for (index, page) in pages {
            page.frame = frame(for: index)
        }
    }

    public override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        isVisible = true
        activateCurrentPage()
    }

    public override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        isVisible = false
        pausePlayback()
        pages[currentIndex]?.setVisible(false)
    }

    public override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        guard isClosing || isBeingDismissed || presentingViewController == nil else {
            return
        }
        let callback = onDismiss
        onDismiss = nil
        callback?()
    }

    public override func accessibilityPerformEscape() -> Bool {
        close()
        return true
    }

    public func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard pageSize.width > 0, !items.isEmpty else {
            return
        }
        let nearby = index(near: scrollView.contentOffset.x)
        loadPages(around: nearby)
    }

    public func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate: Bool) {
        if !willDecelerate {
            settlePage()
        }
    }

    public func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        settlePage()
    }

    public func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {
        settlePage()
    }

    public func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        guard let pan = gestureRecognizer as? UIPanGestureRecognizer,
              !isClosing, pages[currentIndex]?.isZoomed != true else {
            return false
        }
        let velocity = pan.velocity(in: view)
        return abs(velocity.y) > abs(velocity.x) * 1.2
    }

    public func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        var touched = touch.view
        while let subview = touched, subview !== view {
            if subview is UIControl {
                return false
            }
            touched = subview.superview
        }
        return true
    }

    private func makeButton(symbol: String, label: String, identifier: String, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: symbol), for: .normal)
        button.tintColor = .white
        button.backgroundColor = UIColor.black.withAlphaComponent(0.72)
        button.layer.cornerRadius = 22
        button.accessibilityLabel = label
        button.accessibilityIdentifier = identifier
        button.addTarget(self, action: action, for: .touchUpInside)
        button.widthAnchor.constraint(equalToConstant: 44).isActive = true
        button.heightAnchor.constraint(equalToConstant: 44).isActive = true
        return button
    }

    private func frame(for index: Int) -> CGRect {
        return CGRect(x: CGFloat(index) * pageSize.width, y: 0, width: pageSize.width, height: pageSize.height)
    }

    private func index(near offset: CGFloat) -> Int {
        return min(max(0, Int((offset / pageSize.width).rounded())), max(0, items.count - 1))
    }

    private func loadPages(around index: Int) {
        guard items.indices.contains(index) else {
            return
        }
        let nearby = max(0, index - 1)...min(items.count - 1, index + 1)
        for position in Array(pages.keys) where !nearby.contains(position) && position != currentIndex {
            pages.removeValue(forKey: position)?.removeFromSuperview()
        }
        for position in nearby where pages[position] == nil {
            let page = JobsMediaPreviewPage(item: items[position], position: position, loader: loader)
            page.frame = frame(for: position)
            page.onZoomChanged = { [weak self] zoomed in
                guard let self, currentIndex == position else {
                    return
                }
                pager.isScrollEnabled = !zoomed
            }
            page.onContentReady = { [weak self] in
                guard let self, currentIndex == position, isVisible, !isClosing else {
                    return
                }
                activateCurrentPage()
            }
            pages[position] = page
            pager.addSubview(page)
        }
    }

    private func settlePage() {
        guard pageSize.width > 0, !items.isEmpty else {
            return
        }
        let next = index(near: pager.contentOffset.x)
        guard next != currentIndex else {
            updateIndicator()
            return
        }
        let previous = pages[currentIndex]
        previous?.player?.pause()
        previous?.setVisible(false)
        currentIndex = next
        previous?.resetZoom()
        pager.isScrollEnabled = pages[next]?.isZoomed != true
        updateIndicator()
        activateCurrentPage()
        UIAccessibility.post(notification: .pageScrolled, argument: indicator.accessibilityValue)
    }

    private func activateCurrentPage() {
        loadPages(around: currentIndex)
        guard let page = pages[currentIndex] else {
            return
        }
        page.setVisible(isVisible)
        let canPlay = isVisible && UIApplication.shared.applicationState == .active
        if page.isVideo, canPlay {
            page.preparePlayer()
            page.player?.isMuted = isMuted
            page.playVideo()
        }
        isPlaying = page.player != nil && canPlay
        updateVideoButtons()
    }

    private func updateIndicator() {
        indicator.accessibilityValue = "\(min(currentIndex + 1, items.count)) / \(items.count)"
        for (page, dot) in pageDots.enumerated() {
            let symbol = page == currentIndex ? "circle.fill" : "circle"
            dot.image = UIImage(systemName: symbol)
        }
        var actions: [UIAccessibilityCustomAction] = []
        if currentIndex > 0 {
            actions.append(UIAccessibilityCustomAction(name: "上一项") { [weak self] _ in
                return self?.movePage(by: -1) ?? false
            })
        }
        if currentIndex + 1 < items.count {
            actions.append(UIAccessibilityCustomAction(name: "下一项") { [weak self] _ in
                return self?.movePage(by: 1) ?? false
            })
        }
        indicator.accessibilityCustomActions = actions
    }

    private func movePage(by offset: Int) -> Bool {
        let index = currentIndex + offset
        guard pageSize.width > 0, items.indices.contains(index) else {
            return false
        }
        let contentOffset = CGPoint(x: pageSize.width * CGFloat(index), y: 0)
        pager.setContentOffset(contentOffset, animated: !UIAccessibility.isReduceMotionEnabled)
        if UIAccessibility.isReduceMotionEnabled {
            settlePage()
        }
        return true
    }

    private func updateVideoButtons() {
        let showVideo = items.indices.contains(currentIndex) && pages[currentIndex]?.isVideo == true
        muteButton.isHidden = !showVideo
        playbackButton.isHidden = !showVideo
        playbackButton.isEnabled = pages[currentIndex]?.player != nil
        muteButton.setImage(UIImage(systemName: isMuted ? "speaker.slash.fill" : "speaker.wave.2.fill"), for: .normal)
        muteButton.accessibilityLabel = isMuted ? "打开视频声音" : "关闭视频声音"
        muteButton.accessibilityValue = isMuted ? "已静音" : "有声"
        playbackButton.setImage(UIImage(systemName: isPlaying ? "pause.fill" : "play.fill"), for: .normal)
        playbackButton.accessibilityLabel = isPlaying ? "暂停视频" : "播放视频"
    }

    @objc private func toggleMute() {
        isMuted.toggle()
        pages[currentIndex]?.player?.isMuted = isMuted
        updateVideoButtons()
    }

    @objc private func togglePlayback() {
        guard let page = pages[currentIndex], page.player != nil else {
            return
        }
        if isPlaying {
            pausePlayback()
        } else {
            isPlaying = true
            page.playVideo()
            updateVideoButtons()
        }
    }

    @objc private func pausePlayback() {
        pages[currentIndex]?.player?.pause()
        isPlaying = false
        updateVideoButtons()
    }

    @objc nonisolated private func playbackEnded(_ notification: Notification) {
        guard let item = notification.object as? AVPlayerItem else {
            return
        }
        let id = ObjectIdentifier(item)
        Task { @MainActor [weak self] in
            guard let self, let page = pages.values.first(where: { candidate in
                guard let current = candidate.player?.currentItem else {
                    return false
                }
                return ObjectIdentifier(current) == id
            }) else {
                return
            }
            page.playbackReachedEnd = true
            guard page === pages[currentIndex] else {
                return
            }
            isPlaying = false
            updateVideoButtons()
        }
    }

    private func panToClose(_ gesture: UIPanGestureRecognizer) {
        let dy = gesture.translation(in: view).y
        switch gesture.state {
        case .changed:
            showDismissal(offset: dy)
        case .ended:
            let velocity = gesture.velocity(in: view).y
            let threshold = max(90, view.bounds.height * 0.14)
            if abs(dy) > threshold || (abs(dy) > 38 && abs(velocity) > 600 && dy * velocity > 0) {
                finishDismissal(direction: dy < 0 ? -1 : 1)
            } else {
                cancelDismissal()
            }
        case .cancelled, .failed:
            cancelDismissal()
        default:
            break
        }
    }

    private func showDismissal(offset: CGFloat) {
        let progress = min(1, abs(offset) / max(1, view.bounds.height * 0.72))
        pager.transform = CGAffineTransform(translationX: 0, y: offset)
            .scaledBy(x: 1 - progress * 0.14, y: 1 - progress * 0.14)
        backdrop.alpha = 1 - progress
        for control in [closeButton,
                        muteButton,
                        playbackButton,
                        indicator] {
            control.alpha = 1 - min(1, progress * 2.5)
        }
    }

    private func cancelDismissal() {
        UIView.animate(withDuration: UIAccessibility.isReduceMotionEnabled ? 0 : 0.24) {
            self.showDismissal(offset: 0)
        }
    }

    private func finishDismissal(direction: CGFloat) {
        guard !isClosing else {
            return
        }
        isClosing = true
        pausePlayback()
        UIView.animate(withDuration: UIAccessibility.isReduceMotionEnabled ? 0 : 0.2) {
            self.showDismissal(offset: self.view.bounds.height * direction)
        } completion: { _ in
            self.dismiss(animated: false)
        }
    }

    @objc private func close() {
        guard !isClosing else {
            return
        }
        isClosing = true
        dismiss(animated: !UIAccessibility.isReduceMotionEnabled)
    }
}
