//
//  RootListSettingsVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年7月8日，星期三.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif

import JobsByUIKit
import JobsInheritance
import JobsScale
import JobsSwiftDSL
import JobsSwiftDebugTools
import JobsSwiftSplash
import JobsSwiftBaseDefines
import JobsToast
import Jobsl10n
import SnapKit
import GKNavigationBarSwift
import JobsViewPush

private final class DemoListNavigationController: UINavigationController,
                                                  UIGestureRecognizerDelegate {

    private lazy var edgeBackGesture = UIPanGestureRecognizer(target: self,
                                                             action: #selector(handleEdgeBack))

    override func viewDidLoad() {
        super.viewDidLoad()
        edgeBackGesture.delegate = self
        edgeBackGesture.maximumNumberOfTouches = 1
        view.addGestureRecognizer(edgeBackGesture)
        interactivePopGestureRecognizer?.require(toFail: edgeBackGesture)
    }

    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer,
                           shouldReceive touch: UITouch) -> Bool {
        guard gestureRecognizer === edgeBackGesture, allowsInteractivePop else {
            return false
        }
        let location = touch.location(in: view)
        return location.x - view.bounds.minX <= 22
    }

    func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        let velocity = edgeBackGesture.velocity(in: view)
        return allowsInteractivePop && velocity.x > abs(velocity.y)
    }

    @objc private func handleEdgeBack(_ gesture: UIPanGestureRecognizer) {
        guard gesture.state == .ended, allowsInteractivePop else {
            return
        }
        let distance = gesture.translation(in: view).x
        let velocity = gesture.velocity(in: view).x
        if distance >= 72 || (distance >= 24 && velocity >= 360) {
            popViewController(animated: true)
        }
    }

    private var allowsInteractivePop: Bool {
        guard viewControllers.count > 1,
              let topViewController,
              visibleViewController === topViewController,
              topViewController.presentedViewController == nil,
              interactivePopGestureRecognizer?.isEnabled != false,
              !topViewController.gk_interactivePopDisabled,
              transitionCoordinator == nil else {
            return false
        }
        return true
    }
}

enum RootListCellTextDisplayStrategy: Int,
                                      CaseIterable {

    case normal
    case tailTruncation
    case scaleToFit
    case continuous
    case pingPong

    var title: String {
        switch self {
        /// 处理 .normal 分支
        case .normal:
            return "一般模式".tr
        /// 处理 .tailTruncation 分支
        case .tailTruncation:
            return "省略号模式".tr
        /// 处理 .scaleToFit 分支
        case .scaleToFit:
            return "缩小字体模式".tr
        /// 处理 .continuous 分支
        case .continuous:
            return "连续跑马灯".tr
        /// 处理 .pingPong 分支
        case .pingPong:
            return "左右来回滚动".tr
        }
    }
}

enum RootListPreferences {

    private static let returnToTopAndRefreshKey = "RootList.returnToTopAndRefresh"
    static let collapseOnDemoReturnKey = "RootList.collapseOnDemoReturn"
    private static let sideDrawerContentModeKey = "RootList.sideDrawerContentMode"
    private static let usesTabBarEntryKey = "RootList.usesTabBarEntry"
    private static let showsSuspendTimeButtonKey = "com.jobs.demoList.showsSuspendTimeButton"
    private static let cellTextDisplayStrategyKey = "com.jobs.demoList.cellTextDisplayStrategy"

    static var usesTabBarEntry: Bool {
        get {
            UserDefaults.standard.bool(forKey: usesTabBarEntryKey)
        }
        set {
            UserDefaults.standard.set(newValue,
                                      forKey: usesTabBarEntryKey)
            UserDefaults.standard.synchronize()
        }
    }

    static var sideDrawerContentMode: JobsSideDrawerContentMode {
        get {
            JobsSideDrawerContentMode(rawValue: UserDefaults.standard.integer(forKey: sideDrawerContentModeKey)) ?? .following
        }
        set {
            UserDefaults.standard.set(newValue.rawValue,
                                      forKey: sideDrawerContentModeKey)
            UIApplication.shared.connectedScenes
                .compactMap {
                    $0 as? UIWindowScene
                }
                .flatMap(\.windows)
                .compactMap {
                    $0.rootViewController as? JobsSideDrawerVC
                }
                .forEach {
                    $0.configuration.contentMode = newValue
                    $0.applyConfiguration()
                }
        }
    }

