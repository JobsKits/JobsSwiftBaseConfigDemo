//
//  JobsVoiceWaveformView.swift
//  JobsVoicePlayback
//
//  Created by Jobs on 2026年11月27日，星期五.
//

import AVFoundation
import UIKit

@MainActor
public final class JobsVoiceWaveformView: UIView, UIGestureRecognizerDelegate {

    public struct Samples: Sendable {
        public let amplitudes: [CGFloat]
        public let duration: TimeInterval
    }

    private final class CachedSamples: NSObject {
        let value: Samples

        init(_ value: Samples) {
            self.value = value
        }
    }

    private nonisolated(unsafe) static let cache: NSCache<NSURL, CachedSamples> = {
        let cache = NSCache<NSURL, CachedSamples>()
        cache.countLimit = 128
        return cache
    }()
    private nonisolated static let barCount = 48

    public var onSeek: ((Double) -> Void)? {
        didSet {
            isAccessibilityElement = onSeek != nil
        }
    }

    private var dragProgress: Double?
    private var amplitudes: [CGFloat] = []
    private var progress: Double = 0
    private var played = UIColor.clear
    private var remaining = UIColor.clear
    private lazy var scrubGesture = UIPanGestureRecognizer(target: self, action: #selector(scrub(_:)))

    public override init(frame: CGRect) {
        super.init(frame: frame)
        isOpaque = false
        contentMode = .redraw
        accessibilityTraits = .adjustable
        scrubGesture.maximumNumberOfTouches = 1
        scrubGesture.delegate = self
        addGestureRecognizer(scrubGesture)
    }

    @available(*, unavailable)
    public required init?(coder: NSCoder) {
        fatalError("Use init(frame:)")
    }

    public func show(amplitudes: [CGFloat],
              progress: Double,
              played: UIColor,
              remaining: UIColor) {
        let fraction = progress.isFinite ? min(max(progress, 0), 1) : 0
        guard amplitudes != self.amplitudes || fraction != self.progress
            || played != self.played || remaining != self.remaining else {
            return
        }
        self.amplitudes = amplitudes
        self.progress = fraction
        accessibilityValue = fraction.formatted(.percent.precision(.fractionLength(0)))
        self.played = played
        self.remaining = remaining
        setNeedsDisplay()
    }

    public override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        guard gestureRecognizer === scrubGesture else {
            return super.gestureRecognizerShouldBegin(gestureRecognizer)
        }
        guard onSeek != nil else {
            return false
        }
        let velocity = scrubGesture.velocity(in: self)
        return abs(velocity.x) > abs(velocity.y)
    }

    @objc private func scrub(_ gesture: UIPanGestureRecognizer) {
        guard bounds.width > 0 else {
            return
        }
        let fraction = Double(min(max(gesture.location(in: self).x / bounds.width, 0), 1))
        switch gesture.state {
        /// Preview locally during the drag so the player only reschedules audio once.
        case .began, .changed:
            dragProgress = fraction
        /// Commit to the position where the user released the waveform.
        case .ended:
            dragProgress = nil
            onSeek?(fraction)
        /// Interrupted drags return to the current playback position.
        default:
            dragProgress = nil
        }
        setNeedsDisplay()
    }

    public override func accessibilityIncrement() {
        onSeek?(min(1, progress + 0.1))
    }

    public override func accessibilityDecrement() {
        onSeek?(max(0, progress - 0.1))
    }

    public override func draw(_ rect: CGRect) {
        guard let context = UIGraphicsGetCurrentContext(), bounds.width > 0, bounds.height > 0 else {
            return
        }
        let heights = amplitudes.isEmpty ? Array(repeating: CGFloat.zero, count: Self.barCount) : amplitudes
        let pitch = bounds.width / CGFloat(heights.count)
        let width = min(pitch * 0.58, 3)
        let minimumHeight = min(2.5, bounds.height)
        let bars = CGMutablePath()
        for (index, amplitude) in heights.enumerated() {
            let height = minimumHeight + (bounds.height - minimumHeight) * min(max(amplitude, 0), 1)
            let frame = CGRect(x: CGFloat(index) * pitch + (pitch - width) / 2,
                               y: (bounds.height - height) / 2,
                               width: width,
                               height: height)
            bars.addRoundedRect(in: frame, cornerWidth: width / 2, cornerHeight: width / 2)
        }
        context.addPath(bars)
        context.setFillColor(remaining.resolvedColor(with: traitCollection).cgColor)
        context.fillPath()
        context.clip(to: CGRect(x: 0, y: 0, width: bounds.width * (dragProgress ?? progress), height: bounds.height))
        context.addPath(bars)
        context.setFillColor(played.resolvedColor(with: traitCollection).cgColor)
        context.fillPath()
    }

    public nonisolated static func samples(in file: URL) -> Samples? {
        if let cached = cache.object(forKey: file as NSURL) {
            return cached.value
        }
        guard let recording = try? AVAudioFile(forReading: file),
              recording.length > 0,
              recording.processingFormat.sampleRate > 0,
              let buffer = AVAudioPCMBuffer(pcmFormat: recording.processingFormat, frameCapacity: 4096) else {
            return nil
        }
        let length = recording.length
        let framesPerBar = max(1, length / Int64(barCount))
        var peaks: [CGFloat] = []
        for index in 0..<barCount {
            guard !Task.isCancelled else {
                return nil
            }
            let start = min(length - 1, Int64(index) * framesPerBar)
            let span = min(framesPerBar, length - start)
            let count = min(span, Int64(buffer.frameCapacity))
            recording.framePosition = start + (span - count) / 2
            guard (try? recording.read(into: buffer, frameCount: AVAudioFrameCount(count))) != nil,
                  let channels = buffer.floatChannelData else {
                return nil
            }
            var peak: Float = 0
            for channel in 0..<Int(buffer.format.channelCount) {
                let samples = channels[channel]
                for frame in 0..<Int(buffer.frameLength) {
                    peak = max(peak, abs(samples[frame * buffer.stride]))
                }
            }
            peaks.append(CGFloat(peak))
        }
        let normalization = max(peaks.max() ?? 0, 0.05)
        let value = Samples(amplitudes: peaks.map { sqrt($0 / normalization) },
                            duration: Double(length) / recording.processingFormat.sampleRate)
        cache.setObject(CachedSamples(value), forKey: file as NSURL)
        return value
    }
}
