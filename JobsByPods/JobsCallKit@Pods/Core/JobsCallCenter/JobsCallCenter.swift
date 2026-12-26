//
//  JobsCallCenter.swift
//  JobsCallKit
//
//  Created by Jobs on 2026年12月25日，星期五.
//

import CallKit
import PushKit
import AVFAudio
import Foundation

/// 宿主在进程内持有一个实例。来电上报无需先启动远程推送。
@MainActor
public final class JobsCallCenter: NSObject {
    public typealias Action = (UUID, @escaping (Bool) -> Void) -> Void
    public var decodePush: (([AnyHashable: Any]) -> JobsIncomingCall?)?
    public var onToken: ((Data?) -> Void)?
    public var onReport: ((JobsIncomingCall, Bool) -> Void)?
    public var onAnswer: Action?
    public var onEnd: Action?
    public var onMute: ((UUID, Bool, @escaping (Bool) -> Void) -> Void)?
    public var onTimeout: ((UUID) -> Void)?
    public var onReset: (() -> Void)?
    public var onAudio: ((AVAudioSession, Bool) -> Void)?
    public private(set) var token: Data?

    private final class Entry {
        var reporting = 0
        var accepted = false
        var waiting: [(Bool) -> Void] = []
        var ending: CXCallEndedReason?
    }

    private var registry: PKPushRegistry?
    private var calls = [UUID: Entry]()
    private var retired = [UUID]()
    private var actions = [UUID: CXCallAction]()
    private lazy var provider: CXProvider = {
        let configuration = CXProviderConfiguration()
        configuration.supportedHandleTypes = [.generic]
        configuration.maximumCallGroups = 1
        configuration.maximumCallsPerCallGroup = 1
        configuration.includesCallsInRecents = false
        configuration.supportsVideo = true
        let provider = CXProvider(configuration: configuration)
        provider.setDelegate(self,
                             queue: .main)
        return provider
    }()

    // 让测试可注入系统结果，无需唤起来电面板或注册设备。
    var submit: ((UUID, CXCallUpdate, @escaping @MainActor (Bool) -> Void) -> Void)?
    var terminate: ((UUID, CXCallEndedReason) -> Void)?

    public override init() {
        super.init()
    }

    public var activeIDs: Set<UUID> {
        return Set(calls.keys)
    }

    @discardableResult
    public func startVoIP() -> Self {
        guard registry == nil else {
            return self
        }
        _ = provider
        let source = PKPushRegistry(queue: .main)
        registry = source
        source.delegate = self
        source.desiredPushTypes = [.voIP]
        if let current = source.pushToken(for: .voIP) {
            updateToken(current)
        }
        return self
    }

    @discardableResult
    public func stopVoIP() -> Self {
        registry?.desiredPushTypes = []
        registry?.delegate = nil
        registry = nil
        updateToken(nil)
        return self
    }

    private func updateToken(_ value: Data?) {
        guard value != token else {
            return
        }
        token = value
        onToken?(value)
    }

    public func reportIncoming(
        _ call: JobsIncomingCall,
        completion: @escaping (Bool) -> Void = { _ in }
    ) {
        report(call,
               required: false,
               completion: completion)
    }

    private func report(
        _ call: JobsIncomingCall,
        required: Bool,
        completion: @escaping (Bool) -> Void
    ) {
        let id = call.id
        if retired.contains(id) {
            if required {
                reportAndDismiss(id,
                                 completion: completion)
            } else {
                completion(false)
            }
            return
        }
        let entry = calls[id] ?? Entry()
        calls[id] = entry
        if !required {
            if entry.accepted {
                completion(true)
                return
            }
            if entry.reporting > 0 {
                entry.waiting.append(completion)
                return
            }
        }
        // 必报的重复包仍需逐包走系统 API。后到的拒绝不能结束已接通的原通话。
        entry.reporting += 1
        reportSystem(call) { [weak self] success in
            defer {
                completion(entry.accepted)
            }
            guard let self else {
                return
            }
            entry.reporting -= 1
            guard self.calls[id] === entry else {
                if success, self.calls[id] == nil {
                    self.endSystem(id,
                                   reason: entry.ending ?? .failed)
                }
                return
            }
            guard !entry.accepted, success || entry.reporting == 0 else {
                return
            }
            entry.accepted = success
            if !success {
                self.retire(id,
                            reason: .failed)
            }
            self.onReport?(call, success)
            self.completeWaiters(entry,
                                 success: success)
        }
    }

