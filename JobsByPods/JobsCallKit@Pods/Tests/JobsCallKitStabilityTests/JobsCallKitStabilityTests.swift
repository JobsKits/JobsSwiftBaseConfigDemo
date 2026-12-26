//
//  JobsCallKitStabilityTests.swift
//  JobsCallKit
//
//  Created by Jobs on 2026年12月25日，星期五.
//

import XCTest
import CallKit
@testable import JobsCallKit  // 系统来电与推送协调

@MainActor
final class JobsCallKitStabilityTests: XCTestCase {
    private let call = JobsIncomingCall(id: UUID(),
                                        name: "Fixture",
                                        video: true)

    func testForegroundAndOptionalPushOnlyReportOnce() async {
        let center = JobsCallCenter().byDecodePush { [call] _ in
            return call
        }
        var attempts = 0
        var replies = [Bool]()
        var pushes = 0
        var resolve: (@MainActor (Bool) -> Void)?
        center.submit = { [call] id, update, done in
            XCTAssertEqual(id, call.id)
            XCTAssertTrue(update.hasVideo)
            attempts += 1
            resolve = done
        }
        center.reportIncoming(call) { replies.append($0) }
        center.reportIncoming(call) { replies.append($0) }
        center.receive([:],
                       mustReport: false) {
            pushes += 1
        }
        XCTAssertTrue(replies.isEmpty)
        resolve?(true)
        XCTAssertEqual(attempts, 1)
        XCTAssertEqual(pushes, 1)
        XCTAssertEqual(replies, [true,
                                 true])
    }

    func testRequiredDuplicatesAreReportedButDoNotEndTheLiveCall() async {
        var reports = [Bool]()
        var completions = 0
        var attempts = [UUID]()
        var ended = [UUID]()
        let center = JobsCallCenter().byDecodePush { [call] _ in
            return call
        }.byOnReport { _, success in
            reports.append(success)
        }
        center.submit = { id, _, done in
            attempts.append(id)
            done(attempts.count != 2)
        }
        center.terminate = { id, _ in
            ended.append(id)
        }
        for _ in 0..<2 {
            center.receive([:],
                           mustReport: true) {
                completions += 1
            }
        }
        XCTAssertEqual(center.activeIDs, [call.id])
        XCTAssertTrue(ended.isEmpty)
        center.endAll()
        center.receive([:],
                       mustReport: true) {
            completions += 1
        }
        XCTAssertEqual(ended, [call.id,
                               call.id])
        XCTAssertEqual(attempts, [call.id,
                                  call.id,
                                  call.id])
        XCTAssertEqual(reports, [true])
        XCTAssertEqual(completions, 3)
        XCTAssertTrue(center.activeIDs.isEmpty)
    }

    func testMalformedPushDismissesOnlyTheMandatoryReport() async {
        let center = JobsCallCenter()
        var attempts = [UUID]()
        var ended = [UUID]()
        var completions = 0
        center.submit = { id, _, done in
            attempts.append(id)
            done(true)
        }
        center.terminate = { id, _ in
            ended.append(id)
        }
        for required in [true,
                         false] {
            center.receive([:],
                           mustReport: required) {
                completions += 1
            }
        }
        XCTAssertEqual(attempts.count, 1)
        XCTAssertEqual(ended, attempts)
        XCTAssertEqual(completions, 2)
        XCTAssertTrue(center.activeIDs.isEmpty)
    }

    func testRemoteEndDuringReportCannotReopen() async {
        var resolve: (@MainActor (Bool) -> Void)?
        var ended = [UUID]()
        var replies = [Bool]()
        let center = JobsCallCenter()
        center.submit = { _, _, done in
            resolve = done
        }
        center.terminate = { id, reason in
            XCTAssertEqual(reason, .answeredElsewhere)
            ended.append(id)
        }
        center.reportIncoming(call) { replies.append($0) }
        center.end(call.id,
                   reason: .answeredElsewhere)
        resolve?(true)
        XCTAssertEqual(ended, [call.id])
        XCTAssertEqual(replies, [false])
        XCTAssertTrue(center.activeIDs.isEmpty)
    }

    func testProviderRejectionCannotReopenOnForegroundPoll() async {
        var count = 0
        var replies = [Bool]()
        let center = JobsCallCenter()
        center.submit = { _, _, done in
            count += 1
            done(false)
        }
        center.reportIncoming(call) { replies.append($0) }
        center.reportIncoming(call) { replies.append($0) }
        XCTAssertTrue(center.activeIDs.isEmpty)
        XCTAssertEqual(replies, [false,
                                 false])
        XCTAssertEqual(count, 1)
    }

