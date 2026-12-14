//
//  Demo@生成二维码和条形码.swift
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
import JobsToast             // 短时提示
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class QRCodeDemoVC: BaseVC {

    private let qrContent = "https://jobs.dev/hello"
    private let logoQRContent = "https://www.google.com"
    private let barcodeContent = "JOBS-2025-10-18"

    private lazy var scrollView: UIScrollView = {
        UIScrollView
            .jobsMake { _ in }
            .byBackgroundColor(JobsCor.systemBackground)
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(gk_navigationBar.snp.bottom)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
                }
                make.left.right.bottom.equalToSuperview()
            }
    }()

    private lazy var contentView: UIView = {
        UIView
            .jobsMake { _ in }
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(10)
            .byAddTo(scrollView) { [unowned self] make in
                make.edges.equalToSuperview().inset(
                UIEdgeInsets(top: 24,
                             left: 20,
                             bottom: 24,
                             right: 20)
            )
                make.width.equalTo(scrollView.snp.width).offset(-40)
            }
    }()

    private lazy var qrImageView: UIImageView = {
        UIImageView
            .jobsMake { _ in }
            .byImage(qrContent.qrcodeImage(180,
                                           correction: "M"))
            .byContentMode(.scaleAspectFit)
            .addTapAction { [weak self] (_: UIImageView) in
                guard let self else {
                    return
                }
                copy(qrContent)
            }
            .byAddTo(contentView) { make in
                make.top.equalToSuperview().offset(24)
                make.centerX.equalToSuperview()
                make.width.height.equalTo(180)
            }
    }()

    private lazy var qrLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .byText(qrContent)
            .byTextColor(JobsCor.label)
            .byFont(JobsFont.systemFont(ofSize: 15,
                                        weight: .regular))
            .byTextAlignment(.center)
            .byNumberOfLines(0)
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(qrImageView.snp.bottom).offset(10)
                make.left.right.equalToSuperview().inset(22)
            }
    }()

    private lazy var logoQRImageView: UIImageView = {
        UIImageView
            .jobsMake { _ in }
            .byImage(
            logoQRContent.qrcodeImage(180,
                                      correction: "H",
                                      centerLogo: "Ani".img,
                                      logoRatio: 0.22,
                                      logoCornerRadius: 10,
                                      borderWidth: 6,
                                      borderColor: JobsCor.white)
        )
            .byContentMode(.scaleAspectFit)
            .addTapAction { [weak self] (_: UIImageView) in
                guard let self else {
                    return
                }
                copy(logoQRContent)
            }
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(qrLabel.snp.bottom).offset(24)
                make.centerX.equalToSuperview()
                make.width.height.equalTo(180)
            }
    }()

    private lazy var logoQRLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("带中心 Logo 的二维码".tr)
            .byTextColor(JobsCor.label)
            .byFont(JobsFont.systemFont(ofSize: 15,
                                        weight: .regular))
            .byTextAlignment(.center)
            .byNumberOfLines(0)
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(logoQRImageView.snp.bottom).offset(10)
                make.left.right.equalToSuperview().inset(22)
            }
    }()

    private lazy var barcodeImageView: UIImageView = {
        UIImageView
            .jobsMake { _ in }
            .byImage(
            barcodeContent.code128ByText(width: 260,
                                         barHeight: 86,
                                         quietSpace: 7,
                                         spacing: 6,
                                         font: JobsFont.systemFont(ofSize: 15,
                                                                   weight: .regular),
                                         textColor: JobsCor.black,
                                         background: JobsCor.white)
        )
            .byContentMode(.scaleAspectFit)
            .addTapAction { [weak self] (_: UIImageView) in
                guard let self else {
                    return
                }
                copy(barcodeContent)
            }
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(logoQRLabel.snp.bottom).offset(24)
                make.centerX.equalToSuperview()
                make.width.equalTo(260)
                make.height.equalTo(110)
            }
    }()

    private lazy var barcodeLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("Code128 条形码".tr)
            .byTextColor(JobsCor.label)
            .byFont(JobsFont.systemFont(ofSize: 15,
                                        weight: .regular))
            .byTextAlignment(.center)
            .byNumberOfLines(0)
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(barcodeImageView.snp.bottom).offset(10)
                make.left.right.equalToSuperview().inset(22)
                make.bottom.equalToSuperview().inset(24)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "二维码 + 条形码".tr)
        view.byBackgroundColor(JobsCor.systemBackground)
        scrollView.byVisible(YES)
        contentView.byVisible(YES)
        qrImageView.byVisible(YES)
        qrLabel.byVisible(YES)
        logoQRImageView.byVisible(YES)
        logoQRLabel.byVisible(YES)
        barcodeImageView.byVisible(YES)
        barcodeLabel.byVisible(YES)
    }

    private func copy(_ content: String) {
        content.paste()
        "复制成功".tr.toast
    }
}
