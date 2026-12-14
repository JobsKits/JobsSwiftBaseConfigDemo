//
//  JobsSwiftLinkageMenuView.swift
//  JobsSwiftLinkageMenuView
//
//  Created by Jobs on 2026年6月27日，星期六.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
#endif
import JobsSwiftBaseDefines  // 基础常量与系统工具

public struct JobsSwiftLinkageMenuItem {

    public var title: String
    public var image: UIImage?
    public var selectedImage: UIImage?

    public init(title: String,
                image: UIImage? = nil,
                selectedImage: UIImage? = nil) {
        self.title = title
        self.image = image
        self.selectedImage = selectedImage
    }
}

public struct JobsSwiftLinkageMenuPayload {

    public let index: Int
    public let item: JobsSwiftLinkageMenuItem
    public let contentView: UIView?
}

public final class JobsSwiftLinkageMenuViewConfig {

    public var menuWidth: CGFloat = 0
    public var contentWidth: CGFloat = 0
    public var menuRatio: CGFloat = 0
    public var minimumMenuWidth: CGFloat = 0
    public var lineWidth: CGFloat = 1
    public var indicatorWidth: CGFloat = 4
    public var indicatorHeight: CGFloat = 42
    public var animationDuration: TimeInterval = 0.22
    public var defaultMenuItemHeight: CGFloat = 72
    public var fitsMenuTitleHeight = false
    public var menuItemHeights: [CGFloat] = []
    public var menuItemHeightMap: [Int: CGFloat] = [:]
    public var clearsContentWhenMissing = true
    public var menuBackgroundColor: UIColor = UIColor(gray: 0.96 * 255)
    public var contentBackgroundColor: UIColor = JobsCor.white
    public var lineColor: UIColor = UIColor(gray: 0.86 * 255)
    public var normalTintColor: UIColor = JobsCor.gray
    public var selectedTintColor: UIColor = UIColor(r: 255,
                                                    g: 0.55 * 255,
                                                    b: 0)
    public var selectedBackgroundColor: UIColor = UIColor(r: 255,
                                                          g: 0.55 * 255,
                                                          b: 0,
                                                          a: 0.18)
    public var noContentClickBlock: ((JobsSwiftLinkageMenuPayload) -> Void)?
    public var reloadBlock: (() -> Void)?
    public var menuClickBlock: ((JobsSwiftLinkageMenuPayload) -> Void)?

    public init() {}

    public func itemHeight(at index: Int) -> CGFloat {
        if let value = menuItemHeightMap[index], value.isFinite, value > 0 {
            return min(value,
                       10_000)
        }
        if menuItemHeights.indices.contains(index), menuItemHeights[index].isFinite, menuItemHeights[index] > 0 {
            return min(menuItemHeights[index],
                       10_000)
        }
        return defaultMenuItemHeight.isFinite && defaultMenuItemHeight > 0 ? min(defaultMenuItemHeight,
                                                                                 10_000) : 56
    }
}

private final class JobsSwiftLinkageMenuButton: UIControl {

    private let imageView = UIImageView.jobsMake { _ in }
    private let titleLabel = UILabel.jobsMake { _ in }
    private var item = JobsSwiftLinkageMenuItem(title: "")
    private var fitsTitleHeight = false
    private var normalTintColor: UIColor = JobsCor.secondaryLabel
    private var selectedTintColor: UIColor = JobsCor.systemOrange
    private var selectedBackgroundColor: UIColor = JobsCor.clear

