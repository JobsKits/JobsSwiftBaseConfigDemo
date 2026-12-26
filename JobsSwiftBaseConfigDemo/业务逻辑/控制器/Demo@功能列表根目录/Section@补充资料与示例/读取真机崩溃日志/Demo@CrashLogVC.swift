//
//  Demo@CrashLogVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
//

import UIKit
import CryptoKit
import SnapKit                  // 自动布局约束
import GKNavigationBarSwift     // 自定义导航栏与页面转场
import Jobsl10n                 // 界面本地化
import JobsToast                // 短时提示
import JobsByUIKit              // UIKit 控件与配置封装
import JobsSwiftDSL             // 链式配置扩展
import JobsSwiftTools           // 通用应用工具
import JobsInheritance          // 页面和控件基类
import JobsAdvancedMessageList  // 消息列表组件

struct CrashLogReport {
    enum Kind: Equatable {
        case exception, termination, suspectedExit
    }

    let kind: Kind
    let name: String?
    let time: String?
    let body: String

    static let samples = [Self(kind: .exception,
                               name: "NSRangeException",
                               time: "09:00:00",
                               body: "NSRangeException\nreason: Index 3 is outside the range 0..<3.\nstack: sampleArrayAccess()"),
                          Self(kind: .exception,
                               name: "NSInvalidArgumentException",
                               time: "09:01:00",
                               body: "NSInvalidArgumentException\nreason: The sample payload has an unsupported value.\nstack: sampleDecodePayload()"),
                          Self(kind: .termination,
                               name: "SIGABRT",
                               time: "09:02:00",
                               body: "SIGABRT\nreason: The sample raised a fatal assertion.\nstack: sampleTerminate()"),]

    static func reports(in log: String) -> [Self] {
        let sessions = log.components(separatedBy: "==================== MEMORY SESSION ====================")
        var reports: [Self] = []
        var previousCrashCount = 0
        var previousLines: [Substring] = []
        for (index, session) in sessions.enumerated() {
            let lines = session.split(omittingEmptySubsequences: false, whereSeparator: \.isNewline)
            let header = lines.prefix { !isDivider($0) }
            if index > 0, header.contains("previousRunCrashed: YES"), previousCrashCount == 0 {
                let body = (Array(header) + previousLines.suffix(48)).joined(separator: "\n")
                reports.append(Self(kind: .suspectedExit, name: nil,
                                    time: field("time: ", in: header), body: body))
            }
            let crashes = records(in: lines)
            reports.append(contentsOf: crashes)
            previousCrashCount = crashes.count
            previousLines = lines
        }
        return Array(reports.reversed())
    }

    private static func records(in lines: [Substring]) -> [Self] {
        let starts = lines.indices.filter {
            let line = lines[$0]
            return line.hasPrefix("==================== ❌ Uncaught NSException ")
                || line.hasPrefix("==================== ❌ terminate() ")
        }
        return starts.enumerated().map { position, start in
            let next = starts.dropFirst(position + 1).first ?? lines.endIndex
            let body = lines[(start + 1)..<next].prefix { !isDivider($0) }
            let kind: Kind = lines[start].contains("Uncaught NSException") ? .exception : .termination
            return Self(kind: kind, name: field("name: ", in: body), time: field("time: ", in: body),
                        body: ([lines[start]] + body).joined(separator: "\n"))
        }
    }

    private static func field<C: Collection>(_ prefix: String, in lines: C) -> String? where C.Element == Substring {
        lines.first { $0.hasPrefix(prefix) }.map { String($0.dropFirst(prefix.count)) }
    }

    private static func isDivider(_ line: Substring) -> Bool {
        line.count >= 20 && line.allSatisfy { $0 == "=" }
    }

    var title: String {
        switch kind {
        case .exception:
            return name ?? "崩溃记录".tr
        case .termination:
            return "崩溃记录".tr
        case .suspectedExit:
            return "疑似异常退出".tr
        }
    }
}

final class CrashLogDemoVC: BaseVC {
    private let deletedRecordsKey = "jobs.crashLog.deletedRecords"
    private let sampleIDPrefix = "sample."

    private var deletedRecordIDs: Set<String> {
        get {
            Set(UserDefaults.standard.stringArray(forKey: deletedRecordsKey) ?? [])
        }
        set {
            UserDefaults.standard.set(newValue.sorted(), forKey: deletedRecordsKey)
        }
    }

    private lazy var messageList = JobsAdvancedMessageListViewController()
        .byStrings(.jobsLocalized())
        .byTableStyle(.plain)
        .byConfigureScrollContainer { $0.jobs_emptyAutoDisabled = true }
        .byHidesToolbarWhenEmpty(true)
        .byAllowsContextMenu(false)
        .byAllowsSwipeActions(true)
        .byOnDelete { [weak self] records in
            guard let self else {
                return []
            }
            let ids = Set(records.map(\.id))
            self.deletedRecordIDs.formUnion(ids)
            return ids
        }

