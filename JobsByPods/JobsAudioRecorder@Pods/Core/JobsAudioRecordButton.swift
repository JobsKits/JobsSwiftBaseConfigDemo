//
//  JobsAudioRecordButton.swift
//  JobsAudioRecorder
//
//  Created by Jobs on 2026年7月14日，星期二.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftTimer        // 计时器封装
import JobsFuseAnimation     // 融合动画组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

public final class JobsAudioRecordButton: UIButton {

    public var duration: TimeInterval = 60
    public var minimumValidDuration: TimeInterval = 3
    public var onBegin: (() -> Bool)?
    public var onFinish: (() -> Void)?
    public var onCancel: (() -> Void)?
    public var onTooShort: (() -> Void)?

    private let outerRingLayer = CAShapeLayer.jobsMake { _ in }
    private let innerLayer = CAShapeLayer.jobsMake { _ in }
    private var countdown: JobsSwiftTimerCountdown?
    private var active = false
    private var activeMinimumDuration: TimeInterval = 3
    private var recordingStartedAt: TimeInterval = 0

    public override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }

    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        commonInit()
    }

    private func commonInit() {
        backgroundColor = JobsCor.clear
        accessibilityLabel = "按住录音"
        layer.insertSublayer(innerLayer,
                             at: 0)
        layer.addSublayer(outerRingLayer)
        outerRingLayer
            .byFillColor(JobsCor.clear)
            .byStrokeColor(JobsCor.white)
            .byLineWidth(4)
            .byLineCap(.round)
        innerLayer.byFillColor(JobsCor.white)
        addTarget(self,
                  action: #selector(touchDown),
                  for: .touchDown)
        addTarget(self,
                  action: #selector(touchUpInside),
                  for: .touchUpInside)
        addTarget(self,
                  action: #selector(touchCancelled),
                  for: [.touchDragExit, .touchCancel, .touchUpOutside])
    }


    public override func layoutSubviews() {
        super.layoutSubviews()
        outerRingLayer.byFrame(bounds)
        innerLayer.byFrame(bounds)
        outerRingLayer.byPath(UIBezierPath.make(ovalIn: bounds.insetBy(dx: 4,
                                                                       dy: 4)).cgPath)
        innerLayer.byPath(UIBezierPath.make(ovalIn: bounds.insetBy(dx: 14,
                                                                   dy: 14)).cgPath)
        byFuseOuterRingLayoutIfNeeded()
    }

    @objc private func touchDown() {
        guard !active, duration.isFinite, duration > 0, minimumValidDuration.isFinite, minimumValidDuration >= 0 else {
            return
        }
        active = true
        guard onBegin?() ?? true else {
            active = false
            return
        }
        activeMinimumDuration = minimumValidDuration
        recordingStartedAt = ProcessInfo.processInfo.systemUptime
        accessibilityLabel = "松开保存"
        let normalizedDuration = max(1,
                                     duration)
        let thresholdProgress = max(0,
                                    min(1,
                                        activeMinimumDuration / normalizedDuration))
        byFusePressStart(ringConfig: JobsFuseOuterRingConfig(lineWidth: 4,
                                                             strokeColor: JobsCor.systemRed,
                                                             trackColor: nil,
                                                             growDuration: normalizedDuration,
                                                             repeatsWhileHolding: false,
                                                             retreatDuration: 0.22,
                                                             fadeOutDuration: 0.06,
                                                             inset: 2,
                                                             startsFromTop: true,
                                                             thresholdProgress: thresholdProgress,
                                                             thresholdColor: JobsCor.white),
                         scale: 1.08)
        let countdown = JobsSwiftTimerCountdown(duration: normalizedDuration)
        countdown.onFinished = { [weak self] _ in
            self?.finish(automatically: true)
        }
        self.countdown = countdown
        countdown.start()
    }

    @objc private func touchUpInside() {
        finish(automatically: false)
    }

    public override func didMoveToWindow() {
        super.didMoveToWindow()
        if window == nil {
            cancelRecording()
        }
    }

    /// 页面复用或退出时终止当前按住录音。
    public func cancelRecording() {
        touchCancelled()
    }

    @objc private func touchCancelled() {
        guard active else {
            return
        }
        active = false
        resetVisuals()
        onCancel?()
    }

    private func finish(automatically: Bool) {
        guard active else {
            return
        }
        let recordedDuration = max(0,
                                   ProcessInfo.processInfo.systemUptime - recordingStartedAt)
        let tooShort = recordedDuration < activeMinimumDuration
        active = false
        resetVisuals()
        if tooShort {
            onCancel?()
            onTooShort?()
        } else {
            onFinish?()
        }
    }

    deinit {
        countdown?.cancel()
    }

    private func resetVisuals() {
        countdown?.cancel()
        countdown = nil
        recordingStartedAt = 0
        accessibilityLabel = "按住录音"
        byFusePressStop()
    }
}