    override var isSelected: Bool {
        didSet {
            applyState()
        }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        clipsToBounds = true
        isAccessibilityElement = true
        imageView.byContentMode(.scaleAspectFit)
        titleLabel
            .byTextAlignment(.center)
            .byFont(JobsFont.preferredFont(forTextStyle: .footnote))
            .byAdjustsFontForContentSizeCategory()
            .byNumberOfLines(0)
            .byLineBreakMode(.byWordWrapping)
        imageView.byAddTo(self)
        titleLabel.byAddTo(self)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func render(item: JobsSwiftLinkageMenuItem,
                normalTintColor: UIColor,
                selectedTintColor: UIColor,
                selectedBackgroundColor: UIColor,
                fitsTitleHeight: Bool) {
        self.item = item
        self.normalTintColor = normalTintColor
        self.selectedTintColor = selectedTintColor
        self.selectedBackgroundColor = selectedBackgroundColor
        self.fitsTitleHeight = fitsTitleHeight
        titleLabel
            .byFont(fitsTitleHeight ? JobsFont.preferredFont(forTextStyle: .footnote)
                : JobsFont.systemFont(ofSize: 12, weight: .medium))
            .byAdjustsFontForContentSizeCategory(fitsTitleHeight)
            .byNumberOfLines(fitsTitleHeight ? 0 : 2)
            .byLineBreakMode(fitsTitleHeight ? .byWordWrapping : .byTruncatingTail)
            .byText(item.title)
        byAccessibilityLabel(item.title)
        applyState()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        byCornerRadius(min(10,
                           bounds.height / 8))
        let imageSide: CGFloat = fitsTitleHeight ? 24 : min(28, max(20, bounds.height * 0.34))
        imageView.byFrame(CGRect(x: (bounds.width - imageSide) / 2,
                                 y: fitsTitleHeight ? 10 : max(8, bounds.height * 0.18 - imageSide / 2),
                                 width: imageSide,
                                 height: imageSide))
        titleLabel.byFrame(CGRect(x: 8,
                                  y: imageView.frame.maxY + 5,
                                  width: max(0,
                                             bounds.width - 16),
                                  height: max(fitsTitleHeight ? 0 : 18,
                                              bounds.height - imageView.frame.maxY - 13)))
    }

    func minimumHeight(forWidth width: CGFloat) -> CGFloat {
        let fitting = titleLabel.sizeThatFits(CGSize(width: max(1, width - 16),
                                                     height: CGFloat.greatestFiniteMagnitude))
        return ceil(fitting.height) + 47
    }

    private func applyState() {
        accessibilityTraits = isSelected ? [.button, .selected] : [.button]
        let tint = isSelected ? selectedTintColor : normalTintColor
        self.byBackgroundColor(isSelected ? selectedBackgroundColor : JobsCor.clear)
        titleLabel.byTextColor(tint)
        imageView.byTintColor(tint)
        let image = isSelected ? (item.selectedImage ?? item.image) : item.image
        imageView.byImage(image?.withRenderingMode(.alwaysTemplate))
    }
}

public final class JobsSwiftLinkageMenuView: UIView {

    public private(set) var menuItems: [JobsSwiftLinkageMenuItem]
    public private(set) var contentViews: [UIView?]
    public var config: JobsSwiftLinkageMenuViewConfig {
        didSet {
            applyConfig()
            setNeedsLayout()
            selectMenu(at: selectedIndex,
                       animated: false)
        }
    }
    public private(set) var selectedIndex: Int = 0
    public let menuScrollView = UIScrollView.jobsMake { _ in }
    public let contentContainerView = UIView.jobsMake { _ in }
    private let lineView = UIView.jobsMake { _ in }
    private let indicatorView = UIView.jobsMake { _ in }
    private var buttons: [JobsSwiftLinkageMenuButton] = []

    public init(menuItems: [JobsSwiftLinkageMenuItem],
                contentViews: [UIView?],
                config: JobsSwiftLinkageMenuViewConfig = JobsSwiftLinkageMenuViewConfig()) {
        self.menuItems = menuItems
        self.contentViews = contentViews
        self.config = config
        super.init(frame: .zero)
        setup()
        reload(menuItems: menuItems,
               contentViews: contentViews)
    }

    public required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    public override func layoutSubviews() {
        super.layoutSubviews()
        let lineWidth = max(0,
                            config.lineWidth)
        let menuWidth = resolvedMenuWidth()
        menuScrollView.byFrame(CGRect(x: 0,
                                      y: 0,
                                      width: menuWidth,
                                      height: bounds.height))
        lineView.byFrame(CGRect(x: menuWidth,
                                y: 0,
                                width: lineWidth,
                                height: bounds.height))
        contentContainerView.byFrame(CGRect(x: menuWidth + lineWidth,
                                            y: 0,
                                            width: max(0,
                                                       bounds.width - menuWidth - lineWidth),
                                            height: bounds.height))
        layoutButtons(menuWidth: menuWidth)
        contentContainerView.subviews.forEach {
            $0.byFrame(contentContainerView.bounds)
        }
    }

    public func reload(menuItems: [JobsSwiftLinkageMenuItem],
                       contentViews: [UIView?]) {
        self.menuItems = menuItems
        self.contentViews = contentViews
        buttons.forEach {
            $0.removeFromSuperview()
        }
        buttons.removeAll()
        for (index, item) in menuItems.enumerated() {
            let button = JobsSwiftLinkageMenuButton()
            button.byTag(index)
            button.render(item: item,
                          normalTintColor: config.normalTintColor,
                          selectedTintColor: config.selectedTintColor,
                          selectedBackgroundColor: config.selectedBackgroundColor,
                          fitsTitleHeight: config.fitsMenuTitleHeight)
            button.byAddTarget(self,
                               action: #selector(menuButtonTapped(_:)),
                               for: .touchUpInside)
            buttons.append(button)
            button.byAddTo(menuScrollView)
        }
        selectedIndex = min(selectedIndex,
                            max(0,
                                menuItems.count - 1))
        setNeedsLayout()
        if window != nil {
            layoutIfNeeded()
        }
        selectMenu(at: selectedIndex,
                   animated: false)
    }