    static var returnToTopAndRefreshEnabled: Bool {
        get {
            guard UserDefaults.standard.object(forKey: returnToTopAndRefreshKey) != nil else {
                return true
            }
            return UserDefaults.standard.bool(forKey: returnToTopAndRefreshKey)
        }
        set {
            UserDefaults.standard.set(newValue,
                                      forKey: returnToTopAndRefreshKey)
            UserDefaults.standard.synchronize()
        }
    }

    static var collapseOnDemoReturn: Bool {
        get {
            UserDefaults.standard.object(forKey: collapseOnDemoReturnKey) as? Bool ?? true
        }
        set {
            UserDefaults.standard.set(newValue, forKey: collapseOnDemoReturnKey)
        }
    }

    static func setHomeSplashVisible(_ visible: Bool, in controller: UIViewController) {
        if let home = controller as? RootListVC {
            home.setHomeSplashVisible(visible)
        }
        controller.children.forEach {
            setHomeSplashVisible(visible, in: $0)
        }
    }

    static var showsSuspendTimeButton: Bool {
        get {
            guard UserDefaults.standard.object(forKey: showsSuspendTimeButtonKey) != nil else {
                return true
            }
            return UserDefaults.standard.bool(forKey: showsSuspendTimeButtonKey)
        }
        set {
            UserDefaults.standard.set(newValue,
                                      forKey: showsSuspendTimeButtonKey)
            UserDefaults.standard.synchronize()
        }
    }

    static var cellTextDisplayStrategy: RootListCellTextDisplayStrategy {
        get {
            guard UserDefaults.standard.object(forKey: cellTextDisplayStrategyKey) != nil else {
                return .continuous
            }
            return RootListCellTextDisplayStrategy(
                rawValue: UserDefaults.standard.integer(forKey: cellTextDisplayStrategyKey)
            ) ?? .continuous
        }
        set {
            UserDefaults.standard.set(newValue.rawValue,
                                      forKey: cellTextDisplayStrategyKey)
            UserDefaults.standard.synchronize()
        }
    }

    static func makeAppRootViewController() -> UIViewController {
        let demoListEntry = makeDemoListEntryViewController()
        guard usesTabBarEntry else {
            return demoListEntry
        }
        let tabBarController = UITabBarController.jobsMake { _ in }
        demoListEntry.tabBarItem = UITabBarItem(title: "Demo".tr,
                                                image: "list.bullet".sysImg,
                                                selectedImage: "list.bullet.rectangle.fill".sysImg)
        let messageViewController = MessageListDemoVC()
            .jobsNav.jobsNavContainer
        messageViewController.tabBarItem = UITabBarItem(title: "消息".tr,
                                                        image: "envelope".sysImg,
                                                        selectedImage: "envelope.fill".sysImg)
        let profileViewController = JobsMeCenterVC()
            .jobsNav.jobsNavContainer
        profileViewController.tabBarItem = UITabBarItem(title: "我的".tr,
                                                        image: "person".sysImg,
                                                        selectedImage: "person.fill".sysImg)
        tabBarController.byViewControllers([demoListEntry, messageViewController, profileViewController])
        return tabBarController
    }

    static func applyAppRootViewController() {
        UIApplication.shared.connectedScenes
            .compactMap {
                $0 as? UIWindowScene
            }
            .filter {
                $0.activationState != .unattached
            }
            .flatMap(\.windows)
            .filter {
                $0.windowLevel == .normal
            }
            .forEach {
                $0
                    .byRootViewController(makeAppRootViewController())
                    .byMakeKeyAndVisible()
            }
    }

    private static func makeDemoListEntryViewController() -> UIViewController {
        let rootListViewController = RootListVC()
        let mainNavigationController = DemoListNavigationController(rootViewController: rootListViewController)
            .byNavBarHidden(true)
            .byGKNavBarHidden(true)
        let drawer = JobsSideDrawerVC(drawerViewController: JobsMeCenterVC(showsInstallationHeader: true)
            .jobsNav.jobsNavContainer,
                                mainViewController: mainNavigationController,
                                configuration: JobsSideDrawerConfiguration(direction: .left,
                                                                           contentMode: sideDrawerContentMode,
                                                                           presentedRatio: 0.5,
                                                                           shouldBeginOpeningGesture: { [weak rootListViewController, weak mainNavigationController] in
            guard let rootListViewController,
                  let mainNavigationController else {
                return false
            }
            return isDemoListCurrentViewController(rootListViewController,
                                                   in: mainNavigationController)
        }))
            .byGKNavBarHidden(true)
        rootListViewController.demoSideDrawer = drawer
        return drawer
    }

