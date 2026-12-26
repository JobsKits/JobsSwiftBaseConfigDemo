//
//  JobsCallKitDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月25日，星期五.
//

import UIKit
import SnapKit               // 安全区布局
import GKNavigationBarSwift  // 自定义导航栏
import Jobsl10n              // 语言选择
import JobsByUIKit           // 控件与通知
import JobsCallKit           // 系统来电与推送
import JobsSwiftDSL          // 控件配置
import JobsInheritance       // 页面基类
import JobsSwiftBaseDefines  // 语义色与字体

@MainActor
final class JobsCallKitDemoVC: BaseVC {
    private var registering = false
    private var status = "intro"
    private var timeout: DispatchWorkItem?
    private var ringing: UUID? {
        didSet {
            if ringing != oldValue {
                timeout?.cancel()
                timeout = nil
            }
        }
    }
    private lazy var center = JobsCallCenter().byDecodePush { [weak self] payload in
        guard let self, self.registering else {
            return nil
        }
        return self.decode(payload)
    }
    .byOnToken { [weak self] token in
        self?.show(token == nil ? "off" : "registered")
    }
    .byOnReport { [weak self] call, accepted in
        guard let self else {
            return
        }
        if !accepted, self.ringing != nil, self.ringing != call.id {
            return
        }
        self.ringing = accepted ? call.id : nil
        self.show(accepted ? "ringing" : "failed")
    }
    .byOnAnswer { [weak self] id, complete in
        guard let self, self.ringing == id else {
            complete(false)
            return
        }
        self.show("connected")
        complete(true)
    }
    .byOnEnd { [weak self] id, complete in
        self?.finished(id)
        complete(true)
    }
    .byOnMute { [weak self] id, muted, complete in
        guard let self, self.ringing == id else {
            complete(false)
            return
        }
        self.show(muted ? "muted" : "connected")
        complete(true)
    }
    .byOnTimeout { [weak self] id in
        self?.finished(id)
    }
    .byOnReset { [weak self] in
        self?.ringing = nil
        self?.show("ended")
    }

    private lazy var details = UITextView.jobsMake { _ in }
        .byEditable(false)
        .byTextColor(JobsCor.label)
        .byFont(JobsFont.systemFont(ofSize: 17))
        .byBackgroundColor(JobsCor.systemBackground)
        .byAccessibilityIdentifier("jobs.callkit.status")
        .byAddTo(view) { [unowned self] make in
            make.top.equalTo(gk_navigationBar.snp.bottom).offset(20)
            make.leading.trailing.equalTo(view.safeAreaLayoutGuide).inset(20)
            make.bottom.equalTo(callButton.snp.top).offset(-20)
        }

    private lazy var callButton = UIButton.sys()
        .byAccessibilityIdentifier("jobs.callkit.call")
        .byTitleFont(JobsFont.boldSystemFont(ofSize: 16))
        .byTitleColor(JobsCor.white)
        .byBackgroundColor(JobsCor.systemBlue)
        .byCornerRadius(12)
        .onTap { [weak self] _ in
            self?.toggleCall()
        }
        .byAddTo(view) { [unowned self] make in
            make.leading.trailing.equalTo(view.safeAreaLayoutGuide).inset(20)
            make.bottom.equalTo(validButton.snp.top).offset(-10)
            make.height.equalTo(48)
        }

    private lazy var validButton = sampleButton(expired: false)
        .byAddTo(view) { [unowned self] make in
            make.leading.trailing.equalTo(view.safeAreaLayoutGuide).inset(20)
            make.bottom.equalTo(expiredButton.snp.top).offset(-10)
            make.height.equalTo(46)
        }

    private lazy var expiredButton = sampleButton(expired: true)
        .byAddTo(view) { [unowned self] make in
            make.leading.trailing.equalTo(view.safeAreaLayoutGuide).inset(20)
            make.bottom.equalTo(pushButton.snp.top).offset(-10)
            make.height.equalTo(46)
        }

    private func sampleButton(expired: Bool) -> UIButton {
        return UIButton.sys()
            .byAccessibilityIdentifier(expired ? "jobs.callkit.expired" : "jobs.callkit.valid")
            .byTitleFont(JobsFont.boldSystemFont(ofSize: 16))
            .byTitleColor(JobsCor.label)
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(12)
            .onTap { [weak self] _ in
                self?.simulate(expired: expired)
            }
    }

