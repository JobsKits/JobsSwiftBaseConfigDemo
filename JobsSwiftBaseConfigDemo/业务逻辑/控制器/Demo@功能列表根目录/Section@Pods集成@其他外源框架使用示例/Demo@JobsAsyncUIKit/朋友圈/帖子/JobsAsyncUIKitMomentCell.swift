//
//  JobsAsyncUIKitMomentCell.swift
//  JobsSwiftBaseConfigDemo
//  Created by Jobs on 2026年12月3日，星期四.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import CoreText
import SnapKit               // 自动布局约束
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsMediaGrid         // 媒体网格与预览
import JobsAsyncUIKit        // 异步界面组件
import JobsAsyncMediaGrid    // 异步媒体网格
import JobsAvatarInitials    // 头像缩写与配色
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitMomentCell: UITableViewCell {
    static let reuseIdentifier = "JobsAsyncUIKitMomentCell"

    private var bodyHeight: Constraint?
    private var measuredWidth: CGFloat?
    private var currentBodyHeight: CGFloat = 64
    private var canMeasure = false
    private var bodyPost: AsyncMomentPost?
    private var bodyLayoutTask: Task<Void, Never>?
    private var onMeasuredHeightChange: (() -> Void)?
    private var onExpand: (() -> Void)?
    private var onLike: (() -> Void)?
    private var onComment: (() -> Void)?
    private var onMore: ((JobsAsyncUIKitMomentCell) -> Void)?

    private lazy var authorLabel = makeLabel(style: .headline, color: JobsCor.label)
    private lazy var timeLabel = makeLabel(style: .caption1, color: JobsCor.secondaryLabel)
    private lazy var commentsLabel = makeLabel(style: .subheadline, color: JobsCor.secondaryLabel)
    private lazy var avatarLabel = JobsAsyncUIKitControls.label()
        .byFont(JobsFont.preferredFont(forTextStyle: .headline))
        .byTextColor(JobsCor.white)
        .byTextAlignment(.center)
        .byClipsToBounds(true)
        .byCornerRadius(16)
        .byIsAccessibilityElement(true)
        .byMakeConstraints { make in
            make.size.equalTo(32)
        }

    private let bodyView = JobsAsyncUIKitControls.renderView()
    private lazy var expandButton = JobsAsyncUIKitControls.button(type: .custom)
        .byHidden(true)
        .byIsAccessibilityElement(true)
        .onTap { [weak self] _ in
            self?.onExpand?()
        }
    private lazy var bodyContainer = JobsAsyncUIKitControls.view()
        .bySemanticContentAttribute(.forceLeftToRight)
        .byAddSubviewRetSuper(bodyView)
        .byAddSubviewRetSuper(expandButton)

    private lazy var moreButton = JobsAsyncUIKitControls.button()
        .byConfiguration(UIButton.Configuration.plain()
            .byImage("ellipsis".sysImg)
            .byBaseForegroundColor(UIColor.label))
        .byClearConfigurationBackground()
        .byAccessibilityLabel("更多操作")
        .onTap { [weak self] _ in
            guard let self else {
                return
            }
            onMore?(self)
        }
        .byMakeConstraints { make in
            make.size.equalTo(44)
        }
    private lazy var likeButton = JobsAsyncUIKitControls.button()
        .byAccessibilityIdentifier("jobs.asyncUIKit.moments.actions.like")
        .onTap { [weak self] _ in
            self?.onLike?()
        }
    private lazy var commentButton = JobsAsyncUIKitControls.button()
        .byConfiguration(actionConfiguration(title: "评论", image: "bubble".sysImg(Self.actionIcon)))
        .byAccessibilityLabel("评论")
        .byAccessibilityIdentifier("jobs.asyncUIKit.moments.actions.comment")
        .onTap { [weak self] _ in
            self?.onComment?()
        }
    private lazy var actionDivider = JobsAsyncUIKitControls.view()
        .byBackgroundColor(JobsCor.separator)
    private lazy var actionDividerColumn = JobsAsyncUIKitControls.view()
        .byMakeConstraints { make in
            make.width.equalTo(1)
        }
    private lazy var actionBackdrop = JobsAsyncUIKitDemoAppearance.bind(
        JobsAsyncUIKitControls.view()
            .byCornerRadius(10)
            .byUserInteractionEnabled(false),
        slot: "asyncDemo.momentActions"
    ) { backdrop, center in
        backdrop.byBackgroundColor(center.resolvedColor(.backgroundTertiary))
            .byLayer { layer in
                layer.byBorderWidth(1)
                    .byBorderColor(center.resolvedColor(.textPrimary).withAlphaComponent(0.18))
            }
    }
    private lazy var actionStrip = JobsAsyncUIKitControls.stackView()
        .byAxis(.horizontal)
        .byAlignment(.fill)
        .byHidden(true)
        .byAccessibilityIdentifier("jobs.asyncUIKit.moments.actions")
        .byAddArrangedSubview(likeButton)
        .byAddArrangedSubview(actionDividerColumn)
        .byAddArrangedSubview(commentButton)
    private lazy var gallery = JobsAsyncMediaGridView()
        .byEditing(false)
        .byHidden(true)

    private lazy var header = JobsAsyncUIKitControls.stackView()
        .byAxis(.horizontal)
        .byAlignment(.center)
        .bySpacing(10)
        .byAddArrangedSubview(avatarLabel)
        .byAddArrangedSubview(authorLabel)
    private lazy var footer = JobsAsyncUIKitControls.view()
        .byMakeConstraints { make in
            make.height.equalTo(44)
        }
    private lazy var card = JobsAsyncUIKitControls.stackView()
        .byAxis(.vertical)
        .bySpacing(9)
        .byAddArrangedSubview(header)
        .byAddArrangedSubview(bodyContainer)
        .byAddArrangedSubview(gallery)
        .byAddArrangedSubview(footer)
        .byAddArrangedSubview(commentsLabel)

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        mount()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        mount()
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        canMeasure = false
        measuredWidth = nil
        onMeasuredHeightChange = nil
        bodyPost = nil
        bodyLayoutTask?.cancel()
        JobsThemeCenter.shared.unbind(bodyView, slot: "asyncDemo.momentBody")
        bodyView.prepareForReuse()
        expandButton.byHidden(true)
        avatarLabel.byText(nil)
        gallery.byItems([])
            .byPresenter(nil)
            .byHidden(true)
        setActionsVisible(false)
        onExpand = nil
        onLike = nil
        onComment = nil
        onMore = nil
    }

    func stopPreparing() {
        canMeasure = false
        measuredWidth = nil
        bodyLayoutTask?.cancel()
        bodyView.cancelRendering()
    }

    func resumePreparing() {
        canMeasure = true
        measuredWidth = nil
        setNeedsLayout()
        bodyView.setNeedsAsyncRender()
    }

    func configure(_ post: AsyncMomentPost,
                   presenter: UIViewController,
                   onExpand: @escaping () -> Void,
                   onLike: @escaping () -> Void,
                   onComment: @escaping () -> Void,
                   onMore: @escaping (JobsAsyncUIKitMomentCell) -> Void,
                   onMeasuredHeightChange: @escaping () -> Void) {
        self.onExpand = onExpand
        self.onLike = onLike
        self.onComment = onComment
        self.onMore = onMore
        self.onMeasuredHeightChange = onMeasuredHeightChange
        canMeasure = true
        let initials = JobsAvatarInitials.text(for: post.author)
        avatarLabel.byText(initials)
            .byBackgroundColor(JobsAvatarInitials.backgroundColor(for: post.author))
            .byAccessibilityLabel(initials)
            .byAccessibilityIdentifier("jobs.asyncUIKit.moments.avatar.\(post.id)")
        authorLabel.byText(post.author)
        timeLabel.byText(post.time)
            .byAccessibilityIdentifier("jobs.asyncUIKit.moments.time.\(post.id)")
        bodyView.byAccessibilityIdentifier("jobs.asyncUIKit.moments.text.\(post.id)")
        expandButton.byAccessibilityIdentifier("jobs.asyncUIKit.moments.expand.\(post.id)")
        updateSocialState(post)
        configureBody(post)
        gallery.byAccessibilityPrefix("jobs.asyncUIKit.moments.media.\(post.id)")
            .byPresenter(presenter)
            .byItems(AsyncMomentsContent.gridItems(post.media))
            .byHidden(post.media.isEmpty)
    }

    func updateSocialState(_ post: AsyncMomentPost) {
        let actionTitle = post.liked ? "取消" : "点赞"
        let likeTitle = post.likes > 0 ? "\(actionTitle) \(post.likes)" : actionTitle
        moreButton.byAccessibilityIdentifier("jobs.asyncUIKit.moments.more.\(post.id)")
        likeButton.byConfiguration(actionConfiguration(
            title: likeTitle,
            image: post.liked ? Self.filledHeart : Self.outlinedHeart
        ))
        .byAccessibilityLabel(likeTitle)
        commentsLabel.byText(post.comments.joined(separator: "\n"))
            .byHidden(post.comments.isEmpty)
    }

    var showsActions: Bool {
        return !actionStrip.isHidden
    }

    func actionsContain(_ touch: UITouch) -> Bool {
        return showsActions && actionStrip.bounds.contains(touch.location(in: actionStrip))
    }

    func moreButtonContains(_ touch: UITouch) -> Bool {
        return moreButton.bounds.contains(touch.location(in: moreButton))
    }

    func setActionsVisible(_ visible: Bool) {
        guard showsActions != visible else {
            return
        }
        actionStrip.byHidden(!visible)
        footer.accessibilityElements = visible
            ? [timeLabel,
               likeButton,
               commentButton,
               moreButton]
            : [timeLabel,
               moreButton]
        UIAccessibility.post(notification: .layoutChanged, argument: visible ? likeButton : moreButton)
    }

    private func actionConfiguration(title: String, image: UIImage?) -> UIButton.Configuration {
        var appearance = UIButton.Configuration.plain()
            .byTitle(title)
            .byImage(image)
            .byImagePadding(5)
            .byBaseForegroundColor(UIColor.label)
        appearance.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 10, bottom: 0, trailing: 10)
        return appearance
    }

    func configureBody(_ post: AsyncMomentPost) {
        bodyLayoutTask?.cancel()
        measuredWidth = nil
        let hasBody = !post.body.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        bodyContainer.byHidden(!hasBody)
        guard hasBody else {
            bodyPost = nil
            JobsThemeCenter.shared.unbind(bodyView, slot: "asyncDemo.momentBody")
            bodyView.byContent(nil)
            expandButton.byHidden(true)
            updateBodyHeight(0)
            return
        }
        bodyPost = post
        if currentBodyHeight == 0 {
            updateBodyHeight(64)
        }
        setNeedsLayout()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        let width = bodyContainer.bounds.width
        guard canMeasure, width > 0, measuredWidth != width, let post = bodyPost else {
            return
        }
        bodyLayoutTask?.cancel()
        measuredWidth = width
        let font = UIFontMetrics(forTextStyle: .body)
            .scaledFont(for: JobsFont.systemFont(ofSize: 16), compatibleWith: traitCollection)
        let layoutFont = JobsAsyncUIKitMomentBodyLayout.Font(value: font as CTFont)
        let text = post.body
        let expanded = post.expanded
        let computation = Task.detached(priority: .userInitiated) {
            JobsAsyncUIKitMomentBodyLayout.make(text: text, font: layoutFont, width: width, expanded: expanded)
        }
        bodyLayoutTask = Task { [weak self] in
            let layout = await withTaskCancellationHandler {
                await computation.value
            } onCancel: {
                computation.cancel()
            }
            guard let self, !Task.isCancelled else {
                return
            }
            applyBodyLayout(layout, font: font)
        }
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        guard previousTraitCollection?.preferredContentSizeCategory != traitCollection.preferredContentSizeCategory else {
            return
        }
        measuredWidth = nil
        setNeedsLayout()
    }

    private func updateBodyHeight(_ height: CGFloat) {
        currentBodyHeight = height
        bodyHeight?.update(offset: height)
    }

    private func applyBodyLayout(_ layout: JobsAsyncUIKitMomentBodyLayout, font: UIFont) {
        if let frame = layout.actionFrame, let action = layout.actionText {
            expandButton.byFrame(frame.insetBy(dx: -4, dy: -4))
                .byAccessibilityLabel(action)
                .byHidden(false)
        } else {
            expandButton.byHidden(true)
        }
        JobsAsyncUIKitDemoAppearance.bind(bodyView, slot: "asyncDemo.momentBody") { view, center in
            let text = NSMutableAttributedString(string: layout.text)
            if let action = layout.actionText {
                let range = NSRange(location: text.length - action.utf16.count, length: action.utf16.count)
                text.addAttribute(.foregroundColor, value: JobsCor.link, range: range)
            }
            view.byContent(.text(.init(text: layout.text,
                                       attributedText: text,
                                       font: font,
                                       color: center.resolvedColor(.textPrimary),
                                       alignment: .left,
                                       lineBreakMode: .byCharWrapping,
                                       adjustsFontForContentSizeCategory: false)))
        }
        if abs(currentBodyHeight - layout.height) > 0.5 {
            updateBodyHeight(layout.height)
            onMeasuredHeightChange?()
        }
    }

    private func mount() {
        bySelectionStyle(.none)
            .byBackgroundColor(JobsCor.secondarySystemBackground)
        card.byAddTo(contentView) { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 14, left: 19, bottom: 17, right: 19))
        }
        timeLabel.byAddTo(footer) { make in
            make.leading.centerY.equalToSuperview()
        }
        moreButton.byAddTo(footer) { make in
            make.trailing.centerY.equalToSuperview()
        }
        footer.accessibilityElements = [timeLabel,
                                        moreButton]
        actionStrip.byAddTo(footer) { make in
            make.top.bottom.equalTo(self.moreButton)
            make.trailing.equalTo(self.moreButton.snp.leading).offset(-6)
            make.leading.greaterThanOrEqualTo(self.timeLabel.snp.trailing).offset(4)
            make.width.equalTo(212).priority(999)
        }
        actionBackdrop.byAddTo(actionStrip) { make in
            make.leading.trailing.centerY.equalToSuperview()
            make.height.equalTo(36)
        }
        actionStrip.bySendToBack(actionBackdrop)
        actionDivider.byAddTo(actionDividerColumn) { make in
            make.leading.trailing.centerY.equalToSuperview()
            make.height.equalTo(20)
        }
        likeButton.snp.makeConstraints { make in
            make.width.equalTo(commentButton)
        }
        bodyView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        bodyContainer.snp.makeConstraints { make in
            bodyHeight = make.height.equalTo(64).priority(.high).constraint
        }
    }

    private func makeLabel(style: UIFont.TextStyle, color: UIColor) -> UILabel {
        JobsAsyncUIKitControls.label()
            .byFont(JobsFont.preferredFont(forTextStyle: style))
            .byTextColor(color)
            .byNumberOfLines(0)
            .byAdjustsFontForContentSizeCategory()
    }

    private static let actionIcon = UIImage.SymbolConfiguration(pointSize: 14)

    private static let filledHeart = "heart.fill".sysImg(actionIcon)
        .withTintColor(JobsCor.systemRed, renderingMode: .alwaysOriginal)

    private static let outlinedHeart: UIImage = {
        let border = "heart".sysImg(actionIcon)
            .withTintColor(JobsCor.systemRed, renderingMode: .alwaysOriginal)
        let fill = filledHeart.withTintColor(JobsCor.white, renderingMode: .alwaysOriginal)
        return UIGraphicsImageRenderer(size: border.size).image { _ in
            let rect = CGRect(origin: .zero, size: border.size)
            fill.draw(in: rect)
            border.draw(in: rect)
        }.withRenderingMode(.alwaysOriginal)
    }()
}
