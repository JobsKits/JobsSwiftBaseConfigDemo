//
//  JobsMultiSessionDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年10月19日，星期一.
//

import UIKit
import WebKit
import SnapKit               // 自动布局约束
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftBaseDefines  // 基础常量与系统工具

/// “应用多开”在合规 iOS 宿主里通常指多个账号/业务 profile，并不是克隆其它 App 或突破签名限制。
/// 接入关键是账号化的网络凭据、文件空间与 WebsiteDataStore；仅换 WKProcessPool 不能证明 Cookie 隔离。
/// A/B 分别使用独立的非持久化 Web Store，原生计数按账号落盘。
/// iOS 17+ 可用 WKWebsiteDataStore(forIdentifier:) 持久 profile，UUID 需要稳定保存；生产凭据统一进 Keychain。
/// 来源：https://webkit.org/blog/14423/building-profiles-with-new-webkit-api/
final class JobsMultiSessionDemoVC: JobsMicroAppLabBaseVC,
                                    WKNavigationDelegate {

    override var lessonTitle: String {
        return "多账户 / 会话隔离"
    }
    override var lessonSummary: String {
        return "在 A 点 +1，再切 B 点「读取」并试 −1。切回 A 比较各自的计数和 Web 草稿。原生计数会保留，重新进入页面时 Web 会话重新创建。"
    }
    override var lessonActions: [UIButton] {
        return [accountAButton,
                accountBButton,
                writeButton,
                subtractButton,
                readButton,
                resetButton]
    }
    override var lessonFeedbackView: UIView? {
        return sessionStatus
    }

    private var activeAccount = "A"
    private var readGeneration = 0
    private var manualReadCount = 0
    private var readyAccounts: Set<String> = []
    private var resettingAccounts: Set<String> = []
    private var pendingCounts: [String: Int] = [:]
    private lazy var webA = makeSessionWebView()
    private lazy var webB = makeSessionWebView()

    private lazy var sessionStatus: UILabel = {
        UILabel.jobsMake { label in
            label
                .byFont(JobsFont.preferredFont(forTextStyle: .body))
                .byTextColor(JobsCor.label)
                .byNumberOfLines(0)
                .byAccessibilityIdentifier("lab.sessionStatus")
        }
    }()

    private lazy var accountAButton: UIButton = lessonButton("切换到账户 A",
                                                             identifier: "lab.sessionA") { [weak self] in
        self?.selectAccount("A")
    }
    private lazy var accountBButton: UIButton = lessonButton("切换到账户 B",
                                                             identifier: "lab.sessionB") { [weak self] in
        self?.selectAccount("B")
    }
    private lazy var writeButton: UIButton = lessonButton("写入当前账户 +1",
                                                          identifier: "lab.sessionWrite") { [weak self] in
        self?.changeCount(by: 1)
    }
    private lazy var subtractButton: UIButton = lessonButton("写入当前账户 −1",
                                                             identifier: "lab.sessionSubtract") { [weak self] in
        self?.changeCount(by: -1)
    }
    private lazy var readButton: UIButton = lessonButton("读取当前账户（验证隔离）",
                                                         identifier: "lab.sessionRead") { [weak self] in
        guard let self else {
            return
        }
        self.manualReadCount += 1
        self.readSnapshot(action: String(format: "已读取 #%ld".tr, self.manualReadCount))
    }
    private lazy var resetButton: UIButton = lessonButton("退出当前账号并清空其数据",
                                                          identifier: "lab.sessionReset") { [weak self] in
        self?.resetAccount()
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        displayBundledPage("session.html",
                           in: webA)
        displayBundledPage("session.html",
                           in: webB)
        selectAccount("A", action: "当前账户数据".tr)
    }

    private func makeSessionWebView() -> WKWebView {
        return WKWebView.make(configuration: WKWebViewConfiguration.make { configuration in
            configuration.byWebsiteDataStore(.nonPersistent())
        }) { web in
            web
                .byNavigationDelegate(self)
                .byAddTo(stageView) { make in
                    make.edges.equalToSuperview()
                }
        }
    }

    private var activeWebView: WKWebView {
        return activeAccount == "A" ? webA : webB
    }

    private func selectAccount(_ account: String, action: String = "已切换账户".tr) {
        activeAccount = account
        webA.byHidden(account != "A")
        webB.byHidden(account != "B")
        readSnapshot(action: action)
    }

    private func accountStore(_ account: String) throws -> JobsLabSandboxStore {
        return try JobsLabSandboxStore(namespace: "account-\(account.lowercased())")
    }

    private func storedCount(in store: JobsLabSandboxStore) throws -> Int {
        let saved = try store.read()
        if let count = Int(saved) {
            return count
        }
        // 旧版将计数追加在本地草稿的 # 后，首次加减会沿用原来的值。
        if let marker = saved.lastIndex(of: "#") {
            let suffix = saved[saved.index(after: marker)...].trimmingCharacters(in: .whitespacesAndNewlines)
            return Int(suffix) ?? 0
        }
        return 0
    }

    private func changeCount(by change: Int) {
        let account = activeAccount
        guard !resettingAccounts.contains(account) else {
            readSnapshot(action: "正在清空当前账户…".tr)
            return
        }
        let action = change > 0 ? "已写入 +1".tr : "已写入 −1".tr
        do {
            let store = try accountStore(account)
            let (count, overflow) = try storedCount(in: store).addingReportingOverflow(change)
            guard !overflow else {
                readSnapshot(action: "计数已到达边界。".tr)
                return
            }
            try store.write(String(count))
            pendingCounts[account] = count
            readSnapshot(action: action)
        } catch {
            readSnapshot(action: error.localizedDescription)
        }
    }

    private func readSnapshot(action: String, log: Bool = true) {
        let account = activeAccount
        readGeneration += 1
        let generation = readGeneration
        let count: Int
        do {
            count = try storedCount(in: accountStore(account))
        } catch {
            sessionStatus.byText(error.localizedDescription)
            record(error.localizedDescription)
            return
        }
        let summary = String(format: "%@\n账户：%@\n原生计数：%ld".tr, action, account, count)
        sessionStatus.byText(summary)
        guard readyAccounts.contains(account) else {
            return
        }
        let script: String
        if let pending = pendingCounts.removeValue(forKey: account) {
            script = "window.writeSession('\(pending)')"
        } else {
            script = "window.inspectSession()"
        }
        activeWebView.jobsEval(script) { [weak self] result, error in
            guard let self, self.readGeneration == generation else {
                return
            }
            let webStatus = result as? String ?? error?.localizedDescription ?? "无返回值".tr
            let message = String(format: "%@\nWeb Store：%@".tr, summary, webStatus)
            self.sessionStatus.byText(message)
            if log {
                self.record(message)
            }
        }
    }

    /// 只清当前账号的数据；不会调用默认 Store 的全局清除，也不会清另一个账号的缓存。
    private func resetAccount() {
        let account = activeAccount
        guard !resettingAccounts.contains(account) else {
            return
        }
        let web = activeWebView
        do {
            try accountStore(account).reset()
        } catch {
            readSnapshot(action: error.localizedDescription)
            return
        }
        resettingAccounts.insert(account)
        readyAccounts.remove(account)
        pendingCounts.removeValue(forKey: account)
        readSnapshot(action: "正在清空当前账户…".tr)
        web.configuration.websiteDataStore.removeData(ofTypes: WKWebsiteDataStore.allWebsiteDataTypes(),
                                                      modifiedSince: .distantPast) { [weak self, weak web] in
            guard let self, let web else {
                return
            }
            self.resettingAccounts.remove(account)
            self.displayBundledPage("session.html",
                                    in: web)
            if self.activeAccount == account {
                self.readSnapshot(action: "已退出并清空当前账户".tr)
            }
        }
    }

    override func themeDidChange(isDark: Bool) {
        guard isViewLoaded else {
            return
        }
        applyWebTheme(webA,
                      isDark: isDark)
        applyWebTheme(webB,
                      isDark: isDark)
    }

    func webView(_ webView: WKWebView,
                 didFinish navigation: WKNavigation!) {
        let account = webView === webA ? "A" : "B"
        readyAccounts.insert(account)
        webView.jobsEval("window.setAccount('\(account)')")
        applyWebTheme(webView,
                      isDark: JobsThemeCenter.shared.isDarkMode)
        if account == activeAccount {
            // 加载完成时补齐 Web 状态，保留最近一次操作的反馈。
            let action = sessionStatus.text?.components(separatedBy: "\n").first ?? "当前账户数据".tr
            readSnapshot(action: action, log: false)
        }
    }

    func webView(_ webView: WKWebView,
                 decidePolicyFor navigationAction: WKNavigationAction,
                 decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        let allowed = navigationAction.request.url?.standardizedFileURL
            == Self.resourceURL("session.html")?.standardizedFileURL
        decisionHandler(allowed ? .allow : .cancel)
    }
}