    private func reportSystem(
        _ call: JobsIncomingCall,
        completion: @escaping @MainActor (Bool) -> Void
    ) {
        let update = CXCallUpdate()
        update.remoteHandle = CXHandle(type: .generic,
                                       value: call.name)
        update.localizedCallerName = call.name
        update.hasVideo = call.video
        update.supportsHolding = false
        update.supportsGrouping = false
        update.supportsUngrouping = false
        update.supportsDTMF = false
        if let submit {
            submit(call.id, update, completion)
            return
        }
        provider.reportNewIncomingCall(with: call.id,
                                       update: update) { error in
            DispatchQueue.main.async {
                completion(error == nil)
            }
        }
    }

    private func reportAndDismiss(
        _ id: UUID,
        completion: @escaping (Bool) -> Void
    ) {
        let placeholder = JobsIncomingCall(id: id,
                                           name: Bundle.main.object(forInfoDictionaryKey: "CFBundleName") as? String ?? "VoIP",
                                           video: false)
        reportSystem(placeholder) { [weak self] success in
            if success, self?.calls[id] == nil {
                self?.endSystem(id,
                                reason: .failed)
            }
            completion(false)
        }
    }

    private func completeWaiters(
        _ entry: Entry,
        success: Bool
    ) {
        let pending = entry.waiting
        entry.waiting.removeAll()
        for callback in pending {
            callback(success)
        }
    }

    private func endSystem(
        _ id: UUID,
        reason: CXCallEndedReason
    ) {
        if let terminate {
            terminate(id, reason)
        } else {
            provider.reportCall(with: id,
                                endedAt: Date(),
                                reason: reason)
        }
    }

    private func retire(
        _ id: UUID,
        reason: CXCallEndedReason
    ) {
        if !retired.contains(id) {
            retired.append(id)
            if retired.count > 256 {
                retired.removeFirst()
            }
        }
        if let entry = calls.removeValue(forKey: id) {
            entry.ending = reason
            entry.accepted = false
            completeWaiters(entry,
                            success: false)
        }
        for action in actions.values.filter({ $0.callUUID == id }) {
            actions.removeValue(forKey: action.uuid)
            action.fail()
        }
    }

    /// 业务已终结、被其他设备接听或失去权限时，按同一 UUID 关闭系统通话。
    public func end(
        _ id: UUID,
        reason: CXCallEndedReason = .remoteEnded
    ) {
        let accepted = calls[id]?.accepted == true
        retire(id,
               reason: reason)
        if accepted {
            endSystem(id,
                      reason: reason)
        }
    }

    public func endAll() {
        for id in activeIDs {
            end(id)
        }
    }
}

extension JobsCallCenter: @preconcurrency PKPushRegistryDelegate {
    public func pushRegistry(
        _ registry: PKPushRegistry,
        didUpdate pushCredentials: PKPushCredentials,
        for type: PKPushType
    ) {
        guard registry === self.registry, type == .voIP else {
            return
        }
        updateToken(pushCredentials.token)
    }

    public func pushRegistry(
        _ registry: PKPushRegistry,
        didInvalidatePushTokenFor type: PKPushType
    ) {
        guard registry === self.registry, type == .voIP else {
            return
        }
        token = nil
        onToken?(nil)
    }

    public func pushRegistry(
        _ registry: PKPushRegistry,
        didReceiveIncomingPushWith payload: PKPushPayload,
        for type: PKPushType,
        completion: @escaping () -> Void
    ) {
        guard type == .voIP else {
            completion()
            return
        }
        receive(registry === self.registry ? payload.dictionaryPayload : [:],
                mustReport: true,
                completion: completion)
    }

