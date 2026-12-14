//
//  CashbackCardCell.swift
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

final class CashbackCardCell: UITableViewCell {

    private lazy var cardView: UIView = {
        UIView
            .jobsMake { _ in }
            .byCornerRadius(16)
            .byAddTo(contentView) { make in
                make.edges.equalToSuperview().inset(UIEdgeInsets(top: 6,
                                                                 left: 8,
                                                                 bottom: 6,
                                                                 right: 12))
                make.height.greaterThanOrEqualTo(64).priority(.high)
            }
    }()

    private lazy var iconWrap: UIView = {
        UIView
            .jobsMake { _ in }
            .byCornerRadius(9)
            .byAddTo(cardView) { make in
                make.leading.equalToSuperview().offset(12)
                make.centerY.equalToSuperview()
                make.size.equalTo(36)
            }
    }()

    private lazy var iconView: UIImageView = {
        UIImageView
            .jobsMake { _ in }
            .byImage("envelope.fill".sysImg)
            .byContentMode(.scaleAspectFit)
            .byAddTo(iconWrap) { make in
                make.center.equalToSuperview()
                make.size.equalTo(19)
            }
    }()

    private let titleLabel = UILabel
        .jobsMake { _ in }
        .byFont(JobsFont.preferredFont(forTextStyle: .headline))
        .byAdjustsFontForContentSizeCategory()
        .byTextColor(JobsCor.label)
        .byNumberOfLines(0)
        .byLineBreakMode(.byWordWrapping)

    private let subLabel = UILabel
        .jobsMake { _ in }
        .byFont(JobsFont.preferredFont(forTextStyle: .subheadline))
        .byAdjustsFontForContentSizeCategory()
        .byNumberOfLines(0)
        .byLineBreakMode(.byWordWrapping)

    override init(style: UITableViewCell.CellStyle,
                  reuseIdentifier: String?) {
        super.init(style: style,
                   reuseIdentifier: reuseIdentifier)
        self.byBackgroundColor(JobsCor.clear)
        contentView.byBackgroundColor(JobsCor.clear)
        UIStackView
            .jobsMake { _ in }
            .byAxis(.vertical)
            .bySpacing(5)
            .addArrangedSubviews(titleLabel, subLabel)
            .byAddTo(cardView) { [unowned self] make in
                make.leading.equalTo(iconWrap.snp.trailing).offset(10)
                make.trailing.equalToSuperview().inset(12)
                make.top.bottom.equalToSuperview().inset(12)
            }
        HomeLinkageAppearance.style(card: cardView,
                                    badge: iconWrap,
                                    supportingText: subLabel)
        HomeLinkageAppearance.style(icon: iconView)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configure(title: String,
                   subtitle: String) {
        titleLabel.byText(title)
        subLabel.byText(subtitle)
    }
}
