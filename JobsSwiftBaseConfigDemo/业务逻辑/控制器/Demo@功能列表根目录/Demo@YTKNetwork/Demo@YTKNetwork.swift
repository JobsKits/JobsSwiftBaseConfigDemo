//
//  Demo@YTKNetwork.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
//

import UIKit
import SnapKit               // 自动布局约束
import YTKNetwork            // 原有网络请求管理
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

private enum DemoHTTPMethod: String, CaseIterable {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
    case patch = "PATCH"
    case head = "HEAD"
    case options = "OPTIONS"
    case connect = "CONNECT"
    case trace = "TRACE"

    /// 只有带正文的演示方法需要编码 JSON。
    var sendsBody: Bool {
        [.post,
         .put,
         .patch].contains(self)
    }
}

final class YTKNetworkDemoVC: BaseVC, UITableViewDataSource, UITableViewDelegate {

    private static let installConnectTransport: Void = {
        let config = YTKNetworkConfig.shared()
        let session = config.sessionConfiguration ?? URLSessionConfiguration.default
        let otherProtocols = session.protocolClasses ?? []
        session.protocolClasses = [DemoConnectURLProtocol.self] + otherProtocols
        config.sessionConfiguration = session
    }()

    private lazy var methodsTable = UITableView(frame: .zero, style: .insetGrouped)
        .byAccessibilityIdentifier("jobs.ytk.methods")
        .byDataSource(self)
        .byDelegate(self)
        .byRowHeight(56)
        .byRegisterCell(UITableViewCell.self)

    override func viewDidLoad() {
        super.viewDidLoad()
        _ = Self.installConnectTransport
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "YTKNetwork")
        methodsTable.byAddTo(view) { [unowned self] make in
            make.top.equalTo(gk_navigationBar.snp.bottom)
            make.left.right.bottom.equalToSuperview()
        }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        DemoHTTPMethod.allCases.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let method = DemoHTTPMethod.allCases[indexPath.row]
        return tableView
            .byDequeueReusableCell(withType: UITableViewCell.self, for: indexPath)
            .byListConfig { configuration in
                configuration
                    .byText(method.rawValue)
                    .byTextColor(JobsCor.label)
            }
            .byAccessoryType(.disclosureIndicator)
            .byAccessibilityIdentifier("jobs.ytk.open.\(method.rawValue)")
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        YTKHTTPMethodDemoVC(method: DemoHTTPMethod.allCases[indexPath.row])
            .byPush(self)
    }
}

private final class DemoEchoRequest: YTKRequest {

    private let method: DemoHTTPMethod
    let phase: String
    let input: String

    init(method: DemoHTTPMethod, phase: String, input: String) {
        self.method = method
        self.phase = phase
        self.input = input
        super.init()
    }

    override func buildCustomUrlRequest() -> URLRequest? {
        var components = URLComponents()
        components.scheme = "https"
        components.host = DemoConnectURLProtocol.host
        components.path = DemoConnectURLProtocol.pathPrefix + phase
        components.queryItems = [URLQueryItem(name: "input", value: input)]
        guard let url = components.url else {
            return nil
        }
        var request = URLRequest(url: url,
                                 cachePolicy: .reloadIgnoringLocalCacheData,
                                 timeoutInterval: 15)
        request.httpMethod = method == .connect ? DemoHTTPMethod.get.rawValue : method.rawValue
        if method == .connect {
            request.setValue("1", forHTTPHeaderField: DemoConnectURLProtocol.requestHeader)
        }
        request.httpShouldHandleCookies = false
        if method.sendsBody {
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
            request.httpBody = try? JSONSerialization.data(withJSONObject: ["input": input])
        }
        return request
    }

    override func responseSerializerType() -> YTKResponseSerializerType {
        .HTTP
    }

    var echoedInput: String? {
        guard let responseData,
              let payload = try? JSONSerialization.jsonObject(with: responseData) as? [String: Any],
              let args = payload["args"] as? [String: Any] else {
            return nil
        }
        return args["input"] as? String
    }

    func header(_ name: String) -> String? {
        (responseHeaders as? [String: Any])?.first { key, _ in
            key.caseInsensitiveCompare(name) == .orderedSame
        }.map { String(describing: $0.value) }
    }

    var nextInput: String {
        echoedInput ?? header("Date") ?? "HTTP-\(responseStatusCode)"
    }
}

private final class YTKHTTPMethodDemoVC: BaseVC {

    private let method: DemoHTTPMethod
    private var activeChain: YTKChainRequest?
    private var activeBatch: YTKBatchRequest?
    private var activeUpload: YTKRequest?

    private lazy var chainButton = UIButton.sys()
        .tr_setTitle("请求接力".tr, for: .normal)
        .byAccessibilityIdentifier("jobs.ytk.chain")
        .onTap { [weak self] _ in
            self?.startChain()
        }

