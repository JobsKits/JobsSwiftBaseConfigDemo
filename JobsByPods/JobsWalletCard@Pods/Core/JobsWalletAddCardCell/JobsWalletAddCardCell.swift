//
//  JobsWalletAddCardCell.swift
//  JobsWalletCard
//
//  Created by Jobs on 2026年7月24日，星期五.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import SnapKit               // 自动布局约束
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsWalletAddCardCell: UICollectionViewCell {

    private lazy var dashedBorder: CAShapeLayer = {
        CAShapeLayer
            .jobsMake { _ in }
            .byStrokeColor(JobsCor.systemGray3)
            .byFillColor(JobsCor.clear)
            .byLineDashPattern([6,
                                4])
            .byLineWidth(1)
            .byAddTo(layer)
    }()

    private lazy var iconView: UIImageView = {
        UIImageView
            .jobsMake { _ in }
            .byImage("plus.circle.fill".sysImg)
            .byTintColor(JobsCor.systemBlue)
            .byContentMode(.scaleAspectFit)
            .byAddTo(contentView) { make in
                make.centerY.equalToSuperview()
                make.centerX.equalToSuperview().offset(-40)
                make.width.height.equalTo(26)
            }
    }()

    private lazy var titleLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .byFont(JobsFont.systemFont(ofSize: 15,
                                        weight: .medium))
            .byTextColor(JobsCor.systemBlue)
            .byAddTo(contentView) { [unowned self] make in
                make.left.equalTo(self.iconView.snp.right).offset(12)
                make.centerY.equalToSuperview()
            }
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        buildUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        buildUI()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        dashedBorder
            .byPath(UIBezierPath.make(roundedRect: bounds,
                                      cornerRadius: 14).cgPath)
            .byFrame(bounds)
    }

    private func buildUI() {
        self.byBackgroundColor(JobsCor.clear)
        contentView
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(14)
            .byMasksToBounds(true)
        dashedBorder.byHidden(false)
        iconView.byVisible(true)
        titleLabel.byVisible(true)
    }

    @discardableResult
    func byTitle(_ title: String) -> Self {
        titleLabel.byText(title)
        return self
    }
}
