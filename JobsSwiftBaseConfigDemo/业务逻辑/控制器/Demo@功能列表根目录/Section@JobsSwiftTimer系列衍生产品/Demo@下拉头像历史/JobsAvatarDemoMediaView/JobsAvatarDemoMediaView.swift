//
//  JobsAvatarDemoMediaView.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月27日，星期五.
//

import UIKit
import SnapKit            // 自动布局约束
import Jobsl10n           // 界面本地化
import JobsByUIKit        // UIKit 控件与配置封装
import JobsSwiftDSL       // 链式配置扩展
import JobsAvatarHistory  // 头像历史组件

@MainActor
final class JobsAvatarDemoMediaView: UIImageView {
    private var active = false
    private var stagedMovie: URL?
    private lazy var video = JobsAvatarHistoryVideoView(frame: .zero)

    init() {
        super.init(frame: .zero)
        byUserInteractionEnabled(true)
        video.downloadingTitle = "下载中".tr
        video.enableSoundTitle = "开启视频声音".tr
        video.disableSoundTitle = "关闭视频声音".tr
        video.byHidden(true).byAddTo(self) { make in
            make.edges.equalToSuperview()
        }
        for name in [UIApplication.didBecomeActiveNotification,
                     UIApplication.willResignActiveNotification,
                     UIAccessibility.reduceMotionStatusDidChangeNotification] {
            NotificationCenter.default.addObserver(self, selector: #selector(applicationChanged(_:)), name: name, object: nil)
        }
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) is unavailable")
    }

    deinit {
        if let stagedMovie {
            try? FileManager.default.removeItem(at: stagedMovie)
        }
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        updatePlayback()
    }

    func show(poster: UIImage?, frames: [UIImage], movie: URL?) {
        stopAnimation()
            .byImage(poster)
            .byAnimationImages(frames.isEmpty ? nil : frames)
            .byAnimationDuration(1.2)
        video.byHidden(movie == nil)
        video.configure(identifier: movie?.lastPathComponent, download: { [weak self] progress in
            guard let self, let movie else {
                throw CancellationError()
            }
            return try await self.stageSample(movie, progress: progress)
        })
        updatePlayback()
    }

    private func stageSample(_ sample: URL, progress: @escaping JobsAvatarHistoryVideoView.Progress) async throws -> URL {
        if let stagedMovie, FileManager.default.fileExists(atPath: stagedMovie.path) {
            return stagedMovie
        }
        let source = try Data(contentsOf: sample, options: .mappedIfSafe)
        let target = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString).appendingPathExtension("mp4")
        try Data().write(to: target)
        let handle = try FileHandle(forWritingTo: target)
        defer {
            try? handle.close()
            if stagedMovie != target {
                try? FileManager.default.removeItem(at: target)
            }
        }
        progress(nil)
        for offset in stride(from: 0, to: source.count, by: max(1, source.count / 12)) {
            try await Task.sleep(nanoseconds: 65_000_000)
            let end = min(offset + max(1, source.count / 12), source.count)
            try handle.write(contentsOf: source[offset..<end])
            progress(Double(end) / Double(source.count))
        }
        try Task.checkCancellation()
        stagedMovie = target
        return target
    }

    func setVisible(_ visible: Bool) {
        active = visible
        updatePlayback()
    }

    @objc private func applicationChanged(_ notification: Notification) {
        if notification.name == UIApplication.willResignActiveNotification {
            video.setVisible(false)
            stopAnimation()
        } else {
            updatePlayback()
        }
    }

    private func updatePlayback() {
        let playing = active && window != nil && UIApplication.shared.applicationState == .active
            && !UIAccessibility.isReduceMotionEnabled
        video.setVisible(playing && !video.isHidden)
        if playing, animationImages?.isEmpty == false {
            startAnimation()
        } else {
            stopAnimation()
        }
    }
}