    private lazy var batchButton = UIButton.sys()
        .tr_setTitle("并发请求".tr, for: .normal)
        .byAccessibilityIdentifier("jobs.ytk.batch")
        .onTap { [weak self] _ in
            self?.startBatch()
        }

    private lazy var uploadButton = UIButton.sys()
        .tr_setTitle("上传头像：Multipart".tr, for: .normal)
        .onTap { [weak self] _ in
            self?.uploadSample()
        }

    private lazy var activity: UIActivityIndicatorView = {
        return UIActivityIndicatorView.jobsMake { indicator in
            indicator
                .byStyle(.medium)
                .byHidesWhenStopped(YES)
                .byColor(JobsCor.label)
                .byAccessibilityIdentifier("jobs.ytk.loading")
        }
    }()

    private lazy var logTextView = UITextView
        .jobsMake { _ in }
        .byEditable(NO)
        .byFont(JobsFont.monospacedSystemFont(ofSize: 13, weight: .regular))
        .byTextColor(JobsCor.label)
        .byBackgroundColor(JobsCor.secondarySystemBackground)
        .byAccessibilityIdentifier("jobs.ytk.output")

    private lazy var buttons = [chainButton,
                                batchButton] + (method == .post ? [uploadButton] : [])

    private lazy var controls = UIStackView(arrangedSubviews: buttons + [activity])
        .byAxis(.vertical)
        .bySpacing(6)

