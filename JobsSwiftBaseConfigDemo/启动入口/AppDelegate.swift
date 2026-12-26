//
//  AppDelegate.swift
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
#if canImport(WidgetKit)
import WidgetKit
#endif
import UserNotifications
import LiveChat                  // 直播聊天组件
import CocoaLumberjack           // 日志记录
import GKNavigationBarSwift      // 自定义导航栏与页面转场
import IQKeyboardManagerSwift    // 键盘避让管理
import IQKeyboardToolbarManager  // 键盘工具栏管理
import Jobsl10n                  // 界面本地化
import JobsScale                 // 界面尺寸与字号适配
import JobsByUIKit               // UIKit 控件与配置封装
import JobsSwiftDSL              // 链式配置扩展
import JobsSwiftTools            // 通用应用工具
import JobsBy3rdTools            // 第三方组件的 Jobs 适配
import JobsSwiftTimer            // 计时器封装
import JobsSwiftAppTools         // 应用层工具
import BRPickerViewSwift         // 滚轮选择器与日期面板
import JobsSwiftBaseTools        // 基础工具封装
import JobsSwiftFoundation       // 基础系统框架扩展
#if DEBUG
import JobsSwiftDebugTools       // 本机调试工具
#endif
import JobsSwiftBaseDefines      // 基础常量与系统工具
import JobsSwiftStandardLibrary  // 标准库常用扩展
/// https://github.com/apple/swift-collections#

#if canImport(Collections)
import Collections               // 扩展集合数据结构。✅ Pod 或 SPM 直接接 apple/swift-collections
#elseif canImport(OrderedCollections)
import OrderedCollections        // 保持顺序的集合。✅ SPM 只接 OrderedCollections product 的情况
#endif

#if canImport(Flutter)
import Flutter                   // 嵌入式 Flutter 宿主
@main
class AppDelegate: FlutterAppDelegate {

    /// ✅ 持有 timer，避免被释放
    private var appTickerTimer: JobsSwiftTimerProtocol?

    var isDeviceBlocked: Bool {
        JobsDeviceLaunchGate.shared.isDeviceBlocked
    }

    #if DEBUG
    private(set) var debugDidInitializeBusiness = false
    private(set) var debugDidCreateFlutterEngine = false
    #endif

    lazy var flutterEngine: FlutterEngine = {
        #if DEBUG
        debugDidCreateFlutterEngine = true
        #endif
        let e = FlutterEngine(name: "jobs_flutter_engine")
        FlutterBridge.shared.setup(engine: e)
        return e
    }()

    override func application(_ application: UIApplication,
                              didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        let decision = JobsDeviceLaunchGate.shared.evaluateAtLaunch()
        guard !decision.isDeviceBlocked else {
            print("[JobsDeviceLaunchGate] 已阻断业务初始化，等待Scene展示拦截页")
            return true
        }
        CrashLogCenter.shared.startMonitoring()
        SA()
        print("INFO PLIST PATH =",
              Bundle.main.path(forResource: "Info",
                               ofType: "plist") ?? "nil")
        print("SceneManifest? =",
              Bundle.main.object(forInfoDictionaryKey: "UIApplicationSceneManifest") != nil)
        return super.application(application,
                                 didFinishLaunchingWithOptions: launchOptions)
    }
    // ================================== CrashLog: Safe Exit Marker ==================================
    override func applicationWillTerminate(_ application: UIApplication) {
        guard JobsDeviceLaunchGate.shared.allowsBusinessInitialization else {
            return
        }
        // terminate 不是每次都会走到，但能走到就写安全点
        CrashLogCenter.shared.markSafeExitPoint()
        super.applicationWillTerminate(application)
    }
    // MARK: UISceneSession Lifecycle
    override func application(_ application: UIApplication,
                              didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        guard JobsDeviceLaunchGate.shared.allowsBusinessInitialization else {
            return
        }
        JobsSceneCoordinator.discard(sceneSessions)
    }
}

