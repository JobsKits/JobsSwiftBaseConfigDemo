//
//  JobsMediaGridThumbnailView.swift
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import ImageIO
import AVFoundation
import UniformTypeIdentifiers

/// 供 UIKit 和 JobsAsyncUIKit 缩略图共用的后台视频首帧。
public enum JobsMediaGridThumbnail {
    private static let cache = VideoPosterCache()

    public static func videoPoster(for url: URL) async -> Data? {
        let cacheKey = url as NSURL
        if let data = cache.data.object(forKey: cacheKey) {
            return data as Data
        }
        let image = await VideoPosterRequest(url: url).image()
        guard !Task.isCancelled, let image else {
            return nil
        }
        let data = NSMutableData()
        guard let destination = CGImageDestinationCreateWithData(data, UTType.jpeg.identifier as CFString, 1, nil) else {
            return nil
        }
        CGImageDestinationAddImage(destination, image, nil)
        guard CGImageDestinationFinalize(destination) else {
            return nil
        }
        cache.data.setObject(data, forKey: cacheKey, cost: data.length)
        return data as Data
    }

    static func downsample(_ data: Data, maxPixelSize: Int) -> CGImage? {
        let sourceOptions: [CFString: Any] = [kCGImageSourceShouldCache: false]
        let thumbnailOptions: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceShouldCacheImmediately: true,
            kCGImageSourceThumbnailMaxPixelSize: maxPixelSize,
        ]
        guard let source = CGImageSourceCreateWithData(data as CFData, sourceOptions as CFDictionary) else {
            return nil
        }
        return CGImageSourceCreateThumbnailAtIndex(source, 0, thumbnailOptions as CFDictionary)
    }

    private final class VideoPosterRequest: @unchecked Sendable {
        private let queue = DispatchQueue(label: "jobs.mediaGrid.videoPoster")
        private let generator: AVAssetImageGenerator
        private var continuation: CheckedContinuation<CGImage?, Never>?
        private var cancelled = false

        init(url: URL) {
            generator = AVAssetImageGenerator(asset: AVURLAsset(url: url))
            generator.appliesPreferredTrackTransform = true
            generator.maximumSize = CGSize(width: 480, height: 480)
        }

        func image() async -> CGImage? {
            return await withTaskCancellationHandler {
                await withCheckedContinuation { continuation in
                    queue.async {
                        guard !self.cancelled else {
                            continuation.resume(returning: nil)
                            return
                        }
                        self.continuation = continuation
                        self.generator.generateCGImagesAsynchronously(forTimes: [NSValue(time: .zero)]) { _, frame, _, _, _ in
                            self.queue.async {
                                self.complete(frame)
                            }
                        }
                    }
                }
            } onCancel: {
                self.queue.async {
                    self.cancelled = true
                    self.complete(nil)
                    self.generator.cancelAllCGImageGeneration()
                }
            }
        }

        private func complete(_ image: CGImage?) {
            continuation?.resume(returning: image)
            continuation = nil
        }
    }

    private final class VideoPosterCache: @unchecked Sendable {
        let data = NSCache<NSURL, NSData>()

        init() {
            data.totalCostLimit = 8 * 1024 * 1024
        }
    }
}

@MainActor
final class JobsMediaGridThumbnailView: UIImageView {
    private var task: Task<Void, Never>?
    private var generation = 0

    init() {
        super.init(frame: .zero)
        contentMode = .scaleAspectFill
        clipsToBounds = true
    }

    required init?(coder: NSCoder) {
        return nil
    }

    deinit {
        task?.cancel()
    }

    func displayCustom(_ thumbnail: UIImage?) {
        generation &+= 1
        task?.cancel()
        image = thumbnail
    }

    func display(_ item: JobsMediaGridItem?) {
        generation &+= 1
        task?.cancel()
        image = nil
        guard let item else {
            return
        }
        let current = generation
        let work = Task.detached(priority: .userInitiated) { () -> CGImage? in
            let data: Data?
            switch item.kind {
            case .image(let source), .animatedImage(let source):
                data = source
            case .video(let url):
                data = await JobsMediaGridThumbnail.videoPoster(for: url)
            case .deferred:
                data = nil
            }
            guard !Task.isCancelled, let data else {
                return nil
            }
            return JobsMediaGridThumbnail.downsample(data, maxPixelSize: 540)
        }
        task = Task { [weak self] in
            let bitmap = await withTaskCancellationHandler {
                await work.value
            } onCancel: {
                work.cancel()
            }
            guard let self, !Task.isCancelled, generation == current else {
                return
            }
            image = bitmap.map { UIImage(cgImage: $0) }
        }
    }
}
