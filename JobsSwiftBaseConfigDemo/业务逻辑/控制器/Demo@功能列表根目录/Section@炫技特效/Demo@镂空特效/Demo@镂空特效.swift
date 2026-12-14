//
//  Demo@镂空特效.swift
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
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class TransparentRegionVC: BaseVC {

    private let horizontalInset: CGFloat = 16
    private lazy var titleLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("iOS-UIView设置阴影效果".tr)
            .byTextAlignment(.center)
            .byNumberOfLines(0)
            .byTextColor(JobsCor.label)
            .byBgCor(JobsCor.systemYellow)
            .byShadowColor(JobsCor.systemBlue)
            .byShadowOpacity(0.8)
            .byShadowOffset(.zero)
            .byCornerRadius(9)
            .byShadowRadius(9)
            .byMasksToBounds(NO)
            .byAddTo(view) { [unowned self] make in
                make.top.equalToSuperview().offset(400)
                make.left.equalToSuperview().offset(horizontalInset)
                make.right.equalToSuperview().inset(horizontalInset)
                make.height.equalTo(200)
            }
    }()

    private lazy var overlayView: HollowOverlayView = {
        HollowOverlayView()
            .byOverlayColor(JobsCor.label,
                            alpha: 0.5)
            .byHoleShape(.oval) // 想要圆角矩形：.roundedRect(12)
        .byAddTo(view) { make in
                make.edges.equalToSuperview()
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "镂空效果".tr)
        titleLabel.byVisible(YES)
        overlayView.byVisible(YES)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let size: CGFloat = min(200,
                                view.safeAreaLayoutGuide.layoutFrame.width)
        let x = view.safeAreaLayoutGuide.layoutFrame.midX - size * 0.5
        let y = view.safeAreaInsets.top + 60
        overlayView.holeRect = CGRect(x: x,
                                      y: y,
                                      width: size,
                                      height: size)
        titleLabel.layer.shadowPath = UIBezierPath.make(roundedRect: titleLabel.bounds,
                                                        cornerRadius: 9).cgPath
    }
}
