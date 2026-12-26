//
//  RootFoldDemoItemCell.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import SnapKit               // 自动布局约束
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class RootFoldDemoItemCell: UITableViewCell {

    private lazy var iconColumn = UIView.jobsMake { column in
        column.accessibilityElementsHidden = true
    }
        .byAddTo(contentView) { make in
            make.leading.equalToSuperview().offset(8)
            make.centerY.equalToSuperview()
            make.size.equalTo(24)
        }
    private lazy var iconView = UIImageView.jobsMake { _ in }
        .byContentMode(.scaleAspectFit)
        .byAddTo(iconColumn) { make in
            make.edges.equalToSuperview()
        }
    private lazy var emojiLabel = UILabel.jobsMake { _ in }
        .byTextAlignment(.center)
        .byFont(JobsFont.systemFont(ofSize: 21))
        .byAddTo(iconColumn) { make in
            make.edges.equalToSuperview()
        }
    let titleLabel = UILabel.jobsMake { _ in }
        .byClipsToBounds(true)
        .byCompressionResistance(.defaultLow)
    let subtitleLabel = UILabel.jobsMake { _ in }
        .byClipsToBounds(true)
        .byCompressionResistance(.defaultLow)
    private lazy var titleRow = UIStackView.jobsMake { _ in }
        .byAxis(.horizontal)
        .byAlignment(.center)
        .bySpacing(6)
        .byAddArrangedSubview(titleLabel)
    private(set) var animatedIcon: UIView?
    private(set) var titleChargingProgress: JobsChargingProgressIconView?

    override init(style: UITableViewCell.CellStyle,
                  reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        UIStackView.jobsMake { _ in }
            .byAxis(.vertical)
            .bySpacing(3)
            .byAddArrangedSubviews([titleRow,
                                    subtitleLabel])
            .byAddTo(contentView) { [unowned self] make in
                make.leading.equalTo(self.iconColumn.snp.trailing).offset(10)
                make.trailing.equalToSuperview().inset(8)
                make.centerY.equalToSuperview()
            }
    }

    required init?(coder: NSCoder) {
        return nil
    }

    /// 图标列独立于标题和副标题的滚动区域。
    func setLeadingIcon(image: UIImage?,
                        emoji: String?,
                        animated: UIView?) {
        animatedIcon?.byRemoveFromSuperview()
        animatedIcon = animated
        iconView.byImage(image)
            .byTintColor(RootListPreferences.foldSecondaryTextColor)
            .byHidden(image == nil)
        emojiLabel.byText(emoji)
            .byHidden(emoji == nil)
        animated?.byAddTo(iconColumn) { make in
            make.edges.equalToSuperview()
        }
    }

    /// 充电动画占用主标题行的独立空间，文字可在剩余宽度中滚动。
    func setTitleChargingProgress(_ progress: JobsChargingProgressIconView?) {
        titleChargingProgress?.byRemoveFromSuperview()
        titleChargingProgress = progress
        if let progress {
            progress.accessibilityElementsHidden = true
            titleRow.byInsertArrangedSubview(progress, at: 0)
            progress.byMakeConstraints { make in
                make.width.equalTo(26)
                make.height.equalTo(20)
            }
        }
    }
}
