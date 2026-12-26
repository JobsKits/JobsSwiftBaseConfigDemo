//
//  JobsOCParityStringCompressionDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年7月24日，星期五.
//

import UIKit
import SnapKit               // 自动布局约束
import JXSegmentedView       // 分页分段控件
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsToast             // 短时提示
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsStringCompressionDemoVC: BaseVC {

    private var presentationObservers: [NSObjectProtocol] = []

    private lazy var pages: [JobsStringCompressionPage] = [JobsStringCompressionPage(operation: .compress) { [weak self] encoded in
        self?.pages[JobsStringCompressionOperation.decompress.rawValue].receiveCompressedText(encoded)
    },
                                                           JobsStringCompressionPage(operation: .decompress)]

    private lazy var segmentedDataSource = JXSegmentedTitleDataSource()
        .byTitleNormalFont(JobsFont.preferredFont(forTextStyle: .body))
        .byTitleSelectedFont(JobsFont.boldSystemFont(ofSize: 16))
        .byTitleColorGradientEnabled(true)

    private lazy var indicator = JXSegmentedIndicatorLineView()
        .byIndicatorWidth(26)
        .byIndicatorHeight(3)
        .byIndicatorColor(JobsCor.systemBlue)

    private lazy var segmentedView: JXSegmentedView = {
        JXSegmentedView()
            .byDataSource(segmentedDataSource)
            .byIndicators([indicator])
            .byDidSelected { [weak self] _, _ in
                self?.view.endEditing(true)
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(gk_navigationBar.snp.bottom)
                make.leading.trailing.equalTo(view.safeAreaLayoutGuide)
                make.height.equalTo(48)
            }
    }()

    private lazy var listContainer: JXSegmentedListContainerView = {
        JXSegmentedListContainerView.make(dataSource: self)
            .byPagingEnabled(true)
            .byBounces(false)
            .byShowsIndicators(horizontal: false,
                               vertical: false)
            .byNeverAdjustContentInset()
            .byBind(to: segmentedView, defaultIndex: JobsStringCompressionOperation.compress.rawValue)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(segmentedView.snp.bottom)
                make.leading.trailing.equalTo(view.safeAreaLayoutGuide)
                make.bottom.equalTo(view.keyboardLayoutGuide.snp.top)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "字符串压缩 / 解压".tr)
        listContainer.byVisible(YES)
        refreshPresentation()
        let notifications: [Notification.Name] = [.JobsLanguageDidChange,
                                                  .JobsThemeDidChange]
        notifications.forEach { name in
            let token = NotificationCenter.default.addObserver(forName: name,
                                                               object: nil,
                                                               queue: .main) { [weak self] _ in
                MainActor.assumeIsolated {
                    self?.refreshPresentation()
                }
            }
            presentationObservers.append(token)
        }
    }

    deinit {
        presentationObservers.forEach { NotificationCenter.default.removeObserver($0) }
    }

    private func refreshPresentation() {
        gk_navTitle = "字符串压缩 / 解压".tr
        RootListPreferences.applyThemeChrome(to: self,
                                             backgroundColor: RootListPreferences.pageBackgroundColor)
        segmentedDataSource
            .byTitles(JobsStringCompressionOperation.allCases.map(\.tabTitle))
            .byTitleNormalColor(RootListPreferences.secondaryTextColor)
            .byTitleSelectedColor(RootListPreferences.primaryTextColor)
        segmentedView.reloadDataWithoutListContainer()
        pages.forEach { $0.refreshPresentation() }
    }
}

extension JobsStringCompressionDemoVC: JXSegmentedListContainerViewDataSource {

    func numberOfLists(in listContainerView: JXSegmentedListContainerView) -> Int {
        return pages.count
    }

    func listContainerView(_ listContainerView: JXSegmentedListContainerView,
                           initListAt index: Int) -> JXSegmentedListContainerViewListDelegate {
        return pages[index]
    }
}

private enum JobsStringCompressionOperation: Int, CaseIterable {

    case compress
    case decompress

    var tabTitle: String {
        return (self == .compress ? "字符串压缩" : "字符串解压").tr
    }

    var inputTitle: String {
        return (self == .compress ? "原始字符串" : "压缩后字符串").tr
    }

    var outputTitle: String {
        return (self == .compress ? "压缩后字符串" : "原始字符串").tr
    }

    var actionTitle: String {
        return (self == .compress ? "开始压缩" : "开始解压").tr
    }

    var failureTitle: String {
        return (self == .compress ? "压缩失败" : "解压失败").tr
    }

    var accessibilityID: String {
        return self == .compress ? "compress" : "decompress"
    }
}

private final class JobsStringCompressionPage: UIView, JXSegmentedListContainerViewListDelegate {

    private let operation: JobsStringCompressionOperation
    private let onCompressed: ((String) -> Void)?
    private var mirroredInput: String?

    private lazy var inputTitleLabel = makeFieldTitle()
    private lazy var outputTitleLabel = makeFieldTitle()
    private lazy var inputTextView = makeTextView(editable: true)
    private lazy var outputTextView = makeTextView(editable: false)

    private lazy var actionButton: UIButton = {
        UIButton.sys()
            .byAccessibilityIdentifier("jobs.stringCompression.\(operation.accessibilityID).run")
            .byTitleFont(JobsFont.preferredFont(forTextStyle: .headline))
            .byTitleColor(JobsCor.white)
            .byConfiguration { configuration in
                configuration
                    .byCornerStyle(.fixed)
                    .byBackground(configuration.background
                        .byCornerRadius(10)
                        .byBackgroundColor(UIColor(hex: 0x1565C0)))
            }
            .onTap { [weak self] _ in
                self?.performOperation()
            }
    }()

