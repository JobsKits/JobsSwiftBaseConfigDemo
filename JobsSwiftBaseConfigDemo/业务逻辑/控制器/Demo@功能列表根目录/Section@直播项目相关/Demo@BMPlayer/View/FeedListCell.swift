//
//  FeedListCell.swift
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

final class FeedListCell: UITableViewCell {

    private var task: URLSessionDataTask?
    // MARK: - 懒加载 UI
    private lazy var cover: UIImageView = { [unowned self] in
        UIImageView
            .jobsMake { _ in }
            .byThemeBackground(.backgroundGroupedTertiary)
            .byContentMode(.scaleAspectFill)
            .byClipsToBounds(true)
            .byAddTo(contentView) { cover, make in
                make.top.leading.trailing.equalToSuperview().inset(12)
                make.height.equalTo(cover.snp.width).multipliedBy(9.0 / 16.0)
            }
    }()

    private lazy var playIcon: UIImageView = { [unowned self] in
        UIImageView
            .jobsMake { _ in }
            .byImage(UIImage(systemName: "play.circle.fill"))
            .byTintColor(JobsCor.white)
            .byContentMode(.scaleAspectFit)
            .byAlpha(0.9)
            .byAddTo(cover) { make in
                make.center.equalToSuperview()
                make.width.height.equalTo(56)
            }
    }()

    private lazy var nameLabel: UILabel = { [unowned self] in
        UILabel
            .jobsMake { _ in }
            .byFont(JobsFont.boldSystemFont(ofSize: 16))
            .byTextColor(JobsCor.label)
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(cover.snp.bottom).offset(8)
                make.leading.trailing.equalToSuperview().inset(12)
            }
    }()

    private lazy var contentLabel: UILabel = { [unowned self] in
        UILabel
            .jobsMake { _ in }
            .byFont(JobsFont.systemFont(ofSize: 14))
            .byTextColor(JobsCor.secondaryLabel)
            .byNumberOfLines(2)
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(nameLabel.snp.bottom).offset(4)
                make.leading.trailing.equalToSuperview().inset(12)
                make.bottom.equalToSuperview().inset(12)
            }
    }()

    // MARK: - 生命周期
    override init(style: UITableViewCell.CellStyle,
                  reuseIdentifier: String?) {
        super.init(style: style,
                   reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        byThemeBackground(.backgroundGroupedSecondary)
        contentView.byThemeBackground(.backgroundGroupedSecondary)
        cover.byVisible(YES)
        playIcon.byVisible(YES)
        nameLabel.byVisible(YES)
        contentLabel.byVisible(YES)
    }

    required init?(coder: NSCoder) {
        fatalError()
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        task?.cancel()
        task = nil
        cover.byImage(nil)
        nameLabel.byText(nil)
        contentLabel.byText(nil)
    }

    func fill(_ item: FeedItem) {
        nameLabel.byText(item.nickname)
        contentLabel.byText(item.content.isEmpty ? " " : item.content)
        task = ImageLoader.shared.load(url: item.headImg,
                                       into: cover,
                                       placeholder: nil)
    }
}
