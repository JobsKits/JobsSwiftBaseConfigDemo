//
//  JobsWebSocketDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年7月24日，星期五.
//  Copyright © 2026 Jobs. All rights reserved.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 页面和控件基类
import JobsSwiftWebSocket    // 长连接通信封装
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsWebSocketDemoVC: BaseVC {

    private let endpoint = "ws://192.168.1.15:8765"
    private let client = JobsSwiftWebSocketClient()
    private let horizontalInset: CGFloat = 16
    private var connectionState: JobsSwiftWebSocketClient.State = .idle
    private var isDisconnecting = false
    private lazy var timeFormatter: DateFormatter = {
        let formatter = DateFormatter.jobsMake { _ in }
        formatter.byDateFormat("HH:mm:ss")
        return formatter
    }()
    // MARK: - UI
    private lazy var endpointTF: UITextField = {
        makeTextField(text: endpoint)
            .byUserInteractionEnabled(false)
            .byAddTo(view) { [unowned self] make in
                make.left.equalToSuperview().offset(horizontalInset)
                make.right.equalToSuperview().inset(horizontalInset)
                make.height.equalTo(44)
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(gk_navigationBar.snp.bottom).offset(12)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(12)
                }
            }
    }()

    private lazy var connectBtn: UIButton = {
        makeActionButton(title: "连接".tr,
                         activeBackground: UIColor.hexAlpha(0x0058B5, alpha: 1),
                         pressedBackground: UIColor.hexAlpha(0x00488F, alpha: 1))
            .onTap { [weak self] _ in
                self?.connect()
            }
    }()

    private lazy var disconnectBtn: UIButton = {
        makeActionButton(title: "断开".tr,
                         activeBackground: UIColor.hexAlpha(0xAA2931, alpha: 1),
                         pressedBackground: UIColor.hexAlpha(0x85232A, alpha: 1))
            .onTap { [weak self] _ in
                self?.disconnect(logAction: true)
            }
    }()

    private lazy var sendBtn: UIButton = {
        makeActionButton(title: "发送".tr,
                         activeBackground: UIColor.hexAlpha(0x146C43, alpha: 1),
                         pressedBackground: UIColor.hexAlpha(0x105638, alpha: 1))
            .onTap { [weak self] _ in
                self?.sendMessage()
            }
    }()

    private func makeActionButton(title: String,
                                  activeBackground: UIColor,
                                  pressedBackground: UIColor) -> UIButton {
        let button = UIButton.sys()
            .byTitle(title)
            .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                             weight: .medium))
            .byTitleColor(JobsCor.white)
            .byTitleColor(JobsCor.label, for: .disabled)
        return button.byConfiguration { [weak button] configuration in
            let backgroundColor: UIColor
            if button?.isEnabled == false {
                backgroundColor = JobsThemeCenter.shared.resolvedColor(.backgroundSecondary)
            } else if button?.isHighlighted == true {
                backgroundColor = pressedBackground
            } else {
                backgroundColor = activeBackground
            }
            return configuration
                .byCornerStyle(.fixed)
                .byBackground(configuration.background
                    .byBackgroundColor(backgroundColor)
                    .byCornerRadius(8))
        }
    }

    private lazy var buttonRow: UIStackView = {
        UIStackView(arrangedSubviews: [connectBtn,
                                       disconnectBtn,
                                       sendBtn])
            .byAxis(.horizontal)
            .bySpacing(12)
            .byDistribution(.fillEqually)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(endpointTF.snp.bottom).offset(10)
                make.left.equalToSuperview().offset(horizontalInset)
                make.right.equalToSuperview().inset(horizontalInset)
                make.height.equalTo(42)
            }
    }()

    private lazy var messageTF: UITextField = {
        makeTextField(text: "Hello WebSocket")
            .byPlaceholder("输入要发送的文本消息".tr)
            .byAutocapitalizationType(.none)
            .byAutocorrectionType(.no)
            .byClearButtonMode(.whileEditing)
            .byAddAction(for: .editingChanged) { [weak self] _ in
                self?.updateButtons()
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(buttonRow.snp.bottom).offset(10)
                make.left.equalToSuperview().offset(horizontalInset)
                make.right.equalToSuperview().inset(horizontalInset)
                make.height.equalTo(44)
            }
    }()

    private func makeTextField(text: String) -> UITextField {
        UITextField
            .jobsMake { _ in }
            .byText(text)
            .byFont(JobsFont.systemFont(ofSize: 14))
            .byThemeTextColor(.textPrimary)
            .byThemeBackground(.backgroundSecondary)
            .byCornerRadius(8)
            .byBorderWidth(1)
            .byLeftView(UIView.jobsMake { space in
                space.byFrame(CGRect(x: 0, y: 0, width: 10, height: 1))
            })
    }

    private lazy var statusLab: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("状态：未连接".tr)
            .byFont(JobsFont.systemFont(ofSize: 14,
                                        weight: .medium))
            .byNumberOfLines(0)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(messageTF.snp.bottom).offset(12)
                make.left.equalToSuperview().offset(horizontalInset)
                make.right.equalToSuperview().inset(horizontalInset)
            }
    }()

    private lazy var logTextView: UITextView = {
        UITextView
            .jobsMake { _ in }
            .tr_setText("操作日志".tr)
            .byEditable(false)
            .byFont(JobsFont.monospacedSystemFont(ofSize: 13,
                                                  weight: .regular))
            .byThemeTextColor(.textPrimary)
            .byThemeBackground(.backgroundSecondary)
            .byCornerRadius(10)
            .byMasksToBounds(true)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(statusLab.snp.bottom).offset(10)
                make.left.equalToSuperview().offset(horizontalInset)
                make.right.equalToSuperview().inset(horizontalInset)
                make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).inset(12)
            }
    }()
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.byThemeBackground(.backgroundPrimary)
        jobsSetupGKNav(title: "WebSocket 双向通信".tr)
        endpointTF.byVisible(YES)
        buttonRow.byVisible(YES)
        messageTF.byVisible(YES)
        statusLab.byVisible(YES)
        logTextView.byVisible(YES)
        bindClient()
        updateUI(for: .idle)
        JobsThemeCenter.shared.bind(self, slot: "websocket.appearance") { object, center in
            (object as? JobsWebSocketDemoVC)?.applyTheme(center)
        }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        disconnect(logAction: false)
    }
    // MARK: - Actions
    private var outgoingMessage: String? {
        guard connectionState == .connected, !isDisconnecting else {
            return nil
        }
        let message = (messageTF.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        return message.isEmpty ? nil : message
    }

    private func connect() {
        guard !connectionState.isActive,
              !isDisconnecting,
              let url = URL(string: endpoint) else {
            return
        }
        updateUI(for: .connecting)
        appendLog("开始连接：\(url.absoluteString)")
        client.connect(to: url)
    }

    private func disconnect(logAction: Bool) {
        guard connectionState.isActive, !isDisconnecting else {
            return
        }
        isDisconnecting = true
        statusLab.byText("状态：断开中…")
        updateButtons()
        client.disconnect()
        if logAction {
            appendLog("主动断开连接")
        }
    }

    private func sendMessage() {
        guard let message = outgoingMessage else {
            return
        }
        client.send(text: message) { [weak self] result in
            guard let self else {
                return
            }
            switch result {
            /// 发送成功
            case .success:
                appendLog("→ \(message)")
            /// 发送失败
            case .failure(let error):
                appendLog("发送失败：\(error.localizedDescription)")
            }
        }
    }
    // MARK: - Client
    private func bindClient() {
        client.onStateChange = { [weak self] state in
            guard let self else {
                return
            }
            // 取消时，较早的连接回调可能已经排入主队列。
            if isDisconnecting {
                guard state == .disconnected else {
                    return
                }
                isDisconnecting = false
            }
            updateUI(for: state)
            appendLog("状态：\(state.title)")
        }
        client.onTextMessage = { [weak self] text in
            self?.appendLog("← \(text)")
        }
        client.onDataMessage = { [weak self] data in
            self?.appendLog("← 二进制数据：\(data.count) bytes")
        }
    }

    private func updateUI(for state: JobsSwiftWebSocketClient.State) {
        connectionState = state
        statusLab.byText("状态：\(state.title)")
        updateButtons()
    }

    private func updateButtons() {
        connectBtn
            .byEnabled(!isDisconnecting && !connectionState.isActive)
            .byUpdateConfig()
        disconnectBtn
            .byEnabled(!isDisconnecting && connectionState.isActive)
            .byUpdateConfig()
        sendBtn
            .byEnabled(outgoingMessage != nil)
            .byUpdateConfig()
    }

    private func applyTheme(_ center: JobsThemeCenter) {
        let secondaryText = center.resolvedColor(.textSecondary).withAlphaComponent(1)
        let fieldBorder = secondaryText.withAlphaComponent(0.35)
        endpointTF.byBorderColor(fieldBorder)
        messageTF
            .byBorderColor(fieldBorder)
            .byPlaceholderColor(secondaryText)
            .byKeyboardAppearance(center.isDarkMode ? .dark : .light)
        statusLab.byTextColor(secondaryText)
        updateButtons()
    }

    private func appendLog(_ message: String) {
        let timestamp = timeFormatter.string(from: Date())
        let oldText = logTextView.text ?? ""
        let prefix = oldText.isEmpty ? "" : "\n"
        let text = "\(oldText)\(prefix)[\(timestamp)] \(message)"
        logTextView
            .byText(text)
            .byScrollToVisible(range: NSRange(location: text.utf16.count, length: 0))
    }
}

private extension JobsSwiftWebSocketClient.State {

    var isActive: Bool {
        switch self {
        case .connecting, .connected, .reconnecting:
            return true
        case .idle, .disconnected, .failed:
            return false
        }
    }

    var title: String {
        switch self {
        /// 尚未发起连接
        case .idle:
            return "未连接"
        /// 正在握手
        case .connecting:
            return "连接中…"
        /// 已建立双向连接
        case .connected:
            return "已连接"
        /// 正在等待自动重连
        case .reconnecting(let attempt,
                           let delay):
            return "第 \(attempt) 次重连将在 \(String(format: "%.1f", delay)) 秒后开始"
        /// 已主动断开
        case .disconnected:
            return "已断开"
        /// 连接失败或重连次数耗尽
        case .failed(let message):
            return "失败：\(message)"
        }
    }
}
