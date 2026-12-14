//
//  Demo@Moya.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
//

//
//  MoyaDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  依赖：Moya、Alamofire、(可选) CombineMoya、SnapKit
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import Combine
import Moya                  // 类型化网络请求
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class MoyaDemoVC: BaseVC {

    // ✅ 改为 lazy，并把 Moya 日志重定向到 UI
    private lazy var api: APIService = {
        APIService.live { [weak self] text in
            guard let self else {
                return
            }
            self.appendRawLog(text ?? "")
        }
    }()

    private var bag = Set<AnyCancellable>()
    private lazy var scrollView: UIScrollView = {
        UIScrollView
            .jobsMake { _ in }
            .byAlwaysBounceVertical(true)
            .byShowsVerticalScrollIndicator(true)
            .byKeyboardDismissMode(.onDrag)
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
                    make.left.right.bottom.equalTo(self.view.safeAreaLayoutGuide)
                } else {
                    make.edges.equalTo(self.view.safeAreaLayoutGuide)
                }
            }
    }()

    private lazy var contentView: UIView = {
        UIView
            .jobsMake { _ in }
            .byAddTo(scrollView) { [unowned self] make in
                make.edges.equalTo(self.scrollView.contentLayoutGuide)
                make.width.equalTo(self.scrollView.frameLayoutGuide)
            }
    }()
    // =============== 回显区（懒加载 + 的 byAddTo 就地约束） ===============
    private lazy var resultView: UITextView = {
        UITextView
            .jobsMake { _ in }
            .byEditable(false)
            .byAlwaysBounceVertical(true)
            .byShowsVerticalScrollIndicator(true)
            .byFont(JobsFont.monospacedSystemFont(ofSize: 12,
                                                  weight: .regular))
            .byTextColor(JobsCor.label)
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(8)
            .byMasksToBounds(true)
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(self.btnClear.snp.bottom).offset(12)
                make.left.right.equalToSuperview().inset(16)
                make.height.equalTo(220)
                make.bottom.equalToSuperview().inset(12)
            }
    }()
    // =============== 按钮们（懒加载 + DSL + 每个块内 byAddTo 约束） ===============
    private lazy var btnZen: UIButton = {
        UIButton.sys()
            .byTitle("GET /zen",
                     for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byBackgroundColor(JobsCor.systemBlue)
            .byContentEdgeInsets(.init(top: 10,
                                       left: 14,
                                       bottom: 10,
                                       right: 14))
            .onTap { [weak self] sender in
                guard let self else {
                    return
                }
                clear()
                show(title: "GET /zen → 请求中…".tr)
                api.provider.request(.ghZen) { [weak self] result in
                    guard let self else {
                        return
                    }
                    switch result {
                /// 处理 .success 分支
                    case .success(let resp):
                        let text = String(data: resp.data,
                                          encoding: .utf8) ?? ""
                        show(title: "GET /zen ✅",
                             body: text)
                /// 处理 .failure 分支
                    case .failure(let e):
                        show(title: "GET /zen ❌",
                             body: "\(e)")
                    }
                }
            }
            .byAddTo(contentView) { make in
                make.top.equalToSuperview()
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(44)
            }
    }()

    private lazy var btnUser: UIButton = {
        UIButton.sys()
            .byTitle("GET /users/apple",
                     for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byBackgroundColor(JobsCor.systemIndigo)
            .byContentEdgeInsets(.init(top: 10,
                                       left: 14,
                                       bottom: 10,
                                       right: 14))
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                clear()
                show(title: "GET /users/apple → 请求中…".tr)
                api.provider.request(.ghUser(username: "apple")) { [weak self] result in
                    guard let self else {
                        return
                    }
                    switch result {
                /// 处理 .success 分支
                    case .success(let resp):
                        do {
                            let user = try JSONDecoder.make { _ in }
                                .decode(GHUser.self,
                                        from: resp.data)
                            show(title: "GET /users/apple ✅",
                                 body: "login=\(user.login), id=\(user.id)\navatar=\(user.avatar_url)")
                        } catch {
                            show(title: "解析失败 ❌".tr,
                                 body: "\(error)")
                        }
                /// 处理 .failure 分支
                    case .failure(let e):
                        show(title: "GET /users/apple ❌",
                             body: "\(e)")
                    }
                }
            }
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(self.btnZen.snp.bottom).offset(12)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(44)
            }
    }()

    private lazy var btnLogin: UIButton = {
        UIButton.sys()
            .byTitle("POST /login (ReqRes)",
                     for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byBackgroundColor(JobsCor.systemGreen)
            .byContentEdgeInsets(.init(top: 10,
                                       left: 14,
                                       bottom: 10,
                                       right: 14))
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                clear()
                show(title: "POST /api/login → 请求中…".tr)
                api.requestWithAutoRefresh(.login(email: "eve.holt@reqres.in",
                                                  password: "cityslicka")) { [weak self] res in
                    guard let self else {
                        return
                    }
                    switch res {
                /// 处理 .success 分支
                    case .success(let resp):
                        show(title: "POST /login ✅",
                             body: self.prettyJSON(resp.data))
                /// 处理 .failure 分支
                    case .failure(let e):
                        show(title: "POST /login ❌",
                             body: "\(e)")
                    }
                }
            }
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(self.btnUser.snp.bottom).offset(12)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(44)
            }
    }()

    private lazy var btnUpload: UIButton = {
        UIButton.sys()
            .byTitle("UPLOAD /post (httpbin)",
                     for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byBackgroundColor(JobsCor.systemOrange)
            .byContentEdgeInsets(.init(top: 10,
                                       left: 14,
                                       bottom: 10,
                                       right: 14))
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                clear()
                show(title: "UPLOAD /post → 上传中…（看进度）".tr)
                let fake = Data(repeating: 0xFF,
                                count: 200_000)
                api.provider.request(.uploadAvatar(imageData: fake),
                                     progress: { [weak self] prog in
                    guard let self else {
                        return
                    }
                    self.show(title: "⬆️ 上传进度".tr,
                              body: String(format: "%.1f%%",
                                           prog.progress * 100))
                },
                                     completion: { [weak self] result in
                    guard let self else {
                        return
                    }
                    switch result {
                    /// 处理 .success 分支
                    case .success(let resp):
                        show(title: "UPLOAD ✅",
                             body: self.prettyJSON(resp.data))
                    /// 处理 .failure 分支
                    case .failure(let e):
                        show(title: "UPLOAD ❌",
                             body: "\(e)")
                    }
                })
            }
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(self.btnLogin.snp.bottom).offset(12)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(44)
            }
    }()

    private lazy var btnDownloadPNG: UIButton = {
        UIButton.sys()
            .byTitle("DOWNLOAD /image/png",
                     for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byBackgroundColor(JobsCor.systemPink)
            .byContentEdgeInsets(.init(top: 10,
                                       left: 14,
                                       bottom: 10,
                                       right: 14))
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                clear()
                show(title: "DOWNLOAD /image/png → 下载中…".tr)
                api.provider.request(.downloadPNG,
                                     progress: { [weak self] prog in
                    guard let self else {
                        return
                    }
                    show(title: "⬇️ PNG 进度".tr,
                         body: String(format: "%.1f%%",
                                      prog.progress * 100))
                }) { [weak self] result in
                    guard let self else {
                        return
                    }
                    switch result {
                /// 处理 .success 分支
                    case .success(let resp):
                        show(title: "DOWNLOAD PNG ✅",
                             body: "保存至：\(resp.response?.url?.path ?? "-")")
                /// 处理 .failure 分支
                    case .failure(let e):
                        show(title: "DOWNLOAD PNG ❌",
                             body: "\(e)")
                    }
                }
            }
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(self.btnUpload.snp.bottom).offset(12)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(44)
            }
    }()

    private lazy var btnDownloadBytes: UIButton = {
        UIButton.sys()
            .byTitle("DOWNLOAD /bytes/524288",
                     for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byBackgroundColor(JobsCor.systemTeal)
            .byContentEdgeInsets(.init(top: 10,
                                       left: 14,
                                       bottom: 10,
                                       right: 14))
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                show(title: "DOWNLOAD /bytes/524288 → 下载中…".tr)
                api.provider.request(.downloadBytes(size: 524_288),
                                     progress: { [weak self] prog in
                    guard let self else {
                        return
                    }
                    show(title: "⬇️ BYTES 进度".tr,
                         body: String(format: "%.1f%%",
                                      prog.progress * 100))
                }) { [weak self] result in
                    guard let self else {
                        return
                    }
                    switch result {
                /// 处理 .success 分支
                    case .success(let resp):
                        show(title: "DOWNLOAD BYTES ✅",
                             body: "保存至：\(resp.response?.url?.path ?? "-")")
                /// 处理 .failure 分支
                    case .failure(let e):
                        show(title: "DOWNLOAD BYTES ❌",
                             body: "\(e)")
                    }
                }
            }
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(self.btnDownloadPNG.snp.bottom).offset(12)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(44)
            }
    }()

    private lazy var btnCombineZen: UIButton = {
        UIButton.sys()
            .byTitle("Combine GET /zen",
                     for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byBackgroundColor(JobsCor.systemPurple)
            .byContentEdgeInsets(.init(top: 10,
                                       left: 14,
                                       bottom: 10,
                                       right: 14))
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                clear()
                #if canImport(CombineMoya)
                show(title: "Combine GET /zen → 请求中…".tr)
                api.provider.requestPublisher(.ghZen)
                    .tryMap { response -> String in
                        guard (200 ..< 300).contains(response.statusCode) else {
                            throw MoyaError.statusCode(response)
                        }
                        return String(data: response.data,
                                      encoding: .utf8) ?? ""
                    }
                    .sink { [weak self] jobsByVoidBlock in
                        guard let self else {
                            return
                        }
                        if case let .failure(err) = jobsByVoidBlock {
                            show(title: "Combine /zen ❌",
                                 body: "\(err)")
                        }
                    } receiveValue: { [weak self] text in
                        show(title: "Combine /zen ✅",
                             body: text)
                    }
                    .store(in: &bag)
            #else
                show(title: "CombineMoya 未集成，跳过 Combine 示例".tr)
            #endif
            }
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(self.btnDownloadBytes.snp.bottom).offset(12)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(44)
            }
    }()

    private lazy var btnStub: UIButton = {
        UIButton.sys()
            .byTitle("Stub: sampleData",
                     for: .normal)
            .byThemeTitleColor(.textPrimary)
            .byThemeBackground(.backgroundSecondary)
            .byContentEdgeInsets(.init(top: 10,
                                       left: 14,
                                       bottom: 10,
                                       right: 14))
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                clear()
                show(title: "Stub 示例 → 使用 sampleData".tr)
                let stubAPI = APIService.stubbed { [weak self] text in
                    guard let self else {
                        return
                    }
                    self.appendRawLog(text ?? "")
                }
                stubAPI.provider.request(.ghZen) { [weak self] r in
                    guard let self else {
                        return
                    }
                    switch r {
                /// 处理 .success 分支
                    case .success(let resp):
                        self.show(title: "Stub /zen ✅",
                                  body: String(data: resp.data,
                                               encoding: .utf8))
                /// 处理 .failure 分支
                    case .failure(let e):
                        self.show(title: "Stub /zen ❌",
                                  body: "\(e)")
                    }
                }
            }
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(self.btnCombineZen.snp.bottom).offset(12)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(44)
            }
    }()
    /// 清空输出按钮（就地约束，位于 resultView 之上右侧）
    private lazy var btnClear: UIButton = {
        UIButton.sys()
            .tr_setTitle("清空输出".tr, for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byBackgroundColor(JobsCor.systemRed)
            .byContentEdgeInsets(.init(top: 8,
                                       left: 12,
                                       bottom: 8,
                                       right: 12))
            .onTap { [weak self] sender in
                guard let self else {
                    return
                }
                clear()
            }
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(self.btnStub.snp.bottom).offset(8)
                make.right.equalToSuperview().inset(24)
                make.height.equalTo(36)
            }
    }()
    // =============== 生命周期 ===============
    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "Moya 全量用法".tr)
        // 触发懒加载 + 就地布局（按顺序确保依赖关系）
        scrollView.byVisible(YES)
        contentView.byVisible(YES)
        btnZen.byVisible(YES)
        btnUser.byVisible(YES)
        btnLogin.byVisible(YES)
        btnUpload.byVisible(YES)
        btnDownloadPNG.byVisible(YES)
        btnDownloadBytes.byVisible(YES)
        btnCombineZen.byVisible(YES)
        btnStub.byVisible(YES)
        btnClear.byVisible(YES)
        resultView.byVisible(YES)
        show(title: "准备就绪 ✅".tr,
             body: "点上面的按钮触发网络示例，结果会回显到这里。")
    }
}

