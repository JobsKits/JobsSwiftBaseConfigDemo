//
//  Demo@中国大陆居民身份证验证.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
import Jobsl10n              // 界面本地化
#endif
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsScale             // 界面尺寸与字号适配
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsSwiftTools        // 通用应用工具
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseTools    // 基础工具封装
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class CNIDDemoVC: BaseVC {

    private lazy var textField: UITextField = {
        UITextField
            .jobsMake { _ in }
            .tr_setPlaceholder("请输入身份证号码".tr)
            .byBorderStyle(.roundedRect)
            .byClearButtonMode(.whileEditing)
            .byFont(JobsFont.systemFont(ofSize: 17))
            .byTextColor(JobsCor.label)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(gk_navigationBar.snp.bottom).offset(10.h)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(44)
            }
    }()

    private lazy var exampleButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("自动填入示例".tr, for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 15))
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byTitleColor(JobsCor.label)
            .byCornerRadius(12)
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                self.textField.byText("510105199307315321")
                self.resultLabel.byText(nil)
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(textField.snp.bottom).offset(12)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(44)
            }
    }()

    private lazy var checkButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("开始校验".tr, for: .normal)
            .byTitleFont(JobsFont.boldSystemFont(ofSize: 16))
            .byBackgroundColor(JobsCor.systemBlue)
            .byTitleColor(JobsCor.white)
            .byCornerRadius(12)
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                let input = textField.text ?? ""
                guard !input.isEmpty else {
                    updateResult("❌ 请输入身份证号码",
                                 success: false)
                    return
                }
                do {
                    let normalized = try CNID.validate(input)
                    updateResult("✅ 校验成功\n标准化结果：\(normalized)",
                                 success: true)
                } catch {
                    updateResult("❌ \(error)",
                                 success: false)
                }
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(exampleButton.snp.bottom).offset(20)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(44)
            }
    }()

    private lazy var resultLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .byTextAlignment(.center)
            .byFont(JobsFont.systemFont(ofSize: 16))
            .byNumberOfLines(0)
            .byTextColor(JobsCor.secondaryLabel)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(checkButton.snp.bottom).offset(30)
                make.left.right.equalToSuperview().inset(24)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(
            title: "身份证校验 Demo".tr
        )
        printDemo()// 打印示例
        textField.byAlpha(1) // 输入框
        exampleButton.byAlpha(1) // 示例按钮（自动填充）
        checkButton.byAlpha(1) // 校验按钮
        resultLabel.byAlpha(1) // 结果标签
    }
    // MARK: - 更新显示结果
    private func updateResult(_ text: String,
                              success: Bool) {
        resultLabel
            .byText(text)
            .byTextColor(success ? JobsCor.systemGreen : JobsCor.systemRed)
    }
    // MARK: - 打印示例
    private func printDemo() {
        // 1) 普通文本 / 参数混合
        log("好，世界",
            123,
            true)
        // 2) JSON：自动识别 String/Data/字典/数组（默认 pretty + 中文还原）
        log(#"{"key":"\u7231\u60c5"}"#)                 // String JSON
        log(["user": "张三", "tags": ["iOS",
                                    "Swift"]])  // 字典/数组
        log(DataFromNetwork(statusCode: 200,
                            message: "OK",
                            url: URL(string: "https://api.example.com/users")!,
                            headers: ["Content-Type": "application/json"],
                            body: #"{"user":"\u5f20\u4e09","tags":["iOS","Swift"],"ok":true}"#.data(using: .utf8),
                            receivedAt: Date(),
                            retryable: false))                            // Data
        // 3) 对象：自动反射为 JSON（防环、可控深度）
        struct User {

            let id: Int
            let name: String
        }
        let u = User(id: 1,
                     name: "张三")
        log(u)                      // .auto 下会转对象 JSON
        log(u,
            mode: .object)       // 强制对象模式（不走 stringify）
        // 4) 指定级别（仍是一个入口）
        log("启动完成",
            level: .info)
        log("接口慢",
            level: .warn)
        log(["err": "timeout"],
            level: .error)
        log(["arr": ["\\u7231\\u60c5",
                     1]],
            level: .debug)
    }
}
// 网络返回模型（引用类型）
final class DataFromNetwork {

    var statusCode: Int
    var message: String
    var url: URL
    var headers: [String: String]
    var body: Data?          // 原始字节（通常是 JSON）
    var receivedAt: Date
    var retryable: Bool

    init(statusCode: Int,
         message: String,
         url: URL,
         headers: [String: String] = [:],
         body: Data? = nil,
         receivedAt: Date = Date(),
         retryable: Bool = false) {
        self.statusCode = statusCode
        self.message = message
        self.url = url
        self.headers = headers
        self.body = body
        self.receivedAt = receivedAt
        self.retryable = retryable
    }
}
