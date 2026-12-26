//
//  JobsVoicePlaybackStabilityTests.swift
//  JobsVoicePlayback
//
//  Created by Jobs on 2026年11月29日，星期日.
//

import UIKit
import XCTest
import JobsByUIKit                  // UIKit 控件与配置封装
@testable import JobsVoicePlayback  // 语音播放与波形

final class JobsVoicePlaybackStabilityTests: XCTestCase {

    func testWaveformSamplesNormalizeLocalAudioAndRecoverFromMissingFile() throws {
        let url = temporaryAudioURL()
        defer {
            try? FileManager.default.removeItem(at: url)
        }
        XCTAssertNil(JobsVoiceWaveformView.samples(in: url))

        try writeWaveformFixture(to: url)
        let samples = try XCTUnwrap(JobsVoiceWaveformView.samples(in: url))
        XCTAssertEqual(samples.duration, 0.6, accuracy: 0.001)
        XCTAssertEqual(samples.amplitudes.count, 48)
        for peak in samples.amplitudes.prefix(24) {
            XCTAssertEqual(peak, 0.5, accuracy: 0.001)
        }
        for peak in samples.amplitudes.suffix(24) {
            XCTAssertEqual(peak, 1, accuracy: 0.001)
        }
    }

    @MainActor
    func testWaveformAccessibilityScrubbingClampsToPlaybackBounds() {
        let waveform = JobsVoiceWaveformView(frame: .zero)
        var positions: [Double] = []
        XCTAssertFalse(waveform.isAccessibilityElement)

        waveform.onSeek = { positions.append($0) }
        XCTAssertTrue(waveform.isAccessibilityElement)
        XCTAssertTrue(waveform.accessibilityTraits.contains(.adjustable))

        waveform.show(amplitudes: [1], progress: 0.25, played: .systemBlue, remaining: .systemGray)
        waveform.accessibilityIncrement()
        waveform.show(amplitudes: [1], progress: .infinity, played: .systemBlue, remaining: .systemGray)
        waveform.accessibilityIncrement()
        waveform.accessibilityDecrement()
        waveform.show(amplitudes: [1], progress: 1.5, played: .systemBlue, remaining: .systemGray)
        waveform.accessibilityDecrement()
        waveform.accessibilityIncrement()

        XCTAssertEqual(positions, [0.35,
                                   0.1,
                                   0,
                                   0.9,
                                   1])
        waveform.onSeek = nil
        XCTAssertFalse(waveform.isAccessibilityElement)
    }

    @MainActor
    func testPlaybackBarFollowsPlayingPausedAndClearedStates() throws {
        let bar = JobsVoicePlaybackBar(frame: .zero)
            .byColors(panel: .systemGray,
                      primary: .label,
                      secondary: .secondaryLabel,
                      accent: .systemBlue)
            .byPlayLabel("Play")
            .byPauseLabel("Pause")
            .byRateLabel("Playback speed")
            .byCloseLabel("Close")
        XCTAssertEqual(bar.backgroundColor,
                       .systemGray)
        let close = try button(in: bar,
                               identifiedBy: "voice.playback.close")
        XCTAssertEqual(close.accessibilityLabel,
                       "Close")
        XCTAssertTrue(bar.isHidden)

        let toggle = try button(in: bar, identifiedBy: "voice.playback.toggle")
        let rate = try button(in: bar, identifiedBy: "voice.playback.rate")
        let progress = try XCTUnwrap(bar.subviews.compactMap { $0 as? UIProgressView }.first)
        let playing = JobsVoicePlayback.State(id: "clip", elapsed: 2, duration: 8, rate: 2, isPlaying: true)
        bar.show(playing, title: "Clip")
        XCTAssertFalse(bar.isHidden)
        XCTAssertEqual(toggle.accessibilityLabel, "Pause")
        XCTAssertEqual(rate.accessibilityLabel, "Playback speed")
        XCTAssertEqual(rate.accessibilityValue, "2×")
        XCTAssertEqual(progress.progress, 0.25)

        let paused = JobsVoicePlayback.State(id: "clip", elapsed: 4, duration: 8, rate: 3, isPlaying: false)
        bar.show(paused, title: "Clip")
        XCTAssertEqual(toggle.accessibilityLabel, "Play")
        XCTAssertEqual(rate.accessibilityValue, "3×")
        XCTAssertEqual(progress.progress, 0.5)

        bar.show(nil, title: "")
        XCTAssertTrue(bar.isHidden)
        XCTAssertEqual(progress.progress, 0)
    }