    private static func isDemoListCurrentViewController(_ rootListViewController: RootListVC,
                                                        in mainNavigationController: UINavigationController) -> Bool {
        guard rootListViewController.allowsHomeDrawerOpeningGesture,
              rootListViewController.viewIfLoaded?.window != nil,
              mainNavigationController.viewControllers.count == 1,
              mainNavigationController.topViewController === rootListViewController,
              mainNavigationController.visibleViewController === rootListViewController else {
            return false
        }
        var currentViewController: UIViewController? = rootListViewController
        while let viewController = currentViewController {
            if viewController.presentedViewController != nil || viewController.transitionCoordinator != nil {
                return false
            }
            if let navigationController = viewController.parent as? UINavigationController,
               navigationController.topViewController !== viewController {
                return false
            }
            if let tabBarController = viewController.parent as? UITabBarController,
               tabBarController.selectedViewController !== viewController {
                return false
            }
            currentViewController = viewController.parent
        }
        return true
    }

    static var darkModeEnabled: Bool {
        get {
            JobsThemeCenter.shared.isDarkMode
        }
        set {
            JobsThemeCenter.shared.setStyle(newValue ? .dark : .light)
        }
    }

    static var pageBackgroundColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.systemBackground
        }
        return darkModeEnabled ? color(0x0F1115) : JobsCor.white
    }

    static var settingsPageBackgroundColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.systemGroupedBackground
        }
        return darkModeEnabled ? color(0x0F1115) : color(0xF4F5F8)
    }

    static var navigationBackgroundColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.systemBackground
        }
        return darkModeEnabled ? color(0x15171C) : JobsCor.white
    }

    static var primaryTextColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.label
        }
        return darkModeEnabled ? color(0xF4F5F8) : color(0x3D4A58)
    }

    static var secondaryTextColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.secondaryLabel
        }
        return darkModeEnabled ? color(0xA8AFBC) : color(0x8A93A1)
    }

    static var cardBackgroundColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.secondarySystemGroupedBackground
        }
        return darkModeEnabled ? color(0x191B20) : JobsCor.white
    }

    static var foldCardBackgroundColor: UIColor {
        if darkModeEnabled {
            return color(0x191B20)
        }
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.secondarySystemBackground
        }
        return color(0xF2F2F7)
    }

    static var foldPrimaryTextColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.label
        }
        return color(0x202733)
    }

    static var foldSecondaryTextColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.secondaryLabel
        }
        return color(0x8A93A1)
    }

    static var separatorColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.separator
        }
        return darkModeEnabled ? color(0x30333A) : color(0xE5E7EB)
    }

    static var selectedTintColor: UIColor {
        color(0x1D7FF2)
    }

    @discardableResult
    static func toggleReturnToTopAndRefresh() -> Bool {
        returnToTopAndRefreshEnabled.toggle()
        return returnToTopAndRefreshEnabled
    }

    @discardableResult
    static func toggleDarkMode() -> Bool {
        JobsThemeCenter.shared.toggle()
        return JobsThemeCenter.shared.isDarkMode
    }

    static func applyThemeColors(to viewController: UIViewController,
                                 backgroundColor: UIColor? = nil) {
        viewController.view.byBackgroundColor(backgroundColor ?? pageBackgroundColor)
    }

    static func applyThemeChrome(to viewController: UIViewController,
                                 backgroundColor: UIColor? = nil) {
        applyThemeColors(to: viewController,
                         backgroundColor: backgroundColor)
        viewController.gk_navShadowColor = separatorColor
        viewController.gk_navLineHidden = false
        viewController.gk_navigationBar
            .byTintColor(primaryTextColor)
            .byBackgroundColor(navigationBackgroundColor)
        applyTintColor(primaryTextColor,
                       to: viewController.gk_navigationItem.leftBarButtonItem)
        applyTintColor(primaryTextColor,
                       to: viewController.gk_navigationItem.rightBarButtonItem)
        applyTintColor(primaryTextColor,
                       to: viewController.gk_navigationItem.leftBarButtonItems)
        applyTintColor(primaryTextColor,
                       to: viewController.gk_navigationItem.rightBarButtonItems)
        #if os(iOS)
        applyTabBarTheme(viewController.tabBarController?.tabBar)
        #endif
    }

    private static func color(_ hex: UInt32,
                              alpha: CGFloat = 1) -> UIColor {
        UIColor(r: CGFloat((hex >> 16) & 0xFF),
                g: CGFloat((hex >> 8) & 0xFF),
                b: CGFloat(hex & 0xFF),
                a: alpha)
    }

    #if os(iOS)
    @available(iOS 13.0, *)
    private static func makeTabBarAppearance() -> UITabBarAppearance {
        let appearance = UITabBarAppearance.jobsMake { _ in }
        appearance.configureWithOpaqueBackground()
        appearance.byBackgroundColor(navigationBackgroundColor)
        appearance.shadowColor = separatorColor
        let normalAttrs: [NSAttributedString.Key: Any] = [.foregroundColor: primaryTextColor]
        let selectedAttrs: [NSAttributedString.Key: Any] = [.foregroundColor: selectedTintColor]
        [
            appearance.stackedLayoutAppearance,
            appearance.inlineLayoutAppearance,
            appearance.compactInlineLayoutAppearance
        ].forEach {
            $0.normal.titleTextAttributes = normalAttrs
            $0.selected.titleTextAttributes = selectedAttrs
            $0.normal.iconColor = primaryTextColor
            $0.selected.iconColor = selectedTintColor
        }
        return appearance
    }

    private static func applyTabBarTheme(_ tabBar: UITabBar?) {
        guard let tabBar else {
            return
        }
        JobsThemeCenter.shared.bind(tabBar,
                                    slot: "RootList.UITabBar.colors") { object, _ in
            guard let tabBar = object as? UITabBar else {
                return
            }
            tabBar.byBackgroundColor(navigationBackgroundColor)
            tabBar.barTintColor = navigationBackgroundColor
            tabBar.byTintColor(selectedTintColor)
            if #available(iOS 10.0, *) {
                tabBar.unselectedItemTintColor = primaryTextColor
            }
            if #available(iOS 13.0, *) {
                let appearance = makeTabBarAppearance()
                tabBar.standardAppearance = appearance
                if #available(iOS 15.0, *) {
                    tabBar.scrollEdgeAppearance = appearance
                }
            }
        }
    }
    #endif

    private static func applyTintColor(_ color: UIColor,
                                       to item: UIBarButtonItem?) {
        guard let item else {
            return
        }
        item.byTintColor(color)
        applyTintColor(color,
                       to: item.customView)
    }

    private static func applyTintColor(_ color: UIColor,
                                       to items: [UIBarButtonItem]?) {
        items?.forEach {
            applyTintColor(color,
                           to: $0)
        }
    }

    private static func applyTintColor(_ color: UIColor,
                                       to view: UIView?) {
        guard let view else {
            return
        }
        view.byTintColor(color)
        if let button = view as? UIButton {
            button
                .byTitleColor(color)
                .byTitleColor(color.withAlphaComponent(0.72),
                              for: .highlighted)
        }
        view.subviews.forEach {
            applyTintColor(color,
                           to: $0)
        }
    }
}

