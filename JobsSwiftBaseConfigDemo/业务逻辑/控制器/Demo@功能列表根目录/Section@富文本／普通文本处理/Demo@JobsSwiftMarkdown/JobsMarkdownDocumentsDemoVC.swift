//
//  JobsMarkdownDocumentsDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年7月30日，星期四.
//  Copyright © 2026 Jobs. All rights reserved.
//

import UIKit
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsToast             // 短时提示
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 页面和控件基类
import JobsSwiftMarkdown     // 标记文档展示
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsMarkdownDocumentsDemoVC: BaseVC {

    private static let reuseIdentifier = "JobsMarkdownDocumentCell"
    private var catalog: JobsMarkdownCatalog?
    private var allDocuments: [JobsMarkdownDocument] = []
    private var visibleDocuments: [JobsMarkdownDocument] = []
    private var catalogError: Error?
    private var searchKeyword = ""
    private var themeToken: NSObjectProtocol?
    private lazy var searchBar: UISearchBar = {
        let searchBar = UISearchBar
            .jobsMake { _ in }
            .byBackgroundColor(JobsCor.systemBackground)
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
                }
                make.left.right.equalToSuperview()
            }
        searchBar
            .byPlaceholder("按标题或工程相对路径搜索".tr)
            .bySearchBarStyle(.minimal)
        searchBar.autocapitalizationType = .none
        searchBar.autocorrectionType = .no
        searchBar.byDelegate(self)
        searchBar.searchTextField.byAccessibilityIdentifier("jobs.markdown.search")
        return searchBar
    }()
    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .insetGrouped)
            .byAccessibilityIdentifier("jobs.list.JobsMarkdownDocumentsDemoVC")
            .byBackgroundColor(JobsCor.systemGroupedBackground)
            .byDataSource(self)
            .byDelegate(self)
            .byRowHeight(UITableView.automaticDimension)
            .byEstimatedRowHeight(64)
            .byRegisterCellOnID(CellCls: JobsMarkdownDocumentCell.self, ID: Self.reuseIdentifier)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(searchBar.snp.bottom)
                make.left.right.bottom.equalToSuperview()
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemGroupedBackground)
        jobsSetupGKNav(title: "Markdown 文档浏览器".tr)
        jobsLoadCatalog()
        searchBar.byVisible(YES)
        tableView.byVisible(YES)
        themeToken = NotificationCenter.default.addObserver(forName: .JobsThemeDidChange,
                                                           object: nil,
                                                           queue: .main) { [weak self] _ in
            self?.refreshResultHighlights()
        }
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        refreshResultHighlights()
    }

    deinit {
        if let themeToken {
            NotificationCenter.default.removeObserver(themeToken)
        }
    }
}

private extension JobsMarkdownDocumentsDemoVC {

    func jobsLoadCatalog() {
        do {
            let catalog = try JobsMarkdownCatalog.bundled()
            self.catalog = catalog
            allDocuments = catalog.documents.sorted {
                $0.relativePath.localizedStandardCompare($1.relativePath) == .orderedAscending
            }
            visibleDocuments = allDocuments
        } catch {
            catalogError = error
            allDocuments = []
            visibleDocuments = []
        }
        tableView.reloadData()
    }

    func jobsApplySearch(_ query: String) {
        let keyword = query.trimmingCharacters(in: .whitespacesAndNewlines)
        searchKeyword = keyword
        guard !keyword.isEmpty else {
            visibleDocuments = allDocuments
            tableView.reloadData()
            return
        }
        visibleDocuments = allDocuments.filter {
            $0.title.localizedCaseInsensitiveContains(keyword)
                || $0.relativePath.localizedCaseInsensitiveContains(keyword)
        }
        tableView.reloadData()
    }

    func refreshResultHighlights() {
        if tableView.window != nil, !searchKeyword.isEmpty {
            tableView.byReloadData()
        }
    }
}

extension JobsMarkdownDocumentsDemoVC: UITableViewDataSource {

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        max(visibleDocuments.count,
            catalogError == nil ? 0 : 1)
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Self.reuseIdentifier,
                                                 for: indexPath) as! JobsMarkdownDocumentCell
        guard catalogError == nil else {
            return cell.byError(catalogError?.localizedDescription ?? "Markdown 文档清单读取失败".tr)
        }
        return cell
            .byDocument(visibleDocuments[indexPath.row], matching: searchKeyword)
            .byAccessibilityIdentifier("jobs.markdown.document.\(visibleDocuments[indexPath.row].id)")
    }
}

extension JobsMarkdownDocumentsDemoVC: UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath,
                              animated: true)
        guard catalogError == nil,
              visibleDocuments.indices.contains(indexPath.row),
              let catalog else {
            return
        }
        navigationController?.pushViewController(JobsMarkdownDocumentDemoVC(document: visibleDocuments[indexPath.row],
                                                                            catalog: catalog),
                                                 animated: true)
    }
}

extension JobsMarkdownDocumentsDemoVC: UISearchBarDelegate {