#else
@main
class AppDelegate: UIResponder,
                   UIApplicationDelegate {

    /// ✅ 持有 timer，避免被释放
    private var appTickerTimer: JobsSwiftTimerProtocol?

    var isDeviceBlocked: Bool {
        JobsDeviceLaunchGate.shared.isDeviceBlocked
    }

    #if DEBUG
    private(set) var debugDidInitializeBusiness = false
    #endif

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        let decision = JobsDeviceLaunchGate.shared.evaluateAtLaunch()
        guard !decision.isDeviceBlocked else {
            print("[JobsDeviceLaunchGate] 已阻断业务初始化，等待Scene展示拦截页")
            return true
        }
        CrashLogCenter.shared.startMonitoring()
        SA()
        return true
    }
    // MARK: UISceneSession Lifecycle
    func application(_ application: UIApplication,
                     didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        guard JobsDeviceLaunchGate.shared.allowsBusinessInitialization else {
            return
        }
        JobsSceneCoordinator.discard(sceneSessions)
    }
    // ================================== CrashLog: Safe Exit Marker ==================================
    func applicationWillTerminate(_ application: UIApplication) {
        guard JobsDeviceLaunchGate.shared.allowsBusinessInitialization else {
            return
        }
        // terminate 不是每次都会走到，但能走到就写安全点
        CrashLogCenter.shared.markSafeExitPoint()
    }
}
#endif
// MARK: - Local Notifications
extension AppDelegate {

    func setupLocalNotificationsIfNeeded() {
        guard JobsDeviceLaunchGate.shared.allowsBusinessInitialization else {
            return
        }
        let center = UNUserNotificationCenter.current()
        // delegate
        #if canImport(Flutter)
        center.delegate = self
        #else
        center.delegate = self
        #endif
        // 首次授权弹窗会使测试宿主 inactive，阻塞真实的前后台计时器回归。
        guard ProcessInfo.processInfo.environment["JOBS_HOSTED_TESTS"] != "1" else {
            return
        }
        var options: UNAuthorizationOptions = [.alert, .badge]
        #if !os(tvOS)
        options.insert(.sound)
        #endif
        center.requestAuthorization(options: options) { granted, error in
            if let error {
                log("requestAuthorization error: \(error)")
                return
            }
            log(granted ? "Notification permission granted." : "Notification permission denied.")
        }
    }
}
#if canImport(Flutter)
// FlutterAppDelegate 已经遵循 UNUserNotificationCenterDelegate，所以这里只 override
extension AppDelegate {

    override func userNotificationCenter(_ center: UNUserNotificationCenter,
                                         willPresent notification: UNNotification,
                                         withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        guard JobsDeviceLaunchGate.shared.allowsBusinessInitialization else {
            completionHandler([])
            return
        }
        #if os(tvOS)
        completionHandler([.banner, .badge])
        #else
        if #available(iOS 14.0, *) {
            completionHandler([.banner, .sound, .badge])
        } else {
            completionHandler([.alert, .sound, .badge])
        }
        #endif
    }

    override func userNotificationCenter(_ center: UNUserNotificationCenter,
                                         didReceive response: UNNotificationResponse,
                                         withCompletionHandler completionHandler: @escaping () -> Void) {
        completionHandler()
    }
}
#else
// 非 Flutter 分支需要自己声明协议
extension AppDelegate: UNUserNotificationCenterDelegate {

    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                willPresent notification: UNNotification,
                                withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        guard JobsDeviceLaunchGate.shared.allowsBusinessInitialization else {
            completionHandler([])
            return
        }
        #if os(tvOS)
        completionHandler([.banner, .badge])
        #else
        if #available(iOS 14.0, *) {
            completionHandler([.banner, .sound, .badge])
        } else {
            completionHandler([.alert, .sound, .badge])
        }
        #endif
    }

    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                didReceive response: UNNotificationResponse,
                                withCompletionHandler completionHandler: @escaping () -> Void) {
        completionHandler()
    }
}
#endif
extension AppDelegate {

