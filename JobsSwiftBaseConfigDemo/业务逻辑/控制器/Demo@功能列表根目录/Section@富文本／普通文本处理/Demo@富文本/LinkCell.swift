//
//  LinkCell.swift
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
import RxSwift               // 响应式事件流
import NSObject_Rx           // 为对象提供订阅释放容器。自动提供 disposeBag
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsSwiftTools        // 通用应用工具
import JobsSwiftBaseDefines  // 基础常量与系统工具
/// 自定义可点击标记（给“电话”用：红字+蓝线，不走系统 link 样式）

public extension NSAttributedString.Key {

    static let jobsAction = NSAttributedString.Key("jobsAction")
}
// MARK: - 单一 Cell（支持 Delegate / RAC / RightAligned）
final class LinkCell: UITableViewCell,
                      HasDisposeBag {

    enum Mode { case delegate, rac, rightAligned }   // ← 新增 rightAligned
    private var simulatorAlertController: UIAlertController?
    #if DEBUG
    private var coverageCustomerLink: JobsCoverageRichTextLinkElement?
    #endif
    // ============================== UI（懒加载：内部完成 add + 约束） ==============================
    private lazy var titleLabel: UILabel = { [unowned self] in
        UILabel
            .jobsMake { _ in }
            .byFont(JobsFont.systemFont(ofSize: 13,
                                        weight: .medium))
            .byTextColor(JobsCor.secondaryLabel)
            .byNumberOfLines(1)
            .byAddTo(self.contentView) { make in
                make.top.equalToSuperview().offset(12)
                make.left.equalToSuperview().offset(16)
                make.right.lessThanOrEqualToSuperview().offset(-16)
            }
    }()

    private lazy var cardView: UIView = { [unowned self] in
        UIView
            .jobsMake { _ in }
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(10)
            .byClipsToBounds(true)
            .byAddTo(self.contentView) { make in
                make.top.equalTo(self.titleLabel.snp.bottom).offset(8)
                make.left.equalToSuperview().offset(16)
                make.right.equalToSuperview().offset(-16)
                make.bottom.equalToSuperview().offset(-12)
            }
    }()

    private lazy var textView: UITextView = { [unowned self] in
        UITextView
            .jobsMake { _ in }
            .byEditable(false)
            .bySelectable(true)               // 最终由 configure 调整
        .byTextAlignment(.center)
            .byBackgroundColor(JobsCor.clear)
            .byTextContainerInset(UIEdgeInsets(top: 14,
                                               left: 12,
                                               bottom: 6,
                                               right: 12))
            .byAddTo(self.cardView) { make in
                make.top.left.right.equalToSuperview()
            }
    }()

    private lazy var attachmentLabel: UILabel = { [unowned self] in
        UILabel
            .jobsMake { _ in }
            .byTextAlignment(.center)
            .byNumberOfLines(1)
            .byAddTo(self.cardView) { make in
                make.top.equalTo(self.textView.snp.bottom).offset(8)
                make.left.right.equalToSuperview().inset(12)
                make.bottom.equalToSuperview().inset(12)
            }
    }()
    // ============================== Init ==============================
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override init(style: UITableViewCell.CellStyle,
                  reuseIdentifier: String?) {
        super.init(style: style,
                   reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        byBackgroundColor(JobsCor.systemBackground)
        contentView.byBackgroundColor(JobsCor.clear)
        // 唤起懒加载（不改变视觉状态）
        titleLabel.byVisible(YES)
        cardView.byVisible(YES)
        textView.byVisible(YES)
        attachmentLabel.byVisible(YES)
    }
}

extension LinkCell {

    // ============================== 配置入口 ==============================
    func configure(title: String,
                   runs: [JobsRichRun],
                   paragraphStyle: NSMutableParagraphStyle,
                   phoneText: String,
                   phoneURL: String,
                   attachmentRuns: [JobsRichRun],
                   attachmentParagraphStyle: NSMutableParagraphStyle,
                   mode: Mode,
                   vc: RichTextDemoVC) {
        // 懒加载可能尚未唤起，保险再“点”一次
        titleLabel
            .byAlpha(1)
        cardView.byAlpha(1)
        textView.byAlpha(1)
        attachmentLabel
            .byAlpha(1)
            .byText(title)
        // 复用安全：清理旧状态
        textView
            .byDelegate(nil)
            .byDataDetectorTypes([])
            .bySelectable(mode == .delegate || mode == .rightAligned) // rightAligned 也保留系统 link 的可交互能力
        // 主富文本
        textView.richTextBy(runs,
                            paragraphStyle: paragraphStyle)
        // 给“电话”片段打 .jobsAction + 颜色/下划线（无论哪种模式都打标，命中时按 preferJobsAction 优先）
        if let ms = textView.attributedText?.mutableCopy() as? NSMutableAttributedString {
            let full = ms.string as NSString
            let range = full.range(of: phoneText)
            if range.location != NSNotFound {
                ms.addAttributes([
                        .jobsAction: phoneURL,
                        .foregroundColor: JobsCor.red,
                        .underlineStyle: NSUnderlineStyle.single.rawValue,
                        .underlineColor: JobsCor.blue
                    ],
                                 range: range)
                textView.byAttributedText(ms)
            }
        }
        // 附件文案
        attachmentLabel.richTextBy(attachmentRuns,
                                   paragraphStyle: attachmentParagraphStyle)
        #if DEBUG
        if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") {
            coverageCustomerLink = nil
            contentView.accessibilityElements = nil
            cardView.accessibilityElements = nil
            textView.accessibilityElements = nil
            isAccessibilityElement = false
            contentView.isAccessibilityElement = false
            cardView.isAccessibilityElement = false
            textView.isAccessibilityElement = false
            let attributed = textView.attributedText ?? NSAttributedString(string: "")
            let range = (attributed.string as NSString).range(of: "专属客服")
            if range.location != NSNotFound {
                let element = JobsCoverageRichTextLinkElement(accessibilityContainer: contentView)
                element.textView = textView
                element.characterRange = range
                element.accessibilityLabel = "专属客服"
                element.accessibilityIdentifier = "jobs.richText.\(mode).customer"
                element.accessibilityTraits = .link
                element.isAccessibilityElement = true
                contentView.accessibilityElements = [titleLabel,
                                                     element,
                                                     attachmentLabel]
                coverageCustomerLink = element
            }
        }
        #endif
        // 手势：先清旧，再加新
        textView.gestureRecognizers?.forEach {
            textView.removeGestureRecognizer($0)
        }
        // ✅ 使用的手势 DSL：byConfig / byCancelsTouchesInView / byTaps / byTouches …
        let tap = textView.jobs_addGesture(UITapGestureRecognizer
            .byConfig { gr in
                print("Tap 触发 on: \(String(describing: gr.view))")
            }
            .byCancelsTouchesInView(false)
            .byTaps(1)
            .byTouches(1))
        switch mode {
        /// 处理 .delegate 分支
        case .delegate:
            // 仅处理自定义“电话”；系统 link（专属客服）交给 UITextViewDelegate
            tap!.event
                .subscribe(onNext: { [weak self, weak vc] (gr: UITapGestureRecognizer) in
                    guard let self, let vc else {
                        return
                    }
                    if let url = self.urlAtTap(in: self.textView,
                                               gesture: gr,
                                               preferJobsAction: true) {
                        self.handle(url: url,
                                    on: vc)
                    }
                })
                .disposed(by: disposeBag)
            textView.byDelegate(vc)
        /// 处理 .rac 分支
        case .rac:
            // 自管“专属客服”+“电话”
            tap!.event
                .subscribe(onNext: { [weak self, weak vc] (gr: UITapGestureRecognizer) in
                    guard let self, let vc else {
                        return
                    }
                    guard let url = self.urlAtTap(in: self.textView,
                                                  gesture: gr,
                                                  preferJobsAction: true) else {
                        return
                    }
                    self.handle(url: url,
                                on: vc,
                                racCustomerAlert: true)
                })
                .disposed(by: disposeBag)
        /// 处理 .rightAligned 分支
        case .rightAligned:
            // 和 delegate 一致：系统 link 仍走 UITextViewDelegate；自定义电话走手势
            tap!.event
                .subscribe(onNext: { [weak self, weak vc] (gr: UITapGestureRecognizer) in
                    guard let self, let vc else {
                        return
                    }
                    if let url = self.urlAtTap(in: self.textView,
                                               gesture: gr,
                                               preferJobsAction: true) {
                        self.handle(url: url,
                                    on: vc)
                    }
                })
                .disposed(by: disposeBag)
            textView.byDelegate(vc)
        }
    }
    // ============================== 命中算法（优先 .jobsAction） ==============================
    private func urlAtTap(in textView: UITextView,
                          gesture: UITapGestureRecognizer,
                          preferJobsAction: Bool) -> URL? {
        let lm = textView.layoutManager
        let tc = textView.textContainer
        var p  = gesture.location(in: textView)
        p.x -= textView.textContainerInset.left
        p.y -= textView.textContainerInset.top
        let glyph = lm.glyphIndex(for: p,
                                  in: tc)
        guard glyph < lm.numberOfGlyphs else {
            return nil
        }
        var usedRect = lm.lineFragmentUsedRect(forGlyphAt: glyph,
                                               effectiveRange: nil,
                                               withoutAdditionalLayout: true)
        usedRect.origin.x += textView.textContainerInset.left
        usedRect.origin.y += textView.textContainerInset.top
        guard usedRect.contains(gesture.location(in: textView)) else {
            return nil
        }
        let char = lm.characterIndexForGlyph(at: glyph)
        guard char < textView.attributedText.length else {
            return nil
        }
        let attrs = textView.attributedText.attributes(at: char,
                                                       effectiveRange: nil)
        if preferJobsAction,
           let action = attrs[.jobsAction] as? String,
           let url = URL(string: action) {
            return url
        }
        if let v = attrs[.link] as? URL {
            return v
        }
        if let s = attrs[.link] as? String, let url = URL(string: s) {
            return url
        }
        return nil
    }
    // ============================== URL 处理 ==============================
    private func handle(url: URL,
                        on vc: UIViewController,
                        racCustomerAlert: Bool = false) {
        if url.scheme == "click", url.host == "customer" {
            if racCustomerAlert {
                UIAlertController
                    .makeAlert("重命名",
                               "请输入新的名称")
                    .byAddTextField(placeholder: "新名称") { alert, tf, input, oldText, isDeleting in
                        log("━━━━━━━━━━━━━━━━━━━━")
                        log("旧文本 = ",
                            oldText)
                        log("新文本 = ",
                            tf.text)
                        log("本次输入 = ",
                            input)
                        log("是否删除  = ",
                            isDeleting)
                        let ok = alert.actions.first {
                            $0.title == "确定"
                        }
                        ok?.byEnabled(!tf.text!.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    }
                    .byAddCancel { _ in                          // ✅ 一个回调（只给 action）
                        print("Cancel tapped")
                    }                                 // 可省略回调
                .byAddOK { alert, _ in                   // 需要拿到 alert 时用 withAlert
                        let name = alert.textField(at: 0)?.text ?? ""
                        print("new name =",
                              name)
                    }
                    .byTintColor(JobsCor.systemBlue)
                    .byView { $0.byAccessibilityIdentifier("jobs.richText.rac.alert") }
                    .byPresent(vc)
            }
            return
        }
        if url.scheme == "tel" || url.scheme == "telprompt" {
            #if targetEnvironment(simulator)
            simulatorAlertController = UIAlertController(title: "提示".tr,
                                                         message: "模拟器不支持拨号：\(url.absoluteString)",
                                                         preferredStyle: .alert)
            simulatorAlertController?.addAction(UIAlertAction(title: "确定".tr,
                                                              style: .default))
            if let simulatorAlertController {
                vc.present(simulatorAlertController,
                           animated: true)
            }
            #else
            UIApplication.shared.open(url,
                                      options: [:],
                                      completionHandler: nil)
            #endif
        }
    }
}

#if DEBUG
/// 无障碍目标只覆盖真实链接的首行字形；自动化仍向原 UITextView 发送触摸。
private final class JobsCoverageRichTextLinkElement: UIAccessibilityElement {

    weak var textView: UITextView?
    var characterRange = NSRange(location: NSNotFound, length: 0)

    override var accessibilityFrame: CGRect {
        get {
            guard let textView,
                  textView.window != nil,
                  characterRange.location != NSNotFound else {
                return .zero
            }
            let manager = textView.layoutManager
            let container = textView.textContainer
            manager.ensureLayout(for: container)
            let glyphs = manager.glyphRange(forCharacterRange: characterRange,
                                            actualCharacterRange: nil)
            guard glyphs.length > 0,
                  glyphs.location < manager.numberOfGlyphs else {
                return .zero
            }
            var line = NSRange()
            manager.lineFragmentRect(forGlyphAt: glyphs.location,
                                      effectiveRange: &line)
            let firstLine = NSIntersectionRange(glyphs, line)
            let rect = manager.boundingRect(forGlyphRange: firstLine,
                                             in: container)
                .offsetBy(dx: textView.textContainerInset.left,
                           dy: textView.textContainerInset.top)
            return UIAccessibility.convertToScreenCoordinates(rect, in: textView)
        }
        set {}
    }
}
#endif