    override func viewDidLoad() {
        super.viewDidLoad()
        let clear = UIButton.sys()
            .byImage("trash.fill".sysImg)
            .byAccessibilityLabel("清空".tr)
            .onTap { [weak self] _ in self?.confirmClear() }
        let refresh = UIButton.sys()
            .byImage("arrow.clockwise".sysImg)
            .byAccessibilityLabel("刷新".tr)
            .onTap { [weak self] _ in self?.reloadReports() }
        jobsSetupGKNav(title: "崩溃日志".tr, rightButtons: [clear,
                                                        refresh])
        addChild(messageList)
        messageList.view.byAddTo(view) { [unowned self] make in
            make.top.equalTo(gk_navigationBar.snp.bottom)
            make.leading.trailing.bottom.equalTo(view.safeAreaLayoutGuide)
        }
        messageList.didMove(toParent: self)
        reloadReports()
    }

    private func reloadReports() {
        let deleted = deletedRecordIDs
        let sampleItems = CrashLogReport.samples.enumerated().compactMap { index, report -> JobsAdvancedMessageItem? in
            let id = "\(sampleIDPrefix)\(index + 1)"
            guard !deleted.contains(id) else {
                return nil
            }
            return item(for: report, id: id, isSample: true)
        }
        let center = CrashLogCenter.shared
        let archived = center.archivedCrashes().flatMap(CrashLogReport.reports(in:))
        let archivedBodies = Set(archived.map(\.body))
        let recent = CrashLogReport.reports(in: center.readTail(kilobytes: 1_024))
        let reports = (archived + recent.filter { !archivedBodies.contains($0.body) })
            .sorted { ($0.time ?? "") > ($1.time ?? "") }
        var occurrences: [String: Int] = [:]
        let actualItems = reports.compactMap { report -> JobsAdvancedMessageItem? in
            let fingerprint = SHA256.hash(data: Data(report.body.utf8)).map { String(format: "%02x", $0) }.joined()
            let occurrence = occurrences[fingerprint, default: 0]
            occurrences[fingerprint] = occurrence + 1
            let id = "\(fingerprint)-\(occurrence)"
            guard !deleted.contains(id) else {
                return nil
            }
            return item(for: report, id: id)
        }
        messageList.bySections([JobsAdvancedMessageSection(id: "sample",
                                                           title: "测试数据".tr,
                                                           items: sampleItems),
                                JobsAdvancedMessageSection(id: "actual",
                                                           title: "真实日志".tr,
                                                           items: actualItems),])
    }

    private func item(for report: CrashLogReport, id: String, isSample: Bool = false) -> JobsAdvancedMessageItem {
        JobsAdvancedMessageItem(id: id)
            .byTitle(isSample ? report.name ?? report.title : report.title)
            .bySubtitle(report.time)
            .byTap { [weak self] _ in
                guard let self else {
                    return
                }
                let heading = isSample ? "测试数据".tr : "崩溃记录".tr
                CrashLogDetailVC(report: report, heading: heading).byPush(self)
            }
    }

    private func confirmClear() {
        let alert = UIAlertController(title: "确认清空崩溃日志？".tr, message: nil, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "清空".tr, style: .destructive) { [weak self] _ in
            guard let self else {
                return
            }
            let (success, _) = CrashLogCenter.shared.clear()
            if success {
                self.deletedRecordIDs = Set(CrashLogReport.samples.indices.map {
                    "\(self.sampleIDPrefix)\($0 + 1)"
                })
            }
            (success ? "日志清理成功✅" : "日志清理失败❌").tr.toast
            self.reloadReports()
        })
        alert.addAction(UIAlertAction(title: "取消".tr, style: .cancel))
        present(alert, animated: true)
    }
}

private final class CrashLogDetailVC: BaseVC {
    private let report: CrashLogReport
    private let heading: String

    init(report: CrashLogReport, heading: String) {
        self.report = report
        self.heading = heading
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) is unavailable")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        let copy = UIButton.sys()
            .byImage("doc.on.doc.fill".sysImg)
            .byAccessibilityLabel("复制".tr)
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                UIPasteboard.general.string = self.report.body
                "复制日志成功✅".tr.toast
            }
        jobsSetupGKNav(title: heading, rightButtons: [copy])
        UITextView.jobsMake {
            $0.text = self.report.body
            $0.textColor = .label
            $0.font = .preferredFont(forTextStyle: .footnote)
            $0.adjustsFontForContentSizeCategory = true
            $0.isEditable = false
            $0.accessibilityIdentifier = "jobs.crashLog.detail"
        }
        .byAddTo(view) { [unowned self] make in
            make.top.equalTo(gk_navigationBar.snp.bottom).offset(8)
            make.leading.trailing.equalTo(view.safeAreaLayoutGuide).inset(12)
            make.bottom.equalTo(view.safeAreaLayoutGuide)
        }
    }
}