    func SA() {
        guard JobsDeviceLaunchGate.shared.allowsBusinessInitialization else {
            return
        }
        #if DEBUG
        debugDidInitializeBusiness = true
        print("[JobsDeviceLaunchGate] 开始正常业务初始化")
        #endif
        do {
            try JobsThemeCenter.shared.configure(resource: "JobsThemeResources")
        } catch {
            NSLog("JobsTheme 数据包加载失败：%@",
                  error.localizedDescription)
        }
        setupLocalNotificationsIfNeeded()
        #if canImport(Flutter)
        _ = flutterEngine
        #endif
        if let (minV, maxV) = [3,
                               1,
                               9,
                               7].minMax() {
            print(minV,
                  maxV)   // 1 9
        }
        App显示语言环境配置()
        日志框架接入()
        #if DEBUG
        VCDebugDeallocDebug.install()
        setupDebugPanel()
        //        循环打印当前的时间()
        #endif
        udSave()
        udRead()
        udSaveAge()
        udReadAge()
        Subscript_Character()
        Subscript_Array()
        Subscript_Dictionary()
        /// 没写 CodingKeys 时：用 keyDecodingStrategy 的规则。
        /// 写了 CodingKeys：以 CodingKeys 为准（手动指定是什么就是什么）。
        JSONDecoder_CodingKeys()
        JSONDecoder_keyDecodingStrategy()
        JSONDecoder解析字段处理时间()
        JSONDecoder嵌套JSON数组解析()
        JSONDecoder嵌套对象()
        OrderedDictionary测试()
        GK配置()
        全局比例尺()
        安全Push和Present()
        启动检测()
        日志打印()
        LiveChat配置()
        智能键盘配置()
        多语言化()
    }
}

extension AppDelegate {

    struct UserInfoModel: Codable {

        let id: Int
        let name: String
        let isVIP: Bool
    }

    func 循环打印当前的时间() {
        do {
            appTickerTimer = JobsTimer(kind: .displayLink,
                                       config: JobsSwiftTimerConfig(interval: 1,
                                                                    repeats: true,
                                                                    tolerance: 0.002,
                                                                    queue: .main,
                                                                    runLoop: .main,
                                                                    runLoopMode: .common,
                                                                    pauseInBackground: true,
                                                                    autoManageAppState: true)) {
                /// 日期打印（这里只是打印，不触碰 UI，不需要 MainActor）
                print(Date().formatted(date: .numeric,
                                       time: .standard))
            }
                .start()
        }
    }

    func App显示语言环境配置() {
        Bundle.enableLanguageOverride()
        Bundle.setLanguageBundle(LanguageManager.shared.localizedBundle)
    }

    func 日志框架接入() {
        dynamicLogLevel = .verbose   // Debug 包：全开
        // dynamicLogLevel = .warning // Release 包：只保留 warn/error
        // 新系统只注册统一日志，避免重复输出及 DDTTYLogger 的迁移告警。
        if #available(iOS 10.0, *) {
            DDLog.add(DDOSLogger.sharedInstance)
        } else if let logger = DDTTYLogger.sharedInstance {
            DDLog.add(logger)
        }
    /// 写入文件日志（线上排查神器）
    //        let fileLogger = DDFileLogger()                 // 文件 logger
    //        fileLogger.rollingFrequency = 60 * 60 * 24      // 每 24h 滚动一个新文件
    //        fileLogger.logFileManager.maximumNumberOfLogFiles = 7
    //        DDLog.add(fileLogger)
    }
    /// 存对象
    func udSave() {
        UD.save(UserInfoModel(id: 1001,
                              name: "Jobs",
                              isVIP: true),
                forKey: "kUserInfo")
    }
    /// 取对象
    func udRead() {
        // 读取时指定类型
        if let loadedUser = UD.load(UserInfoModel.self,
                                    forKey: "kUserInfo") {
            print(loadedUser.id)     // 1001
            print(loadedUser.name)   // Jobs
            print(loadedUser.isVIP)  // true
        } else {
            print("还没有存过用户信息")
        }
    }
    /// 存 Int
    func udSaveAge() {
        let age = 18
        UD.save(age,
                forKey: "kUserAge")   // T = Int（Int: Codable）
    }
    /// 取 Int
    func udReadAge() {
        let age: Int? = UD.load(Int.self,
                                forKey: "kUserAge")
        if let age {
            print("当前年龄：\(age)")
        } else {
            print("还没有存过年龄")
        }
    }
}

extension AppDelegate {

    func Subscript_Character() {
        let s = "Jobs"
        print(s[1] as Any)   // Optional("o")
        print(s[10] as Any)  // nil
    }

    func Subscript_Array() {
        let arr = [10,
                   20,
                   30]
        let a = arr[safe: 1]              // Optional(20)
        let b = arr[safe: 99]             // nil
        print(a as Any)   // Optional(20)
        print(b as Any)  // nil
    }

