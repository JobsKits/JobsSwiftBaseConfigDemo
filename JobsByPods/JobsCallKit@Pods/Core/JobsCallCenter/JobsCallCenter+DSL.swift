//
//  JobsCallCenter+DSL.swift
//  JobsCallKit
//
//  Created by Jobs on 2026年12月25日，星期五.
//

import AVFAudio
import Foundation

public extension JobsCallCenter {
    @discardableResult
    func byDecodePush(_ handler: @escaping ([AnyHashable: Any]) -> JobsIncomingCall?) -> Self {
        decodePush = handler
        return self
    }

    @discardableResult
    func byOnToken(_ handler: @escaping (Data?) -> Void) -> Self {
        onToken = handler
        return self
    }

    @discardableResult
    func byOnReport(_ handler: @escaping (JobsIncomingCall, Bool) -> Void) -> Self {
        onReport = handler
        return self
    }

    @discardableResult
    func byOnAnswer(_ handler: @escaping Action) -> Self {
        onAnswer = handler
        return self
    }

    @discardableResult
    func byOnEnd(_ handler: @escaping Action) -> Self {
        onEnd = handler
        return self
    }

    @discardableResult
    func byOnMute(_ handler: @escaping (UUID, Bool, @escaping (Bool) -> Void) -> Void) -> Self {
        onMute = handler
        return self
    }

    @discardableResult
    func byOnReset(_ handler: @escaping () -> Void) -> Self {
        onReset = handler
        return self
    }

    @discardableResult
    func byOnTimeout(_ handler: @escaping (UUID) -> Void) -> Self {
        onTimeout = handler
        return self
    }

    @discardableResult
    func byOnAudio(_ handler: @escaping (AVAudioSession, Bool) -> Void) -> Self {
        onAudio = handler
        return self
    }
}
