//
//  JobsVoicePlaybackDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月27日，星期五.
//

import UIKit
import AVFoundation
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsVoicePlayback     // 语音播放与波形
import JobsSwiftBaseDefines  // 基础常量与系统工具

@MainActor
final class JobsVoicePlaybackDemoVC: UIViewController, UITableViewDataSource, UITableViewDelegate {
    private struct Clip {
        let id: String
        let file: URL
        let title: String
        let isTemporary: Bool
        let samples: JobsVoiceWaveformView.Samples?
    }

    private lazy var player: JobsVoicePlayback = JobsVoicePlayback().byOnChange { [weak self] state in
        guard let self else {
            return
        }
        let clip = self.clips.first { $0.id == state?.id }
        self.bar.show(state,
                      title: clip?.title ?? "")
        self.refreshVisibleClips()
    }
    private var clips: [Clip] = []
    private var playbackTask: Task<Void, Never>?
    private var pendingPlayback: UUID?
    private var recording: (owner: UUID, file: URL)?
    private var isStartingRecording = false
    private var isFinishingRecording = false
    private var isRequestingMicrophone = false
    private lazy var bar: JobsVoicePlaybackBar = JobsVoicePlaybackBar.jobsMake { bar in
        bar.byPlayLabel("播放".tr)
            .byPauseLabel("暂停".tr)
            .byRateLabel("播放倍速".tr)
            .byCloseLabel("关闭".tr)
            .byOnToggle { [weak self] in
                self?.player.toggle()
            }
            .byOnChangeRate { [weak self] in
                self?.player.cycleRate()
            }
            .byOnClose { [weak self] in
                self?.player.stop()
            }
    }
    private lazy var table = UITableView(frame: .zero, style: .plain)
        .byDataSource(self)
        .byDelegate(self)
        .byContentInsetAdjustmentBehavior(.never)
        .bySeparatorStyle(.none)
        .byRowHeight(70)
        .byRegisterCellOnID(CellCls: UITableViewCell.self, ID: "clip")
    private lazy var microphone = UIButton.sys()
        .byTitle("录制语音".tr)
        .byImage(UIImage(systemName: "mic"))
        .byAccessibilityIdentifier("voice.demo.record")
        .onTap { [weak self] _ in self?.toggleRecording() }

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "语音消息与倍速播放".tr)
        view.byBackgroundColor(.systemBackground)
        let guide = view.safeAreaLayoutGuide
        microphone.byAddTo(view) { make in
            make.leading.trailing.bottom.equalTo(guide).inset(12)
            make.height.greaterThanOrEqualTo(44)
        }
        let content = UIStackView.jobsMake { stack in
            stack.byAxis(.vertical).bySpacing(10).byAddArrangedSubviews([bar,
                                                                         table])
        }
        content.byAddTo(view) { [unowned self] make in
            make.leading.trailing.equalTo(guide).inset(16)
            make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(8)
            make.bottom.equalTo(self.microphone.snp.top).offset(-8)
        }
        NotificationCenter.default.addObserver(self, selector: #selector(cancelRecording),
                                               name: UIApplication.didEnterBackgroundNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(cancelRecording),
                                               name: AVAudioSession.interruptionNotification, object: nil)
        do {
            appendClip(try makeSample(), temporary: false)
        } catch {
            showError("无法加载示例语音".tr, error: error)
        }
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        guard isMovingFromParent || isBeingDismissed || navigationController?.isBeingDismissed == true else {
            return
        }
        isRequestingMicrophone = false
        cancelRecording()
        stopPlayback()
        for clip in clips {
            try? FileManager.default.removeItem(at: clip.file)
        }
        clips.removeAll()
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return clips.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "clip", for: indexPath)
        cell.selectionStyle = .none
        let clip = clips[indexPath.row]
        if let stack = cell.contentView.subviews.compactMap({ $0 as? UIStackView }).first {
            configureClip(stack, clip: clip)
            return cell
        }
        let button = UIButton.sys().byAccessibilityIdentifier("voice.demo.message")
        button.snp.makeConstraints { make in
            make.width.height.equalTo(44)
        }
        let waveform = JobsVoiceWaveformView(frame: .zero).byAccessibilityIdentifier("voice.demo.waveform")
        waveform.accessibilityLabel = "语音播放进度".tr
        waveform.snp.makeConstraints { make in
            make.height.equalTo(25)
        }
        let times = UILabel.jobsMake { $0.byFont(.preferredFont(forTextStyle: .caption1)).byTextColor(.secondaryLabel) }
        let track = UIStackView.jobsMake { stack in
            stack.byAxis(.vertical).bySpacing(3).byAddArrangedSubviews([waveform,
                                                                        times])
        }
        let stack = UIStackView.jobsMake { stack in
            stack.byAxis(.horizontal).byAlignment(.center).bySpacing(8).byAddArrangedSubviews([button,
                                                                                               track])
        }
        stack.byAddTo(cell.contentView) { make in
            make.edges.equalToSuperview().inset(6)
        }
        button.onTap { [weak self, weak cell] _ in
            guard let self, let cell, let path = self.table.indexPath(for: cell), self.clips.indices.contains(path.row) else {
                return
            }
            self.activateVoice(self.clips[path.row])
        }
        configureClip(stack, clip: clip)
        return cell
    }

    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath)
        -> UISwipeActionsConfiguration? {
        let clip = clips[indexPath.row]
        guard clip.isTemporary else {
            return nil
        }
        let action = UIContextualAction(style: .destructive, title: "删除".tr) { [weak self] _, _, completion in
            guard let self, let index = self.clips.firstIndex(where: { $0.id == clip.id }) else {
                completion(false)
                return
            }
            if self.player.state?.id == clip.id || self.pendingPlayback != nil {
                self.stopPlayback()
            }
            self.clips.remove(at: index)
            self.table.deleteRows(at: [IndexPath(row: index, section: 0)], with: .automatic)
            try? FileManager.default.removeItem(at: clip.file)
            completion(true)
        }
        let configuration = UISwipeActionsConfiguration(actions: [action])
        configuration.performsFirstActionWithFullSwipe = false
        return configuration
    }

    private func configureClip(_ stack: UIStackView, clip: Clip) {
        guard let button = stack.arrangedSubviews.first as? UIButton,
              let track = stack.arrangedSubviews.last as? UIStackView,
              let waveform = track.arrangedSubviews.first as? JobsVoiceWaveformView,
              let times = track.arrangedSubviews.last as? UILabel else {
            return
        }
        let state = player.state?.id == clip.id ? player.state : nil
        button.byImage(UIImage(systemName: state?.isPlaying == true ? "pause.circle.fill" : "play.circle.fill"))
            .byAccessibilityLabel(clip.title)
        button.byAccessibilityIdentifier(clip.isTemporary ? "voice.demo.recording" : "voice.demo.message")
        waveform.onSeek = { [weak self] fraction in self?.activateVoice(clip, seekTo: fraction) }
        let duration = state?.duration ?? clip.samples?.duration ?? 0
        let elapsed = state?.elapsed ?? 0
        waveform.show(amplitudes: clip.samples?.amplitudes ?? [], progress: elapsed / max(duration, 0.001),
                      played: .systemBlue, remaining: .systemBlue.withAlphaComponent(0.38))
        times.byText(JobsVoicePlaybackBar.clock(elapsed) + " / " + JobsVoicePlaybackBar.clock(duration))
    }

    private func refreshVisibleClips() {
        for path in table.indexPathsForVisibleRows ?? [] where clips.indices.contains(path.row) {
            if let stack = table.cellForRow(at: path)?.contentView.subviews.compactMap({ $0 as? UIStackView }).first {
                configureClip(stack, clip: clips[path.row])
            }
        }
    }

    private func appendClip(_ file: URL, temporary: Bool) {
        let clip = Clip(id: UUID().uuidString, file: file,
                        title: (temporary ? "录制的语音" : "示例语音").tr, isTemporary: temporary,
                        samples: JobsVoiceWaveformView.samples(in: file))
        clips.append(clip)
        table.reloadData()
    }

    private func activateVoice(_ clip: Clip, seekTo fraction: Double? = nil) {
        guard recording == nil, !isFinishingRecording else {
            return
        }
        if player.state?.id == clip.id {
            if let fraction {
                player.seek(to: fraction)
            } else {
                player.toggle()
            }
            return
        }
        stopPlayback()
        let request = UUID()
        pendingPlayback = request
        playbackTask = Task { [weak self] in
            guard let self else {
                return
            }
            defer {
                if self.pendingPlayback == request {
                    self.pendingPlayback = nil
                    self.playbackTask = nil
                }
            }
            do {
                try await self.player.play(clip.file, id: clip.id, from: fraction ?? 0)
            } catch where !Task.isCancelled && !(error is CancellationError) {
                self.showError("无法播放".tr, error: error)
            } catch {}
        }
    }

    private func stopPlayback() {
        playbackTask?.cancel()
        playbackTask = nil
        pendingPlayback = nil
        player.stop()
    }

    private func toggleRecording() {
        if recording != nil {
            finishRecording(keep: !isStartingRecording)
            return
        }
        guard !isRequestingMicrophone, !isFinishingRecording else {
            return
        }
        isRequestingMicrophone = true
        Task { [weak self] in
            let allowed: Bool
            if #available(iOS 17, *) {
                allowed = await AVAudioApplication.requestRecordPermission()
            } else {
                allowed = await withCheckedContinuation { continuation in
                    AVAudioSession.sharedInstance().requestRecordPermission { continuation.resume(returning: $0) }
                }
            }
            guard let self, self.isRequestingMicrophone else {
                return
            }
            self.isRequestingMicrophone = false
            guard self.viewIfLoaded?.window != nil else {
                return
            }
            guard allowed else {
                self.showError("请在设置中允许麦克风访问".tr)
                return
            }
            await self.beginRecording()
        }
    }

    private func beginRecording() async {
        stopPlayback()
        let owner = UUID()
        let file = FileManager.default.temporaryDirectory.appendingPathComponent(owner.uuidString + ".m4a")
        recording = (owner, file)
        isStartingRecording = true
        microphone.byTitle("正在准备录音…".tr)
        do {
            try await JobsVoicePlayback.activateRecording(owner)
            guard recording?.owner == owner else {
                return
            }
            try await JobsVoicePlayback.startRecording(owner, to: file) { url in
                try AVAudioRecorder(url: url, settings: [AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
                                                         AVSampleRateKey: 24_000, AVNumberOfChannelsKey: 1])
            }
            guard recording?.owner == owner else {
                return
            }
            isStartingRecording = false
            microphone.byTitle("结束录音".tr)
        } catch {
            guard recording?.owner == owner else {
                return
            }
            finishRecording(keep: false)
            showError("无法录音".tr, error: error)
        }
    }

    @objc private func cancelRecording() {
        finishRecording(keep: false)
    }

    private func finishRecording(keep: Bool) {
        guard let recording else {
            return
        }
        self.recording = nil
        isStartingRecording = false
        isFinishingRecording = true
        microphone.byTitle("录制语音".tr)
        JobsVoicePlayback.finishRecording(recording.owner) { [weak self] duration in
            self?.isFinishingRecording = false
            if let self, keep, duration >= 0.12, self.viewIfLoaded?.window != nil {
                self.appendClip(recording.file, temporary: true)
            } else {
                try? FileManager.default.removeItem(at: recording.file)
            }
        }
    }

    private func showError(_ title: String, error: Error? = nil) {
        guard viewIfLoaded?.window != nil else {
            return
        }
        let alert = UIAlertController(title: title, message: error?.localizedDescription, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "关闭".tr, style: .cancel))
        present(alert, animated: true)
    }

    private func makeSample() throws -> URL {
        let sampleRate: Double = 16_000
        let frameCount = AVAudioFrameCount(sampleRate * 90)
        guard let format = AVAudioFormat(standardFormatWithSampleRate: sampleRate, channels: 1),
              let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: frameCount),
              let output = buffer.floatChannelData?[0] else {
            throw CocoaError(.fileWriteUnknown)
        }
        buffer.frameLength = frameCount
        for index in 0..<Int(frameCount) {
            let time = Double(index) / sampleRate
            let phase = time.truncatingRemainder(dividingBy: 0.8)
            let amplitude = max(0, sin(phase * .pi / 0.4)) * 0.12
            output[index] = Float(amplitude * sin(2 * .pi * (220 + 110 * Double((index / 12_800) % 3)) * time))
        }
        let url = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString + ".caf")
        let file = try AVAudioFile(forWriting: url, settings: format.settings)
        try file.write(from: buffer)
        return url
    }
}
