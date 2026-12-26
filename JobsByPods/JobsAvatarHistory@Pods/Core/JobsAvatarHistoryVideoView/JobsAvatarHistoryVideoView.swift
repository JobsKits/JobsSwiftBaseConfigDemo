//
//  JobsAvatarHistoryVideoView.swift
//  JobsAvatarHistory
//
//  Created by Jobs on 2026年11月28日，星期六.
//

import UIKit
import AVFoundation
import SnapKit       // 自动布局约束
import BMPlayer      // 媒体播放器
import JobsByUIKit   // UIKit 控件与配置封装
import JobsSwiftDSL  // 链式配置扩展

@MainActor
public final class JobsAvatarHistoryVideoView: UIView, BMPlayerLayerViewDelegate {
    public typealias Progress = @MainActor @Sendable (Double?) -> Void
    public typealias Download = @MainActor (@escaping Progress) async throws -> URL

    public var downloadingTitle = "Downloading"
    public var enableSoundTitle = "Turn video sound on"
    public var disableSoundTitle = "Turn video sound off"

    private var identifier: String?
    private var source: Download?
    private var visible = false
    private var revision = UUID()
    private var work: Task<Void, Never>?
    private var player: BMPlayerLayerView?
    private var canPlaySound = false
    private let audioSession = JobsAvatarHistoryAudioSession()
    private lazy var buffering = UIActivityIndicatorView(style: .large)
        .byColor(.white)
        .byAccessibilityIdentifier("jobs.avatarHistory.videoBuffering")
    private lazy var titleLabel = UILabel.jobsMake {
        $0.byTextColor(.white)
            .byTextAlignment(.center)
            .byNumberOfLines(0)
    }
    private lazy var progressBar = UIProgressView.jobsMake {
        $0.byProgressTintColor(.white)
            .byTrackTintColor(UIColor.white.withAlphaComponent(0.35))
    }
    private lazy var spinner = UIActivityIndicatorView.jobsMake {
        $0.byColor(.white)
    }
    private lazy var status = UIStackView.jobsMake {
        $0.byAxis(.vertical)
            .bySpacing(8)
            .byBackgroundColor(UIColor.black.withAlphaComponent(0.85))
            .byCornerRadius(12)
            .byLayoutMargins(UIEdgeInsets(top: 10, left: 14, bottom: 10, right: 14))
            .byLayoutMarginsRelativeArrangement(true)
            .byAddArrangedSubviews([titleLabel,
                                    progressBar,
                                    spinner])
            .byHidden(true)
            .byAccessibilityIdentifier("jobs.avatarHistory.videoDownload")
    }
    private lazy var soundButton = UIButton.sys()
        .byBackgroundColor(UIColor.black.withAlphaComponent(0.75))
        .byCornerRadius(22)
        .byTintColor(.white)
        .byHidden(true)
        .byAccessibilityIdentifier("jobs.avatarHistory.videoSound")
        .onTap { [weak self] _ in self?.toggleSound() }

