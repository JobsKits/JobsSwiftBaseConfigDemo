//
//  JobsVoicePlayback.swift
//  JobsVoicePlayback
//
//  Created by Jobs on 2026年11月27日，星期五.
//

import UIKit
import AVFoundation

@MainActor
public final class JobsVoicePlayback: NSObject {
    public struct State: Equatable, Sendable {
        public let id: String
        public let elapsed: TimeInterval
        public let duration: TimeInterval
        public let rate: Float
        public let isPlaying: Bool
    }

    public var onChange: ((State?) -> Void)?
    public private(set) var state: State?

    @discardableResult
    public func byOnChange(_ action: ((State?) -> Void)?) -> Self {
        onChange = action
        return self
    }

    private static let rates: [Float] = [1,
                                         2,
                                         3,
                                         5]
    private var rateIndex = 0
    private var playbackRequest: PlaybackRequest?

    public override init() {
        super.init()
        NotificationCenter.default.addObserver(self, selector: #selector(stopForBackground(_:)),
                                               name: UIApplication.didEnterBackgroundNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(handleInterruption(_:)),
                                               name: AVAudioSession.interruptionNotification, object: nil)
    }

    isolated deinit {
        if let playbackRequest {
            playbackRequest.cancel()
            AudioSessionCoordinator.shared.deactivate(playbackRequest.owner)
        }
        NotificationCenter.default.removeObserver(self)
    }

    /// Recording participates in the same session ordering as voice playback.
    public static func activateRecording(_ owner: UUID) async throws {
        try await AudioSessionCoordinator.shared.activate(owner, purpose: .recording)
    }

    public static func deactivateRecording(_ owner: UUID) {
        AudioSessionCoordinator.shared.deactivate(owner)
    }

    public static func startRecording(_ owner: UUID,
                                      to url: URL,
                                      allowsHaptics: Bool = false,
                                      makeRecorder: @escaping @Sendable (URL) throws -> AVAudioRecorder) async throws {
        try await AudioSessionCoordinator.shared.startRecording(owner, to: url, allowsHaptics: allowsHaptics,
                                                               makeRecorder: makeRecorder)
    }

    public static func finishRecording(_ owner: UUID,
                                       completion: @escaping @MainActor @Sendable (TimeInterval) -> Void) {
        AudioSessionCoordinator.shared.finishRecording(owner, completion: completion)
    }

    public func play(_ fileURL: URL, id: String, from fraction: Double = 0) async throws {
        try Task.checkCancellation()
        stop()
        let request = PlaybackRequest()
        playbackRequest = request
        let audio = AudioSessionCoordinator.shared
        do {
            try await withTaskCancellationHandler {
                try await audio.activate(request.owner, purpose: .playback)
                try request.checkCancellation()
                try await audio.startPlayback(request, url: fileURL, id: id, fraction: fraction,
                                              rate: Self.rates[rateIndex]) { [weak self] state in
                    guard let self, self.playbackRequest === request, !request.isCancelled else {
                        return
                    }
                    if state == nil {
                        self.playbackRequest = nil
                    }
                    self.publish(state)
                }
                try request.checkCancellation()
            } onCancel: { [weak self] in
                request.cancel()
                Task { @MainActor in
                    if self?.playbackRequest === request {
                        self?.stop()
                    }
                }
            }
        } catch {
            if playbackRequest === request {
                stop()
            } else {
                audio.deactivate(request.owner)
            }
            throw error
        }
    }

    public func seek(to fraction: Double) {
        if let playbackRequest {
            AudioSessionCoordinator.shared.seek(playbackRequest.owner, to: fraction)
        }
    }

    public func toggle() {
        if let playbackRequest {
            AudioSessionCoordinator.shared.toggle(playbackRequest.owner)
        }
    }

    public func cycleRate() {
        rateIndex = (rateIndex + 1) % Self.rates.count
        if let playbackRequest {
            AudioSessionCoordinator.shared.setRate(playbackRequest.owner, to: Self.rates[rateIndex])
        }
    }

    public func stop() {
        if let playbackRequest {
            self.playbackRequest = nil
            playbackRequest.cancel()
            AudioSessionCoordinator.shared.deactivate(playbackRequest.owner)
        }
        publish(nil)
    }

    private func publish(_ value: State?) {
        guard state != value else {
            return
        }
        state = value
        onChange?(value)
    }

