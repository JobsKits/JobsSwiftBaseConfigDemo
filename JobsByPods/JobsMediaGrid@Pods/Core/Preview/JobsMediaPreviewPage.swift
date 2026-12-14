//
//  JobsMediaPreviewPage.swift
//  JobsMediaGrid
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import ImageIO
import AVFoundation
import SDWebImage    // 图片加载与动图解码
import JobsSwiftDSL  // 链式配置扩展

final class JobsMediaPreviewPage: UIView,
                                  UIScrollViewDelegate {

    let item: JobsMediaGridItem
    var onZoomChanged: ((Bool) -> Void)?
    var onContentReady: (() -> Void)?
    var playbackReachedEnd = false
    private let loader: JobsMediaPreviewViewController.Loader?
    private var loadedItem: JobsMediaGridItem?
    private var loaderTask: Task<Void, Never>?
    private var loadGeneration = 0
    private var imageLoad: Task<Void, Never>?
    private var imageViewport = CGSize.zero
    private var animationIsVisible = false
    private var animationIsLoaded = false

    private lazy var imageScroll: UIScrollView = {
        let scroll = UIScrollView()
        scroll.contentInsetAdjustmentBehavior = .never
        scroll.showsHorizontalScrollIndicator = false
        scroll.showsVerticalScrollIndicator = false
        scroll.minimumZoomScale = 1
        scroll.maximumZoomScale = 4
        scroll.delegate = self
        scroll.panGestureRecognizer.isEnabled = false
        let doubleTap = UITapGestureRecognizer
            .byConfig { [weak self] (gesture: UITapGestureRecognizer) in
                self?.toggleZoom(gesture)
            }
            .byTaps(2)
        scroll.addGestureRecognizer(doubleTap)
        return scroll
    }()

    private lazy var imageView: SDAnimatedImageView = {
        let imageView = SDAnimatedImageView()
        imageView.autoPlayAnimatedImage = false
        imageView.contentMode = .scaleAspectFit
        imageView.isAccessibilityElement = true
        imageView.accessibilityTraits = .image
        return imageView
    }()

    private lazy var videoSurface = JobsMediaPreviewVideoSurface()
    private lazy var progress: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.color = .white
        indicator.hidesWhenStopped = true
        indicator.accessibilityLabel = "正在加载媒体"
        return indicator
    }()

    private lazy var unavailable: UILabel = {
        let label = UILabel()
        label.text = "无法显示资源"
        label.textColor = .white
        label.font = .preferredFont(forTextStyle: .body)
        label.adjustsFontForContentSizeCategory = true
        label.textAlignment = .center
        label.isHidden = true
        return label
    }()

    var player: AVPlayer? {
        guard isVideo else {
            return nil
        }
        return videoSurface.player
    }

    var isVideo: Bool {
        switch item.kind {
        case .video, .deferred(.video):
            return true
        default:
            return false
        }
    }

    var isZoomed: Bool {
        return !isVideo && imageScroll.zoomScale > 1.01
    }

    init(
        item: JobsMediaGridItem,
        position: Int,
        loader: JobsMediaPreviewViewController.Loader?
    ) {
        self.item = item
        self.loader = loader
        switch item.kind {
        case .deferred:
            loadedItem = nil
        default:
            loadedItem = item
        }
        super.init(frame: .zero)
        accessibilityIdentifier = "jobs.mediaGrid.preview.page.\(position)"
        switch item.kind {
        case .image(let data):
            installImage(label: "图片 \(position + 1)", position: position)
            loadStillImage(data)
        case .animatedImage(let data):
            installImage(label: "动图 \(position + 1)", position: position)
            loadAnimatedImage(data)
        case .deferred(.image):
            installImage(label: "图片 \(position + 1)", position: position)
        case .deferred(.animatedImage):
            installImage(label: "动图 \(position + 1)", position: position)
        case .video, .deferred(.video):
            videoSurface.accessibilityIdentifier = "jobs.mediaGrid.preview.video.\(position)"
            videoSurface.isAccessibilityElement = true
            videoSurface.accessibilityLabel = "视频 \(position + 1)"
            addSubview(videoSurface)
        }
        addSubview(unavailable)
        addSubview(progress)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("Use init(item:position:)")
    }

    deinit {
        imageLoad?.cancel()
        loaderTask?.cancel()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        unavailable.frame = bounds.insetBy(dx: 16, dy: 0)
        progress.center = CGPoint(x: bounds.midX, y: bounds.midY)
        if isVideo {
            videoSurface.frame = bounds
            return
        }
        imageScroll.frame = bounds
        guard imageViewport != bounds.size else {
            return
        }
        imageViewport = bounds.size
        resetZoom()
        fitImage()
    }

    func preparePlayer() {
        guard case .video(let url)? = loadedItem?.kind, player == nil else {
            return
        }
        let player = AVPlayer(url: url)
        player.isMuted = true
        videoSurface.player = player
    }

    func playVideo() {
        guard let player else {
            return
        }
        if playbackReachedEnd {
            playbackReachedEnd = false
            player.seek(to: .zero)
        }
        player.play()
    }

    func setVisible(_ visible: Bool) {
        animationIsVisible = visible
        if visible {
            resolveDeferredMedia()
        } else if loaderTask != nil {
            loadGeneration &+= 1
            loaderTask?.cancel()
            loaderTask = nil
            progress.stopAnimating()
        }
        if animationIsLoaded {
            if animationIsVisible {
                imageView.startAnimating()
            } else {
                imageView.stopAnimating()
            }
        }
    }

    func resetZoom() {
        guard !isVideo else {
            return
        }
        imageScroll.setZoomScale(imageScroll.minimumZoomScale, animated: false)
    }

    func viewForZooming(in scrollView: UIScrollView) -> UIView? {
        return imageView
    }

    func scrollViewDidZoom(_ scrollView: UIScrollView) {
        centerImage()
        imageScroll.panGestureRecognizer.isEnabled = isZoomed
        onZoomChanged?(isZoomed)
    }

    private func installImage(label: String, position: Int) {
        imageView.accessibilityLabel = label
        imageView.accessibilityIdentifier = "jobs.mediaGrid.preview.image.\(position)"
        addSubview(imageScroll)
        imageScroll.addSubview(imageView)
    }

    private func resolveDeferredMedia() {
        guard case .deferred = item.kind, loadedItem == nil, loaderTask == nil else {
            return
        }
        guard let loader else {
            unavailable.isHidden = false
            return
        }
        loadGeneration &+= 1
        let generation = loadGeneration
        unavailable.isHidden = true
        progress.startAnimating()
        loaderTask = Task { [weak self, item] in
            let result = try? await loader(item)
            guard let self, !Task.isCancelled, loadGeneration == generation else {
                return
            }
            loaderTask = nil
            progress.stopAnimating()
            guard let result else {
                unavailable.isHidden = false
                return
            }
            switch result.kind {
            case .image(let data):
                loadStillImage(data)
            case .animatedImage(let data):
                loadAnimatedImage(data)
            case .video:
                break
            case .deferred:
                unavailable.isHidden = false
                return
            }
            loadedItem = result
            onContentReady?()
        }
    }

    private func loadAnimatedImage(_ data: Data) {
        let image = SDAnimatedImage(data: data)
        animationIsLoaded = image != nil
        imageView.image = image
        unavailable.isHidden = image != nil
        imageViewport = .zero
        setNeedsLayout()
    }

    private func loadStillImage(_ data: Data) {
        let work = Task.detached(priority: .userInitiated) {
            return Self.decodePreview(data)
        }
        imageLoad = Task { [weak self] in
            let bitmap = await withTaskCancellationHandler {
                await work.value
            } onCancel: {
                work.cancel()
            }
            guard let self, !Task.isCancelled else {
                return
            }
            if let bitmap {
                imageView.image = UIImage(cgImage: bitmap)
                fitImage()
            } else {
                unavailable.isHidden = false
            }
        }
    }

    private nonisolated static func decodePreview(_ data: Data) -> CGImage? {
        guard !Task.isCancelled,
              let source = CGImageSourceCreateWithData(data as CFData, nil) else {
            return nil
        }
        let configuration: CFDictionary = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceShouldCacheImmediately: true,
            kCGImageSourceThumbnailMaxPixelSize: 4096,
        ] as CFDictionary
        return CGImageSourceCreateThumbnailAtIndex(source, 0, configuration)
    }

    private func fitImage() {
        guard let image = imageView.image, image.size.width > 0, image.size.height > 0, !bounds.isEmpty else {
            return
        }
        let ratio = min(bounds.width / image.size.width, bounds.height / image.size.height)
        let size = CGSize(width: image.size.width * ratio, height: image.size.height * ratio)
        imageView.frame = CGRect(origin: .zero, size: size)
        imageScroll.contentSize = size
        centerImage()
    }

    private func centerImage() {
        let horizontal = max(0, (imageScroll.bounds.width - imageScroll.contentSize.width) / 2)
        let vertical = max(0, (imageScroll.bounds.height - imageScroll.contentSize.height) / 2)
        imageScroll.contentInset = UIEdgeInsets(top: vertical, left: horizontal, bottom: vertical, right: horizontal)
    }

    private func toggleZoom(_ tap: UITapGestureRecognizer) {
        guard imageView.image != nil else {
            return
        }
        let animated = !UIAccessibility.isReduceMotionEnabled
        if isZoomed {
            imageScroll.setZoomScale(1, animated: animated)
            return
        }
        let location = tap.location(in: imageView)
        let size = CGSize(width: imageScroll.bounds.width / 2.5, height: imageScroll.bounds.height / 2.5)
        let rectangle = CGRect(
            x: location.x - size.width / 2,
            y: location.y - size.height / 2,
            width: size.width,
            height: size.height
        )
        imageScroll.zoom(to: rectangle, animated: animated)
    }
}
