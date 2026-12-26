//
//  Demo@PDF.swift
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
import PDFKit
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsToast             // 短时提示
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsByPDFKit          // 文档视图封装
import JobsTextTools         // 文本布局与处理
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class PDFDemoVC: BaseVC {

    // MARK: - Config
    private let resourceName: String = "Terms of Use"
    private let fileExtension: String = "pdf"
    private var document: PDFDocument?
    private var loadedURL: URL?
    private var shareViewController: UIActivityViewController?

    private lazy var loadPDFButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("点我加载PDF".tr, for: .normal)
            .byTitleFont(JobsFont.preferredFont(forTextStyle: .headline))
            .byTitleColor(JobsCor.systemBlue, for: .normal)
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAccessibilityIdentifier("jobs.pdf.load")
            .onTap { [weak self] _ in
                self?.loadDocumentOrFail()
            }
    }()

    private lazy var previousPageButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("上一页".tr, for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 8,
                                             weight: .medium))
            .byImage("chevron.up.circle".sysImg,
                     for: .normal)
            .byImage("chevron.up.circle.fill".sysImg,
                     for: .selected)
            .byImagePlacement(.top)
            .onTap { [weak self] _ in
                self?.pdfView.goToPreviousPage(nil)
            }
            .byAdd { make in
                make.size.equalTo(CGSize(width: 50, height: 44))
            }
    }()

    private lazy var nextPageButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("下一页".tr, for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 8,
                                             weight: .medium))
            .byImage("chevron.down.circle".sysImg,
                     for: .normal)
            .byImage("chevron.down.circle.fill".sysImg,
                     for: .selected)
            .byImagePlacement(.top)
            .onTap { [weak self] _ in
                self?.pdfView.goToNextPage(nil)
            }
            .byAdd { make in
                make.size.equalTo(CGSize(width: 50, height: 44))
            }
    }()

    private lazy var shareButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("分享".tr, for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 8,
                                             weight: .medium))
            .byImage("globe".sysImg,
                     for: .normal)
            .byImage("globe".sysImg,
                     for: .selected)
            .byImagePlacement(.top)
            .onTap { [weak self] _ in
                guard let self, let url = loadedURL else {
                    return
                }
                shareViewController = UIActivityViewController(activityItems: [url],
                                                               applicationActivities: nil)
                shareViewController?.popoverPresentationController?.barButtonItem = navigationItem.rightBarButtonItems?.first
                if let shareViewController {
                    present(shareViewController,
                            animated: true)
                }
            }
    }()

    private lazy var pdfView: PDFView = {
        PDFView
            .jobsMake { _ in }
            .byAutoScales(NO) // 交给我们手动控制
        .byDisplayMode(.singlePageContinuous)
            .byDisplayDirection(.vertical)
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(gk_navigationBar.snp.bottom)
                make.leading.trailing.equalTo(view.safeAreaLayoutGuide)
                make.bottom.equalTo(thumbnailView.snp.top)
            }
    }()

    private lazy var thumbnailView: PDFThumbnailView = { [unowned self] in
        PDFThumbnailView
            .jobsMake { _ in }
            .byLayoutMode(.horizontal)
            .byThumbnailSize(CGSize(width: 60, height: 80))
            .byBackgroundColor(JobsCor.tertiarySystemBackground)
            .byContentInset(UIEdgeInsets(top: 6,
                                         left: 8,
                                         bottom: 6,
                                         right: 8))
            .byAddTo(view) { [unowned self] make in
                make.leading.trailing.equalTo(view.safeAreaLayoutGuide)
                make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
                make.height.equalTo(96)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "PDF",
                       rightButtons: [previousPageButton,
                                      nextPageButton,
                                      shareButton])
        previousPageButton.isEnabled = false
        nextPageButton.isEnabled = false
        shareButton.isEnabled = false
        loadPDFButton.byAddTo(view) { [unowned self] make in
            make.top.equalTo(gk_navigationBar.snp.bottom)
            make.leading.trailing.bottom.equalTo(view.safeAreaLayoutGuide)
        }
    }
    /// 布局后再校准一次
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        guard document != nil else { return }
        pdfView
            .byFitScale(max: 4.0)
            .byFitNow(maxScale: 4.0)
    }
    /// 可选增强（避免旋转后又变样）：
    override func viewWillTransition(to size: CGSize,
                                     with coordinator: UIViewControllerTransitionCoordinator) {
        super.viewWillTransition(to: size,
                                 with: coordinator)
        guard document != nil else { return }
        coordinator.animate(alongsideTransition: { _ in
            let fit = self.pdfView.scaleFactorForSizeToFit
            self.pdfView.minScaleFactor = fit
            self.pdfView.maxScaleFactor = max(fit,
                                              4.0)
            self.pdfView.scaleFactor   = fit
        })
    }
    // MARK: - Load
    private func loadDocumentOrFail() {
        let bundleURL = Bundle.main.url(forResource: resourceName,
                                        withExtension: fileExtension)
        var docsURL: URL?
        if let dir = FileManager.default.urls(for: .documentDirectory,
                                              in: .userDomainMask).first {
            let candidate = dir.appendingPathComponent("\(resourceName).\(fileExtension)")
            if FileManager.default.fileExists(atPath: candidate.path) {
                docsURL = candidate
            }
        }
        guard let url = bundleURL ?? docsURL else {
            "未找到 \(resourceName).\(fileExtension)\n请将文件放入 Bundle 或 Documents 目录。".toast
            return
        }
        guard let doc = PDFDocument(url: url) else {
            "无法打开 PDF：\(url.lastPathComponent)".toast
            return
        }
        loadedURL = url
        document = doc
        thumbnailView.byPDFView(to: pdfView)
        pdfView.byDocument(doc)
        loadPDFButton.removeFromSuperview()
        previousPageButton.isEnabled = true
        nextPageButton.isEnabled = true
        shareButton.isEnabled = true
        if let first = doc.page(at: 0) {
            pdfView.go(to: first)
        }
    }
}