    public func selectMenu(at index: Int,
                           animated: Bool) {
        guard menuItems.indices.contains(index) else {
            contentContainerView.subviews.forEach {
                $0.removeFromSuperview()
            }
            indicatorView.byHidden(true)
            showEmptyContent()
            return
        }
        indicatorView.byHidden(false)
        selectedIndex = index
        let contentView = contentViews.indices.contains(index) ? contentViews[index] : nil
        let payload = JobsSwiftLinkageMenuPayload(index: index,
                                                  item: menuItems[index],
                                                  contentView: contentView)
        buttons.enumerated().forEach { offset, button in
            button.bySelected(offset == index)
        }
        moveIndicator(to: index,
                      animated: animated)
        if let contentView {
            showContentView(contentView)
        } else {
            if config.clearsContentWhenMissing {
                contentContainerView.subviews.forEach {
                    $0.removeFromSuperview()
                }
                showEmptyContent()
            }
            config.noContentClickBlock?(payload)
        }
        config.menuClickBlock?(payload)
    }

    private func setup() {
        clipsToBounds = true
        menuScrollView
            .byScrollsToTop(false)
            .byShowsVerticalScrollIndicator(false)
            .byAddTo(self)
        lineView.byAddTo(self)
        contentContainerView.byAddTo(self)
        indicatorView.byAddTo(menuScrollView)
        applyConfig()
    }

    /// Updates colors without changing the selected item or calling its callbacks.
    public func refreshAppearance() {
        applyConfig()
    }

    private func applyConfig() {
        menuScrollView.byBackgroundColor(config.menuBackgroundColor)
        contentContainerView.byBackgroundColor(config.contentBackgroundColor)
        lineView.byBackgroundColor(config.lineColor)
        indicatorView
            .byBackgroundColor(config.selectedTintColor)
            .byCornerRadius(max(1,
                                config.indicatorWidth / 2))
        for (index, button) in buttons.enumerated() {
            button.render(item: menuItems[index],
                          normalTintColor: config.normalTintColor,
                          selectedTintColor: config.selectedTintColor,
                          selectedBackgroundColor: config.selectedBackgroundColor,
                          fitsTitleHeight: config.fitsMenuTitleHeight)
        }
    }

    private func resolvedMenuWidth() -> CGFloat {
        let availableWidth = max(0, bounds.width - max(0, config.lineWidth))
        let preferredWidth: CGFloat
        if config.menuWidth > 0 {
            preferredWidth = config.menuWidth
        } else if config.contentWidth > 0, availableWidth > config.contentWidth {
            preferredWidth = availableWidth - config.contentWidth
        } else if config.menuRatio > 0, config.menuRatio < 1 {
            preferredWidth = floor(bounds.width * config.menuRatio)
        } else {
            preferredWidth = 96
        }
        return min(availableWidth, max(config.minimumMenuWidth, preferredWidth))
    }

    private func layoutButtons(menuWidth: CGFloat) {
        var y: CGFloat = 0
        for (index, button) in buttons.enumerated() {
            let configuredHeight = config.itemHeight(at: index)
            let height = config.fitsMenuTitleHeight ? max(configuredHeight, button.minimumHeight(forWidth: menuWidth))
                : configuredHeight
            button.byFrame(CGRect(x: 0,
                                  y: y,
                                  width: menuWidth,
                                  height: height))
            y += height
        }
        menuScrollView.byContentSize(CGSize(width: menuWidth, height: y))
        moveIndicator(to: selectedIndex,
                      animated: false)
    }

    private func moveIndicator(to index: Int,
                               animated: Bool) {
        guard buttons.indices.contains(index) else {
            return
        }
        let button = buttons[index]
        let frame = CGRect(x: 0,
                           y: button.frame.midY - config.indicatorHeight / 2,
                           width: config.indicatorWidth,
                           height: min(config.indicatorHeight,
                                       button.bounds.height))
        let changes: () -> Void = {
            _ = self.indicatorView.byFrame(frame)
        }
        animated ? UIView.jobsAnimate(config.animationDuration,
                                      animations: changes) : changes()
        menuScrollView.scrollRectToVisible(button.frame.insetBy(dx: 0,
                                                                dy: -12),
                                           animated: animated)
    }

    private func showEmptyContent() {
        JobsEmptyAuto.Config.defaultProvider()
            .onTap { [weak self] _ in
                self?.config.reloadBlock?()
            }
            .byFrame(contentContainerView.bounds)
            .byAutoresizingMask([.flexibleWidth, .flexibleHeight])
            .byAddTo(contentContainerView)
    }

    private func showContentView(_ contentView: UIView) {
        contentContainerView.subviews.forEach {
            $0.removeFromSuperview()
        }
        contentView
            .byFrame(contentContainerView.bounds)
            .byAutoresizingMask([.flexibleWidth, .flexibleHeight])
            .byAddTo(contentContainerView)
    }

    @objc private func menuButtonTapped(_ sender: JobsSwiftLinkageMenuButton) {
        selectMenu(at: sender.tag,
                   animated: true)
    }
}
