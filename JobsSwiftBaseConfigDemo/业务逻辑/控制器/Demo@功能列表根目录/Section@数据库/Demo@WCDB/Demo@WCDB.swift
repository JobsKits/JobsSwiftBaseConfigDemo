//
//  Demo@WCDB.swift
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
import JobsToast             // 短时提示
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

#if canImport(WCDB)
final class WCDBDemoVC: BaseVC {

    private struct ConsoleOutput {

        let titleKey: String
        var rows: [DemoMessage] = []
        var error: Error?
    }

    private let queryLimit = 20
    private let horizontalInset: CGFloat = 16
    private var output = ConsoleOutput(titleKey: "等待数据库操作")
    private var appearanceTokens: [NSObjectProtocol] = []

    private lazy var subtitleLabel = UILabel.jobsMake { _ in }
        .tr_setText("腾讯微信二开：SQLite+SQLCipher".tr)
        .byFont(JobsFont.systemFont(ofSize: 11))
        .byTextAlignment(.center)
        .byAdjustsFontSizeToFitWidth(YES)
        .byMinimumScaleFactor(0.8)

    private lazy var navigationTitleView = UIStackView.jobsMake { _ in }
        .byAxis(.vertical)
        .byAlignment(.center)
        .bySpacing(1)
        .byAddArrangedSubview(UILabel.jobsMake { _ in }
            .byText("WCDB")
            .byFont(JobsFont.systemFont(ofSize: 17, weight: .semibold))
            .byThemeTextColor(.textPrimary))
        .byAddArrangedSubview(subtitleLabel)

    private lazy var pathButton = UIButton.sys()
        .byAccessibilityIdentifier("jobs.database.wcdb.path")
        .byConfiguration(UIButton.Configuration.plain()
            .byImage("doc.on.doc".sysImg)
            .byImagePlacement(.trailing)
            .byImagePadding(8)
            .byTitleAlignment(.leading)
            .byContentInsets(.zero))
        .byTitleFont(JobsFont.preferredFont(forTextStyle: .footnote))
        .byContentHorizontalAlignment(.fill)
        .byNumberOfLines(0)
        .byLineBreakMode(.byCharWrapping)
        .onTap { [weak self] _ in
            guard let self else {
                return
            }
            DemoDB.shared.dbPath.paste()
            JobsToast.show(text: "复制成功".tr,
                           in: self.view.window,
                           config: JobsToast.Config().byDuration(1.5))
        }

    private lazy var insertButton = actionButton("插入一行",
                                                 identifier: "jobs.database.wcdb.insert") { [weak self] in
        self?.insertRow()
    }

    private lazy var queryButton = actionButton("查询最近20条数据",
                                                identifier: "jobs.database.wcdb.query") { [weak self] in
        self?.queryRows()
    }

    private lazy var clearButton = actionButton("清空数据库",
                                                identifier: "jobs.database.wcdb.clear") { [weak self] in
        self?.clearTable()
    }

    private lazy var primaryButtons = UIStackView.jobsMake { _ in }
        .byAxis(.horizontal)
        .byDistribution(.fillEqually)
        .bySpacing(8)
        .byAddArrangedSubviews([insertButton,
                                queryButton])

    private lazy var buttons = UIStackView.jobsMake { _ in }
        .byAxis(.vertical)
        .byDistribution(.fillEqually)
        .bySpacing(8)
        .byAddArrangedSubviews([primaryButtons,
                                clearButton])