    @objc private func stopForBackground(_ notification: Notification) {
        stop()
    }

    @objc private nonisolated func handleInterruption(_ notification: Notification) {
        guard notification.userInfo?[AVAudioSessionInterruptionTypeKey] as? UInt == AVAudioSession.InterruptionType.began.rawValue else {
            return
        }
        Task { @MainActor [weak self] in
            self?.stop()
        }
    }

    /// Cancellation stays visible while the audio queue is preparing hardware.
    private final class PlaybackRequest: @unchecked Sendable {
        let owner = UUID()
        private let lock = NSLock()
        private var cancelled = false

        var isCancelled: Bool {
            lock.lock()
            defer { lock.unlock() }
            return cancelled
        }

        func cancel() {
            lock.lock()
            cancelled = true
            lock.unlock()
        }

        func checkCancellation() throws {
            if isCancelled {
                throw CancellationError()
            }
        }
    }

    /// The graph and its last references live exclusively on the audio queue.
    private final class Playback {
        let engine = AVAudioEngine()
        let node = AVAudioPlayerNode()
        let speed = AVAudioUnitTimePitch()
        let file: AVAudioFile
        let id: String
        let duration: TimeInterval
        let update: @MainActor @Sendable (State?) -> Void

        var segment = UUID()
        var offset: TimeInterval = 0
        var elapsed: TimeInterval = 0
        var isPlaying = false
        var ticker: DispatchSourceTimer?

        init(url: URL, id: String, rate: Float, request: PlaybackRequest,
             update: @escaping @MainActor @Sendable (State?) -> Void) throws {
            let file = try AVAudioFile(forReading: url)
            let format = file.processingFormat
            guard file.length > 0, format.sampleRate > 0, format.channelCount > 0 else {
                throw CocoaError(.fileReadCorruptFile)
            }
            self.file = file
            self.id = id
            self.duration = Double(file.length) / format.sampleRate
            self.update = update
            speed.rate = rate
            engine.attach(node)
            engine.attach(speed)
            engine.connect(node, to: speed, format: format)
            engine.connect(speed, to: engine.mainMixerNode, format: format)
            try request.checkCancellation()
            try engine.start()
        }

        func schedule(from fraction: Double, finished: @escaping @Sendable (UUID) -> Void) {
            segment = UUID()
            let stamp = segment
            let bounded = fraction.isFinite ? min(1, max(0, fraction)) : 0
            let frame = bounded == 1 ? file.length - 1 : AVAudioFramePosition(Double(file.length) * bounded)
            offset = Double(frame) / file.processingFormat.sampleRate
            elapsed = offset
            node.scheduleSegment(file, startingFrame: frame, frameCount: AVAudioFrameCount(clamping: file.length - frame),
                                 at: nil, completionCallbackType: .dataPlayedBack) { _ in
                finished(stamp)
            }
        }

        func measureElapsed() {
            guard let render = node.lastRenderTime, let time = node.playerTime(forNodeTime: render),
                  time.sampleRate > 0 else {
                return
            }
            elapsed = min(duration, max(elapsed, offset + Double(time.sampleTime) / time.sampleRate))
        }

        func publish() {
            let state = State(id: id, elapsed: elapsed, duration: duration, rate: speed.rate, isPlaying: isPlaying)
            DispatchQueue.main.async { [update] in
                update(state)
            }
        }

        func stop() {
            ticker?.cancel()
            ticker = nil
            node.stop()
            engine.stop()
            DispatchQueue.main.async { [update] in
                update(nil)
            }
        }
    }

    /// One queue owns the system session and all recorder and playback objects.
    private final class AudioSessionCoordinator: @unchecked Sendable {
        enum Purpose: Sendable {
            case playback
            case recording
        }

        static let shared = AudioSessionCoordinator()
        private let queue = DispatchQueue(label: "JobsVoicePlayback.AudioSession", qos: .default)
        private var currentOwner: UUID?
        private var recorder: AVAudioRecorder?
        private var restoresRecordingFeedback = false
        private var playback: Playback?
        private var configurationObserver: NSObjectProtocol?
        private var changingSession = false
        private var deferredOperations: [@Sendable () -> Void] = []