    // 本地创建的动作未被系统派发，直接记录封装发出的答复。
    private final class RecordedAnswerCall: CXAnswerCallAction {
        var record: ((Bool) -> Void)?

        override func fulfill() {
            record?(true)
        }

        override func fail() {
            record?(false)
        }
    }

    private final class RecordedSetMutedCall: CXSetMutedCallAction {
        var record: ((Bool) -> Void)?

        override func fulfill() {
            record?(true)
        }

        override func fail() {
            record?(false)
        }
    }

    private final class RecordedEndCall: CXEndCallAction {
        var record: ((Bool) -> Void)?

        override func fulfill() {
            record?(true)
        }

        override func fail() {
            record?(false)
        }
    }

    private func flushActions() async {
        await withCheckedContinuation { next in
            DispatchQueue.main.async {
                next.resume()
            }
        }
    }

    func testAnswerMuteAndEndOnlySettleOnce() async {
        let center = JobsCallCenter()
        let provider = CXProvider(configuration: CXProviderConfiguration())
        var answer: ((Bool) -> Void)?
        var muted = false
        center.submit = { _, _, done in
            done(true)
        }
        center.terminate = { _, _ in
            XCTFail("系统发起挂断成功后不重复报告远端挂断")
        }
        center.onAnswer = { [call] id, done in
            XCTAssertEqual(id, call.id)
            answer = done
        }
        center.onMute = { [call] id, value, done in
            XCTAssertEqual(id, call.id)
            muted = value
            done(true)
        }
        center.onEnd = { _, done in
            done(true)
        }
        center.reportIncoming(call)
        let pickup = RecordedAnswerCall(call: call.id)
        var pickupReplies = [Bool]()
        pickup.record = { pickupReplies.append($0) }
        center.provider(provider,
                        perform: pickup)
        XCTAssertTrue(pickupReplies.isEmpty)
        answer?(true)
        answer?(false)
        await flushActions()
        XCTAssertEqual(pickupReplies, [true])
        XCTAssertEqual(center.activeIDs, [call.id])
        let mute = RecordedSetMutedCall(call: call.id,
                                        muted: true)
        var muteReplies = [Bool]()
        mute.record = { muteReplies.append($0) }
        center.provider(provider,
                        perform: mute)
        await flushActions()
        XCTAssertEqual(muteReplies, [true])
        XCTAssertTrue(muted)
        let end = RecordedEndCall(call: call.id)
        var endReplies = [Bool]()
        end.record = { endReplies.append($0) }
        center.provider(provider,
                        perform: end)
        await flushActions()
        XCTAssertEqual(endReplies, [true])
        XCTAssertTrue(center.activeIDs.isEmpty)
    }

    func testTimeoutIgnoresLateAnswer() async {
        let center = JobsCallCenter()
        let provider = CXProvider(configuration: CXProviderConfiguration())
        var answer: ((Bool) -> Void)?
        var timeouts = [UUID]()
        var ended = [UUID]()
        center.submit = { _, _, done in
            done(true)
        }
        center.terminate = { id, reason in
            XCTAssertEqual(reason, .failed)
            ended.append(id)
        }
        center.onTimeout = { id in
            timeouts.append(id)
        }
        center.onAnswer = { _, done in
            answer = done
        }
        center.reportIncoming(call)
        let pickup = RecordedAnswerCall(call: call.id)
        var pickupReplies = [Bool]()
        pickup.record = { pickupReplies.append($0) }
        center.provider(provider,
                        perform: pickup)
        center.provider(provider,
                        timedOutPerforming: pickup)
        answer?(true)
        await flushActions()
        XCTAssertEqual(timeouts, [call.id])
        XCTAssertEqual(ended, [call.id])
        XCTAssertTrue(pickupReplies.isEmpty)
        XCTAssertTrue(center.activeIDs.isEmpty)
    }

    func testResetFailsPendingActionAndClearsCalls() async {
        let center = JobsCallCenter()
        let provider = CXProvider(configuration: CXProviderConfiguration())
        var answer: ((Bool) -> Void)?
        var resets = 0
        center.submit = { _, _, done in
            done(true)
        }
        center.onAnswer = { _, done in
            answer = done
        }
        center.onReset = {
            resets += 1
        }
        center.reportIncoming(call)
        let pickup = RecordedAnswerCall(call: call.id)
        var pickupReplies = [Bool]()
        pickup.record = { pickupReplies.append($0) }
        center.provider(provider,
                        perform: pickup)
        center.providerDidReset(provider)
        answer?(true)
        await flushActions()
        XCTAssertEqual(resets, 1)
        XCTAssertEqual(pickupReplies, [false])
        XCTAssertTrue(center.activeIDs.isEmpty)
    }
}