    func Subscript_Dictionary() {
        let dict = ["a": 1, "b": 2]
        let x = dict[safe: "a"]                 // Optional(1)
        let y = dict[safe: "zzz"]               // nil
        print(x as Any)   // Optional("1")
        print(y as Any)   // nil
    }
}

extension AppDelegate {

    /// JSONDecoder解析字段@用CodingKeys处理Json字段名和模型名不一致以及忽略字段（age）
    func JSONDecoder_CodingKeys() {
        let json = """
        {
          "user_id": 1,
          "user_name": "Jobs"
        }
        """  .data(using: .utf8)!
        struct User: Codable {

            let userId: Int
            let userName: String
            let age: Int? = nil  // 👈 想忽略:在下面的 `enum CodingKeys: String, CodingKey` 里面不做映射,并且给予默认值（否则语法错误）
            /// 模型名 = 服务器字段名
            /// 如果属性不写在 `CodingKeys` 里，就不会被编解码
            /// 结论：最好写 CodingKeys。keyDecodingStrategy不是万能的
            enum CodingKeys: String,
                             CodingKey {

                case userId   = "user_id"
                case userName = "user_name"
            }
        }
        do {
            let user = try JSONDecoder.make { _ in }
                .decode(User.self,
                        from: json)
            print(user.userId,
                  user.userName) // 1 Jobs true
        } catch {
            print("❌ 解析失败：\(error)")
        }
    }
    /// JSONDecoder解析字段@用keyDecodingStrategy处理Json字段名和模型名不一致
    func JSONDecoder_keyDecodingStrategy() {
        let json = """
        {
          "user_id": 1,
          "user_name": "Jobs"
        }
        """  .data(using: .utf8)!
        struct User: Codable {

            let userId: Int
            let userName: String
        }
        do {
            let user = try JSONDecoder.make { _ in }
                .bykeyDecodingStrategy(.convertFromSnakeCase) // 👈 关键
            .decode(User.self,
                    from: json)
            print(user.userId,
                  user.userName) // 1 Jobs true
        } catch {
            print("❌ 解析失败：\(error)")
        }
    }

    func JSONDecoder解析字段处理时间() {
        let json = """
        {
          "id": 1,
          "created_at": "2025-11-18 16:39:00"
        }
        """  .data(using: .utf8)!
        struct Post: Codable {

            let id: Int
            let createdAt: Date
        }
        let decoder = JSONDecoder.make { _ in }
            .bykeyDecodingStrategy(.convertFromSnakeCase)
            .byDateDecodingStrategy(
            .formatted(DateFormatter
                .jobsMake { _ in }
                .byDateFormat("yyyy-MM-dd HH:mm:ss")
                .byLocale(Locale(identifier: "en_US_POSIX"))))
        do {
            let post = try decoder.decode(Post.self,
                                          from: json)
            print(post.createdAt)
        } catch {
            print("❌ 解析失败：\(error)")
        }
    }

    func JSONDecoder嵌套JSON数组解析() {
        let json = """
        [
          { "id": 1, "name": "A" },
          { "id": 2, "name": "B" }
        ]
        """  .data(using: .utf8)!
        struct User: Codable {

            let id: Int
            let name: String
        }
        do {
            let users = try JSONDecoder.make { _ in }
                .decode([User].self,
                        from: json)
            print(users.count) // 2
        } catch {
            print("❌ 解析失败：\(error)")
        }
    }

    func JSONDecoder嵌套对象() {
        let json = """
        {
          "code": 0,
          "message": "ok",
          "data": {
            "id": 1,
            "name": "Jobs"
          }
        }
        """  .data(using: .utf8)!
        struct APIResponse<T: Codable>: Codable {

            let code: Int
            let message: String
            let data: T
        }
        struct User: Codable {

            let id: Int
            let name: String
        }
        do {
            let resp = try JSONDecoder.make { _ in }
                .decode(APIResponse<User>.self,
                        from: json)
            let user = resp.data
            print(user) // 2
        } catch {
            print("❌ 解析失败：\(error)")
        }
    }