final class RootListSettingsVC: BaseVC {

    private enum SettingSection: Int,
                                 CaseIterable {

        case general
        case splashContent
        case language
        case cellTextDisplayStrategy
    }

    private enum GeneralSettingItem: Int,
                                     CaseIterable {

        case splash
        case returnBehavior
        case suspendTimeButton
        case theme
        case sideDrawerContentMode
        case appEntry
        case deinitTips
        case collapseOnDemoReturn
    }

    private enum LanguageSettingItem: String,
                                      CaseIterable {

        case simplifiedChinese = "zh-Hans"
        case traditionalChinese = "zh-Hant"
        case tibetan = "bo"
        case english = "en"
        case japanese = "ja"
        case french = "fr"
        case spanish = "es"
        case german = "de"
        case russian = "ru"
        case korean = "ko"
        case tagalog = "tl"

        var languageCode: String {
            return rawValue
        }

        var title: String {
            return ["zh-Hans": "简体中文", "zh-Hant": "繁體中文", "bo": "བོད་ཡིག",
                    "en": "English", "ja": "日本語", "fr": "Français",
                    "es": "Español", "de": "Deutsch", "ru": "Русский",
                    "ko": "한국어", "tl": "Tagalog"][rawValue] ?? rawValue
        }
    }

    private var langToken: NSObjectProtocol?
    private var themeToken: NSObjectProtocol?
    private var shouldApplyAppEntryAfterReturning = false
    private var expandedSections = Set<SettingSection>()
    private let settingsGroupSpacing: CGFloat = 17.5
    private static let settingsSeparatorTag = 0x5345544C

    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .insetGrouped)
            .byDataSource(self)
            .byDelegate(self)
            .byRegisterCell(UITableViewCell.self)
            .bySeparatorStyle(.none)
            .byNoContentInsetAdjustment()
            .byAccessibilityIdentifier("jobs.settings.table")
            .byRowHeight(UITableView.automaticDimension)
            .byEstimatedRowHeight(64)
            .byEstimatedSectionHeaderHeight(0)
            .byEstimatedSectionFooterHeight(0)
            .bySectionHeaderTopPadding(0)
            .byBackgroundColor(JobsCor.clear)
            .byAddTo(view) { [unowned self] make in
                make.left.right.bottom.equalToSuperview()
                make.top.equalTo(self.gk_navigationBar.snp.bottom)
            }
    }()

    deinit {
        if let langToken {
            NotificationCenter.default.removeObserver(langToken)
        }
        if let themeToken {
            NotificationCenter.default.removeObserver(themeToken)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(RootListPreferences.settingsPageBackgroundColor)
        updateLocalizedContent()
        tableView.byVisible(YES)
        applySettingsTheme()
        langToken = NotificationCenter.default.addObserver(forName: .JobsLanguageDidChange,
                                                           object: nil,
                                                           queue: .main) { [weak self] _ in
            guard let self else {
                return
            }
            self.updateLocalizedContent()
            self.applySettingsTheme()
        }
        themeToken = NotificationCenter.default.addObserver(forName: .JobsThemeDidChange,
                                                            object: nil,
                                                            queue: .main) { [weak self] _ in
            self?.applySettingsTheme()
        }
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        guard shouldApplyAppEntryAfterReturning, isMovingFromParent else {
            return
        }
        shouldApplyAppEntryAfterReturning = false
        RootListPreferences.applyAppRootViewController()
    }
}

