//
//  FoldCell.swift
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
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftAppTools     // 应用层工具
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class FoldCell: UITableViewCell {

    // VC 里算高度时用这两个常量就行（确保和约束一致）
    static let headerHeight: CGFloat = 76
    static let verticalInset: CGFloat = 8

    private var isExpanded: Bool = false
    private lazy var cardView: UIView = {
        UIView
            .jobsMake { _ in }
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(14)
            .byAddTo(contentView) { make in
                make.top.equalToSuperview().offset(Self.verticalInset)
                make.bottom.equalToSuperview().inset(Self.verticalInset)
                make.left.equalToSuperview().offset(16)
                make.right.equalToSuperview().inset(16)
            }
    }()

    private lazy var headerView: UIView = {
        UIView
            .jobsMake { _ in }
            .byAddTo(cardView) { make in
                make.top.left.right.equalToSuperview()
                make.height.equalTo(Self.headerHeight)
            }
    }()

    private lazy var titleLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .byFont(JobsFont.systemFont(ofSize: 18,
                                        weight: .semibold))
            .byTextColor(JobsCor.label)
            .byAddTo(headerView) { [unowned self] make in
                make.top.equalToSuperview().offset(16)
                make.left.equalToSuperview().offset(16)
                make.right.lessThanOrEqualTo(self.chevron.snp.left).offset(-12)
            }
    }()

    private lazy var subtitleLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .byFont(JobsFont.systemFont(ofSize: 13,
                                        weight: .regular))
            .byTextColor(JobsCor.secondaryLabel)
            .byAddTo(headerView) { [unowned self] make in
                make.top.equalTo(self.titleLabel.snp.bottom).offset(6)
                make.left.equalTo(self.titleLabel)
                make.right.lessThanOrEqualTo(self.chevron.snp.left).offset(-12)
                make.bottom.lessThanOrEqualToSuperview().inset(14)
            }
    }()

    private lazy var chevron: UIImageView = {
        UIImageView(image: "chevron.down".sysImg)
            .byContentMode(.scaleAspectFit)
            .byTintColor(JobsCor.secondaryLabel)
            .byAddTo(headerView) { make in
                make.centerY.equalToSuperview()
                make.right.equalToSuperview().inset(16)
                make.width.height.equalTo(18)
            }
    }()

    private lazy var detailClipView: UIView = {
        UIView
            .jobsMake { _ in }
            .byClipsToBounds(YES)
            .byAddTo(cardView) { [unowned self] make in
                make.top.equalTo(self.headerView.snp.bottom)
                make.left.right.bottom.equalToSuperview()
            }
    }()

    private lazy var detailContentView: UIView = {
        UIView
            .jobsMake { _ in }
            .byAddTo(detailClipView) { make in
                make.edges.equalToSuperview()
            }
            .byVisible(NO)// 初始折叠：先隐藏
    }()

    private lazy var detailLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .byNumberOfLines(0)
            .byFont(JobsFont.systemFont(ofSize: 14))
            .byTextColor(JobsCor.label)
            .byAddTo(detailContentView) { make in
                make.top.equalToSuperview().offset(12)
                make.left.equalToSuperview().offset(16)
                make.right.equalToSuperview().inset(16)
                make.bottom.lessThanOrEqualToSuperview().inset(12)
            }
    }()

    private lazy var foldShadowView: UIView = {
        UIView
            .jobsMake { _ in }
            .byBackgroundColor(JobsCor.black)
            .byAlpha(0.22)
            .byAddTo(detailClipView) { make in
                make.edges.equalToSuperview()
            }
    }()
    // MARK: - Init
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    override init(style: UITableViewCell.CellStyle,
                  reuseIdentifier: String?) {
        super.init(style: style,
                   reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        self.byBackgroundColor(JobsCor.clear)
        contentView.byBackgroundColor(JobsCor.clear)
        // 触发懒加载（保证层级正确）
        cardView.byVisible(YES)
        headerView.byVisible(YES)
        titleLabel.byVisible(YES)
        subtitleLabel.byVisible(YES)
        chevron.byVisible(YES)
        detailClipView.byVisible(YES)
        detailContentView.byVisible(YES)
        detailLabel.byVisible(YES)
        foldShadowView.byVisible(YES)
        setExpanded(false,
                    animated: false)
    }
    override func layoutSubviews() {
        super.layoutSubviews()
        // 折页从顶部边开始翻
        detailContentView.setAnchorPointWithoutJump(CGPoint(x: 0.5, y: 0.0))
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        setExpanded(false,
                    animated: false)
    }
}

extension FoldCell {

    func byData(title: String,
                subtitle: String,
                detail: String,
                expanded: Bool) -> Self {
        titleLabel.byText(title)
        subtitleLabel.byText(subtitle)
        detailLabel.byText(detail)
        setExpanded(expanded,
                    animated: false)
        return self
    }
    /// 展开/收起的核心方法
    func setExpanded(_ expanded: Bool,
                     animated: Bool) {
        isExpanded = expanded
        if expanded {
            detailContentView.byVisible(YES)
        }
        let targetTransform = expanded ? CATransform3DIdentity : foldedTransform()
        let targetAlpha: CGFloat = expanded ? 1.0 : 0.0
        let targetShadowAlpha: CGFloat = expanded ? 0.0 : 0.22
        let targetChevron = expanded ? CGAffineTransform(rotationAngle: .pi) : .identity
        let apply = { [self] in
            detailContentView
                .byLayer {
                    $0.byTransform(targetTransform)
                }
                .byAlpha(targetAlpha)
            foldShadowView.byAlpha(targetShadowAlpha)
            chevron.byTransform(targetChevron)
        }
        if animated {
            UIView.jobsAnimateWithSpring(0.38,
                                         dampingRatio: 0.92,
                                         initialVelocity: 0,
                                         options: [.beginFromCurrentState, .allowUserInteraction],
                                         animations: {
                apply()
            },
                                         completion: { [weak self] _ in
                guard let self else {
                    return
                }
                if !expanded {
                    self.detailContentView.byVisible(NO)
                }
            })
        } else {
            UIView.jobsPerformWithoutAnimation {
                apply()
            }
            if !expanded {
                detailContentView.byVisible(NO)
            }
        }
    }

    private func foldedTransform() -> CATransform3D {
        var t = CATransform3DIdentity
        t.m34 = -1.0 / 520.0   // 透视
        t = CATransform3DRotate(t,
                                -CGFloat.pi / 2.0,
                                1,
                                0,
                                0) // -90°
        return t
    }
}
