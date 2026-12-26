//
//  Demo@JobsText.swift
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
import JobsTextTools         // 文本布局与处理
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseTools    // 基础工具封装
import JobsSwiftBaseDefines  // 基础常量与系统工具
/// 如果项目有 BaseVC，则可改为继承 BaseVC

final class JobsTextDemoVC: BaseVC {

    // MARK: - 模型
    private var current: JobsText = "Hello, JobsText!"
    private var history: [JobsText] = []
    // MARK: - UI（懒加载）
    private lazy var sourceControl: UISegmentedControl = { [unowned self] in
        UISegmentedControl(items: ["纯文本",
                                   "富文本样例"])
            .bySelectedSegmentIndex(0)
            .onJobsTap { [weak self] _ in
                guard let self else {
                    return
                }
                onSourceChanged()
            }
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(12)
                }
                make.left.right.equalToSuperview().inset(16)
                make.height.equalTo(34)
            }
    }()

    private lazy var previewLabel: UILabel = { [unowned self] in
        UILabel
            .jobsMake { _ in }
            .byNumberOfLines(0)
            .byAddTo(view) { make in
                make.top.equalTo(self.sourceControl.snp.bottom).offset(12)
                make.left.right.equalToSuperview().inset(16)
            }
    }()

    private lazy var rawLabel: UILabel = { [unowned self] in
        UILabel
            .jobsMake { _ in }
            .byNumberOfLines(0)
            .byFont(JobsFont.systemFont(ofSize: 13))
            .byTextColor(JobsCor.secondaryLabel)
            .byAddTo(view) { make in
                make.top.equalTo(self.previewLabel.snp.bottom).offset(8)
                make.left.right.equalToSuperview().inset(16)
            }
    }()

    private lazy var boldBtn: UIButton = { [unowned self] in
        UIButton.sys()
            .tr_setTitle("加粗".tr, for: .normal)
            .onTap(jobs_weakify(self) { me, _ in
            me.onBold()
        })
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(self.rawLabel.snp.bottom).offset(12)
                make.left.equalToSuperview().inset(16)
                make.height.equalTo(36)
            }
    }()

    private lazy var redBtn: UIButton = { [unowned self] in
        UIButton.sys()
            .tr_setTitle("红色".tr, for: .normal)
            .onTap { [weak self] _ in
                self?.onRed()
            }
            .byAddTo(view) { make in
                make.centerY.equalTo(self.boldBtn)
                make.left.equalTo(self.boldBtn.snp.right).offset(10)
                make.height.equalTo(36)
            }
    }()

    private lazy var appendBtn: UIButton = { [unowned self] in
        UIButton.sys()
            .tr_setTitle("拼接“ +World”".tr, for: .normal)
            .onTap { [weak self] _ in
                self?.onAppend()
            }
            .byAddTo(view) { make in
                make.centerY.equalTo(self.boldBtn)
                make.left.equalTo(self.redBtn.snp.right).offset(10)
                make.height.equalTo(36)
            }
    }()

    private lazy var resetBtn: UIButton = { [unowned self] in
        UIButton.sys()
            .tr_setTitle("还原".tr, for: .normal)
            .onTap { [weak self] _ in
                self?.onReset()
            }
            .byAddTo(view) { make in
                make.centerY.equalTo(self.boldBtn)
                make.left.equalTo(self.appendBtn.snp.right).offset(10)
                make.height.equalTo(36)
            }
    }()

    private lazy var exportRTFBtn: UIButton = { [unowned self] in
        UIButton.sys()
            .tr_setTitle("导出为 RTF".tr, for: .normal)
            .onTap { [weak self] _ in
                self?.onExportRTF()
            }
            .byAddTo(view) { make in
                make.top.equalTo(self.boldBtn.snp.bottom).offset(10)
                make.left.equalToSuperview().inset(16)
                make.height.equalTo(36)
            }
    }()

    private lazy var importRTFBtn: UIButton = { [unowned self] in
        UIButton.sys()
            .tr_setTitle("从 RTF 导入".tr, for: .normal)
            .onTap { [weak self] _ in
                self?.onImportRTF()
            }
            .byAddTo(view) { make in
                make.centerY.equalTo(self.exportRTFBtn)
                make.left.equalTo(self.exportRTFBtn.snp.right).offset(10)
                make.height.equalTo(36)
            }
    }()

    private lazy var debugTextView: UITextView = { [unowned self] in
        UITextView
            .jobsMake { _ in }
            .byEditable(false)
            .byFont(JobsFont.monospacedSystemFont(ofSize: 12,
                                                  weight: .regular))
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(8)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(self.exportRTFBtn.snp.bottom).offset(12)
                make.left.right.equalToSuperview().inset(16)
                make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom).inset(12)
            }
    }()

    // MARK: - 生命周期
    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "JobsText")
        sourceControl.byVisible(YES)
        previewLabel.byVisible(YES)
        rawLabel.byVisible(YES)
        boldBtn.byVisible(YES)
        redBtn.byVisible(YES)
        appendBtn.byVisible(YES)
        resetBtn.byVisible(YES)
        exportRTFBtn.byVisible(YES)
        importRTFBtn.byVisible(YES)
        debugTextView.byVisible(YES)
        refresh()
    }

    // MARK: - 回调
    @objc private func onSourceChanged() {
        switch sourceControl.selectedSegmentIndex {
        /// 处理 数值 0 分支
        case 0:
            current = "Hello, JobsText!"
        /// 未匹配已知分支时执行兜底处理
        default:
            current = makeSampleAttributed()
        }
        refresh()
    }

    private func onBold() {
        let font = JobsFont.boldSystemFont(ofSize: 18)
        current = current.applying([.font: font])
        refresh()
    }

    private func onRed() {
        current = current.applying([.foregroundColor: JobsCor.systemRed])
        refresh()
    }

    private func onAppend() {
        let suffix: JobsText = " + World"
        current = current + suffix
        refresh()
    }

    private func onReset() {
        onSourceChanged()
    }

    private func onExportRTF() {
        guard let data = current.rtfData() else {
            "RTF 导出失败".tr.toast
            return
        }
        "RTF 导出成功（\(data.count) bytes）".toast
        history.append(current) // 简单留存，供“导入”演示
    }

    private func onImportRTF() {
        // 优先从最近导出的 RTF 恢复；否则用内置 HTML 示例
        if let last = history.last, let data = last.rtfData(),
           let restored = JobsText.from(data: data) {
            current = restored
            toastBy("已从 RTF 恢复")
            refresh()
        } else {
            let html = """
            <b><i>HTML</i> 导入</b> · <span style="color:#e53935">Red</span> + <span style="color:#1e88e5">Blue</span>
            """
            if let data = html.data(using: .utf8),
               let restored = JobsText.from(data: data,
                                            options: [
                    .documentType: NSAttributedString.DocumentType.html,
                    .characterEncoding: String.Encoding.utf8.rawValue
                ]) {
                current = restored
                "已从 HTML 恢复".tr.toast
                refresh()
            } else {
                "RTF/HTML 导入失败".tr.toast
            }
        }
    }
    // MARK: - 渲染
    private func refresh() {
        // 1) 富文本预览
        previewLabel.byAttributedString(current.asAttributedString())
        // 2) 纯文本视图
        rawLabel.byText("rawString: \(current.asString)")
        // 3) 调试信息
        debugTextView.byText(debugDump(current))
    }
    // MARK: - 辅助
    private func makeSampleAttributed() -> JobsText {
        let m = NSMutableAttributedString(string: "Hello, ")
        m.append(NSAttributedString(string: "Rich",
                                    attributes: [
                    .font: JobsFont.boldSystemFont(ofSize: 22),
                    .foregroundColor: JobsCor.systemBlue
                ]))
        m.append(NSAttributedString(string: "Text",
                                    attributes: [
                    .font: JobsFont.italicSystemFont(ofSize: 22),
                    .foregroundColor: JobsCor.systemPink
                ]))
        m.append(NSAttributedString(string: " ✨",
                                    attributes: [
                    .baselineOffset: 2
                ]))
        return JobsText(m)
    }

    private func debugDump(_ rt: JobsText) -> String {
        let a = rt.asAttributedString()
        var lines: [String] = []
        lines.append("isPlain: \(rt.isPlain ? "true" : "false")")
        lines.append("length: \(a.length)")
        lines.append("string: \"\(a.string)\"")
        lines.append("attributes:")
        a.enumerateAttributes(in: NSRange(location: 0, length: a.length),
                              options: []) { attrs, range, _ in
            lines.append("  - range: \(range.location)..<\(range.location + range.length), attrs: \(attrs)")
        }
        return lines.joined(separator: "\n")
    }
}
