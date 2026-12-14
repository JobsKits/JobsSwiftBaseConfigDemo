//
//  Demo@一般数据请求(配置请求头).swift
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
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsNetworking        // 网络请求封装
import JobsSwiftBaseDefines  // 基础常量与系统工具

// MARK: - 一般数据请求
final class GeneralRequestDemoVC: JobsNetworkingDemoBaseVC {

    private var token: JobsRequestToken?
    private lazy var agent: DefaultJobsAgent = {
        DefaultJobsAgent(config: JobsRequestConfig(baseURL: URL(string: "https://httpbin.org")!,
                                                   timeout: 20,
                                                   version: "v1",
                                                   userScope: "guest",
                                                   defaultRetryPolicy: .default),
                         headerHook: DemoAuthHook())
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "一般数据请求".tr)
        runButton
            .byTitle("Run: cacheElseLoad + cancel",
                     for: .normal)
            .onTap { [weak self] sender in
                guard let self else {
                    return
                }
                self.append("Start closure request...\n")
                let agent = self.agent // ✅ 避免后续 completion 里再去碰 self.agent
                let req = JobsRequest(path: "/delay/3",
                                      method: .get,
                                      cachePolicy: .cacheElseLoad(ttl: 10))
                self.token = agent.send(req,
                                        as: Data.self) { [weak self] result in
                    guard let self else {
                        return
                    }
                    Task { @MainActor in
                        switch result {
                    /// 处理 .success 分支
                        case .success(let data):
                            self.append("Success. bytes=\(data.count)\n\n")
                    /// 处理 .failure 分支
                        case .failure(let err):
                            self.append("Failure: \(err)\n\n")
                        }
                    }
                }
                self.append("Tip: 返回上一页会 cancel。\n\n")
            }
        textView.byVisible(YES)
        append("说明：演示 cacheElseLoad(ttl) + closure token cancel。\n\n")
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        token?.cancel()
        token = nil
    }
}