private extension RootListSettingsVC {

    func updateLocalizedContent() {
        jobsSetupGKNav(title: "设置".tr)
    }

    func applySettingsTheme() {
        RootListPreferences.applyThemeChrome(to: self,
                                             backgroundColor: RootListPreferences.settingsPageBackgroundColor)
        tableView.byBackgroundColor(JobsCor.clear)
        tableView.reloadData()
    }

    func updateSeparator(in cell: UITableViewCell, visible: Bool) {
        let lineHeight = 1 / max(traitCollection.displayScale, 1)
        let separator = cell.viewWithTag(Self.settingsSeparatorTag) ?? UIView.jobsMake { _ in }
            .byTag(Self.settingsSeparatorTag)
            .byUserInteractionEnabled(NO)
            .byAddTo(cell) { make in
                make.leading.equalToSuperview().offset(16)
                make.trailing.bottom.equalToSuperview()
                make.height.equalTo(lineHeight)
            }
        separator
            .byBackgroundColor(RootListPreferences.separatorColor.resolvedColor(with: view.traitCollection))
            .byVisible(visible)
    }

    private func generalTitle(for item: GeneralSettingItem) -> String {
        switch item {
        case .collapseOnDemoReturn:
            return "返回首页时收缩分组".tr
        /// 处理 .splash 分支
        case .splash:
            return JobsSplashPreferences.isEnabledForNextLaunch ? "下次开屏：开".tr : "下次开屏：关".tr
        /// 处理 .returnBehavior 分支
        case .returnBehavior:
            return RootListPreferences.returnToTopAndRefreshEnabled ? "返回：回顶部并刷新".tr : "返回：保持原样".tr
        /// 处理 .suspendTimeButton 分支
        case .suspendTimeButton:
            return RootListPreferences.showsSuspendTimeButton ? "悬浮时间：开".tr : "悬浮时间：关".tr
        /// 处理 .theme 分支
        case .theme:
            switch JobsThemeCenter.shared.currentMode {
            case .system:
                return "主题切换：跟随系统".tr
            case .light:
                return "主题切换：白天".tr
            case .dark:
                return "主题切换：黑夜".tr
            case .custom(let style):
                return String(format: "主题切换：%@".tr,
                              style.rawValue)
            }
        /// 处理 .sideDrawerContentMode 分支
        case .sideDrawerContentMode:
            return RootListPreferences.sideDrawerContentMode == .following ? "侧滑菜单：内容跟随".tr : "侧滑菜单：内容固定".tr
        /// 处理 .appEntry 分支
        case .appEntry:
            return RootListPreferences.usesTabBarEntry ? "启动入口：TabBar".tr : "启动入口：Demo 列表".tr
        /// 处理 .deinitTips 分支
        case .deinitTips:
            return VCDebugDeallocDebug.showsDeinitTips ? "销毁提示：开".tr : "销毁提示：关".tr
        }
    }

