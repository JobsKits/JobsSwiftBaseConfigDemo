//
//  UIViewController+GKNavigationBarSwift.swift
//  JobsByUIKit
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
#if canImport(SnapKit)
import SnapKit               // 自动布局约束
#endif
import Jobsl10n              // 界面本地化
import JobsScale             // 界面尺寸与字号适配
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsSwiftBaseDefines  // 基础常量与系统工具

#if canImport(GKNavigationBarSwift)
import GKNavigationBarSwift  // 自定义导航栏与页面转场

private let jobsDemoThemeButtonTag = 0x4A54484D
private var jobsDemoThemeButtonAssociatedKey: UInt8 = 0
private var jobsDemoThemeBarButtonItemAssociatedKey: UInt8 = 0
private var jobsDemoBusinessButtonsAssociatedKey: UInt8 = 0
private var jobsDemoActionMenuOverlayAssociatedKey: UInt8 = 0

extension UIViewController {

    /// “系统导航栏@富文本标题”仅用于独立演示系统导航栏，其余 Demo 子页面统一使用 Jobs/GK 导航栏。
    private var jobsIsSystemNavigationBarDemo: Bool {
        let className = NSStringFromClass(type(of: self))
        return className == "JobsNavigationDemoVC" || className.hasSuffix(".JobsNavigationDemoVC")
    }
    /// DemoVC 与 Demo 根列表推进的导航子页面，统一展示全局主题切换入口。
    private var jobsIsStandaloneDemoPage: Bool {
        if self is UIAlertController {
            return false
        }
        let className = NSStringFromClass(type(of: self))
            .split(separator: ".")
            .last
            .map(String.init) ?? ""
        // 设置页在正文提供主题切换，导航栏无需再注入快捷入口。
        if className == "RootListSettingsVC" {
            return false
        }
        if className.hasSuffix("DemoVC") {
            return true
        }
        func isDemoRoot(_ viewController: UIViewController?) -> Bool {
            guard let viewController else {
                return false
            }
            return NSStringFromClass(type(of: viewController))
                .split(separator: ".")
                .last
                .map(String.init) == "RootListVC"
        }
        if let rootViewController = navigationController?.viewControllers.first,
           rootViewController !== self,
           isDemoRoot(rootViewController) {
            return true
        }
        var presenter = presentingViewController ?? navigationController?.presentingViewController
        while let currentPresenter = presenter {
            if isDemoRoot(currentPresenter) ||
                isDemoRoot(currentPresenter.navigationController?.viewControllers.first) {
                return true
            }
            let nextPresenter = currentPresenter.presentingViewController ??
                currentPresenter.navigationController?.presentingViewController
            if nextPresenter === currentPresenter {
                break
            }
            presenter = nextPresenter
        }
        return false
    }
    /// 每个 Demo 子页面只创建并持有一个全局主题按钮。
    private var jobsDemoThemeButton: UIButton {
        if let button = objc_getAssociatedObject(self,
                                                 &jobsDemoThemeButtonAssociatedKey) as? UIButton {
            return button
        }
        let button = UIButton.custom()
            .byTag(jobsDemoThemeButtonTag)
            .byTintColor(JobsCor.label)
            .byClearConfigurationBackground()
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                jobsShowDemoActionMenu(jobsDemoActionMenuOverlay == nil)
            }
        objc_setAssociatedObject(self,
                                 &jobsDemoThemeButtonAssociatedKey,
                                 button,
                                 .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        jobsUpdateDemoTriggerPresentation()
        return button
    }
    /// 主题按钮对应的 BarButtonItem 与控制器同生命周期，避免重复插入。
    private var jobsDemoThemeBarButtonItem: UIBarButtonItem {
        if let item = objc_getAssociatedObject(self,
                                               &jobsDemoThemeBarButtonItemAssociatedKey) as? UIBarButtonItem {
            return item
        }
        let item = makeJobsNavigationControlItem(jobsDemoThemeButton)
        objc_setAssociatedObject(self,
                                 &jobsDemoThemeBarButtonItemAssociatedKey,
                                 item,
                                 .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        return item
    }

    private func makeJobsNavigationControlItem(_ button: UIButton) -> UIBarButtonItem {
        let item = UIBarButtonItem.make(customView: button)
        #if os(iOS)
        if #available(iOS 26.0, *) {
            // UIKit 的共享玻璃在自定义按钮背景之外独立绘制。
            item.hidesSharedBackground = true
        }
        #endif
        return item
    }
    /// 页面业务按钮不再并排占用导航栏，统一由主题入口下拉列表承载。
    private var jobsDemoBusinessButtons: [UIButton] {
        get {
            objc_getAssociatedObject(self,
                                     &jobsDemoBusinessButtonsAssociatedKey) as? [UIButton] ?? []
        }
        set {
            objc_setAssociatedObject(self,
                                     &jobsDemoBusinessButtonsAssociatedKey,
                                     newValue,
                                     .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            jobsUpdateDemoTriggerPresentation()
        }
    }
    /// 下拉列表遮罩与控制器同生命周期；移除后释放，避免遮挡页面交互。
    private var jobsDemoActionMenuOverlay: UIView? {
        get {
            objc_getAssociatedObject(self,
                                     &jobsDemoActionMenuOverlayAssociatedKey) as? UIView
        }
        set {
            objc_setAssociatedObject(self,
                                     &jobsDemoActionMenuOverlayAssociatedKey,
                                     newValue,
                                     .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            jobsUpdateDemoTriggerPresentation()
        }
    }
    /// 按钮前景图和无障碍文案始终描述下一次点击会执行的真实动作。
    private func jobsUpdateDemoTriggerPresentation() {
        guard let button = objc_getAssociatedObject(self,
                                                    &jobsDemoThemeButtonAssociatedKey) as? UIButton else {
            return
        }
        let expanded = jobsDemoActionMenuOverlay != nil
        let symbol = expanded ? "ellipsis.circle.fill" : "ellipsis.circle"
        JobsThemeCenter.shared.bind(button,
                                    slot: "JobsByUIKit.themeButton.presentation") { object, center in
            guard let trigger = object as? UIButton else {
                return
            }
            let foreground = center.resolvedColor(.textPrimary)
            trigger
                .byTintColor(foreground)
                .byImage(symbol.sysImg.withTintColor(foreground,
                                                    renderingMode: .alwaysOriginal),
                         for: .normal)
        }
        let label = expanded ? "收起主题与页面操作".tr : "展开主题与页面操作".tr
        TRBind.bind(button,
                    translated: label,
                    slot: "JobsByUIKit.themeButton.accessibilityLabel") { trigger, text in
            trigger.accessibilityLabel = text
        }
    }
    /// 仅绑定 GK 导航栏背景色和标题色；主题切换不遍历 Scene，也不改布局层级。
    private func jobsBindGKNavigationTheme() {
        JobsThemeCenter.shared.bind(self,
                                    slot: "JobsByUIKit.GKNavigationBar.colors") { object, center in
            guard let viewController = object as? UIViewController else {
                return
            }
            viewController.gk_navBackgroundColor = center.resolvedColor(.backgroundPrimary)
            viewController.gk_navTitleColor = center.resolvedColor(.textPrimary)
            if viewController.gk_navTitleView == nil {
                viewController.gk_navTitleFont = JobsFont.systemFont(ofSize: 17,
                                                                   weight: .semibold)
            }
        }
    }
    /// 系统导航栏 Demo 同样只更新背景色和文字色。
    private func jobsBindSystemNavigationTheme() {
        guard let navigationBar = navigationController?.navigationBar else {
            return
        }
        JobsThemeCenter.shared.bind(navigationBar,
                                    slot: "JobsByUIKit.UINavigationBar.colors") { object, center in
            guard let navigationBar = object as? UINavigationBar else {
                return
            }
            let backgroundColor = center.resolvedColor(.backgroundPrimary)
            let textColor = center.resolvedColor(.textPrimary)
            navigationBar.byBarTintColor(backgroundColor)
            navigationBar.tintColor = textColor
            var titleAttributes = navigationBar.titleTextAttributes ?? [:]
            titleAttributes[.foregroundColor] = textColor
            navigationBar.byTitleTextAttributes(titleAttributes)
            if #available(iOS 13.0, tvOS 13.0, *) {
                let appearances = [navigationBar.standardAppearance,
                                   navigationBar.scrollEdgeAppearance,
                                   navigationBar.compactAppearance].compactMap {
                    $0
                }
                appearances.forEach {
                    $0.backgroundColor = backgroundColor
                    $0.titleTextAttributes[.foregroundColor] = textColor
                }
            }
        }
    }
    /// 为导航栈和模态子页面补齐 Jobs/GK 导航栏、导航标题与 Jobs 返回按钮。
    @discardableResult
    public func jobsEnsureNavigationDefaults() -> Self {
        let isNavigationChild = navigationController?.viewControllers
            .dropFirst()
            .contains(where: {
                $0 === self
            }) ?? false
        let isPresentedPage = presentingViewController != nil ||
            (navigationController?.viewControllers.first === self && navigationController?.presentingViewController != nil)
        guard isNavigationChild || isPresentedPage else {
            return self
        }

        if jobsIsSystemNavigationBarDemo {
            jobsLocalizeSystemBackButton()
            jobsBindSystemNavigationTheme()
            navigationController?
                .byNavBarHidden(false)
                .navigationBar
                .byHidden(false)
            jobsEnsureDemoThemeButton()
            return self
        }

        jobsBindGKNavigationTheme()
        gk_navBackgroundImage = nil
        if gk_navTitle?.isEmpty != false, gk_navTitleView == nil {
            if let titleView = navigationItem.titleView {
                gk_navTitleView = titleView
            } else {
                let defaultTitle = [title,
                                    navigationItem.title]
                    .compactMap {
                        $0?.trimmingCharacters(in: .whitespacesAndNewlines)
                    }
                    .first(where: {
                        !$0.isEmpty
                    }) ?? String(describing: type(of: self))
                tr_setGKNavTitle(defaultTitle)
            }
        }
        if gk_navRightBarButtonItem == nil, gk_navRightBarButtonItems?.isEmpty != false {
            if let rightItems = navigationItem.rightBarButtonItems, !rightItems.isEmpty {
                gk_navRightBarButtonItems = rightItems
            } else if let rightItem = navigationItem.rightBarButtonItem {
                gk_navRightBarButtonItem = rightItem
            }
        }
        jobsEnsureDemoThemeButton()
        jobsEnsureNavigationBackButton()
        byGKNavBarHidden(false)
        return self
    }
    private func jobsLocalizeSystemBackButton() {
        guard let stack = navigationController?.viewControllers,
              let index = stack.firstIndex(where: { $0 === self }),
              index > 0 else {
            return
        }
        TRBind.bind(stack[index - 1].navigationItem,
                    translated: "返回".tr,
                    slot: "JobsByUIKit.UINavigationItem.backTitle") { item, text in
            if let backItem = item.backBarButtonItem {
                backItem.title = text
            } else if #available(iOS 14.0, *) {
                item.backButtonTitle = text
            }
        }
    }

