//
//  Demo@解码.swift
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
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseTools    // 基础工具封装
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class SafeCodableDemoVC: BaseVC {

    // MARK: - Model
    private struct User: Codable {

        @SafeCodable var id: Int
        @SafeCodable var name: String
        @SafeCodable var vip: Bool
        @SafeCodable var score: Double
        @SafeCodable var createdAt: Date
        @SafeCodable var homepage: URL
        @SafeCodableOptional var avatarURL: URL?
    }
    // MARK: - Sample JSON
    private let dirtyJSONString = #"""
    {
      "id": "42",
      "name": 777,
      "vip": "true",
      "score": "3.14",
      "createdAt": "2024-08-20 10:00:00",
      "homepage": "",
      "avatarURL": "https://a.b/c.png"
    }
    """#

    private let cleanJSONString = #"""
    {
      "id": 42,
      "name": "Jobs",
      "vip": true,
      "score": 3.14,
      "createdAt": 1724148000,
      "homepage": "https://example.com",
      "avatarURL": null
    }
    """#
    // MARK: - Reporter：把宽松转换/默认值上报到 UI
    private final class UIReporter: SafeCodableReporting {

        private weak var owner: SafeCodableDemoVC?
        init(owner: SafeCodableDemoVC) {
            self.owner = owner
        }
        func report(_ event: SafeCodableEvent) {
            DispatchQueue.main.async {
                guard let o = self.owner else {
                    return
                }
                switch event {
                /// 处理 .coerced 分支
                case let .coerced(from,
                                  to,
                                  path,
                                  raw):
                    o.appendLog("➡️ coerced \(path.joined(separator: ".")) \(from) -> \(to) raw=\(raw ?? "nil")")
                /// 处理 .defaulted 分支
                case let .defaulted(expected,
                                    path,
                                    reason):
                    o.appendLog("⚠️ defaulted \(path.joined(separator: ".")) to \(expected) because \(reason)")
                /// 处理 .failed 分支
                case let .failed(expected,
                                 path,
                                 reason):
                    o.appendLog("❌ failed \(path.joined(separator: ".")) expected \(expected): \(reason)")
                }
            }
        }
    }
    // MARK: - Lazy UI（全部懒加载，byAddTo + SnapKit）
    private lazy var jsonTitleLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("JSON（可编辑）".tr)
            .byFont(JobsFont.boldSystemFont(ofSize: 14))
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(gk_navigationBar.snp.bottom).offset(10)
                make.left.equalToSuperview().offset(16)
                make.right.lessThanOrEqualToSuperview().inset(16)
            }
    }()

    private lazy var jsonTextView: UITextView = {
        UITextView
            .jobsMake { _ in }
            .byFont(JobsFont.monospacedSystemFont(ofSize: 13,
                                                  weight: .regular))
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(8)
            .byTextColor(JobsCor.label)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(self.jsonTitleLabel.snp.bottom).offset(6)
                make.left.right.equalToSuperview().inset(16)
                make.height.equalTo(160)
            }
    }()

    private lazy var decodeDirtyButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("解码：脏数据".tr, for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byBackgroundColor(JobsCor.systemBlue,
                               for: .normal)
            .byCornerRadius(8)
            .onTap { [weak self] _ in
                self?.useDirtyJSONAndDecode()
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(self.jsonTextView.snp.bottom).offset(12)
                make.left.equalToSuperview().offset(16)
                make.height.equalTo(44)
            }
    }()

    private lazy var decodeCleanButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("解码：规范数据".tr, for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byBackgroundColor(JobsCor.systemGreen,
                               for: .normal)
            .byCornerRadius(8)
            .onTap { [weak self] _ in
                self?.useCleanJSONAndDecode()
            }
            .byAddTo(view) { [unowned self] make in
                make.left.equalTo(self.decodeDirtyButton.snp.right).offset(12)
                make.right.equalToSuperview().inset(16)
                make.centerY.equalTo(self.decodeDirtyButton)
                make.width.equalTo(self.decodeDirtyButton)
                make.height.equalTo(44)
            }
    }()

    private lazy var valuesTitleLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("解析结果".tr)
            .byFont(JobsFont.boldSystemFont(ofSize: 14))
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(self.decodeDirtyButton.snp.bottom).offset(16)
                make.left.equalToSuperview().offset(16)
                make.right.lessThanOrEqualToSuperview().inset(16)
            }
    }()

    private lazy var idLabel: UILabel        = makeValueLabel(baseline: nil)
    private lazy var nameLabel: UILabel      = makeValueLabel(baseline: idLabel)
    private lazy var vipLabel: UILabel       = makeValueLabel(baseline: nameLabel)
    private lazy var scoreLabel: UILabel     = makeValueLabel(baseline: vipLabel)
    private lazy var createdAtLabel: UILabel = makeValueLabel(baseline: scoreLabel)
    private lazy var homepageLabel: UILabel  = makeValueLabel(baseline: createdAtLabel)
    private lazy var avatarURLLabel: UILabel = makeValueLabel(baseline: homepageLabel)
    private lazy var logTitleLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("解码日志".tr)
            .byFont(JobsFont.boldSystemFont(ofSize: 14))
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(self.avatarURLLabel.snp.bottom).offset(16)
                make.left.equalToSuperview().offset(16)
                make.right.lessThanOrEqualToSuperview().inset(16)
            }
    }()

    private lazy var logTextView: UITextView = {
        UITextView
            .jobsMake { _ in }
            .byFont(JobsFont.monospacedSystemFont(ofSize: 12,
                                                  weight: .regular))
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(8)
            .byTextColor(JobsCor.label)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(self.logTitleLabel.snp.bottom).offset(6)
                make.left.right.equalToSuperview().inset(16)
                make.bottom.lessThanOrEqualTo(self.view.safeAreaLayoutGuide.snp.bottom).inset(16)
                make.height.greaterThanOrEqualTo(120)
            }
    }()
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "数据解析".tr)
        /// SafeCodable 全局配置
        bootstrapSafeCodable()
        jsonTitleLabel.byVisible(YES)
        jsonTextView.byVisible(YES)
        decodeDirtyButton.byVisible(YES)
        decodeCleanButton.byVisible(YES)
        valuesTitleLabel.byVisible(YES)
        idLabel.byVisible(YES)
        nameLabel.byVisible(YES)
        vipLabel.byVisible(YES)
        scoreLabel.byVisible(YES)
        createdAtLabel.byVisible(YES)
        homepageLabel.byVisible(YES)
        avatarURLLabel.byVisible(YES)
        logTitleLabel.byVisible(YES)
        logTextView.byVisible(YES)
        /// 默认展示“脏数据”
        useDirtyJSONAndDecode()
    }
}

extension SafeCodableDemoVC {

    private func makeValueLabel(baseline: UILabel?) -> UILabel {
        UILabel
            .jobsMake { _ in }
            .byFont(JobsFont.systemFont(ofSize: 14))
            .byTextColor(JobsCor.label)
            .byNumberOfLines(0)
            .byAddTo(view) { [unowned self] make in
                if let base = baseline {
                    make.top.equalTo(base.snp.bottom).offset(6)
                } else {
                    make.top.equalTo(self.valuesTitleLabel.snp.bottom).offset(6)
                }
                make.left.right.equalToSuperview().inset(16)
            }
    }
    // MARK: - SafeCodable 引导
    private func bootstrapSafeCodable() {
        SafeCodableConfig.shared.customDateFormatters = [
            DateFormatter
                .jobsMake { _ in }
                .byLocale(Locale(identifier: "en_US_POSIX"))
                .byTimeZone(TimeZone(secondsFromGMT: 0)!)
                .byDateFormat("yyyy-MM-dd HH:mm:ss")]
        SafeCodableConfig.shared.treatEmptyStringAsNilForURL = true
        SafeCodableReportCenter.shared = UIReporter(owner: self)
    }
    // MARK: - Actions
    private func useDirtyJSONAndDecode() {
        jsonTextView.byText(dirtyJSONString)
        decodeCurrentJSON()
    }

    private func useCleanJSONAndDecode() {
        jsonTextView.byText(cleanJSONString)
        decodeCurrentJSON()
    }

    private func decodeCurrentJSON() {
        clearValues()
        clearLog()
        guard let data = jsonTextView.text.data(using: .utf8) else {
            appendLog("❌ 无法转成 Data")
            return
        }
        do {
            let user = try JSONDecoder.make { _ in }
                .decode(User.self,
                        from: data)
            render(user)
            appendLog("✅ 解码成功")
        } catch {
            appendLog("❌ 解码失败：\(error)")
        }
    }
    // MARK: - Render
    private func render(_ u: User) {
        idLabel.byText("id: \(u.id)")
        nameLabel.byText("name: \(u.name)")
        vipLabel.byText("vip: \(u.vip)")
        scoreLabel.byText("score: \(u.score)")
        createdAtLabel.byText("createdAt: " + DateFormatter
            .jobsMake { _ in }
            .byLocale(Locale(identifier: "en_US_POSIX"))
            .byTimeZone(TimeZone(secondsFromGMT: 0)!)
            .byDateFormat("yyyy-MM-dd HH:mm:ss 'UTC'").string(from: u.createdAt))
        homepageLabel.byText("homepage: \(u.homepage.absoluteString)")
        avatarURLLabel.byText("avatarURL: \(u.avatarURL?.absoluteString ?? "nil")")
    }

    private func clearValues() {
        [idLabel,
            nameLabel,
            vipLabel,
            scoreLabel,
            createdAtLabel,
            homepageLabel,
            avatarURLLabel].forEach {
            $0.byText("".tr)
        }
    }

    private func appendLog(_ line: String) {
        let prefix = logTextView.text?.isEmpty == false ? "\n" : ""
        logTextView.byText((logTextView.text ?? "") + prefix + line)
        logTextView.scrollRangeToVisible(NSRange(location: max(0,
                                                               logTextView.text.count - 1),
                                                 length: 1))
    }

    private func clearLog() {
        logTextView.byText("".tr)
    }
}