    public override init(frame: CGRect) {
        super.init(frame: frame)
        byClipsToBounds(true)
        buffering.hidesWhenStopped = true
        buffering.byAddTo(self) { make in
            make.center.equalToSuperview()
        }
        status.byAddTo(self) { make in
            make.center.equalToSuperview()
            make.leading.greaterThanOrEqualToSuperview().inset(12)
            make.trailing.lessThanOrEqualToSuperview().inset(12)
            make.width.greaterThanOrEqualTo(138).priority(999)
        }
        soundButton.byAddTo(self) { make in
            make.top.trailing.equalToSuperview().inset(12)
            make.size.equalTo(44)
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
        work?.cancel()
        NotificationCenter.default.removeObserver(self)
    }

    public override func didMoveToWindow() {
        super.didMoveToWindow()
        updatePlayback()
    }

    public func configure(identifier: String?, localFile: URL? = nil, download: Download? = nil) {
        guard self.identifier != identifier else {
            return
        }
        stopLoading()
        releasePlayer()
        self.identifier = identifier
        source = download
        if let localFile {
            source = { _ in localFile }
        }
        updatePlayback()
    }

    public func setVisible(_ visible: Bool) {
        self.visible = visible
        updatePlayback()
    }

    @objc private func applicationChanged(_ notification: Notification) {
        updatePlayback(active: notification.name != UIApplication.willResignActiveNotification)
    }

    private func updatePlayback(active: Bool = true) {
        guard active, visible, window != nil, UIApplication.shared.applicationState == .active,
              !UIAccessibility.isReduceMotionEnabled else {
            stopLoading()
            releasePlayer()
            soundButton.byHidden(true)
            return
        }
        soundButton.byHidden(!canPlaySound)
        if player != nil {
            return
        }
        guard let source, work == nil else {
            return
        }
        let stamp = revision
        showProgress(nil)
        work = Task { [weak self] in
            defer {
                if let self, self.revision == stamp {
                    self.work = nil
                    self.hideProgress()
                }
            }
            guard let path = try? await source({ [weak self] progress in
                guard let self, self.revision == stamp, self.work != nil else {
                    return
                }
                self.showProgress(progress)
            }), path.isFileURL, !Task.isCancelled, self?.revision == stamp else {
                return
            }
            let asset = AVURLAsset(url: path)
            let audio = (try? await asset.loadTracks(withMediaType: .audio))?.isEmpty == false
            guard let self, !Task.isCancelled, self.revision == stamp else {
                return
            }
            self.startPlayer(with: asset, hasAudio: audio)
        }
    }

    private func startPlayer(with asset: AVURLAsset, hasAudio: Bool) {
        let player = BMPlayerLayerView()
        player.backgroundColor = .black
        player.isUserInteractionEnabled = false
        insertSubview(player, at: 0)
        player.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        self.player = player
        canPlaySound = hasAudio
        player.delegate = self
        player.playAsset(asset: asset)
        player.player?.isMuted = true
        buffering.startAnimating()
        refreshSound()
        soundButton.byHidden(!canPlaySound)
    }

    private func releasePlayer() {
        mute()
        buffering.stopAnimating()
        guard let player else {
            return
        }
        self.player = nil
        player.delegate = nil
        player.prepareToDeinit()
        player.removeFromSuperview()
        canPlaySound = false
    }

    public nonisolated func bmPlayer(player: BMPlayerLayerView, playerStateDidChange state: BMPlayerState) {
        let update: @MainActor @Sendable (JobsAvatarHistoryVideoView, BMPlayerLayerView) -> Void
        switch state {
        case .buffering:
            update = { view, _ in
                view.buffering.startAnimating()
            }
        case .bufferFinished:
            update = { view, player in
                view.buffering.stopAnimating()
                player.player?.play()
            }
        case .playedToTheEnd:
            update = { view, player in
                player.seek(to: 0) { [weak view, weak player] in
                    guard let view, let player, view.player === player else {
                        return
                    }
                    player.play()
                }
            }
        case .error, .notSetURL:
            update = { view, _ in
                view.releasePlayer()
                view.soundButton.byHidden(true)
            }
        case .readyToPlay:
            return
        }
        DispatchQueue.main.async { [weak self, weak player] in
            guard let self, let player, self.player === player else {
                return
            }
            update(self,
                   player)
        }
    }

    public nonisolated func bmPlayer(player: BMPlayerLayerView, loadedTimeDidChange loadedDuration: TimeInterval,
                                     totalDuration: TimeInterval) {}
    public nonisolated func bmPlayer(player: BMPlayerLayerView, playTimeDidChange currentTime: TimeInterval,
                                     totalTime: TimeInterval) {}
    public nonisolated func bmPlayer(player: BMPlayerLayerView, playerIsPlaying playing: Bool) {}

    private func showProgress(_ progress: Double?) {
        status.byHidden(false)
        if let progress, progress.isFinite {
            let value = max(0, min(1, progress))
            titleLabel.byText(downloadingTitle + " " + value.formatted(.percent.precision(.fractionLength(0))))
            spinner.stopAnimating()
            spinner.byHidden(true)
            progressBar.byHidden(false).byProgress(Float(value))
        } else {
            titleLabel.byText(downloadingTitle)
            progressBar.byHidden(true)
            spinner.byHidden(false).startAnimating()
        }
    }

    private func hideProgress() {
        spinner.stopAnimating()
        status.byHidden(true)
    }

    private func stopLoading() {
        revision = UUID()
        work?.cancel()
        work = nil
        hideProgress()
    }

    private func toggleSound() {
        guard visible, let player = player?.player, canPlaySound else {
            return
        }
        if player.isMuted {
            audioSession.enable { [weak self, weak player] enabled in
                guard let self, let player, player === self.player?.player else {
                    return
                }
                player.isMuted = !enabled
                self.refreshSound()
            }
        } else {
            mute()
        }
    }

    private func mute() {
        player?.player?.isMuted = true
        audioSession.disable()
        refreshSound()
    }

    private func refreshSound() {
        let muted = player?.player?.isMuted != false
        soundButton.byImage((muted ? "speaker.slash.fill" : "speaker.wave.2.fill").sysImg)
            .byAccessibilityLabel(muted ? enableSoundTitle : disableSoundTitle)
    }
}