    private func splashContentTitle(for contentType: JobsSplashContentType) -> String {
        switch contentType {
        /// 本地静态图片
        case .localImage:
            return "本地图片".tr
        /// 本地 GIF 动图
        case .localGIF:
            return "本地 GIF".tr
        /// 远程图片
        case .remoteImage:
            return "远程图片".tr
        /// 本地视频
        case .localVideo:
            return "本地视频".tr
        /// 远程视频
        case .remoteVideo:
            return "远程视频".tr
        }
    }

    private func expandableSectionTitle(for section: SettingSection) -> String {
        switch section {
        /// 通用设置没有二级选项
        case .general:
            return ""
        /// 展示当前开屏内容类型
        case .splashContent:
            return String(format: "开屏内容：%@".tr,
                          splashContentTitle(for: JobsSplashPreferences.contentTypeForNextLaunch))
        /// 展示当前应用语言
        case .language:
            let currentTitle = LanguageSettingItem.allCases
                .first {
                    $0.languageCode == currentLanguageCode()
                }?
                .title ?? "中文".tr
            return String(format: "应用语言：%@".tr,
                          currentTitle)
        /// 展示当前列表文字策略
        case .cellTextDisplayStrategy:
            return String(format: "列表主/副标题：%@".tr,
                          RootListPreferences.cellTextDisplayStrategy.title)
        }
    }

    private func expansionAccessoryView(for section: SettingSection) -> UIView {
        UILabel(frame: CGRect(x: 0,
                              y: 0,
                              width: 76,
                              height: 24))
            .byText(expandedSections.contains(section) ? "收起".tr : "展开".tr)
            .byFont(JobsFont.systemFont(ofSize: 13,
                                        weight: .regular))
            .byTextColor(RootListPreferences.selectedTintColor)
            .byTextAlignment(.right)
    }

    private func toggleExpansion(for section: SettingSection) {
        if expandedSections.contains(section) {
            expandedSections.remove(section)
        } else {
            expandedSections.insert(section)
        }
        tableView.reloadSections(IndexSet(integer: section.rawValue),
                                 with: .automatic)
    }

    func currentLanguageCode() -> String {
        let code = LanguageManager.shared.currentLanguageCode
        if code == "fil" || code == "fil-PH" {
            return "tl"
        }
        return code
    }

