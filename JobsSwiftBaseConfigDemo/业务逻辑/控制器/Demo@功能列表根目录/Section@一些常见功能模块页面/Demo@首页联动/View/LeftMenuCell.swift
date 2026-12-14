//
//  LeftMenuCell.swift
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
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class LeftMenuCell: UITableViewCell {

    private var menuSelected = false

    private lazy var indicator: UIView = {
        UIView
            .jobsMake { _ in }
            .byAddTo(contentView) { make in
                make.leading.equalToSuperview()
                make.centerY.equalToSuperview()
                make.width.equalTo(4)
                make.height.equalTo(22)
            }
    }()

    private lazy var iconView: UIImageView = {
        UIImageView
            .jobsMake { _ in }
            .byImage("star".sysImg)
            .byContentMode(.scaleAspectFit)
            .byAddTo(contentView) { make in
                make.leading.equalToSuperview().offset(12)
                make.centerY.equalToSuperview()
                make.size.equalTo(CGSize(width: 18, height: 18))
            }
    }()

    private lazy var titleLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .byText("--")
            .byFont(JobsFont.preferredFont(forTextStyle: .subheadline))
            .byAdjustsFontForContentSizeCategory()
            .byNumberOfLines(0)
            .byLineBreakMode(.byWordWrapping)
            .byAddTo(contentView) { [unowned self] make in
                make.leading.equalTo(iconView.snp.trailing).offset(6)
                make.trailing.equalToSuperview().inset(8)
                make.top.bottom.equalToSuperview().inset(10).priority(999)
                make.height.greaterThanOrEqualTo(36).priority(.high)
            }
    }()

    override init(style: UITableViewCell.CellStyle,
                  reuseIdentifier: String?) {
        super.init(style: style,
                   reuseIdentifier: reuseIdentifier)
        self.byBackgroundColor(JobsCor.clear)
        contentView.byBackgroundColor(JobsCor.clear)
        selectionStyle = .none
        indicator.byHidden(YES)
        iconView.byVisible(YES)
        titleLabel.byVisible(YES)
        JobsThemeCenter.shared.bind(self,
                                    slot: "leftMenuColors") { object, theme in
            (object as? LeftMenuCell)?.applyColors(theme)
        }
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func applyColors(_ theme: JobsThemeCenter) {
        let accent = HomeLinkageAppearance.accent(theme)
        let foreground = theme.resolvedColor(.textPrimary)
        indicator.byBackgroundColor(accent)
        titleLabel.byTextColor(menuSelected ? accent : foreground)
        iconView.byTintColor(menuSelected ? accent : foreground)
        contentView.byBackgroundColor(menuSelected ? HomeLinkageAppearance.selection(theme) : JobsCor.clear)
    }

}
// MARK: - DSL
extension LeftMenuCell {

    /// 一次性设置：图标 + 标题 + 选中态
    @discardableResult
    func byMenu(icon: String,
                title: String,
                selected: Bool) -> Self {
        iconView.byImage(icon.sysImg)
        titleLabel.byText(title)
        byMenuSelected(selected)
        return self
    }
    /// 仅更新选中态（便于复用）
    @discardableResult
    func byMenuSelected(_ selected: Bool) -> Self {
        menuSelected = selected
        indicator.byHidden(!selected)
        applyColors(JobsThemeCenter.shared)
        return self
    }
    /// 仅更新标题或图标（可选）
    @discardableResult
    func byMenuTitle(_ text: String) -> Self {
        titleLabel.byText(text)
        return self
    }

    @discardableResult
    func byMenuIcon(_ name: String) -> Self {
        iconView.byImage(name.sysImg)
        return self
    }
}