        @MainActor
        func activate(_ owner: UUID, purpose: Purpose) async throws {
            try Task.checkCancellation()
            try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Void, Error>) in
                enqueue {
                    do {
                        if let currentOwner = self.currentOwner {
                            guard currentOwner == owner else {
                                throw Self.sessionError(.isBusy)
                            }
                            continuation.resume()
                            return
                        }
                        try self.activateSession(owner, purpose: purpose, continuation: continuation)
                    } catch {
                        continuation.resume(throwing: error)
                    }
                }
            }
            if Task.isCancelled {
                deactivate(owner)
                throw CancellationError()
            }
        }

        @MainActor
        func startRecording(_ owner: UUID, to url: URL, allowsHaptics: Bool,
                            makeRecorder: @escaping @Sendable (URL) throws -> AVAudioRecorder) async throws {
            try await execute {
                guard self.currentOwner == owner else {
                    throw CancellationError()
                }
                guard self.recorder == nil else {
                    throw Self.sessionError(.isBusy)
                }
                let sample = try makeRecorder(url)
                let session = AVAudioSession.sharedInstance()
                if allowsHaptics, !session.allowHapticsAndSystemSoundsDuringRecording,
                   (try? session.setAllowHapticsAndSystemSoundsDuringRecording(true)) != nil {
                    self.restoresRecordingFeedback = true
                }
                guard sample.record() else {
                    sample.stop()
                    self.restoreRecordingFeedbackIfNeeded()
                    throw CocoaError(.fileWriteUnknown)
                }
                self.recorder = sample
            }
            if Task.isCancelled {
                deactivate(owner)
                throw CancellationError()
            }
        }

        @MainActor
        func startPlayback(_ request: PlaybackRequest, url: URL, id: String, fraction: Double, rate: Float,
                           update: @escaping @MainActor @Sendable (State?) -> Void) async throws {
            try await execute { [self] in
                let owner = request.owner
                guard self.currentOwner == owner else {
                    throw CancellationError()
                }
                try request.checkCancellation()
                let playback = try Playback(url: url, id: id, rate: rate, request: request, update: update)
                self.playback = playback
                try request.checkCancellation()
                self.configurationObserver = NotificationCenter.default.addObserver(
                    forName: .AVAudioEngineConfigurationChange, object: playback.engine, queue: nil
                ) { [weak self] _ in
                    self?.enqueue { [weak self] in
                        guard let self, self.currentOwner == owner, self.playback?.engine.isRunning == false else {
                            return
                        }
                        self.releaseSession(owner)
                    }
                }
                guard playback.engine.isRunning else {
                    throw Self.sessionError(.cannotStartPlaying)
                }
                self.schedule(playback, owner: owner, fraction: fraction)
                try request.checkCancellation()
                playback.node.play()
                playback.isPlaying = true
                playback.publish()
                self.startTicker(playback, owner: owner)
            }
        }

        func toggle(_ owner: UUID) {
            enqueue {
                guard self.currentOwner == owner, let playback = self.playback else {
                    return
                }
                guard playback.engine.isRunning else {
                    self.releaseSession(owner)
                    return
                }
                if playback.isPlaying {
                    playback.measureElapsed()
                    playback.node.pause()
                    playback.ticker?.cancel()
                    playback.ticker = nil
                } else {
                    playback.node.play()
                    self.startTicker(playback, owner: owner)
                }
                playback.isPlaying.toggle()
                playback.publish()
            }
        }

        func setRate(_ owner: UUID, to rate: Float) {
            enqueue {
                guard self.currentOwner == owner, let playback = self.playback else {
                    return
                }
                playback.speed.rate = rate
                playback.publish()
            }
        }

        func seek(_ owner: UUID, to fraction: Double) {
            enqueue {
                guard self.currentOwner == owner, let playback = self.playback else {
                    return
                }
                playback.segment = UUID()
                playback.node.stop()
                self.schedule(playback, owner: owner, fraction: fraction)
                if playback.isPlaying {
                    playback.node.play()
                }
                playback.publish()
            }
        }

        func deactivate(_ owner: UUID) {
            enqueue { self.releaseSession(owner) }
        }

        func finishRecording(_ owner: UUID,
                             completion: @escaping @MainActor @Sendable (TimeInterval) -> Void) {
            enqueue {
                self.releaseSession(owner) { duration in
                    DispatchQueue.main.async { completion(duration) }
                }
            }
        }

        private func schedule(_ playback: Playback, owner: UUID, fraction: Double) {
            playback.schedule(from: fraction) { [weak self] stamp in
                // AVAudioPlayerNode cannot be stopped from its render completion callback.
                self?.enqueue { [weak self] in
                    guard let self, self.currentOwner == owner, let playback = self.playback,
                          playback.segment == stamp else {
                        return
                    }
                    playback.elapsed = playback.duration
                    playback.isPlaying = false
                    playback.publish()
                    self.releaseSession(owner)
                }
            }
        }

        private func startTicker(_ playback: Playback, owner: UUID) {
            playback.ticker?.cancel()
            let timer = DispatchSource.makeTimerSource(queue: queue)
            timer.schedule(deadline: .now() + .milliseconds(80), repeating: .milliseconds(80), leeway: .milliseconds(10))
            timer.setEventHandler { [weak self] in
                guard let self, self.currentOwner == owner, let playback = self.playback, playback.isPlaying else {
                    return
                }
                playback.measureElapsed()
                playback.publish()
            }
            playback.ticker = timer
            timer.resume()
        }

        @MainActor
        private func execute(_ work: @escaping @Sendable () throws -> Void) async throws {
            try Task.checkCancellation()
            try await withCheckedThrowingContinuation { (continuation: CheckedContinuation<Void, Error>) in
                enqueue {
                    do {
                        try work()
                        continuation.resume()
                    } catch {
                        continuation.resume(throwing: error)
                    }
                }
            }
        }

        private func enqueue(_ work: @escaping @Sendable () -> Void) {
            queue.async {
                if self.changingSession {
                    self.deferredOperations.append(work)
                } else {
                    work()
                }
            }
        }

        private func endSessionChange() {
            changingSession = false
            while !changingSession, !deferredOperations.isEmpty {
                deferredOperations.removeFirst()()
            }
        }

        private static func sessionError(_ code: AVAudioSession.ErrorCode) -> NSError {
            return NSError(domain: NSOSStatusErrorDomain, code: code.rawValue)
        }

        private func activateSession(_ owner: UUID, purpose: Purpose,
                                     continuation: CheckedContinuation<Void, Error>) throws {
            restoreRecordingFeedbackIfNeeded()
            let session = AVAudioSession.sharedInstance()
            switch purpose {
            /// Spoken playback goes to the current listening route.
            case .playback:
                try session.setCategory(.playback, mode: .spokenAudio)
            /// Recording uses the existing speaker routing.
            case .recording:
                try session.setCategory(.playAndRecord, mode: .default, options: [.defaultToSpeaker])
            }
            if #available(iOS 27, *) {
                changingSession = true
                session.activate(options: []) { success, error in
                    self.queue.async {
                        if success {
                            self.currentOwner = owner
                            continuation.resume()
                        } else {
                            continuation.resume(throwing: error ?? Self.sessionError(.cannotStartPlaying))
                        }
                        self.endSessionChange()
                    }
                }
            } else {
                try session.setActive(true)
                currentOwner = owner
                continuation.resume()
            }
        }

        private func releaseSession(_ owner: UUID, completion: (@Sendable (TimeInterval) -> Void)? = nil) {
            guard currentOwner == owner else {
                completion?(0)
                return
            }
            if let configurationObserver {
                NotificationCenter.default.removeObserver(configurationObserver)
                self.configurationObserver = nil
            }
            playback?.stop()
            playback = nil
            let duration = recorder?.currentTime ?? 0
            recorder?.stop()
            recorder = nil
            restoreRecordingFeedbackIfNeeded()
            let session = AVAudioSession.sharedInstance()
            if #available(iOS 27, *) {
                changingSession = true
                session.deactivate(options: [.notifyOthersOnDeactivation]) { _, _ in
                    self.queue.async {
                        self.currentOwner = nil
                        completion?(duration)
                        self.endSessionChange()
                    }
                }
            } else {
                try? session.setActive(false, options: .notifyOthersOnDeactivation)
                currentOwner = nil
                completion?(duration)
            }
        }

        private func restoreRecordingFeedbackIfNeeded() {
            guard restoresRecordingFeedback else {
                return
            }
            let session = AVAudioSession.sharedInstance()
            if (try? session.setAllowHapticsAndSystemSoundsDuringRecording(false)) != nil {
                restoresRecordingFeedback = false
            }
        }
    }
}