    @MainActor
    func testPlaybackBarButtonsCallTheirOwnActions() throws {
        var actions: [String] = []
        let bar = JobsVoicePlaybackBar(frame: .zero)
            .byOnToggle {
                actions.append("toggle")
            }
            .byOnChangeRate {
                actions.append("rate")
            }
            .byOnClose {
                actions.append("close")
            }
        bar.show(JobsVoicePlayback.State(id: "clip", elapsed: 0, duration: 8, rate: 1, isPlaying: false),
                 title: "Clip")

        try button(in: bar, identifiedBy: "voice.playback.toggle").performTap()
        try button(in: bar, identifiedBy: "voice.playback.rate").performTap()
        try button(in: bar, identifiedBy: "voice.playback.close").performTap()

        XCTAssertEqual(actions, ["toggle",
                                 "rate",
                                 "close"])
    }

    @MainActor
    func testCancelledPlayDoesNotPublishPlaybackState() async {
        var updates: [JobsVoicePlayback.State?] = []
        let player = JobsVoicePlayback().byOnChange { state in
            updates.append(state)
        }
        let url = temporaryAudioURL()
        let task = Task { @MainActor in
            withUnsafeCurrentTask { current in
                current?.cancel()
            }
            try await player.play(url, id: "cancelled")
        }

        do {
            try await task.value
            XCTFail("A pre-cancelled playback request must throw")
        } catch is CancellationError {
            XCTAssertNil(player.state)
            XCTAssertTrue(updates.isEmpty)
        } catch {
            XCTFail("Expected CancellationError, received \(error)")
        }
    }

    @MainActor
    private func button(in bar: JobsVoicePlaybackBar, identifiedBy identifier: String) throws -> UIButton {
        let row = try XCTUnwrap(bar.subviews.compactMap { $0 as? UIStackView }.first)
        return try XCTUnwrap(row.arrangedSubviews.compactMap { $0 as? UIButton }.first {
            $0.accessibilityIdentifier == identifier
        })
    }

    private func temporaryAudioURL() -> URL {
        FileManager.default.temporaryDirectory
            .appendingPathComponent("JobsVoicePlaybackStability-\(UUID().uuidString).wav")
    }

    private func writeWaveformFixture(to url: URL) throws {
        // RIFF PCM, mono, 16-bit, 8 kHz. Each half occupies exactly 24 waveform bars.
        var data = Data([0x52,
                         0x49,
                         0x46,
                         0x46,
                         0xA4,
                         0x25,
                         0x00,
                         0x00,
                         0x57,
                         0x41,
                         0x56,
                         0x45,
                         0x66,
                         0x6D,
                         0x74,
                         0x20,
                         0x10,
                         0x00,
                         0x00,
                         0x00,
                         0x01,
                         0x00,
                         0x01,
                         0x00,
                         0x40,
                         0x1F,
                         0x00,
                         0x00,
                         0x80,
                         0x3E,
                         0x00,
                         0x00,
                         0x02,
                         0x00,
                         0x10,
                         0x00,
                         0x64,
                         0x61,
                         0x74,
                         0x61,
                         0x80,
                         0x25,
                         0x00,
                         0x00,])
        for highByte: UInt8 in [0x10,
                                0x40] {
            for _ in 0..<2_400 {
                data.append(0)
                data.append(highByte)
            }
        }
        try data.write(to: url)
    }
}
