//
//  JobsAvatarDemoMediaView.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月27日，星期五.
//

import AVFoundation
import JobsByUIKit
import JobsSwiftDSL
import UIKit

@MainActor
final class JobsAvatarDemoMediaView: UIImageView {
    private var active = false
    private var playerLayer: AVPlayerLayer?

    init() {
        super.init(frame: .zero)
        for name in [UIApplication.didBecomeActiveNotification, UIApplication.willResignActiveNotification,
                     UIAccessibility.reduceMotionStatusDidChangeNotification] {
            NotificationCenter.default.addObserver(self, selector: #selector(applicationChanged(_:)), name: name, object: nil)
        }
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) is unavailable")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        playerLayer?.frame = bounds
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        updatePlayback()
    }

    func show(poster: UIImage?, frames: [UIImage], movie: URL?) {
        if let item = playerLayer?.player?.currentItem {
            NotificationCenter.default.removeObserver(self, name: .AVPlayerItemDidPlayToEndTime, object: item)
        }
        playerLayer?.player?.pause()
        playerLayer?.removeFromSuperlayer()
        playerLayer = nil
        stopAnimation()
            .byImage(poster)
            .byAnimationImages(frames.isEmpty ? nil : frames)
            .byAnimationDuration(1.2)
        if let movie {
            let video = AVPlayerLayer.avatarSample(movie)
            video.frame = bounds
            layer.addSublayer(video)
            playerLayer = video
            NotificationCenter.default.addObserver(self, selector: #selector(movieFinished(_:)),
                                                   name: .AVPlayerItemDidPlayToEndTime, object: video.player?.currentItem)
        }
        updatePlayback()
    }

    func setVisible(_ visible: Bool) {
        active = visible
        updatePlayback()
    }

    @objc private func applicationChanged(_ notification: Notification) {
        if notification.name == UIApplication.willResignActiveNotification {
            playerLayer?.player?.pause()
            stopAnimation()
        } else {
            updatePlayback()
        }
    }

    @objc private func movieFinished(_ notification: Notification) {
        guard let item = notification.object as? AVPlayerItem, item === playerLayer?.player?.currentItem else {
            return
        }
        playerLayer?.player?.seek(to: .zero)
        updatePlayback()
    }

    private func updatePlayback() {
        if active, window != nil, UIApplication.shared.applicationState == .active, !UIAccessibility.isReduceMotionEnabled {
            playerLayer?.player?.play()
            if animationImages?.isEmpty == false {
                startAnimation()
            }
        } else {
            playerLayer?.player?.pause()
            stopAnimation()
        }
    }
}

private extension AVPlayerLayer {
    static func avatarSample(_ url: URL) -> AVPlayerLayer {
        let player = AVPlayer(url: url)
        player.isMuted = true
        let layer = AVPlayerLayer(player: player)
        layer.videoGravity = .resizeAspectFill
        return layer
    }
}