    #if compiler(>=6.3)
    @available(iOS 26.4, *)
    public func pushRegistry(
        _ registry: PKPushRegistry,
        didReceiveIncomingVoIPPushWith payload: PKPushPayload,
        metadata: PKVoIPPushMetadata,
        withCompletionHandler completion: @escaping @Sendable () -> Void
    ) {
        receive(registry === self.registry ? payload.dictionaryPayload : [:],
                mustReport: metadata.mustReport,
                completion: completion)
    }
    #endif

    func receive(
        _ payload: [AnyHashable: Any],
        mustReport: Bool,
        completion: @escaping () -> Void
    ) {
        // 回调内同步解析、上报，禁止等候网络或登录。业务无效时不开放接听。
        guard let call = decodePush?(payload) else {
            if mustReport {
                reportAndDismiss(UUID()) { _ in
                    completion()
                }
            } else {
                completion()
            }
            return
        }
        report(call,
               required: mustReport) { _ in
            completion()
        }
    }
}

extension JobsCallCenter: @preconcurrency CXProviderDelegate {
    public func providerDidReset(_ provider: CXProvider) {
        for id in activeIDs {
            retire(id,
                   reason: .failed)
        }
        onReset?()
    }

    public func provider(
        _ provider: CXProvider,
        perform action: CXAnswerCallAction
    ) {
        perform(action,
                handler: onAnswer)
    }

    public func provider(
        _ provider: CXProvider,
        perform action: CXEndCallAction
    ) {
        perform(action,
                handler: onEnd)
    }

    public func provider(
        _ provider: CXProvider,
        perform action: CXSetMutedCallAction
    ) {
        let handler = onMute
        perform(action) { id, done in
            guard let handler else {
                done(false)
                return
            }
            handler(id, action.isMuted, done)
        }
    }

    public func provider(
        _ provider: CXProvider,
        timedOutPerforming action: CXAction
    ) {
        guard let pending = actions.removeValue(forKey: action.uuid) else {
            return
        }
        // 系统已经终结该动作，迟到的业务回调不能再次 fulfill 或 fail。
        if !(pending is CXSetMutedCallAction) {
            end(pending.callUUID,
                reason: .failed)
            onTimeout?(pending.callUUID)
        }
    }

    public func provider(
        _ provider: CXProvider,
        didActivate audioSession: AVAudioSession
    ) {
        onAudio?(audioSession, true)
    }

    public func provider(
        _ provider: CXProvider,
        didDeactivate audioSession: AVAudioSession
    ) {
        onAudio?(audioSession, false)
    }

    func perform(
        _ action: CXCallAction,
        handler: Action?
    ) {
        let id = action.callUUID
        guard calls[id] != nil, let handler else {
            action.fail()
            if !(action is CXSetMutedCallAction) {
                end(id,
                    reason: .failed)
            }
            return
        }
        let key = action.uuid
        actions[key] = action
        let deadline = min(5, max(0, action.timeoutDate.timeIntervalSinceNow - 0.2))
        DispatchQueue.main.asyncAfter(deadline: .now() + deadline) { [weak self] in
            guard let self, let pending = self.actions.removeValue(forKey: key) else {
                return
            }
            pending.fail()
            if !(pending is CXSetMutedCallAction) {
                self.end(id,
                         reason: .failed)
                self.onTimeout?(id)
            }
        }
        handler(id) { [weak self] success in
            DispatchQueue.main.async {
                guard let self, let pending = self.actions.removeValue(forKey: key) else {
                    return
                }
                if success {
                    pending.fulfill()
                    if pending is CXEndCallAction {
                        self.retire(id,
                                    reason: .remoteEnded)
                    }
                } else {
                    pending.fail()
                    if !(pending is CXSetMutedCallAction) {
                        self.end(id,
                                 reason: .failed)
                    }
                }
            }
        }
    }
}