    private lazy var console = UITextView.jobsMake { _ in }
        .byAccessibilityIdentifier("jobs.database.wcdb.console")
        .byEditable(NO)
        .byFont(JobsFont.monospacedSystemFont(ofSize: 12, weight: .regular))
        .byThemeBackground(.backgroundSecondary)
        .byThemeTextColor(.textPrimary)
        .byTextContainerInset(UIEdgeInsets(top: 12, left: 8, bottom: 12, right: 8))

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byThemeBackground(.backgroundPrimary)
        byTitle("WCDB")
        jobsSetupGKNav(title: "WCDB")
        gk_navTitleView = navigationTitleView
        layoutContent()
        refreshLanguage()
        refreshSecondaryColors()
        appearanceTokens = [NotificationCenter.default.addObserver(forName: .JobsLanguageDidChange,
                                                                   object: nil,
                                                                   queue: .main) { [weak self] _ in
            self?.refreshLanguage()
        },
                            NotificationCenter.default.addObserver(forName: .JobsThemeDidChange,
                                                                   object: nil,
                                                                   queue: .main) { [weak self] _ in
                                self?.refreshSecondaryColors()
                            }]
    }

    deinit {
        for token in appearanceTokens {
            NotificationCenter.default.removeObserver(token)
        }
    }

    private func actionButton(_ titleKey: String,
                              identifier: String,
                              action: @escaping () -> Void) -> UIButton {
        let button = UIButton.sys()
            .byAccessibilityIdentifier(identifier)
            .byConfiguration(UIButton.Configuration.gray()
                .byTitleAlignment(.center)
                .byContentInsets(NSDirectionalEdgeInsets(top: 8, leading: 8, bottom: 8, trailing: 8)))
            .byTitleFont(JobsFont.preferredFont(forTextStyle: .body))
            .byNumberOfLines(0)
            .byLineBreakMode(.byWordWrapping)
            .tr_setTitle(titleKey.tr, for: .normal)
            .onTap { _ in
                action()
            }
        JobsThemeCenter.shared.bind(button,
                                    slot: "wcdb.actionButtonAppearance") { object, center in
            guard let button = object as? UIButton,
                  let current = button.configuration else {
                return
            }
            let foreground = center.resolvedColor(.textPrimary)
            let background = current.background
                .byBackgroundColor(center.resolvedColor(.backgroundSecondary))
                .byCornerRadius(8)
            button
                .byConfiguration(current
                    .byBackground(background)
                    .byBaseForegroundColor(foreground))
                .byTitleColor(foreground)
        }
        return button
    }

    private func layoutContent() {
        pathButton.byAddTo(view) { [unowned self] make in
            make.top.equalTo(gk_navigationBar.snp.bottom).offset(12)
            make.left.right.equalTo(view.safeAreaLayoutGuide).inset(horizontalInset)
            make.height.greaterThanOrEqualTo(44)
        }
        buttons.byAddTo(view) { [unowned self] make in
            make.top.equalTo(pathButton.snp.bottom).offset(12)
            make.left.right.equalTo(pathButton)
            make.height.greaterThanOrEqualTo(2 * 44 + 8)
        }
        console.byAddTo(view) { [unowned self] make in
            make.top.equalTo(buttons.snp.bottom).offset(12)
            make.left.right.equalTo(pathButton)
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(horizontalInset)
        }
    }

    private func refreshLanguage() {
        pathButton.byTitle(String(format: "数据库路径：%@".tr, DemoDB.shared.dbPath))
        renderConsole()
    }

    private func refreshSecondaryColors() {
        let color = JobsThemeCenter.shared.resolvedColor(.textSecondary).withAlphaComponent(1)
        subtitleLabel.byTextColor(color)
        pathButton
            .byTitleColor(color)
            .byTintColor(color)
    }

    private func insertRow() {
        run("插入失败") {
            let content = String(UUID().uuidString.prefix(8))
            let insertedRow = try DemoDB.shared.insert(content)
            return ConsoleOutput(titleKey: "已插入一条记录", rows: [insertedRow])
        }
    }

    private func queryRows() {
        run("查询失败") {
            let rows = try DemoDB.shared.fetchLatest(limit: queryLimit)
            let titleKey = rows.isEmpty ? "没有查询到记录" : "最近查询结果"
            return ConsoleOutput(titleKey: titleKey, rows: Array(rows.reversed()))
        }
    }

    private func clearTable() {
        run("清空失败") {
            try DemoDB.shared.clear()
            return ConsoleOutput(titleKey: "数据库已清空")
        }
    }

    private func run(_ failureTitleKey: String, operation: () throws -> ConsoleOutput) {
        do {
            output = try operation()
        } catch {
            output = ConsoleOutput(titleKey: failureTitleKey, error: error)
        }
        renderConsole()
        console.byContentOffsetBy(.zero)
    }

    private func renderConsole() {
        var lines = [output.titleKey.tr]
        if let error = output.error {
            lines.append(String(describing: error))
        }
        let locale = Locale(identifier: LanguageManager.shared.currentLanguageCode)
        let dateStyle = Date.FormatStyle(date: .numeric, time: .standard).locale(locale)
        for row in output.rows {
            let identifier = row.identifier.map(String.init) ?? "—"
            let date = row.createdAt?.formatted(dateStyle) ?? "—"
            lines.append("\(identifier) | \(date) | \(row.content ?? "")")
        }
        console.byText(lines.joined(separator: "\n"))
    }
}
#endif
