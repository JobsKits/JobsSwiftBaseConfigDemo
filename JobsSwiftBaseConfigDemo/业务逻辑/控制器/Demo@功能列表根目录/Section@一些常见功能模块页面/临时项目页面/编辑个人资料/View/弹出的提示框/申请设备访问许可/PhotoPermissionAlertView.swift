//
//  PhotoPermissionAlertView.swift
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
import JobsScale             // 界面尺寸与字号适配
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftBlock        // 闭包类型封装
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsSwiftAppTools     // 应用层工具
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class PhotoPermissionAlertView: UIView {

    // MARK: - Callbacks Storage
    private var limitedHandler: (jobsByVoidBlock)?
    private var fullHandler: (jobsByVoidBlock)?
    private var denyHandler: (jobsByVoidBlock)?
    // MARK: - 链式配置回调（点语法）
    @discardableResult
    func onLimited(_ handler: @escaping jobsByVoidBlock) -> Self {
        limitedHandler = handler
        return self
    }

    @discardableResult
    func onFull(_ handler: @escaping jobsByVoidBlock) -> Self {
        fullHandler = handler
        return self
    }

    @discardableResult
    func onDeny(_ handler: @escaping jobsByVoidBlock) -> Self {
        denyHandler = handler
        return self
    }
    // MARK: - UI
    private lazy var titleLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("要允许“AC”访问此设备的照片和视频吗?".tr)
            .byTextColor(JobsCor.label)
            .byFont(.init(regular: 16)!)
            .byNumberOfLines(0)
            .byTextAlignment(.center)
            .byAddTo(self) { make in
                make.top.equalToSuperview()
                make.height.equalTo(60.h)
                make.left.right.equalToSuperview().inset(16)
            }
    }()

    private lazy var buttonsStack: UIStackView = {
        UIStackView
            .jobsMake { _ in }
            .byAxis(.vertical)
            .byAlignment(.fill)
            .byDistribution(.fillEqually)   // 改成等分
        .bySpacing(0)
            .addArrangedSubviews(limitedButton)
            .addArrangedSubviews(fullButton)
            .addArrangedSubviews(denyButton)
            .byAddTo(self) { [unowned self] make in
                make.top.equalTo(self.titleLabel.snp.bottom)
                make.height.equalTo(156)
                make.left.right.bottom.equalToSuperview()
            }
    }()

    private lazy var limitedButton: UIButton = {
        makeActionButton("允许有限访问")
            .byNormalBgColor(JobsCor.systemBackground)
            .onTap { [weak self] _ in
                self?.limitedHandler?()
            }
    }()

    private lazy var fullButton: UIButton = {
        makeActionButton("全部允许")
            .byNormalBgColor(JobsCor.systemBackground)
            .onTap { [weak self] _ in
                self?.fullHandler?()
            }
    }()

    private lazy var denyButton: UIButton = {
        makeActionButton("不允许")
            .byNormalBgColor(JobsCor.systemBackground)
            .onTap { [weak self] _ in
                self?.denyHandler?()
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
// MARK: - Private
private extension PhotoPermissionAlertView {

    func setupUI() {
        byBackgroundColor(JobsCor.systemBackground)
            .byCornerRadius(12)
            .byClipsToBounds(true)
        titleLabel.byVisible(YES)
        makeBelowSeparatorBy(below: titleLabel)
            .byVisible(YES)
        buttonsStack.byVisible(YES)
    }

    func makeActionButton(_ title: String) -> UIButton {
        UIButton.sys()
            .byTitle(title,
                     for: .normal)
            .byTitleColor("#2CB4EF".cor,
                          for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16))
            .byBackgroundColor(JobsCor.clear,
                               for: .normal)
            .byContentEdgeInsets(.init(top: 11,
                                       left: 0,
                                       bottom: 11,
                                       right: 0))
    }
}
