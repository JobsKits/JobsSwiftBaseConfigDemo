//
//  Demo@LiveChat.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import SnapKit               // 自动布局约束
import LiveChat              // 直播聊天组件
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class LiveChatDemoVC: BaseVC,
                            LiveChatDelegate {

    private lazy var btnDefault: UIButton = { [unowned self] in
        UIButton.sys()
            .byAccessibilityIdentifier("jobs.liveChat.openDefault")
            .tr_setTitle("默认展示（presentChat）".tr, for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .semibold))
            .byContentEdgeInsets(.init(top: 12,
                                       left: 16,
                                       bottom: 12,
                                       right: 16))
            .byBackgroundColor(JobsCor.systemBlue) // ≈ Configuration.filled 的视觉
        .onTap { [weak self] _ in
                self?.onDefault()    // ✅ 保留原有触发逻辑
            }
            .byAddTo(self.view) { [unowned self] make in
                make.centerX.equalToSuperview()
                make.centerY.equalToSuperview().offset(-20)
                make.width.greaterThanOrEqualTo(260)
            }
    }()

    private lazy var btnCustom: UIButton = { [unowned self] in
        UIButton.sys()
            .byAccessibilityIdentifier("jobs.liveChat.openCustom")
            .tr_setTitle("自定义展示（半屏）".tr, for: .normal)
            .byTitleColor(JobsCor.label,
                          for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .medium))
            .byContentEdgeInsets(.init(top: 12,
                                       left: 16,
                                       bottom: 12,
                                       right: 16))
            .byBackgroundColor(JobsCor.secondarySystemBackground) // ≈ Configuration.gray 的视觉
        .onTap { [weak self] _ in
                self?.onCustom()     // ✅ 保留原有触发逻辑
            }
            .byAddTo(self.view) { [unowned self] make in
                make.centerX.equalToSuperview()
                make.top.equalTo(btnDefault.snp.bottom).offset(16)
                make.width.equalTo(btnDefault)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "LiveChat")
        LiveChat.delegate = self
        LiveChat.customPresentationStyleEnabled = false
        btnDefault.byVisible(YES)
        btnCustom.byVisible(YES)
    }
    // MARK: - 默认方式（SDK 自带展示）
    @objc private func onDefault() {
        LiveChat.delegate = self
        LiveChat.windowScene = view.window?.windowScene
        LiveChat.customPresentationStyleEnabled = false
        guard !LiveChat.isChatPresented else {
            return
        }
        /// LiveChat 2.0.26 在入场动画期间会忽略关闭请求，真机上可能遗留透明 key window 阻断 Demo 退出。
        LiveChat.presentChat(animated: false)
    }
    // MARK: - 自定义方式（来决定怎么展示）
    @objc private func onCustom() {
        LiveChat.delegate = self
        LiveChat.windowScene = view.window?.windowScene
        LiveChat.customPresentationStyleEnabled = true
        guard let chatVC = LiveChat.chatViewController else {
            assertionFailure("chatViewController == nil，确认已设置 customPresentationStyleEnabled = true")
            return
        }
        // 例：以半屏 Sheet 展示（iOS 15+）
        chatVC.modalPresentationStyle = .pageSheet
        if let sheet = chatVC.sheetPresentationController {
            if #available(iOS 16.0, *) {
                sheet.detents = [.medium(),
                                 .large()]
                sheet.prefersGrabberVisible = true
            } else {
                sheet.detents = [.medium(),
                                 .large()]
            }
        }
        chatVC.view.byAccessibilityIdentifier("jobs.liveChat.page")
        present(chatVC,
                animated: true,
                completion: nil)
    }
    // MARK: - LiveChatDelegate（可选）
    func chatPresented() {
        // 默认展示使用 SDK 自己的窗口，不会出现在宿主的 presentedViewController 中。
        let sdkBundle = Bundle(for: LiveChat.self)
        let sdkController = view.window?.windowScene?.windows.compactMap(\.rootViewController).first {
            Bundle(for: type(of: $0)) == sdkBundle
        }
        let controller = presentedViewController ?? navigationController?.presentedViewController ?? sdkController
        controller?.view.byAccessibilityIdentifier("jobs.liveChat.page")
        print("✅ LiveChat 打开")
    }

    func chatDismissed() {
        print("🌓 LiveChat 关闭")
        // 如果是自定义展示，可以主动收起（默认展示不需要）
        if LiveChat.customPresentationStyleEnabled {
            LiveChat.chatViewController?.dismiss(animated: true,
                                                 completion: nil)
        }
    }
    // 收到新消息（可用于角标/本地通知等）
    func received(message: LiveChatMessage) {
        print("📩 收到消息：\(message.text)")
    }
    // 统一接管聊天里的 URL（默认会走 Safari）
    func handle(URL: URL) {
        print("🔗 用户点击了链接：\(URL.absoluteString)")
    // 可以在这里自行处理，比如用 SFSafariViewController 打开
    }
    // 加载失败（排障抓日志）
    func chatLoadingFailed(with error: Error) {
        print("❌ LiveChat 加载失败：\(error)")
    }
}