    private lazy var scrollView: UIScrollView = {
        UIScrollView.jobsMake { _ in }
            .byAlwaysBounceVertical(YES)
            .byKeyboardDismissMode(.interactive)
            .byAddTo(self) { make in
                make.edges.equalToSuperview()
            }
    }()

    private lazy var form: UIStackView = {
        UIStackView.jobsMake { _ in }
            .byAxis(.vertical)
            .bySpacing(8)
            .byAddArrangedSubviews([inputTitleLabel,
                                    inputTextView,
                                    outputTitleLabel,
                                    outputTextView,
                                    actionButton])
            .byAddTo(scrollView) { [unowned self] make in
                make.edges.equalTo(scrollView.contentLayoutGuide).inset(16)
                make.width.equalTo(scrollView.frameLayoutGuide).offset(-32)
            }
    }()

    init(operation: JobsStringCompressionOperation,
         onCompressed: ((String) -> Void)? = nil) {
        self.operation = operation
        self.onCompressed = onCompressed
        super.init(frame: .zero)
        form.setCustomSpacing(18, after: inputTextView)
        form.setCustomSpacing(18, after: outputTextView)
        inputTextView.snp.makeConstraints { make in
            make.height.equalTo(144)
        }
        outputTextView.snp.makeConstraints { make in
            make.height.equalTo(144)
        }
        actionButton.snp.makeConstraints { make in
            make.height.greaterThanOrEqualTo(48)
        }
        if operation == .compress {
            let sample = "这是一个需要压缩的字符串".tr
            inputTextView.byText(sample)
            mirroredInput = sample
        }
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func listView() -> UIView {
        return self
    }

    func refreshPresentation() {
        inputTitleLabel.byText(operation.inputTitle)
        outputTitleLabel.byText(operation.outputTitle)
        inputTextView.byAccessibilityLabel(operation.inputTitle)
        outputTextView.byAccessibilityLabel(operation.outputTitle)
        actionButton.byTitle(operation.actionTitle).byUpdateConfig()
        if operation == .compress, inputTextView.text == mirroredInput {
            let sample = "这是一个需要压缩的字符串".tr
            inputTextView.byText(sample)
            mirroredInput = sample
        }
    }

    func receiveCompressedText(_ text: String) {
        let input = inputTextView.text ?? ""
        guard input.isEmpty || input == mirroredInput else {
            return
        }
        guard input != text else {
            return
        }
        mirroredInput = text
        inputTextView.byText(text)
        outputTextView.byText("")
    }

    private func makeFieldTitle() -> UILabel {
        return UILabel.jobsMake { label in
            label.adjustsFontForContentSizeCategory = true
        }
        .byFont(JobsFont.preferredFont(forTextStyle: .headline))
        .byTextColor(JobsCor.label)
        .byNumberOfLines(0)
    }

    private func makeTextView(editable: Bool) -> UITextView {
        let identifier = editable ? "input" : "output"
        return UITextView.jobsMake { textView in
            textView.adjustsFontForContentSizeCategory = true
            if self.operation == .decompress && editable {
                textView.autocorrectionType = .no
                textView.autocapitalizationType = .none
                textView.smartQuotesType = .no
                textView.smartDashesType = .no
            }
        }
        .byAccessibilityIdentifier("jobs.stringCompression.\(operation.accessibilityID).\(identifier)")
        .byFont(JobsFont.preferredFont(forTextStyle: .body))
        .byTextColor(JobsCor.label)
        .byEditable(editable)
        .bySelectable(true)
        .byBackgroundColor(JobsCor.secondarySystemBackground)
        .byCornerRadius(10)
        .byTextContainerInset(UIEdgeInsets(top: 10, left: 12, bottom: 10, right: 12))
    }

    private func performOperation() {
        endEditing(true)
        let input = inputTextView.text ?? ""
        let output: String?
        switch operation {
        /// 压缩 UTF-8 数据，再编码为 Base64。
        case .compress:
            output = JobsStringCompressionArchive.encode(input)
        /// 解压数据并恢复 UTF-8 文本。
        case .decompress:
            output = JobsStringCompressionArchive.decode(input)
        }
        guard let output else {
            outputTextView.byText("")
            JobsToast.show(text: operation.failureTitle, in: window)
            return
        }
        outputTextView.byText(output)
        if operation == .compress {
            onCompressed?(output)
        }
    }
}

private enum JobsStringCompressionArchive {

    private static let compressionMarker = Data("JobsZlib1:".utf8)

    static func encode(_ input: String) -> String? {
        let source = Data(input.utf8) as NSData
        guard let compressed = try? source.compressed(using: .zlib) else {
            return nil
        }
        var archive = compressionMarker
        archive.append(compressed as Data)
        return archive.base64EncodedString()
    }

    static func decode(_ input: String) -> String? {
        let base64 = input.components(separatedBy: .whitespacesAndNewlines).joined()
        guard let archive = Data(base64Encoded: base64) else {
            return nil
        }
        if archive.starts(with: compressionMarker) {
            let compressed = Data(archive.dropFirst(compressionMarker.count)) as NSData
            guard let data = try? compressed.decompressed(using: .zlib) else {
                return nil
            }
            return String(data: data as Data, encoding: .utf8)
        }
        // 保留旧版归档格式的解码。
        guard let data = try? NSKeyedUnarchiver.unarchivedObject(ofClass: NSData.self, from: archive) else {
            return nil
        }
        return String(data: data as Data, encoding: .utf8)
    }
}
