//
//  ConfirmToastView.swift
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
import JobsSwiftBaseDefines  // 基础常量与系统工具

// ============================== 自定义“需确认”中心 Toast 视图 ==============================
final class ConfirmToastView: UIView {

    private lazy var titleLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("需要确认".tr)
            .byFont(JobsFont.boldSystemFont(ofSize: 18))
            .byTextColor(JobsCor.label)
            .byTextAlignment(.center)
            .byAddTo(self) { make in
                make.top.equalToSuperview().inset(16)
                make.left.right.equalToSuperview().inset(16)
            }
    }()

    private lazy var descLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("这是一个中心弹出的自定义 View。只有点击下方“我知道了”后才会关闭。".tr)
            .byFont(JobsFont.systemFont(ofSize: 14))
            .byTextColor(JobsCor.secondaryLabel)
            .byNumberOfLines(0)
            .byTextAlignment(.center)
            .byAddTo(self) { [unowned self] make in
                make.top.equalTo(titleLabel.snp.bottom).offset(8)
                make.left.right.equalToSuperview().inset(16)
            }
    }()

    private lazy var confirmBtn: UIButton = {
        UIButton.sys()
            .tr_setTitle("我知道了".tr, for: .normal)
            .onTap { [weak self] (_: UIButton) in
                self?.confirmHandler?()   // ✅ 仅按钮触发关闭
            }
            .byAddTo(self) { [unowned self] make in
                make.top.equalTo(descLabel.snp.bottom).offset(12)
                make.left.right.equalToSuperview().inset(16)
                make.height.equalTo(40)
                make.bottom.equalToSuperview().inset(16)
            }
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        // 外观统一交给 EKAttributes（背景/圆角/阴影）
        titleLabel.byVisible(YES)
        descLabel.byVisible(YES)
        confirmBtn.byVisible(YES)
    }
    required init?(coder: NSCoder) {
        fatalError()
    }
}