    func searchBar(_ searchBar: UISearchBar,
                   textDidChange searchText: String) {
        jobsApplySearch(searchText)
    }

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }
}

private final class JobsMarkdownDocumentCell: UITableViewCell {

    override init(style: UITableViewCell.CellStyle,
                  reuseIdentifier: String?) {
        super.init(style: style,
                   reuseIdentifier: reuseIdentifier)
        bySelectedBackgroundView(
            UIView
                .jobsMake { _ in }
                .byBackgroundColor(JobsCor.tertiarySystemBackground)
        )
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    @discardableResult
    func byDocument(_ document: JobsMarkdownDocument, matching keyword: String) -> Self {
        var content = UIListContentConfiguration.subtitleCell()
        content.text = document.title
        content.secondaryText = document.relativePath
        if let title = SearchResultHighlight.attributedText(document.title, matching: keyword) {
            content.attributedText = title
        }
        if let path = SearchResultHighlight.attributedText(document.relativePath, matching: keyword) {
            content.secondaryAttributedText = path
        }
        content.textProperties.color = JobsCor.label
        content.secondaryTextProperties.color = JobsCor.secondaryLabel
        content.secondaryTextProperties.numberOfLines = 2
        return byContentConfiguration(content)
            .byAccessoryType(.disclosureIndicator)
            .bySelectionStyle(.default)
    }

    @discardableResult
    func byError(_ message: String) -> Self {
        var content = UIListContentConfiguration.subtitleCell()
        content.text = "无法读取 Markdown 文档".tr
        content.secondaryText = message
        content.textProperties.color = JobsCor.systemRed
        content.secondaryTextProperties.color = JobsCor.secondaryLabel
        content.secondaryTextProperties.numberOfLines = 0
        return byContentConfiguration(content)
            .byAccessoryType(.none)
            .bySelectionStyle(.none)
    }
}

private final class JobsMarkdownDocumentDemoVC: BaseVC {

    private let document: JobsMarkdownDocument
    private let catalog: JobsMarkdownCatalog
    private let initialAnchor: String?
    #if DEBUG
    private var coverageDidRender = false
    private var coverageDocumentMarker: UILabel?
    #endif
    private lazy var markdownView: JobsMarkdownView = {
        JobsMarkdownView()
            .byConfiguration(JobsMarkdownConfiguration())
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
                }
                make.left.right.bottom.equalToSuperview()
            }
    }()

    init(document: JobsMarkdownDocument,
         catalog: JobsMarkdownCatalog,
         initialAnchor: String? = nil) {
        self.document = document
        self.catalog = catalog
        self.initialAnchor = initialAnchor
        super.init(nibName: nil,
                   bundle: nil)
        byTitle(document.title.isEmpty ? "Markdown" : document.title)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: document.title)
        markdownView.delegate = self
        markdownView.load(document)
    }

    #if DEBUG
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        publishCoverageDocumentMarker()
    }

    private func publishCoverageDocumentMarker() {
        guard ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route"),
              coverageDidRender,
              view.window != nil else {
            return
        }
        if coverageDocumentMarker == nil {
            coverageDocumentMarker = UILabel.jobsMake { marker in
                marker
                    .byFrame(CGRect(x: 8, y: 104, width: 1, height: 1))
                    .byTextColor(JobsCor.clear)
                    .byUserInteractionEnabled(false)
                    .byAddTo(view)
            }
        }
        coverageDocumentMarker?
            .byText("document:\(document.id)")
            .byAccessibilityIdentifier("jobs.markdown.reader")
    }
    #endif
}

extension JobsMarkdownDocumentDemoVC: JobsMarkdownViewDelegate {

    func markdownViewDidFinishRendering(_ markdownView: JobsMarkdownView) {
        #if DEBUG
        coverageDidRender = true
        publishCoverageDocumentMarker()
        #endif
        guard let initialAnchor, !initialAnchor.isEmpty else {
            return
        }
        markdownView.scrollToAnchor(initialAnchor,
                                    animated: false)
    }

    func markdownView(_ markdownView: JobsMarkdownView,
                      didRequestOpen url: URL) {
        if url.isFileURL {
            var components = URLComponents(url: url,
                                           resolvingAgainstBaseURL: false)
            let anchor = components?.fragment
            components?.fragment = nil
            if let documentURL = components?.url,
               let linkedDocument = catalog.document(fileURL: documentURL) {
                if linkedDocument.id == document.id, let anchor {
                    markdownView.scrollToAnchor(anchor)
                } else {
                    navigationController?.pushViewController(JobsMarkdownDocumentDemoVC(document: linkedDocument,
                                                                                        catalog: catalog,
                                                                                        initialAnchor: anchor),
                                                             animated: true)
                }
            }
            return
        }
        UIApplication.shared.open(url)
    }

    func markdownView(_ markdownView: JobsMarkdownView,
                      didFail error: Error) {
        #if DEBUG
        coverageDidRender = false
        coverageDocumentMarker?.byAccessibilityIdentifier(nil)
        #endif
        error.localizedDescription.toast
    }
}