    func OrderedDictionary测试() {
        let d1: [String: JSONValue] = [
            "sd": .int(1),
            "fg": .string("2"),
            "pi": .double(3.14159),
            "flag": .bool(true),
            "list": .array([.int(1),
                            .int(2)]),
            "config": .object([
                        "debug": .bool(false),
                        "threshold": .double(0.75)
                    ]),
            "nothing": .null
        ]
        let d2 = [1,
                  2,
                  3,
                  4]
        let d3 = [
            "sd": "1",
            "ff": "2",
            "fff": "3",
            "fdf": "4"
        ]
        let d4: OrderedDictionary<String, String> = [
            "hi":  "1",
            "mo":  "2",
            "do": "3",
            "gg": "4"
        ]
        for (k, v) in d4 {
            // ✅ 一定是 sd, ff, fff, fdf
            print(k,
                  v)
        }
        log(d1)
        log(d2)
        log(d3)
        for key in d3.keys.sorted() {
            print(key,
                  d3[key] as Any)
        }
        print(type(of: d3))
        dump(d3)
        for (k, v) in d3 {
            print(k,
                  v)
        }
    }
}

extension AppDelegate {

    func GK配置() {
        GKNavigationBarConfigure
            .bySetupDefault()
            .byAwake()
            .byBackground(JobsCor.systemBackground)
            .byTitleCor(JobsCor.label)
            .byTitleFont(JobsFont.systemFont(ofSize: 18,
                                             weight: .semibold))
    }

    func 全局比例尺() {
        JobsScale.setup(designWidth: 375,
                        designHeight: 812,
                        useSafeArea: false)
    }

    func 安全Push和Present() {
        JobsSafePushSwizzler.enable()      // 只拦 push
        JobsSafePresentSwizzler.enable()   // 只拦 present
    }

    func 启动检测() {
        AppLaunchManager.handleLaunch(firstInstall: {
            log("🚀 新用户引导 / 初始化配置")
        },
                                      firstToday: {
            log("☀️ 每日签到弹窗 / 刷新缓存")
        },
                                      normal: {
            log("➡️ 正常启动 / 常规逻辑")
        })
    }

    func 日志打印() {
        #if DEBUG
        JobsLog.enabled = true
        #else
        JobsLog.enabled = false    // Release 关闭日志
        #endif
        JobsLog.showThread = true
    }

    func LiveChat配置() {
        // LiveChat 许可证 ID（到 LiveChat 后台可查看）
        LiveChat.licenseId = AppKeys.liveChatKey      // 必填
        // 可选：减少预聊天表单输入
        LiveChat.name  = "Jobs"
        LiveChat.email = "jobs@example.com"
        // 可选：把用户归到指定客服分组（注意：groupId 必须有效，否则可能加载不出来）
        LiveChat.groupId = "77"
        // 可选：自定义变量（用于上下文）
        LiveChat.setVariable(withKey: "userId",
                             value: "123456")
    }

    func 智能键盘配置() {
        IQKeyboardManager.shared.isEnabled = true
        IQKeyboardManager.shared.resignOnTouchOutside = true
        IQKeyboardManager.shared.keyboardDistance = 0
        IQKeyboardToolbarManager.shared.isEnabled = false
    }

    @objc private func syncWidgetLanguage() {
        let bundle = LanguageManager.shared.localizedBundle
        let strings = Dictionary(uniqueKeysWithValues: JobsSwiftWidgetSharedStore.localizationKeys.map { key in
            (key, bundle.localizedString(forKey: key, value: key, table: nil))
        })
        JobsSwiftWidgetSharedStore.saveLocalization(languageCode: LanguageManager.shared.currentLanguageCode,
                                               strings: strings)
        #if canImport(WidgetKit)
        WidgetCenter.shared.reloadTimelines(ofKind: JobsSwiftWidgetSharedStore.widgetKind)
        #endif
    }

    func 多语言化() {
        TRLang.bundleProvider = {
            LanguageManager.shared.localizedBundle
        }
        TRLang.localeCodeProvider = {
            LanguageManager.shared.currentLanguageCode
        }
        NotificationCenter.default.removeObserver(self, name: .JobsLanguageDidChange, object: nil)
        NotificationCenter.default.addObserver(self,
                                               selector: #selector(syncWidgetLanguage),
                                               name: .JobsLanguageDidChange,
                                               object: nil)
        syncWidgetLanguage()
    }
}