    /// 为导航栈子页面或模态子页面补齐默认返回按钮；已有自定义左按钮时不覆盖。
    @discardableResult
    public func jobsEnsureNavigationBackButton() -> Self {
        let isNavigationChild = navigationController?.viewControllers
            .dropFirst()
            .contains(where: {
                $0 === self
            }) ?? false
        let isPresentedPage = presentingViewController != nil ||
            (navigationController?.viewControllers.first === self && navigationController?.presentingViewController != nil)
        guard isNavigationChild || isPresentedPage,
              gk_navLeftBarButtonItem == nil,
              gk_navLeftBarButtonItems?.isEmpty != false else {
            return self
        }
        gk_navLeftBarButtonItem = makeJobsNavigationControlItem(makeDefaultBackButton())
        return self
    }
    /// 统一配置 GKNav
    /// - Parameters:
    ///   - title: JobsText（支持纯文本/富文本，这里取 rawString 写到 gk_navTitle）
    ///   - leftButton: 左侧按钮（UIButton）。nil → 使用默认“< 返回”
    ///   - rightButtons: 页面业务动作组；Demo 页会收进主题入口下拉列表。nil 或空 → 不创建
    public func jobsSetupGKNav(title: JobsText,
                               leftButton: UIButton? = nil,
                               rightButtons: [UIButton]? = nil) {
        jobsBindGKNavigationTheme()
        gk_navTitle = title.asString
        // 避免上游用 JobsText("xxx".tr) 这种写法时 marker 串台
        TRBind.consumeMarkerIfNeeded()
        gk_navLeftBarButtonItem = leftButton.map { UIBarButtonItem.make(customView: $0) }
            ?? makeJobsNavigationControlItem(makeDefaultBackButton())
        if let items = rightButtons, !items.isEmpty {
            items.forEach {
                jobs_prepareNavRightButtonIfNeeded($0)
            }
            /// 用UIStackView来解决各个子控件的相距问题，以及数据源倒序问题
            gk_navRightBarButtonItems = [UIBarButtonItem.make(customView: UIStackView(arrangedSubviews: items)
                .byAxis(.horizontal)
                .byAlignment(.center)
                .byDistribution(.fill)
                .bySpacing(0)
                .byTranslatesAutoresizingMaskIntoConstraints(NO)
                .byHeight(44.h))]
        } else {
            gk_navRightBarButtonItems = nil
        }
        jobsEnsureDemoThemeButton()
        _ = byGKNavBarHidden(false)
    }
    /// 统一配置 GKNav（支持直接传入 String，如 "标题".tr）
    /// - Note: 如果传入的是 ".tr" 的结果，会自动注册语言切换刷新
    public func jobsSetupGKNav(title: String,
                               leftButton: UIButton? = nil,
                               rightButtons: [UIButton]? = nil) {
        jobsBindGKNavigationTheme()
        // 让 GK 标题也具备自动刷新能力
        tr_setGKNavTitle(title)
        gk_navLeftBarButtonItem = leftButton.map { UIBarButtonItem.make(customView: $0) }
            ?? makeJobsNavigationControlItem(makeDefaultBackButton())
        if let items = rightButtons, !items.isEmpty {
            items.forEach {
                jobs_prepareNavRightButtonIfNeeded($0)
            }
            /// 用UIStackView来解决各个子控件的相距问题，以及数据源倒序问题
            gk_navRightBarButtonItems = [UIBarButtonItem.make(customView: UIStackView(arrangedSubviews: items)
                .byAxis(.horizontal)
                .byAlignment(.center)
                .byDistribution(.fill)
                .bySpacing(0)
                .byTranslatesAutoresizingMaskIntoConstraints(NO)
                .byHeight(44.h))]
        } else {
            gk_navRightBarButtonItems = nil
        }
        jobsEnsureDemoThemeButton()
        _ = byGKNavBarHidden(false)
    }
    /// GKNav 标题绑定：支持 ".tr" 自动刷新
    @discardableResult
    public func tr_setGKNavTitle(_ string: String) -> Self {
        TRBind.bind(self,
                    translated: string) { vc, text in
            vc.gk_navTitle = text
        }
        return self
    }
    // MARK: - rightButtons 默认 size 策略
    private func jobs_prepareNavRightButtonSizeIfNeeded(_ v: UIView) {
        #if canImport(SnapKit)
        if let closure = v.jobsAddConstraintsClosure {
            // 有自定义 closure：按它来（避免重复约束，用 remake）
            v.snp.remakeConstraints { make in
                closure(make)
            }
        } else {
            // 没有：给默认 44×44
            v.snp.remakeConstraints { make in
                make.size.equalTo(CGSize(width: 44, height: 44))
            }
        }
        #else
        // 没 SnapKit 就退化成 frame
        v.byFrame(CGRect(x: 0,
                         y: 0,
                         width: 44,
                         height: 44))
        #endif
    }
    /// 导航栏右侧按钮只保留前景内容，不展示配置态或旧系统背景色。
    private func jobs_prepareNavRightButtonIfNeeded(_ button: UIButton) {
        button.byClearConfigurationBackground()
        jobs_prepareNavRightButtonSizeIfNeeded(button)
    }
    /// 导航栏右侧只保留主题入口；页面业务动作合并进同入口下拉列表。
    private func jobsEnsureDemoThemeButton() {
        guard #available(iOS 13.0, tvOS 13.0, *),
              jobsIsStandaloneDemoPage else {
            return
        }
        let themeButton = jobsDemoThemeButton
        jobs_prepareNavRightButtonIfNeeded(themeButton)
        let themeItem = jobsDemoThemeBarButtonItem
        if jobsIsSystemNavigationBarDemo {
            let items = navigationItem.rightBarButtonItems ??
                navigationItem.rightBarButtonItem.map {
                [$0]
            } ?? []
            jobsUpdateDemoBusinessButtons(from: items,
                                          themeItem: themeItem)
            navigationItem.rightBarButtonItem = nil
            navigationItem.rightBarButtonItems = [themeItem]
            return
        }
        let items = gk_navRightBarButtonItems ??
            gk_navRightBarButtonItem.map {
            [$0]
        } ?? []
        jobsUpdateDemoBusinessButtons(from: items,
                                      themeItem: themeItem)
        gk_navRightBarButtonItem = nil
        gk_navRightBarButtonItems = [themeItem]
    }
    /// 重新配置导航栏时更新业务动作；仅重复注入主题按钮时保留已收集动作。
    private func jobsUpdateDemoBusinessButtons(from items: [UIBarButtonItem],
                                               themeItem: UIBarButtonItem) {
        let containsThemeItem = items.contains {
            $0 === themeItem
        }
        let businessItems = items.filter {
            $0 !== themeItem
        }
        guard !containsThemeItem || !businessItems.isEmpty else {
            return
        }
        jobsDemoBusinessButtons = businessItems.flatMap {
            jobsDemoBusinessButtons(from: $0)
        }
        jobsShowDemoActionMenu(false)
    }
    /// 将 Jobs 导航按钮、系统 BarButtonItem 和 StackView 按钮统一转成可触发源。
    private func jobsDemoBusinessButtons(from item: UIBarButtonItem) -> [UIButton] {
        if let customView = item.customView {
            return jobsDemoBusinessButtons(in: customView)
        }
        let sourceButton = UIButton.sys()
            .byTitle(item.title,
                     for: .normal)
            .byImage(item.image,
                     for: .normal)
        if #available(iOS 14.0, *), let primaryAction = item.primaryAction {
            sourceButton.addAction(primaryAction,
                                   for: .touchUpInside)
        } else if let action = item.action {
            sourceButton.onTap { [item] _ in
                UIApplication.shared.sendAction(action,
                                                to: item.target,
                                                from: item,
                                                for: nil)
            }
        }
        return [sourceButton]
    }
    /// StackView 只负责导航栏排版，菜单动作需要递归提取其中的真实按钮。
    private func jobsDemoBusinessButtons(in view: UIView) -> [UIButton] {
        if let button = view as? UIButton {
            return button.tag == jobsDemoThemeButtonTag ? [] : [button]
        }
        let subviews = (view as? UIStackView)?.arrangedSubviews ?? view.subviews
        return subviews.flatMap {
            jobsDemoBusinessButtons(in: $0)
        }
    }
    /// 使用与 Demo 总入口一致的 44pt 行高、210pt 宽度和导航栏下方定位。
    private func jobsShowDemoActionMenu(_ visible: Bool) {
        jobsDemoActionMenuOverlay?.byRemoveFromSuperview()
        jobsDemoActionMenuOverlay = nil
        guard visible else {
            return
        }
        let overlay = UIView()
            .byBackgroundColor(JobsCor.clear)
            .byAddTo(view) { [unowned self] make in
                if self.jobsIsSystemNavigationBarDemo {
                    make.edges.equalToSuperview()
                } else {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom)
                    make.left.right.bottom.equalToSuperview()
                }
            }
        let rowHeight: CGFloat = 44
        let rowCount = jobsDemoBusinessButtons.count + 3
        let menuContainer = UIScrollView.jobsMake { _ in }
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(8)
            .byClipsToBounds()
            .byAddTo(overlay) { make in
                make.top.equalToSuperview().offset(6)
                make.right.equalToSuperview().inset(12)
                make.left.greaterThanOrEqualToSuperview().offset(12)
                make.width.equalTo(210).priority(.high)
                make.height.equalTo(CGFloat(rowCount) * rowHeight).priority(.high)
                make.bottom.lessThanOrEqualTo(overlay.safeAreaLayoutGuide).inset(12)
            }
        let menuContent = UIView.jobsMake { _ in }
            .byAddTo(menuContainer) { make in
                make.edges.equalTo(menuContainer.contentLayoutGuide)
                make.width.equalTo(menuContainer.frameLayoutGuide)
                make.height.equalTo(CGFloat(rowCount) * rowHeight)
            }
        overlay.addTapAction(cancelsTouchesInView: false) { [weak self, weak overlay, weak menuContainer] gesture in
            guard let self,
                  let overlay,
                  let menuContainer else {
                return
            }
            let point = gesture.location(in: overlay)
            guard !menuContainer.frame.contains(point) else {
                return
            }
            jobsShowDemoActionMenu(false)
        }
        jobsDemoActionMenuOverlay = overlay
        let modes: [(JobsThemeMode, String, String, String)] = [(.light, "白天".tr, "sun.max", "light"),
                                                                (.dark, "黑夜".tr, "moon", "dark"),
                                                                (.system, "跟随系统".tr, "circle.lefthalf.filled", "system")]
        for (index, option) in modes.enumerated() {
            let selected = JobsThemeCenter.shared.currentMode == option.0
            jobsAddDemoActionMenuRow(to: menuContent,
                                     title: option.1,
                                     identifier: "jobs.demo.menu.theme.\(option.3)",
                                     image: (selected ? "checkmark" : option.2).sysImg,
                                     index: index,
                                     rowCount: rowCount,
                                     selected: selected) { [weak self] in
                self?.jobsShowDemoActionMenu(false)
                JobsThemeCenter.shared.setMode(option.0)
            }
        }
        jobsDemoBusinessButtons.enumerated().forEach { index, sourceButton in
            jobsAddDemoActionMenuRow(to: menuContent,
                                     title: jobsDemoActionTitle(for: sourceButton,
                                                                index: index),
                                     identifier: "jobs.demo.menu.\(sourceButton.accessibilityIdentifier ?? String(index))",
                                     image: sourceButton.jobs_foregroundImage(
                    for: sourceButton.jobs_effectiveState
                ),
                                     index: index + 3,
                                     rowCount: rowCount) { [weak self, weak sourceButton] in
                self?.jobsShowDemoActionMenu(false)
                sourceButton?.performTap()
            }
        }
        view.bringSubviewToFront(overlay)
    }
    /// 优先展示页面显式声明的语义标题，纯图标按钮则给出稳定的操作序号。
    private func jobsDemoActionTitle(for sourceButton: UIButton,
                                     index: Int) -> String {
        let candidates = [sourceButton.accessibilityLabel,
                          sourceButton.jobs_title(for: sourceButton.jobs_effectiveState),
                          sourceButton.jobs_title(for: .normal)]
        if let title = candidates
            .compactMap({
                $0?.trimmingCharacters(in: .whitespacesAndNewlines)
            })
            .first(where: {
                !$0.isEmpty
            }) {
            return title
        }
        return "\("页面操作".tr) \(index + 1)"
    }
    /// 菜单行复用原按钮图标，点按后先收起列表再执行对应动作。
    private func jobsAddDemoActionMenuRow(to menuContainer: UIView,
                                          title: String,
                                          identifier: String,
                                          image: UIImage?,
                                          index: Int,
                                          rowCount: Int,
                                          selected: Bool = false,
                                          action: @escaping () -> Void) {
        let rowButton = UIButton.sys()
            .byAccessibilityIdentifier(identifier)
            .byTitle(title,
                     for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                             weight: .medium))
            .byTitleColor(JobsCor.label,
                          for: .normal)
            .byImage(image?.withRenderingMode(.alwaysTemplate),
                     for: .normal)
            .byImagePlacement(.leading,
                              padding: 8)
            .byTintColor(JobsCor.label)
            .byContentHorizontalAlignment(.leading)
            .byContentEdgeInsets(
            UIEdgeInsets(top: 0,
                         left: 12,
                         bottom: 0,
                         right: 12)
        )
            .byBackgroundColor(JobsCor.secondarySystemBackground,
                               for: .normal)
            .byBackgroundColor(JobsCor.tertiarySystemBackground,
                               for: .highlighted)
            .onTap { _ in
                action()
            }
            .byAddTo(menuContainer) { make in
                make.top.equalToSuperview().offset(CGFloat(index) * 44)
                make.left.right.equalToSuperview()
                make.height.equalTo(44)
            }
        if selected {
            rowButton.accessibilityTraits.insert(.selected)
        }
        guard index < rowCount - 1 else {
            return
        }
        UIView()
            .byBackgroundColor(JobsCor.separator)
            .byAddTo(rowButton) { make in
                make.left.equalToSuperview().inset(12)
                make.right.bottom.equalToSuperview()
                make.height.equalTo(1 / self.traitCollection.displayScale)
            }
    }
    // MARK: - 默认返回按钮
    private func makeDefaultBackButton() -> UIButton {
        let button = UIButton.sys()
            .byTintColor(JobsCor.label)
            .byTitleColor(JobsCor.label,
                          for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 15,
                                             weight: .medium))
            .byImage("chevron.backward".sysImg.withRenderingMode(.alwaysTemplate),
                     for: .normal)
            .byImagePlacement(.leading,
                              padding: 4)
            .byContentEdgeInsets(.zero)
            .byClearConfigurationBackground()
            .onTap { [weak self] _ in
                self?.goBack("")
            }
        TRBind.bind(button,
                    translated: "返回".tr,
                    slot: "JobsByUIKit.backButton.title") { button, title in
            button.byTitle(title)
            button.accessibilityLabel = title
            button.sizeToFit()
            button.superview?.setNeedsLayout()
        }
        return button
    }
    /// 立即隐藏/显示 GK 的导航栏（并把系统栏同步隐藏，避免双栏）
    @discardableResult
    public func byGKNavBarHidden(_ hidden: Bool) -> Self {
        let navigationBar = gk_navigationBar
        navigationBar.isHidden = hidden
        navigationController?.setNavigationBarHidden(true,
                                                     animated: false)
        guard !hidden else {
            return self
        }
        navigationBar.alpha = 1
        gk_navBarAlpha = 1
        view.bringSubviewToFront(navigationBar)
        return self
    }
    /// 透明导航/恢复（不移除视图，适合沉浸式）
    @discardableResult
    public func byGKNavTransparent(_ enable: Bool) -> Self {
        _ = gk_navigationBar
        if enable {
            gk_navBarAlpha = 0
            gk_navLineHidden = true
        } else {
            gk_navBarAlpha = 1
            gk_navLineHidden = false
        }
        return self
    }
}
#endif
/**
 jobsSetupGKNav(
     title: "图片加载",
     rightButtons: [
         UIButton.sys()
             .byTitle("🧹", for: .normal)
             .byAdd({ make in
                 make.size.equalTo(CGSize(width: 44, height: 44))
             })
             .onTap { _ in
                /// TODO
             },
         UIButton.sys()
             .byTitle("⬇️", for: .normal)
             .byAdd({ make in
                 make.size.equalTo(CGSize(width: 44, height: 44))
             })
             .onTap { [weak self] _ in
                 guard let self else { return }
                 /// TODO
             },
         UIButton.sys()
             .byTitle(JobsDemoImageURLSwitch.useBadURL ? "🌐❌" : "🌐✅", for: .normal)
             .byAdd({ make in
                 make.size.equalTo(CGSize(width: 60, height: 44))
             })
             .onTap { [weak self] sender in
                 guard let self else { return }
                 /// TODO
             }
     ]
 )
 */