    private lazy var pushButton = UIButton.sys()
        .byAccessibilityIdentifier("jobs.callkit.voip")
        .byTitleFont(JobsFont.boldSystemFont(ofSize: 16))
        .byTitleColor(JobsCor.label)
        .byBackgroundColor(JobsCor.secondarySystemBackground)
        .byCornerRadius(12)
        .onTap { [weak self] _ in
            self?.toggleRegistration()
        }
        .byAddTo(view) { [unowned self] make in
            make.leading.trailing.bottom.equalTo(view.safeAreaLayoutGuide).inset(20)
            make.height.equalTo(52)
        }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "CallKit · PushKit")
        pushButton.byVisible(true)
        expiredButton.byVisible(true)
        validButton.byVisible(true)
        callButton.byVisible(true)
        details.byVisible(true)
        show("intro")
        onNotification(Notification.Name.JobsLanguageDidChange.rawValue,
                       queue: .main) { [weak self] _ in
            guard let self else {
                return
            }
            self.show(self.status)
        }
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        if isMovingFromParent || navigationController?.isBeingDismissed == true {
            registering = false
            ringing = nil
            center.stopVoIP()
                .endAll()
            removeNotification(Notification.Name.JobsLanguageDidChange.rawValue)
        }
    }

    private func text(_ key: String) -> String {
        return LanguageManager.shared.localizedBundle.localizedString(forKey: key,
                                                                      value: nil,
                                                                      table: "JobsCallDemo")
    }

    private func show(_ key: String) {
        status = key
        let guide = text("intro") + "\n\n" + text("samples")
        details.byText(key == "intro" ? guide : text(key) + "\n\n" + guide)
        validButton.byTitle(text("valid"))
            .byEnabled(ringing == nil)
        expiredButton.byTitle(text("expired"))
            .byEnabled(ringing == nil)
        callButton.byTitle(text(ringing == nil ? "call" : "end"))
            .byBackgroundColor(ringing == nil ? JobsCor.systemBlue : JobsCor.systemRed)
        pushButton.byTitle(text(registering ? "stop" : "start"))
    }

    private func toggleCall() {
        if let ringing {
            center.end(ringing)
            finished(ringing)
            return
        }
        demonstrate(JobsIncomingCall(id: UUID(),
                                     name: text("caller"),
                                     video: false))
    }

    private func decode(_ payload: [AnyHashable: Any]) -> JobsIncomingCall? {
        guard let raw = payload["callId"] as? String,
              let id = UUID(uuidString: raw),
              let expires = payload["expiresAt"] as? Double,
              expires > Date().timeIntervalSince1970 else {
            return nil
        }
        return JobsIncomingCall(id: id,
                                name: text("caller"),
                                video: payload["hasVideo"] as? Bool ?? false)
    }

    private func simulate(expired: Bool) {
        guard ringing == nil else {
            return
        }
        let payload: [AnyHashable: Any] = [
            "callId": UUID().uuidString,
            "expiresAt": Date().timeIntervalSince1970 + (expired ? -1 : 30),
            "hasVideo": false
        ]
        // 与真实推送共用解析器，样本不触发系统的推送回执义务。
        guard let call = decode(payload) else {
            show("rejected")
            return
        }
        demonstrate(call)
    }

    private func demonstrate(_ call: JobsIncomingCall) {
        let id = call.id
        ringing = id
        show("ringing")
        let expiration = DispatchWorkItem { [weak self] in
            guard let self, self.ringing == id else {
                return
            }
            self.center.end(id)
            self.ringing = nil
            self.show("limit")
        }
        timeout = expiration
        DispatchQueue.main.asyncAfter(deadline: .now() + 30,
                                      execute: expiration)
        center.reportIncoming(call)
    }

    private func finished(_ id: UUID) {
        guard id == ringing else {
            return
        }
        ringing = nil
        show("ended")
    }

    private func toggleRegistration() {
        if registering {
            registering = false
            center.stopVoIP()
            show("off")
            return
        }
        let modes = Bundle.main.object(forInfoDictionaryKey: "UIBackgroundModes") as? [String]
        guard modes?.contains("voip") == true else {
            show("configuration")
            return
        }
        registering = true
        show("waiting")
        center.startVoIP()
    }
}