    init(method: DemoHTTPMethod) {
        self.method = method
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        return nil
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: method.rawValue)
        for button in buttons {
            button.snp.makeConstraints { make in
                make.height.greaterThanOrEqualTo(44)
            }
        }
        controls.byAddTo(view) { [unowned self] make in
            make.top.equalTo(gk_navigationBar.snp.bottom).offset(12)
            make.left.right.equalTo(view.safeAreaLayoutGuide).inset(16)
        }
        logTextView.byAddTo(view) { [unowned self] make in
            make.top.equalTo(controls.snp.bottom).offset(12)
            make.left.right.bottom.equalTo(view.safeAreaLayoutGuide).inset(16)
        }
        append("https://httpbin.org/anything/jobs-ytk-demo/…")
        if method == .connect {
            append("CONNECT → httpbin.org:443 → HTTPS GET")
        } else if method == .trace {
            append("客户端或服务器可能拒绝此方法，页面显示实际结果。".tr)
        }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        guard isMovingFromParent || isBeingDismissed || navigationController?.isBeingDismissed == true else {
            return
        }
        activeChain?.stop()
        activeBatch?.stop()
        activeUpload?.stop()
        finish()
    }

    private func request(phase: String, input: String) -> DemoEchoRequest {
        switch method {
        /// 通过查询参数读取回显。
        case .get:
            return makeGetRequest(phase: phase, input: input)
        /// 发送 JSON。
        case .post:
            return makePostRequest(phase: phase, input: input)
        /// 用 PUT 发送完整示例值。
        case .put:
            return makePutRequest(phase: phase, input: input)
        /// 用查询参数传入示例值。
        case .delete:
            return makeDeleteRequest(phase: phase, input: input)
        /// 用 PATCH 发送示例字段。
        case .patch:
            return makePatchRequest(phase: phase, input: input)
        /// 从响应头或状态取得结果。
        case .head:
            return makeHeadRequest(phase: phase, input: input)
        /// 从 Allow 响应头查看方法支持。
        case .options:
            return makeOptionsRequest(phase: phase, input: input)
        /// 先建立 CONNECT 隧道，再在隧道内访问公共回显服务。
        case .connect:
            return makeConnectRequest(phase: phase, input: input)
        /// 检查原始方法被客户端或服务端如何处理。
        case .trace:
            return makeTraceRequest(phase: phase, input: input)
        }
    }

    private func makeGetRequest(phase: String, input: String) -> DemoEchoRequest {
        DemoEchoRequest(method: .get, phase: phase, input: input)
    }

    private func makePostRequest(phase: String, input: String) -> DemoEchoRequest {
        DemoEchoRequest(method: .post, phase: phase, input: input)
    }

    private func makePutRequest(phase: String, input: String) -> DemoEchoRequest {
        DemoEchoRequest(method: .put, phase: phase, input: input)
    }

    private func makeDeleteRequest(phase: String, input: String) -> DemoEchoRequest {
        DemoEchoRequest(method: .delete, phase: phase, input: input)
    }

    private func makePatchRequest(phase: String, input: String) -> DemoEchoRequest {
        DemoEchoRequest(method: .patch, phase: phase, input: input)
    }

    private func makeHeadRequest(phase: String, input: String) -> DemoEchoRequest {
        DemoEchoRequest(method: .head, phase: phase, input: input)
    }

    private func makeOptionsRequest(phase: String, input: String) -> DemoEchoRequest {
        DemoEchoRequest(method: .options, phase: phase, input: input)
    }

    private func makeConnectRequest(phase: String, input: String) -> DemoEchoRequest {
        DemoEchoRequest(method: .connect, phase: phase, input: input)
    }

    private func makeTraceRequest(phase: String, input: String) -> DemoEchoRequest {
        DemoEchoRequest(method: .trace, phase: phase, input: input)
    }

    private func makeRelaySeedRequest() -> DemoEchoRequest {
        request(phase: "relay-1", input: UUID().uuidString)
    }

    private func makeRelayFollowUpRequest(previous: DemoEchoRequest) -> DemoEchoRequest {
        request(phase: "relay-2", input: previous.nextInput)
    }

    private func makeParallelRequestA() -> DemoEchoRequest {
        request(phase: "parallel-A", input: "A")
    }

    private func makeParallelRequestB() -> DemoEchoRequest {
        request(phase: "parallel-B", input: "B")
    }

    private func startChain() {
        begin("请求接力".tr)
        let first = makeRelaySeedRequest()
        let chain = YTKChainRequest()
        activeChain = chain
        chain
            .byAdd(first) { [weak self] chain, _ in
                guard let self, activeChain === chain else {
                    return
                }
                describe(first, stage: "1")
                let next = makeRelayFollowUpRequest(previous: first)
                append("1 → 2 | input = \(next.input)")
                chain.byAdd(next) { [weak self] _, _ in
                    self?.describe(next, stage: "2")
                }
            }
            .bySuccess { [weak self] finishedChain in
                guard let self, activeChain === finishedChain else {
                    return
                }
                finish()
            }
            .byFailure { [weak self] failedChain, request in
                guard let self, activeChain === failedChain else {
                    return
                }
                if let echo = request as? DemoEchoRequest {
                    describe(echo, stage: echo.phase)
                } else {
                    append(request.error?.localizedDescription ?? "请求失败".tr)
                }
                finish()
            }
            .byStart()
    }

    private func startBatch() {
        begin("并发请求".tr)
        let first = makeParallelRequestA()
        let second = makeParallelRequestB()
        let batch = YTKBatchRequest(request: [first,
                                              second])
        activeBatch = batch
        let completion: (YTKBatchRequest) -> Void = { [weak self] completedBatch in
            guard let self, activeBatch === completedBatch else {
                return
            }
            describe(first, stage: "A")
            describe(second, stage: "B")
            finish()
        }
        batch
            .bySuccess(completion)
            .byFailure(completion)
            .byStart()
    }

    private func uploadSample() {
        begin("上传头像：Multipart".tr)
        setupYTKNetworkBaseURL()
        let image = UIGraphicsImageRenderer(size: CGSize(width: 32, height: 32)).image { context in
            JobsCor.systemBlue.setFill()
            context.fill(CGRect(x: 0, y: 0, width: 32, height: 32))
        }
        let upload = UploadAvatarRequest(image: image)
        activeUpload = upload
        let completion: (YTKBaseRequest) -> Void = { [weak self] request in
            guard let self, activeUpload === request else {
                return
            }
            append(request.error?.localizedDescription ?? "HTTP \(request.responseStatusCode)")
            finish()
        }
        upload.bySuccess(completion).byFailure(completion).start()
    }

    private func describe(_ request: DemoEchoRequest, stage: String) {
        let methodName: String
        if method == .connect, let status = request.header(DemoConnectURLProtocol.statusHeader) {
            append("\(stage) | CONNECT | HTTP \(status)")
            methodName = "HTTPS GET"
        } else {
            methodName = method.rawValue
        }
        if let error = request.error {
            let status = request.responseStatusCode > 0 ? "HTTP \(request.responseStatusCode) | " : ""
            append("\(stage) | \(methodName) | \(status)\(error.localizedDescription)")
        } else if request.responseStatusCode > 0 {
            let echo = request.echoedInput.map { " | echo = \($0)" } ?? ""
            append("\(stage) | \(methodName) | HTTP \(request.responseStatusCode)\(echo)")
            for header in ["Date",
                           "Allow"] {
                if let value = request.header(header) {
                    append("\(header): \(value)")
                }
            }
        } else {
            append("\(stage) | \(methodName) | \("未收到响应".tr)")
        }
    }

    private func begin(_ title: String) {
        logTextView.text = ""
        append(title)
        buttons.forEach { $0.byEnabled(false) }
        activity.start()
    }

    private func finish() {
        activeChain = nil
        activeBatch = nil
        activeUpload = nil
        activity.stop()
        buttons.forEach { $0.byEnabled(true) }
    }

    private func append(_ text: String) {
        logTextView.text.append(text + "\n")
        logTextView.scrollRangeToVisible(NSRange(location: logTextView.text.utf16.count, length: 0))
    }
}