    private func handleGeneralItem(_ item: GeneralSettingItem) {
        switch item {
        case .collapseOnDemoReturn:
            RootListPreferences.collapseOnDemoReturn.toggle()
        /// 处理 .splash 分支
        case .splash:
            let enabled = JobsSplashPreferences.toggleForNextLaunch()
            (enabled ? "下次启动展示开屏".tr : "下次启动不展示开屏".tr).toast
        /// 处理 .returnBehavior 分支
        case .returnBehavior:
            let enabled = RootListPreferences.toggleReturnToTopAndRefresh()
            (enabled ? "返回主列表：回顶部并刷新".tr : "返回主列表：保持原样".tr).toast
        /// 处理 .suspendTimeButton 分支
        case .suspendTimeButton:
            RootListPreferences.showsSuspendTimeButton.toggle()
            (RootListPreferences.showsSuspendTimeButton ? "悬浮时间按钮已显示".tr : "悬浮时间按钮已隐藏".tr).toast
        /// 处理 .theme 分支
        case .theme:
            let themeCenter = JobsThemeCenter.shared
            switch themeCenter.currentMode {
            case .system, .custom:
                themeCenter.setMode(.light)
            case .light:
                themeCenter.setMode(.dark)
            case .dark:
                themeCenter.setMode(.system)
            }
            return
        /// 处理 .sideDrawerContentMode 分支
        case .sideDrawerContentMode:
            RootListPreferences.sideDrawerContentMode = RootListPreferences.sideDrawerContentMode == .following ? .fixed : .following
            (RootListPreferences.sideDrawerContentMode == .following ? "侧滑内容已设为跟随".tr : "侧滑内容已设为固定".tr).toast
        /// 处理 .appEntry 分支
        case .appEntry:
            RootListPreferences.usesTabBarEntry.toggle()
            shouldApplyAppEntryAfterReturning = true
            (RootListPreferences.usesTabBarEntry ? "返回后从 TabBar 进入".tr : "返回后直接进入 Demo 列表".tr).toast
        /// 处理 .deinitTips 分支
        case .deinitTips:
            VCDebugDeallocDebug.showsDeinitTips.toggle()
            (VCDebugDeallocDebug.showsDeinitTips ? "控制器销毁提示已开启".tr : "控制器销毁提示已关闭".tr).toast
        }
        tableView.reloadData()
    }
}