extension MoyaDemoVC {

    private func clear() {
        onMainSync { [weak self] in
            guard let self else {
                return
            }
            self.resultView.byText("".tr)
        }
    }
    // =============== 回显 & 工具 ===============
    private func show(title: String,
                      body: String? = nil) {
        let header = "【\(title)】\n"
        // 强制回主线程，避免偶发回调不在 main 导致 UI 不刷新
        onMainSync { [weak self] in
            guard let self else {
                return
            }
            if let b = body, !b.isEmpty {
                self.resultView.byText(header + b + "\n\n" + (self.resultView.text ?? ""))
            } else {
                self.resultView.byText(header + (self.resultView.text ?? ""))
            }
        }
    }
    /// 把 NetworkLoggerPlugin/CurlLoggerPlugin 的原始文本直接塞进 UI（不加标题）
    private func appendRawLog(_ text: String) {
        onMainSync { [weak self] in
            guard let self else {
                return
            }
            self.resultView.byText(text + "\n\n" + (self.resultView.text ?? ""))
        }
    }

    private func prettyJSON(_ data: Data) -> String {
        guard
        let obj = try? JSONSerialization.jsonObject(with: data),
        let pretty = try? JSONSerialization.data(withJSONObject: obj,
                                                 options: [.prettyPrinted]),
        let s = String(data: pretty,
                       encoding: .utf8)
        else {
            return String(data: data,
                          encoding: .utf8) ?? "(\(data.count) bytes)"
        }
        return s
    }
    // ===============（可选）async/await 示例：保留但不默认调用） ===============
    #if compiler(>=5.5) && canImport(_Concurrency)
    @available(iOS 13.0, *)
    private func demoAsyncAwaitStyle() async {
        do {
            let resp = try await api.provider.request(.ghSearchUsers(q: "jobs",
                                                                     page: 1))
            show(title: "async /search/users ✅",
                 body: prettyJSON(resp.data))
        } catch {
            show(title: "async /search/users ❌",
                 body: "\(error)")
        }
    }
    #endif
}
