//
//  TipsGrantPermissionView.swift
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
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsByQuartzCore      // 图层与动画封装
import JobsSwiftAppTools     // 应用层工具
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class TipsGrantPermissionView: UIView {

    /// 自适应主题卡片
    private lazy var cardView: UIView = {
        UIView
            .jobsMake { _ in }
            .byBackgroundColor(JobsCor.secondarySystemGroupedBackground)
            .byLayer { layer in
                layer
                    .byCornerRadius(14)
                    .byMasksToBounds(NO) // 有阴影就不要 masksToBounds = true，不然阴影会被裁掉
            .byShadowColor(JobsCor.black.withAlphaComponent(0.15))
                    .byShadowOffset(CGSize(width: 0, height: 4))
                    .byShadowRadius(12)
                    .byShadowOpacity(1)
            }
            .byAddTo(self) { make in
                make.edges.equalToSuperview()
            }
    }()
    /// 标题：温馨提示
    private lazy var titleLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("温馨提示".tr)
            .byTextColor(JobsCor.label)
            .byFont(JobsFont.systemFont(ofSize: 17,
                                        weight: .semibold))
            .byTextAlignment(.center)
            .byNumberOfLines(1)
            .byHugging(.required,
                       axis: .vertical)
            .byCompressionResistance(.required,
                                     axis: .vertical)
            .byAddTo(cardView) { make in
                make.top.equalToSuperview().inset(18)
                make.left.right.equalToSuperview().inset(20)
                make.height.greaterThanOrEqualTo(24)
            }
    }()
    /// 主文案
    private lazy var messageLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("开启照片、视频权限，如果不允许\n您将无法选择相册里的照片进行上传".tr)
            .byTextColor(JobsCor.label)
            .byFont(JobsFont.systemFont(ofSize: 14))
            .byNumberOfLines(0)
            .byTextAlignment(.center)
            .byAddTo(cardView) { [unowned self] make in
                make.top.equalTo(titleLabel.snp.bottom).offset(14)
                make.left.right.equalToSuperview().inset(20)
            }
    }()
    /// 灰色小字
    private lazy var hintLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("设置-隐私安全-照片和视频".tr)
            .byTextColor(JobsCor.secondaryLabel)
            .byFont(JobsFont.systemFont(ofSize: 12))
            .byNumberOfLines(0)
            .byTextAlignment(.center)
            .byAddTo(cardView) { [unowned self] make in
                make.top.equalTo(messageLabel.snp.bottom).offset(14)
                make.left.right.equalToSuperview().inset(20)
            }
    }()
    /// 底部绿色按钮：去开启
    private lazy var confirmButton: UIButton = {
        UIButton.sys()
            .byBackgroundColor(.init(r: 0 / 255,
                                     g: 199 / 255,
                                     b: 140 / 25,
                                     a: 1))
            .tr_setTitle("去开启".tr, for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .semibold))
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                self.removeFromSuperview()
                self.confirmHandler?()
            }
            .byAddTo(cardView) { [unowned self] make in
                make.top.equalTo(hintLabel.snp.bottom).offset(14)
                make.left.right.equalToSuperview().inset(20)
                make.height.equalTo(40)
                make.bottom.equalToSuperview().inset(16)
            }
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }
}

extension TipsGrantPermissionView {

    private func setupUI() {
        // 半透明黑色遮罩（按需打开）
        // byBackgroundColor(JobsCor.black.withAlphaComponent(0.35))
        // 触发懒加载，顺带确保整个层级建好
        cardView.byVisible(YES)
        confirmButton.byVisible(YES)
        // 标题下方分割线
        cardView.makeBelowSeparatorBy(below: titleLabel,
                                      offset: 12)
    }
}
