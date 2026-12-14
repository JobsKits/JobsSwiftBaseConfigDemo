//
//  Demo@上传文件(配置请求头).swift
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

// MARK: - 上传文件
final class UploadFileDemoVC: JobsNetworkingDemoBaseVC {

    private lazy var agent: DefaultJobsAgent = {
        DefaultJobsAgent(config: JobsRequestConfig(baseURL: URL(string: "https://httpbin.org")!,
                                                   timeout: 60,
                                                   version: "v1",
                                                   userScope: "guest",
                                                   defaultRetryPolicy: .default),
                         headerHook: DemoAuthHook())
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "上传文件".tr)
        runButton
            .byTitle("Run: multipart upload",
                     for: .normal)
            .onTap { [weak self] sender in
                guard let self else {
                    return
                }
                self.append("Start closure request...\n")
                append("Preparing temp file...\n")
                Task {
                    do {
                        let tempURL = FileManager.default.temporaryDirectory
                            .appendingPathComponent("demo_upload.txt")
                        try "Hello JobsNetworking Upload".data(using: .utf8)!.write(to: tempURL)
                        struct UploadResp: Decodable {

                            let files: [String: String]?
                        }
                        let request = JobsUploadRequest(path: "/post",
                                                        method: .post,
                                                        files: [
                            .file(url: tempURL,
                                  name: "file",
                                  fileName: "demo_upload.txt",
                                  mimeType: "text/plain")
                        ],
                                                        form: [
                            "note": JobsValue("upload from demo")
                        ])
                        let resp: UploadResp = try await self.agent.upload(request,
                                                                           as: UploadResp.self)
                        self.append("Upload done. resp.files keys = \(resp.files?.keys.joined(separator: ",") ?? "nil")\n\n")
                    } catch {
                        self.append("Error: \(error)\n\n")
                    }
                }
            }
        textView.byVisible(YES)
        append("说明：演示 multipart/form-data 上传（用临时文件模拟）。\n\n")
    }
}