extension RootListSettingsVC: UITableViewDataSource,
                              UITableViewDelegate {

    func numberOfSections(in tableView: UITableView) -> Int {
        SettingSection.allCases.count
    }

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        guard let settingSection = SettingSection(rawValue: section) else {
            return 0
        }
        switch settingSection {
        /// 处理 .general 分支
        case .general:
            return GeneralSettingItem.allCases.count
        /// 处理 .splashContent 分支
        case .splashContent:
            return expandedSections.contains(settingSection) ? JobsSplashContentType.allCases.count + 1 : 1
        /// 处理 .language 分支
        case .language:
            return expandedSections.contains(settingSection) ? LanguageSettingItem.allCases.count + 1 : 1
        /// 处理 .cellTextDisplayStrategy 分支
        case .cellTextDisplayStrategy:
            return expandedSections.contains(settingSection) ? RootListCellTextDisplayStrategy.allCases.count + 1 : 1
        }
    }

    func tableView(_ tableView: UITableView,
                   titleForHeaderInSection section: Int) -> String? {
        nil
    }

    func tableView(_ tableView: UITableView,
                   heightForHeaderInSection section: Int) -> CGFloat {
        return settingsGroupSpacing
    }

    func tableView(_ tableView: UITableView,
                   heightForFooterInSection section: Int) -> CGFloat {
        section == SettingSection.allCases.count - 1 ? UITableView.automaticDimension : .leastNonzeroMagnitude
    }

    func tableView(_ tableView: UITableView,
                   heightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: String(describing: UITableViewCell.self),
                                                 for: indexPath)
        guard let settingSection = SettingSection(rawValue: indexPath.section) else {
            return cell
        }
        cell
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .regular))
            .byTitleCor(RootListPreferences.primaryTextColor)
            .byTextLabel {
                $0
                    .byNumberOfLines(0)
                    .byLineBreakMode(.byWordWrapping)
                    .byDynamicFont(JobsFont.systemFont(ofSize: 16), style: .body)
            }
            .byBackgroundColor(RootListPreferences.cardBackgroundColor)
            .byContentView {
                $0.byBackgroundColor(RootListPreferences.cardBackgroundColor)
            }
            .byTintColor(RootListPreferences.selectedTintColor)
            .bySelectionStyle(.default)
            .byAccessoryView(nil)
            .byAccessoryType(.none)
            .byIndentationLevel(0)
            .byIndentationWidth(20)
        switch settingSection {
        /// 处理 .general 分支
        case .general:
            let item = GeneralSettingItem.allCases[indexPath.row]
            cell
                .byAccessibilityIdentifier("jobs.settings.general.\(item.rawValue)")
                .byText(generalTitle(for: item))
                .byAccessoryType(item == .theme ? .none : .disclosureIndicator)
            if item == .collapseOnDemoReturn {
                cell.byAccessoryType(.none)
                    .bySelectionStyle(.none)
                    .byAccessoryView(UISwitch.jobsMake { toggle in
                        toggle
                            .byOn(RootListPreferences.collapseOnDemoReturn)
                            .byAccessibilityIdentifier("jobs.settings.collapseOnDemoReturn")
                            .byAddAction(for: .valueChanged) { (sender: UISwitch) in
                                RootListPreferences.collapseOnDemoReturn = sender.isOn
                            }
                    })
            }
        /// 处理 .splashContent 分支
        case .splashContent:
            if indexPath.row == 0 {
                cell
                    .byText(expandableSectionTitle(for: settingSection))
                    .byAccessoryView(expansionAccessoryView(for: settingSection))
            } else {
                let contentType = JobsSplashContentType.allCases[indexPath.row - 1]
                cell
                    .byText(splashContentTitle(for: contentType))
                    .byAccessoryType(contentType == JobsSplashPreferences.contentTypeForNextLaunch ? .checkmark : .none)
                    .byIndentationLevel(1)
            }
        /// 处理 .language 分支
        case .language:
            if indexPath.row == 0 {
                cell
                    .byAccessibilityIdentifier("jobs.settings.language")
                    .byText(expandableSectionTitle(for: settingSection))
                    .byAccessoryView(expansionAccessoryView(for: settingSection))
            } else {
                let item = LanguageSettingItem.allCases[indexPath.row - 1]
                cell
                    .byAccessibilityIdentifier("jobs.settings.language.\(item.languageCode)")
                    .byText(item.title)
                    .byAccessoryType(item.languageCode == currentLanguageCode() ? .checkmark : .none)
                    .byIndentationLevel(1)
            }
        /// 处理 .cellTextDisplayStrategy 分支
        case .cellTextDisplayStrategy:
            if indexPath.row == 0 {
                cell
                    .byText(expandableSectionTitle(for: settingSection))
                    .byAccessoryView(expansionAccessoryView(for: settingSection))
            } else {
                let strategy = RootListCellTextDisplayStrategy.allCases[indexPath.row - 1]
                cell
                    .byText(strategy.title)
                    .byAccessoryType(strategy == RootListPreferences.cellTextDisplayStrategy ? .checkmark : .none)
                    .byIndentationLevel(1)
            }
        }
        updateSeparator(in: cell, visible: indexPath.row + 1 < tableView.numberOfRows(inSection: indexPath.section))
        return cell
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath,
                              animated: true)
        guard let settingSection = SettingSection(rawValue: indexPath.section) else {
            return
        }
        switch settingSection {
        /// 处理 .general 分支
        case .general:
            handleGeneralItem(GeneralSettingItem.allCases[indexPath.row])
        /// 处理 .splashContent 分支
        case .splashContent:
            guard indexPath.row > 0 else {
                toggleExpansion(for: settingSection)
                return
            }
            let contentType = JobsSplashContentType.allCases[indexPath.row - 1]
            JobsSplashPreferences.contentTypeForNextLaunch = contentType
            String(format: "下次开屏内容已设为：%@".tr,
                   splashContentTitle(for: contentType)).toast
            tableView.reloadSections(IndexSet(integer: indexPath.section),
                                     with: .automatic)
        /// 处理 .language 分支
        case .language:
            guard indexPath.row > 0 else {
                toggleExpansion(for: settingSection)
                return
            }
            let item = LanguageSettingItem.allCases[indexPath.row - 1]
            LanguageManager.shared.switchTo(item.languageCode)
            tableView.reloadSections(IndexSet(integer: indexPath.section),
                                     with: .automatic)
        /// 处理 .cellTextDisplayStrategy 分支
        case .cellTextDisplayStrategy:
            guard indexPath.row > 0 else {
                toggleExpansion(for: settingSection)
                return
            }
            let strategy = RootListCellTextDisplayStrategy.allCases[indexPath.row - 1]
            RootListPreferences.cellTextDisplayStrategy = strategy
            String(format: "列表主/副标题已设为：%@".tr,
                   strategy.title).toast
            tableView.reloadSections(IndexSet(integer: indexPath.section),
                                     with: .automatic)
        }
    }
}
