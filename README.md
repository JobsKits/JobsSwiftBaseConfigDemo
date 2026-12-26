# **iOS**@[**Swift**](https://developer.apple.com/swift/)<font color=red>靶场项目</font>蓝皮书📘

[![Swift · UIKit](https://img.shields.io/badge/Swift-UIKit-cf4c22?logo=swift&logoColor=white)](./JobsSwiftBaseConfigDemo.xcodeproj/project.pbxproj) [![主 App 最低 iOS 版本](https://img.shields.io/badge/dynamic/regex?url=https://raw.githubusercontent.com/JobsKits/JobsSwiftBaseConfigDemo/main/Podfile&search=JOBS_DEPLOYMENT_TARGET%20%3D%20%27%28%5B0-9.%5D%2B%29%27&replace=%241%2B&label=iOS&color=0369a1)](./Podfile) [![CI 默认 Xcode](https://img.shields.io/badge/dynamic/regex?url=https://raw.githubusercontent.com/JobsKits/JobsSwiftBaseConfigDemo/main/.github/workflows/build_simulator_app.yml&search=Xcode_%28%5B0-9.%5D%2B%29%5B.%5Dapp&replace=%241&label=Xcode%20CI&color=1666ac&logo=xcode&logoColor=white)](./.github/workflows/build_simulator_app.yml) [![锁文件记录的 CocoaPods 版本](https://img.shields.io/badge/dynamic/yaml?url=https://raw.githubusercontent.com/JobsKits/JobsSwiftBaseConfigDemo/main/Podfile.lock&query=%24.COCOAPODS&label=CocoaPods&color=9b3b3b&logo=cocoapods&logoColor=white)](./Podfile.lock) [![Simulator · main](https://img.shields.io/github/actions/workflow/status/JobsKits/JobsSwiftBaseConfigDemo/build_simulator_app.yml?branch=main&label=Simulator&logo=githubactions&logoColor=white)](https://github.com/JobsKits/JobsSwiftBaseConfigDemo/actions/workflows/build_simulator_app.yml?query=branch%3Amain) [![GitHub Stars](https://img.shields.io/github/stars/JobsKits/JobsSwiftBaseConfigDemo?style=flat&logo=github&logoColor=white&color=a66c00)](https://github.com/JobsKits/JobsSwiftBaseConfigDemo) [![GitHub Forks](https://img.shields.io/github/forks/JobsKits/JobsSwiftBaseConfigDemo?style=flat&color=2563a9)](https://github.com/JobsKits/JobsSwiftBaseConfigDemo/forks) [![未关闭的 Issue](https://img.shields.io/github/issues/JobsKits/JobsSwiftBaseConfigDemo?color=c05621)](https://github.com/JobsKits/JobsSwiftBaseConfigDemo/issues) [![开放的 PR](https://img.shields.io/github/issues-pr/JobsKits/JobsSwiftBaseConfigDemo?label=PRs&color=6554b9)](https://github.com/JobsKits/JobsSwiftBaseConfigDemo/pulls) [![最近提交](https://img.shields.io/github/last-commit/JobsKits/JobsSwiftBaseConfigDemo?color=b43671)](https://github.com/JobsKits/JobsSwiftBaseConfigDemo/commits/main/) [![GitHub 统计的语言数](https://img.shields.io/github/languages/count/JobsKits/JobsSwiftBaseConfigDemo?color=0f766e)](https://github.com/JobsKits/JobsSwiftBaseConfigDemo) [![GitHub 统计的代码大小](https://img.shields.io/github/languages/code-size/JobsKits/JobsSwiftBaseConfigDemo?color=0369a1)](https://github.com/JobsKits/JobsSwiftBaseConfigDemo/tree/main) [![许可证](https://img.shields.io/github/license/JobsKits/JobsSwiftBaseConfigDemo?color=31783f)](./LICENSE)

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、🎯 项目白皮书](#jobs-toc-heading-2)
  - [1.1、首页导航与设置](#lab-navigation)
  - [1.2、媒体选择、九宫格与头像轮播](#lab-media)
  - [1.3、本地数据库与离线消息](#lab-database)
  - [1.4、文字识别、远程控制与增强现实](#lab-hardware)
  - [1.5、网络联调与自动巡检](#project-checks)
  - [1.6、工程维护与阅读入口](#guide-links)
- [二、👥 项目配置支持](#jobs-toc-heading-9)
  - [1、开发周边支持](#jobs-toc-heading-10)
  - [2、系统环境配置](#jobs-toc-heading-11)
  - [3、第三方代码管理工具的配置](#jobs-toc-heading-12)
  - [4、一些适用于Swift的第三方框架（持续更新...）](#jobs-toc-heading-13)
    - [4.1、DeviceKit](#jobs-toc-heading-14)
    - [4.2、HandyJSON](#jobs-toc-heading-15)
    - [4.3、SnapKit](#jobs-toc-heading-16)
    - [4.4、Alamofire](#jobs-toc-heading-17)
    - [4.5、Moya](#jobs-toc-heading-18)
    - [4.6、ESPullToRefresh](#jobs-toc-heading-19)
    - [4.7、RxSwift](#jobs-toc-heading-20)
    - [4.8、数据库抽象层与高频 I/O 对比](#jobs-toc-heading-21)
    - [4.8.1、具体高频 I/O 场景选型矩阵](#jobs-toc-heading-22)
    - [4.8.2、高频 I/O 落地规则与实测口径](#jobs-toc-heading-23)
    - [4.9、ObjectBox Swift](#jobs-toc-heading-24)
    - [4.10、注入调试](#jobs-toc-heading-25)
  - [5、💥火力全开配置Info.plist](#jobs-toc-heading-26)
  - [6、APP名](#jobs-toc-heading-27)
    - [6.1、CFBundleName](#jobs-toc-heading-28)
    - [6.2、桌面名](#jobs-toc-heading-29)
  - [7、利用\*.xcconfig配置Xcode工程项目](#jobs-toc-heading-30)
    - [7.1、新建配置文件](#jobs-toc-heading-31)
    - [7.2、自动识别关联](#jobs-toc-heading-32)
    - [7.3、\*.xcconfig里面的内容](#jobs-toc-heading-33)
  - [8、应用程序图片](#jobs-toc-heading-34)
    - [8.1、iOS](#jobs-toc-heading-35)
    - [8.2、Android](#jobs-toc-heading-36)
  - [9、📦 Swift.Package](#jobs-toc-heading-37)
  - [10、依赖安装与构建挂载脚本](#jobs-toc-heading-38)
  - [11、其他](#jobs-toc-heading-39)
  - [12、iPhone Duo 自适应与验收](#iphone-duo)
- [三、💻代码讲解](#jobs-toc-heading-41)
  - [1、平台区分引用库](#jobs-toc-heading-42)
  - [2、⛓️懒加载+链式调用](#jobs-toc-heading-43)
    - [2.1、🏷️UILabel](#jobs-toc-heading-44)
    - [2.2、🔘UIButton](#UIButton)
      - [2.2.1、🔘普通按钮](#jobs-toc-heading-46)
      - [2.2.2、⏰ 计数按钮](#jobs-toc-heading-47)
        - [2.2.2.1、⏰ 计时按钮（创建方案一）](#jobs-toc-heading-48)
        - [2.2.2.2、⏰ 计时按钮（创建方案二）](#jobs-toc-heading-49)
      - [2.2.3、🔘 网络图按钮@背景图/前景图](#jobs-toc-heading-50)
      - [2.2.4、🔘 旋转图形与动态时钟图标（内核基于JobsSwiftTimer）](#jobs-toc-heading-51)
      - [2.2.5、JobsButton](#jobs-toc-heading-52)
    - [2.3、UITableView](#jobs-toc-heading-53)
    - [2.4、UICollectionView](#jobs-toc-heading-54)
      - [2.4.1、钱包卡片堆叠 ➤ JobsWalletCard](#jobs-toc-heading-55)
    - [2.5、UICollectionViewFlowLayout](#jobs-toc-heading-56)
    - [2.6、UIImageView](#jobs-toc-heading-57)
    - [2.7、UIToolbar](#jobs-toc-heading-58)
    - [2.8、UIBarButtonItem](#jobs-toc-heading-59)
    - [2.9、🌍WKWebView](#jobs-toc-heading-60)
    - [2.10、🌍BaseWebView](#jobs-toc-heading-61)
    - [2.11、✍️UITextField](#jobs-toc-heading-62)
      - [2.11.1、📮 邮箱输入框](#jobs-toc-heading-63)
      - [2.11.2、🔒 密码输入框](#jobs-toc-heading-64)
      - [2.11.3、JobsTextField](#jobs-toc-heading-65)
    - [2.12、✍️UITextView](#jobs-toc-heading-66)
      - [2.12.1、基础样式](#jobs-toc-heading-67)
      - [2.12.2、富文本展示](#jobs-toc-heading-68)
    - [2.13、GKNavigationBarSwift](#jobs-toc-heading-69)
    - [2.14、👋 手势的封装（使用）](#jobs-toc-heading-70)
    - [2.15、进度条](#jobs-toc-heading-71)
      - [2.15.1、系统进度条](#jobs-toc-heading-72)
      - [2.15.2、自定义进度条 ➤ JobsProgressBar（内核基于JobsSwiftTimer）](#jobs-toc-heading-73)
    - [2.16、带箭头的对话框 ➤ JobsDialogBox](#jobs-toc-heading-74)
    - [2.16、动效数字标签（内核基于JobsSwiftTimer）](#jobs-toc-heading-75)
    - [2.17、UIAlertController](#jobs-toc-heading-76)
  - [3、📏 设备尺寸相关](#jobs-toc-heading-77)
    - [3.1、📏 按比例（默认比例1）获取屏幕宽高@兼容设备横竖屏](#jobs-toc-heading-78)
    - [3.2、📏 全局比例尺](#jobs-toc-heading-79)
  - [4、🖨️ 日志打印工具的封装使用](#jobs-toc-heading-80)
  - [5、避免从 XIB/Storyboard 初始化](#jobs-toc-heading-81)
  - [6、🖼️ 使用Color Set](#jobs-toc-heading-82)
  - [7、网络鉴权Code的封装](#jobs-toc-heading-83)
  - [8、富文本相关](#jobs-toc-heading-84)
    - [8.1、数据层（转换）](#jobs-toc-heading-85)
    - [8.2、UI层（设置）](#jobs-toc-heading-86)
    - [8.3、配置层](#jobs-toc-heading-87)
    - [8.4、将不同的数据合二为一 ➤ 普通字符串➕富文本字符串](#jobs-toc-heading-88)
    - [8.5、Markdown 文档浏览器](#jobs-toc-heading-89)
  - [9、弱引用的等价写法](#jobs-toc-heading-90)
  - [10、对通知名的封装](#jobs-toc-heading-91)
  - [11、回调主线程（2大手段）](#jobs-toc-heading-92)
    - [11.1、C.GCD系列@传统轻量](#jobs-toc-heading-93)
    - [11.2、Swift.Concurrency.MainActor（执行器层）@现代推荐方式](#jobs-toc-heading-94)
  - [12、Block/闭包 的安全调用](#jobs-toc-heading-95)
  - [13、Then（自定义/使用）](#jobs-toc-heading-96)
  - [14、对SnapKit的封装使用](#jobs-toc-heading-97)
  - [15、🧭 自定义导航栏](#jobs-toc-heading-98)
    - [15.1、基于控制器层的自定义导航栏@GKNavigationBarSwift的二次封装和使用](#jobs-toc-heading-99)
    - [15.2、基于视图层的自定义导航栏](#jobs-toc-heading-100)
  - [16、获取高频系统关键量](#jobs-toc-heading-101)
  - [17、推页面@带参数（push/present）](#jobs-toc-heading-102)
  - [18、依据字符串加载图片资源（本地/网络）](#jobs-toc-heading-103)
    - [18.1、取本地图片](#jobs-toc-heading-104)
    - [18.2、取网络图片@Kingfisher](#jobs-toc-heading-105)
    - [18.3、取网络图片@SDWebImage](#jobs-toc-heading-106)
    - [18.4、JobsIconfont 全功能门面](#jobs-toc-heading-107)
  - [19、点击事件的封装](#jobs-toc-heading-108)
    - [19.1、封装在UIControl 层的点击事件](#jobs-toc-heading-109)
    - [19.2、封装在UIButton 层的点击事件](#jobs-toc-heading-110)
  - [20、🌡️ 启动检测](#jobs-toc-heading-111)
  - [21、🍡 （普通）字符串](#jobs-toc-heading-112)
    - [21.1、🍡 通用格式的转换](#jobs-toc-heading-113)
    - [21.2、🍡 字符串加载图片资源](#jobs-toc-heading-114)
    - [21.3、🍡 字符串打开](#jobs-toc-heading-115)
    - [21.4、🍡 字符串取色🎨（校验规定格式）](#jobs-toc-heading-116)
    - [21.5、对全局普通的字符串进行多语言国际化的处理](#jobs-toc-heading-117)
    - [21.6、条形码](#jobs-toc-heading-118)
    - [21.7、二维码](#jobs-toc-heading-119)
    - [21.8、字符串裁剪](#jobs-toc-heading-120)
  - [22、⏰ 计时器（按钮）的封装](#jobs-toc-heading-121)
    - [22.1、⏰（NSTimer/GCD/DisplayLink/RunLoop）统一协议方便调用](#jobs-toc-heading-122)
    - [22.2、JobsSwiftTimer 的使用](#jobs-toc-heading-123)
    - [22.3、JobsSwiftTimerMgr 列表与页面生命周期治理](#jobs-toc-heading-124)
    - [22.4、计数按钮（内核基于JobsSwiftTimer）](#jobs-toc-heading-125)
  - [23、跑马灯+轮播图（内核基于JobsSwiftTimer）](#jobs-toc-heading-126)
  - [24、计划任务（内核基于JobsSwiftTimer）](#jobs-toc-heading-127)
  - [25、红包雨（内核基于JobsSwiftTimer）](#jobs-toc-heading-128)
  - [26、网络数据的监听（内核基于JobsSwiftTimer）](#jobs-toc-heading-129)
    - [26.1、监听：数据来源 + 上行⬆️ / 下载⬇️](#jobs-toc-heading-130)
    - [26.2、监听第一次数据源](#jobs-toc-heading-131)
  - [27、旋转的抽奖轮盘（内核基于JobsSwiftTimer）](#jobs-toc-heading-132)
  - [28、自定义进度条（内核基于JobsSwiftTimer）](#jobs-toc-heading-133)
  - [29、控制器添加背景图](#jobs-toc-heading-134)
  - [30、弹出窗](#jobs-toc-heading-135)
    - [30.1、JobsToast](#jobs-toc-heading-136)
    - [30.2、UIAlertController](#jobs-toc-heading-137)
  - [31、调用系统设备（内部有鉴权@需配置Info.plist](#jobs-toc-heading-138)
    - [31.1、调用iOS系统相机@照相](#jobs-toc-heading-139)
    - [31.2、调用iOS系统相机@录像](#jobs-toc-heading-140)
    - [31.3、调用iOS系统相册@选照片](#jobs-toc-heading-141)
    - [31.4、调用iOS系统相册@选视频](#jobs-toc-heading-142)
  - [32、📖 SDWebImage](#jobs-toc-heading-143)
    - [32.1、SDAnimatedImage](#jobs-toc-heading-144)
  - [33、悬浮视图](#jobs-toc-heading-145)
  - [34、旋转视图](#jobs-toc-heading-146)
  - [35、角标提示@右上角提示文案](#jobs-toc-heading-147)
  - [36、条件编译](#jobs-toc-heading-148)
    - [36.1、DEBUG 模式下才允许做的事](#jobs-toc-heading-149)
    - [36.2、代码启用（当引入某第三方后）](#jobs-toc-heading-150)
  - [37、💼 Bundle](#jobs-toc-heading-151)
  - [38、返回到上一页](#jobs-toc-heading-152)
  - [39、给控制器带上导航控制器](#jobs-toc-heading-153)
    - [39.1、SceneDelegate 多场景与窗口会话 Demo](#jobs-toc-heading-154)
    - [39.2、Xcode 27 / iOS 27 SDK 生命周期配置](#jobs-toc-heading-155)
  - [40、NavigationBar的显隐控制](#jobs-toc-heading-156)
    - [40.1、对系统的导航栏](#jobs-toc-heading-157)
    - [40.2、对GKNavigationBarSwift](#jobs-toc-heading-158)
  - [41、修改状态栏颜色@当前控制器页面](#jobs-toc-heading-159)
  - [42、动画](#jobs-toc-heading-160)
  - [43、多语言国际化](#jobs-toc-heading-161)
    - [43.1、对info.plist文件里面用到的字符串进行多语言国际化的处理](#jobs-toc-heading-162)
    - [43.2、对全局普通的字符串进行多语言国际化的处理](#jobs-toc-heading-163)
  - [44、PDF](#jobs-toc-heading-164)
  - [45、软键盘退出](#jobs-toc-heading-165)
  - [46、UITableViewCell  的数据配置体系（UICollectionViewCell 同理）](#jobs-toc-heading-166)
  - [47、真机/模拟器区分](#jobs-toc-heading-167)
  - [48、有序字典](#jobs-toc-heading-168)
  - [49、安全取值](#jobs-toc-heading-169)
  - [50、UserDefaults.standard](#jobs-toc-heading-170)
    - [50.1、存取对象](#jobs-toc-heading-171)
    - [50.2、存取Swift的基本数据类型](#jobs-toc-heading-172)
  - [51、屏幕常亮](#jobs-toc-heading-173)
  - [52、（全局）协议传参（支持不定参数）](#jobs-toc-heading-174)
    - [52.1、正向传参数：byData](#jobs-toc-heading-175)
    - [52.2、逆向传参数：sendResult ➤ onResult](#jobs-toc-heading-176)
  - [53、JXSegmentedView](#jobs-toc-heading-177)
  - [54、Debug](#jobs-toc-heading-178)
    - [54.1、Debug模式下弹窗检测是否释放UIViewController](#jobs-toc-heading-179)
- [四、Swift 语言特性](#jobs-toc-heading-180)
  - [1、注解](#jobs-toc-heading-181)
    - [1.1、系统注解](#jobs-toc-heading-182)
      - [1.1.1、@available(...)/ @unavailable(...)](#jobs-toc-heading-183)
      - [1.1.2、@main指定程序入口](#jobs-toc-heading-184)
      - [1.1.3、@inlinable/ @usableFromInline](#jobs-toc-heading-185)
      - [1.1.4、@frozen](#jobs-toc-heading-186)
      - [1.1.5、@discardableResult](#jobs-toc-heading-187)
      - [1.1.6、@escaping](#jobs-toc-heading-188)
      - [1.1.7、@autoclosure](#jobs-toc-heading-189)
      - [1.1.8、@Sendable](#jobs-toc-heading-190)
      - [1.1.9、@MainActor/ 自定义 @globalActor](#jobs-toc-heading-191)
      - [1.1.10、@preconcurrency](#jobs-toc-heading-192)
      - [1.1.11、@objc/ @objcMembers/ @nonobjc](#jobs-toc-heading-193)
      - [1.1.12、@warn\_unqualified\_access](#jobs-toc-heading-194)
      - [1.1.13、@dynamicMemberLookup & @dynamicCallable](#jobs-toc-heading-195)
      - [1.1.14、@resultBuilder](#jobs-toc-heading-196)
      - [1.1.15、@testable import ModuleName](#jobs-toc-heading-197)
      - [1.1.16、@IBAction/ @IBOutlet](#jobs-toc-heading-198)
      - [1.1.17、@IBInspectable/ @IBDesignable](#jobs-toc-heading-199)
      - [1.1.18、@NSManaged](#jobs-toc-heading-200)
      - [1.1.19、@NSCopying](#jobs-toc-heading-201)
      - [1.1.20、@State/@Binding/@StateObject/@ObservedObject/@Environment/@EnvironmentObject/@AppStorage/@SceneStorage/@FocusState](#jobs-toc-heading-202)
      - [1.1.21、@Published](#jobs-toc-heading-203)
      - [1.1.22、@unchecked](#jobs-toc-heading-204)
      - [1.1.23、@resultBuilder](#jobs-toc-heading-205)
      - [1.1.24、@ViewBuilder](#jobs-toc-heading-206)
      - [1.1.25、@SceneBuilder](#jobs-toc-heading-207)
      - [1.1.26、@ToolbarContentBuilder](#jobs-toc-heading-208)
      - [1.1.27、@CommandsBuilder](#jobs-toc-heading-209)
      - [1.1.28、@LibraryContentBuilder](#jobs-toc-heading-210)
    - [1.2、🙋 自定义注解](#jobs-toc-heading-211)
  - [2、协议](#jobs-toc-heading-212)
  - [3、属性](#jobs-toc-heading-213)
    - [3.1、存储属性](#jobs-toc-heading-214)
    - [3.2、计算属性](#jobs-toc-heading-215)
    - [3.3、类型属性](#jobs-toc-heading-216)
    - [3.4、延迟存储属性（懒加载）](#jobs-toc-heading-217)
    - [3.5、属性观察器](#jobs-toc-heading-218)
  - [4、属性包装器 @propertyWrapper](#jobs-toc-heading-219)
  - [5、💼 Swift 闭包](#jobs-toc-heading-220)
    - [5.1、闭包表达式](#jobs-toc-heading-221)
    - [5.2、Swift 里的闭包分类](#jobs-toc-heading-222)
      - [5.2.1、🌪️ 尾随闭包（语法糖）](#jobs-toc-heading-223)
      - [5.2.2、逃逸@escaping/非逃逸闭包](#jobs-toc-heading-224)
      - [5.2.3、自动（惰性）闭包@autoclosure](#jobs-toc-heading-225)
    - [5.3、闭包的简写](#jobs-toc-heading-226)
    - [5.4、避免循环引用](#jobs-toc-heading-227)
  - [6、Swift 运算符重载](#jobs-toc-heading-228)
  - [7、单例](#jobs-toc-heading-229)
    - [7.1、无法主动销毁的单例](#jobs-toc-heading-230)
      - [7.1.1、推荐写法](#jobs-toc-heading-231)
      - [7.1.2、其他写法（对比）](#jobs-toc-heading-232)
    - [7.2、可以主动销毁的单例](#jobs-toc-heading-233)
  - [8、Swift派发（Dispatch）](#jobs-toc-heading-234)
    - [8.1、静态派发](#jobs-toc-heading-235)
    - [8.2、虚拟派发](#jobs-toc-heading-236)
    - [8.3、动态派发](#jobs-toc-heading-237)
    - [8.4、直接派发](#jobs-toc-heading-238)
  - [9、Swift 高阶函数](#jobs-toc-heading-239)
    - [9.1、joined()](#jobs-toc-heading-240)
  - [10、Swift 没有直接的KVO](#jobs-toc-heading-241)
  - [11、throw/do/try/catch/finally](#jobs-toc-heading-242)
  - [12、⏰ 定时器](#jobs-toc-heading-243)
    - [12.1、定时器分类](#jobs-toc-heading-244)
      - [12.1.1、Foundation.Timer（NSTimer）](#jobs-toc-heading-245)
      - [12.1.2、DispatchSourceTimer（GCD 计时器）](#jobs-toc-heading-246)
      - [12.1.3、CADisplayLink（逐帧定时）](#jobs-toc-heading-247)
      - [12.1.4、Combine 的 Timer.TimerPublisher](#jobs-toc-heading-248)
      - [12.1.5、Swift  并发的软定时器（Task.sleep / Clock）](#jobs-toc-heading-249)
    - [12.2、精度、耗电与后台的硬约束](#jobs-toc-heading-250)
    - [12.3、RunLoop 模式与线程模型](#jobs-toc-heading-251)
    - [12.4、典型场景代码片段](#jobs-toc-heading-252)
    - [12.5、SwiftUI@定时器](#jobs-toc-heading-253)
    - [12.6、时间来源与校正](#jobs-toc-heading-254)
  - [13、JSONDecoder](#jobs-toc-heading-255)
  - [14、Subscript](#jobs-toc-heading-256)
  - [15、inout](#jobs-toc-heading-257)
    - [15.1、基本用法](#jobs-toc-heading-258)
    - [15.2、参数传递的比较](#jobs-toc-heading-259)
    - [15.3、inout的限制](#jobs-toc-heading-260)
    - [15.4、使用场景](#jobs-toc-heading-261)
    - [15.5、底层理解](#jobs-toc-heading-262)
  - [16、Swift 数值类型](#jobs-toc-heading-263)
    - [16.1、整数类型（内建）](#jobs-toc-heading-264)
    - [16.2、浮点数类型（内建）](#jobs-toc-heading-265)
    - [16.3、其他数值相关类型](#jobs-toc-heading-266)
    - [16.4、特殊类型 / 标记](#jobs-toc-heading-267)
  - [17、Swift关键字用作变量名](#jobs-toc-heading-268)
  - [18、Swift方法的重载](#jobs-toc-heading-269)
  - [19、Swift.extension](#jobs-toc-heading-270)
    - [19.1、Swift.extension的基本使用](#jobs-toc-heading-271)
    - [19.2、Swift.extension的限制使用](#jobs-toc-heading-272)
  - [20、返回类对象](#jobs-toc-heading-273)
  - [21、Swift.Actor（高阶用法）](#jobs-toc-heading-274)
  - [22、@available 的使用示例](#jobs-toc-heading-275)
    - [22.1、基本语法](#jobs-toc-heading-276)
    - [22.2、常见写法示例](#jobs-toc-heading-277)
  - [23、嵌套定义 \* \*](#jobs-toc-heading-278)
    - [23.1、嵌套 class](#jobs-toc-heading-279)
    - [23.2、嵌套 struct](#jobs-toc-heading-280)
    - [23.3、嵌套 enum](#jobs-toc-heading-281)
    - [23.4、嵌套 protocol](#jobs-toc-heading-282)
    - [23.5、嵌套 actor（Swift 5.5+）](#jobs-toc-heading-283)
    - [23.6、嵌套 func](#jobs-toc-heading-284)
    - [23.7、🚫不支持嵌套的（仅备注）](#jobs-toc-heading-285)
  - [24、typealias](#jobs-toc-heading-286)
  - [25、编译器（方法过期）警告抑制](#jobs-toc-heading-287)
  - [26、按钮的配置项](#jobs-toc-heading-288)
  - [27、iOS模拟器剔除](#jobs-toc-heading-289)
  - [28、guard 🆚 if](#jobs-toc-heading-290)
    - [28.1、参入校验 + 早退出](#jobs-toc-heading-291)
    - [28.2、Optional 绑定 🆚 判空取值](#jobs-toc-heading-292)
    - [28.3、多条件拍平（减少嵌套）](#jobs-toc-heading-293)
    - [28.4、循环中过滤（continue/break）](#jobs-toc-heading-294)
    - [28.5、有则用传入、无则默认](#jobs-toc-heading-295)
    - [28.6、抛错/失败即退出](#jobs-toc-heading-296)
    - [28.7、 初始化流程中的“守卫”](#jobs-toc-heading-297)
    - [28.8、清理/收尾（defer 对比）](#jobs-toc-heading-298)
  - [29、as](#jobs-toc-heading-299)
    - [29.1、as ➤ 编译期上转型/桥接/字面量定型](#jobs-toc-heading-300)
    - [29.2、as? ➤ 可选向下转型，失败返回 nil](#jobs-toc-heading-301)
    - [29.3、as! ➤ 强制向下转型，失败崩溃](#jobs-toc-heading-302)
  - [30、defer](#jobs-toc-heading-303)
    - [30.1、核心语义（必须掌握）](#jobs-toc-heading-304)
    - [30.2、作用域绑定（非常关键）](#jobs-toc-heading-305)
    - [30.3、变量捕获（容易误解）](#jobs-toc-heading-306)
    - [30.4、async 场景（现代 Swift 必会）](#jobs-toc-heading-307)
    - [30.5、不会执行的情况](#jobs-toc-heading-308)
    - [30.6、⚠️ 最大坑：作用域错位（异步 / 逃逸闭包）](#jobs-toc-heading-309)
    - [30.7、锁 & 并发（经典误用）](#jobs-toc-heading-310)
    - [30.8、性能注意（热路径）](#jobs-toc-heading-311)
    - [30.9、使用建议（工程实践）](#jobs-toc-heading-312)
    - [30.10、一句话总结](#jobs-toc-heading-313)
  - [31、UIAlertController](#jobs-toc-heading-314)
  - [32、NSProxy](#jobs-toc-heading-315)
  - [33、Foundation.Decimal](#jobs-toc-heading-316)
    - [33.1、为啥不用 Double？](#jobs-toc-heading-317)
    - [33.2、与 NSDecimalNumber 的关系](#jobs-toc-heading-318)
    - [33.3、实战建议](#jobs-toc-heading-319)
  - [34、Swift 随机](#jobs-toc-heading-320)
  - [35、Task](#jobs-toc-heading-321)
  - [36、溢出运算符](#jobs-toc-heading-322)
  - [37、mutating](#jobs-toc-heading-323)
- [五、FAQ](#jobs-toc-heading-324)
  - [1、Swift 纯类 🆚 NSObject 子类](#jobs-toc-heading-325)
  - [2、Swift 属性观察器 🆚 Objc KVO](#jobs-toc-heading-326)
  - [3、Swift 中 struct 和 class 的主要区别](#jobs-toc-heading-327)
    - [🔹 为什么Swift 推荐：多用 struct，少用 class？](#jobs-toc-heading-328)
    - [📌 什么时候一定要用 class?](#jobs-toc-heading-329)
  - [4、Swift 可以像ObjC那样访问内存吗？](#jobs-toc-heading-330)
    - [4.1、Swift 内存访问方式](#jobs-toc-heading-331)
  - [5、print 🆚 debugPrint](#jobs-toc-heading-332)
  - [6、Swift 纯类 🆚 NSObject 子类](#jobs-toc-heading-333)
  - [7、普通参数传递 🆚 inout 参数传递](#jobs-toc-heading-334)
  - [8、throw/do/try/catch/finally 为什么在Objc里面几乎不用，而Swift里面却被大量使用？](#jobs-toc-heading-335)
  - [9、API 🆚 ABI](#jobs-toc-heading-336)
  - [10、Swift 中NSObject 🆚 NSObjectProtocol](#jobs-toc-heading-337)
    - [10.1、相关定义与继承关系](#jobs-toc-heading-338)
    - [10.2、NSObjectProtocol 是 Objc 世界所有对象的最小公共接口](#jobs-toc-heading-339)
  - [11、什么是ABI不兼容？](#jobs-toc-heading-340)
  - [12、📃文件 \*.xcuserstate](#jobs-toc-heading-341)
  - [13、OC.NSString 🆚 Swift.String](#jobs-toc-heading-342)
    - [13.1、OC.NSString](#jobs-toc-heading-343)
    - [13.2、Swift.String](#jobs-toc-heading-344)
    - [13.3、互转方法](#jobs-toc-heading-345)
  - [14、A()可能是：](#jobs-toc-heading-346)
  - [15、Swift.Actor 🆚 Swift.Class](#jobs-toc-heading-347)
  - [16、Objc.id 🆚 Swift.AnyObject 🆚 Swift.Any](#jobs-toc-heading-348)
  - [17、连续打包（不修改代码）产物Hash不一样](#jobs-toc-heading-349)
  - [18、桥接视图](#jobs-toc-heading-350)
    - [18.1、文件路径](#jobs-toc-heading-351)
    - [18.2、介绍](#jobs-toc-heading-352)
  - [19、UIButton的配置冲突问题](#jobs-toc-heading-353)
  - [20、Swift.class 🆚 Swift .enum 🆚 Swift .struct](#jobs-toc-heading-354)
    - [20.1、核心语义差异（值类型 🆚 引用类型）](#jobs-toc-heading-355)
    - [20.2、语言特性对比表](#jobs-toc-heading-356)
    - [20.3、生命周期与内存模型](#jobs-toc-heading-357)
    - [20.4、使用场景建议](#jobs-toc-heading-358)
    - [20.5、实战设计建议](#jobs-toc-heading-359)
    - [20.6、从工程维度总结](#jobs-toc-heading-360)
  - [21、class 🆚 static](#jobs-toc-heading-361)
  - [22、重写 / 覆写 🆚 重载](#jobs-toc-heading-362)
  - [21、DispatchQueue.main.async 🆚 @MainActor](#jobs-toc-heading-363)
    - [21.1、核心对比](#jobs-toc-heading-364)
    - [21.2、组合关系](#jobs-toc-heading-365)
    - [21.3、典型写法对照](#jobs-toc-heading-366)
  - [22、普通字符串（大量转义）🆚 原始字符串（一眼看懂）](#jobs-toc-heading-367)
  - [23、⛑️ \[weak self\] 🆚 \[unowned self\]](#jobs-toc-heading-368)
  - [24、为什么在Masonry/SnapKit里面可以不用weak化的self❓](#jobs-toc-heading-369)
  - [25、Objc.字典 🆚 Swift.字典](#jobs-toc-heading-370)
  - [26、数组是引用类型还是值类型❓](#jobs-toc-heading-371)
  - [27、Copy-On-Write（第一次写入且有共享时：才真的复制）](#jobs-toc-heading-372)
- [六、📎 附件](#jobs-toc-heading-373)
  - [1、关闭页面@实现逻辑](#%E5%85%B3%E9%97%AD%E9%A1%B5%E9%9D%A2%40%E5%AE%9E%E7%8E%B0%E9%80%BB%E8%BE%91)
  - [2、全局比例尺@实现逻辑](#jobs-toc-heading-375)
  - [3、获取屏幕尺寸@实现逻辑](#jobs-toc-heading-376)
  - [4、给 UILabel 里的文字加下划线并且可以指定下划线的颜色@实现逻辑](#jobs-toc-heading-377)
  - [5、UIScrollView 的减速函数](#jobs-toc-heading-378)
  - [6、内置的HTML代码](#jobs-toc-heading-379)
- [七、自建 Pod 稳定性与编译门禁](#jobs-toc-heading-380)
  - [稳定性接口与迁移](#jobs-toc-heading-381)
  - [编译与回归入口](#jobs-toc-heading-382)
- [八、项目统计与接手指南](#project-statistics)
  - [8.1、SDK、工具链与锁文件](#statistics-toolchain)
  - [8.2、页面、子页面与路由](#statistics-pages)
  - [8.3、本地数据与服务端联调](#statistics-backend)
  - [8.4、模块依赖与核心流程](#statistics-flows)
  - [8.5、功能实现与证据](#statistics-features)
  - [8.6、业务代码占比与复核命令](#statistics-code-share)
  - [8.7、直接依赖清单与风险](#statistics-dependencies)
  - [8.8、运行、构建、测试与常见问题](#statistics-run)
- [九、持续集成 GitHub Actions](#github-actions)

</details>
<!-- jobs-toc:end -->

## 🔥 <span id="前言">前言</span>

> 当前总行数：9038（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<span id="component-sites"></span>**[Swift/JobsByPods](./JobsByPods/官网/index.html)** · [在线组件目录](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/)　79 个本地组件和 2 个手工接入的 Pod。可按用途或名称筛选，点击组件在新标签页打开官网或本工程的接入说明。[目录与维护说明](./JobsByPods/README.md)

> **项目定位：** `JobsSwiftBaseConfigDemo`，面向 iOS 开发者的 Swift UIKit 基础工程、可复用本地 Pod 与原生 / 跨端能力实验集，用于快速验证组件和工程方案。

[浏览官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/) · [在线体验抽屉与浮钟](https://jobskits.github.io/JobsSwiftBaseConfigDemo/#lab) · [官网构建与维护](./官网/README.md) · [功能实验室导览](#lab-navigation) · [网络联调与自动巡检](#project-checks)

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、🎯 项目白皮书 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 程序员是一个高消耗的职业，除了日常基本的业务开发以外，新事物的不断涌现也需要持续性的学习，所以是一件非常消耗精力的事；而且由于长期的高压、高情绪、熬夜，**会打乱人体内正常的内分泌节奏**，大概率也会逐渐的引发各种职业疾病。业内普遍认为程序员的**黄金年龄在25～35周岁**。那么，还是希望，在我们（亦或者是暂时性的）离开这个行业的时候，一定要为自己或者后人，留下点什么，算是这么多年的一个工作总结。此外，能最大化的辅助人，帮助其在极短的时间内去：<u>回忆/上手/学习/实验</u>这个编程语言下的工程项目。所以，此项目就一定是要结合商业需求去务实拓展，解决当前痛点。

* 品控标准（只能严格的保证编译器正常，而不能完全保证运行时的不出错）
  * 一定要保证这个工程的成功编译通过，方便以后项目直接进行引用，乃至开新版本
  * <font color=blue>**示例Demo可能因为相关Api的升级，没有及时的覆盖处理，可能会出现闪退。修复即可**</font>
* 自此以后，所有新开的项目都可以根据这个**根项目**来进行统一的调配和使用
  * 将它作为所有项目的母版和基类，最大限度的做到全局的统一
  * 日积月累的记录一些平时生产生活中萌发的一些优秀的想法、灵光一现的创意。包括但不仅限于：<u>语法糖的封装</u>、<u>方法的调用</u>，<u>第三方的选用</u>、以及一些心得体会
* 作为某些代码**实践靶场**，在实际开发过程中，是非常有必要的
  * 为我们快速且稳定的复现一些业务场景，作为代码实验室🧪，而搭建的一个平台
* 作为代码笔记，记录一些常用的代码，方便查阅
  * 主要形式是可以运行的代码 + 文字性叙述 + 图文混编讲解
  * 作为学习的资料，可以快速了解到一些常用的知识，大幅**降低学习成本**
  * 作为其他项目的参考，可以快速的了解到项目的架构，代码规范，以及一些设计模式
  * 这么一些优秀的成果，其来源不仅仅是来自于作者本身的持续付出与积累。更是这个领域大家庭中各路优秀作者的智慧结晶

### 1.1、<span id="lab-navigation">首页导航与设置</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

Demo首页右上圆圈省略号打开带柔和投影的紧凑圆角菜单，提供搜索、全部展开／收缩与设置；菜单按真实按钮位置锚定，随主题、翻译长度及布局更新。左上侧栏的“最近使用”进入独立列表，按稳定Demo标识保存最近30项、去重前插并在重启后恢复；首页、搜索、置顶和最近列表打开均记录，目的页标题跟随当前语言。列表保留完整空态与刷新入口，返回后保留来源列表。

首页、置顶和搜索结果的每个 Demo Cell 都有对齐的固定前置图标。标题过长时，滚动在图标右侧的文字区内进行。系统进度条和自定义进度条在主标题行另外展示完整的三格充电动效。

功能实验室可搜索「联系人字母索引」，也可从「实用UI@Sys」进入。长按右侧字母或沿字母条滑动可定位到对应组，松手隐藏放大提示。当前分组的字形随系统字号放大 15%。[本地 Pod](./JobsByPods/JobsContactIndex@Pods/README.md)

### 1.2、<span id="lab-media">媒体选择、九宫格与头像轮播</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

从首页「基础功能与导航容器 → 九宫格」进入 UIKit 或 JobsAsyncUIKit 的独立示例。两种九宫格都支持长按浏览、编辑换位、带垃圾桶的拖删区域与补位动画，添加格始终在剩余资源后面。原 JobsAsyncUIKit 入口提供「控件全配置」和「朋友圈」，亮暗外观跟随宿主。在「控件全配置」点按组头可独立展开或收起该组 Cell，收放即时更新，标题与内容保持分开。表格、集合和其他主滚动控件用满导航栏下方的可用空间。朋友圈的透明省略号打开横排点赞与评论，正文截断后显示蓝色的「显示」链接。独立的「朋友圈 (Texture)」九宫格透出帖子卡片底色。 [渲染模块](./JobsByPods/JobsAsyncUIKit@Pods/README.md)

功能实验室「JobsSwiftTimer系列衍生产品 → 下拉头像为轮播图」支持点头像打开相册／照相来源面板，下拉展开、横向浏览、长按删除和上拖收起。视频页使用 BMPlayer，中央显示缓冲状态，右上角喇叭切换声音。 [头像轮播 Pod](./JobsByPods/JobsAvatarHistory@Pods/README.md) · [照片来源 Pod](./JobsByPods/JobsPhotoSourceSheet@Pods/README.md)

两套九宫格、图文发帖草稿、头像轮播及编辑个人资料复用全宽媒体来源面板。面板以「📷 拍摄」开头，随后是「从手机相册选择」，「取消」在底部独立一行。照片或视频能力由各入口决定。 [媒体来源 Pod](./JobsByPods/JobsPhotoSourceSheet@Pods/README.md)

### 1.3、<span id="lab-database">本地数据库与离线消息</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

「首页 → 数据库 → 原生数据库」里的 [**JobsMobileDB**](<./JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/README.md>) 演示离线消息恢复。生成 1,000 条样例后离线发送一条，退出应用再打开，待发仍为 1。点「重复确认两次」，总数保持 1,001，待发变为 0，已发送变为 1。当前为明文开发版，限用样例数据。在[依赖清单](./Podfile.deps)中由 [**CocoaPods**](https://cocoapods.org/) 接入[本地模块](<./JobsByPods/JobsMobileDB@Pods/README.md>)。

首页「数据库 → 原生数据库 → Core Data本地数据库示例」已接入 `JobsSwiftBaseConfigDemo.xcdatamodeld` 的 `User(name, age)` 与真实 [**SQLite**](https://www.sqlite.org/) 存储：添加用户、点行编辑、左滑删除、清空确认及错误重试；操作立即保存，默认空库，重启后按同一路径读回。页面复用全局语言／主题、本地数据库图标与完整空态，不请求业务API或网络图片。

### 1.4、<span id="lab-hardware">文字识别、远程控制与增强现实</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

OCR 自建核心按源码交付，入口为 [Source/JobsOCR](<./JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/README.md>)；首次使用及修改源码后运行 [本地构建器](<./JobsByPods/JobsRustOCR@Pods/Scripts/README.md>)，再执行原有依赖安装和 App 构建。自建 `libJobsOCRCore.a` 只在本机生成，不提交到仓库。

[**JobsCallKit**](./JobsByPods/JobsCallKit@Pods/README.md)　[来电与推送片段](./SwiftDoc.md/Swift工程项目框架配置方案.md/Swift工程项目框架配置方案.md#jobs-call-kit)使用 `JobsCallKit`、`JobsPushKit`。从「系统能力与硬件通信 → CallKit · PushKit」手动演示系统来电、接听、静音与挂断。可在本机模拟有效或过期的 VoIP 载荷，无需推送证书。本机演示通话最多 30 秒，不拨号、不录音。真实推送默认关闭，注册条件及[实测范围](<./.项目相关报告/App骨架功能盘点.md#jobs-call-kit>)单列。

[**JobsRemoteKits**](<./.项目相关报告/App骨架功能盘点.md#jobs-remote-kits>)　首页「系统能力与硬件通信」打开离线练习。开始共享后点画布验证拦截，申请控制并允许 30 秒，再次点击查看坐标。收回后仍可观看，停止共享清空画布。只操作练习画面。

[ARKit 空间实验室](./JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@系统能力与硬件通信/Demo@ARKit/README.md)提供苹果官方增强现实框架介绍、世界追踪、水平面检测与锚点放置，支持机器人等三维模型的缩放 / 旋转、十语言和三主题；模拟器可使用明确标注的离线预览，真实 AR 需要受支持的实体设备。

### 1.5、<span id="project-checks">网络联调与自动巡检</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

Mac 和 iPhone 连入同一 Wi‑Fi 后，在本工程根目录启动 WebSocket 联调工具：

```sh
./Scripts/tools/【MacOS】websocket_chat.command/【MacOS】websocket_chat.command
```

启动器会体检已有的 [**Dart**](https://dart.dev/) 环境。找不到可用 SDK 时，确认后才下载官方独立 SDK、校验并安装到当前用户目录。默认使用 `8765`，也可在命令末尾指定其他端口。macOS 上，新实例接管同端口经核实的本工具旧实例，其他占用会报告冲突。在「功能实验室」打开「WebSocket 双向通信」，页面固定连接 `ws://192.168.1.15:8765`。核对本次终端列出的 Wi-Fi 地址与页面一致，点「连接」并等待「已连接」。首次出现本地网络权限提示时选「允许」。手机点「发送」后终端显示收到的文字，终端输入文字并回车后手机日志显示收到的文字。关闭运行终端或按 `Ctrl+C` 停止服务。[启动器与排查说明](./Scripts/tools/【MacOS】websocket_chat.command/README.md)

本工程的[iPhone 真机与 iOS 模拟器自动巡检教程](./Scripts/ScriptsByDevTools/【MacOS】🧪iOS自动巡检.command/README.md)位于自己的 `ScriptsByDevTools`；只操作本工程已安装的 App，报告保存在该脚本包内。开发辅助入口见[ScriptsByDevTools 说明](./Scripts/ScriptsByDevTools/README.md)。

### 1.6、<span id="guide-links">工程维护与阅读入口</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

首次接手先看[项目统计与接手指南](#project-statistics)。要下载模拟器应用或排查组件测试，打开[持续集成](#github-actions)。

> **维护者**　Jobs。运行方法和依赖说明见[项目统计与接手指南](#project-statistics)。
>
> 页首徽标读取 `main` 分支的配置。最低系统、SDK 与锁文件的说明见[工具链基线](#statistics-toolchain)。

* 🔧**工欲善其事必先利其器**

* 🌋 **站在巨人的肩膀上，才能看得更远**

* ✝️ **面向信仰编程**

* 🔔 **温馨提示**：本文较长，直接访问[**Github**](https://github.com/)无法完整阅读全文

  * 推荐⏬下载到本地以便完整阅读。推荐阅读器 ➤ [**Typora**](https://typora.io/)

  * 或者[**Google chrome浏览器**](https://www.google.com/intl/zh-CN/chrome/) 安装`Markdown Preview Plus`插件并启用

    ![image-20260209141216136](./assets/image-20260209141216136.png)

* [**➤ 点我查看运行效果**](https://appetize.io/app/b_m2n2epjk57dfbkij7n65izjciy)

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">二、👥 项目配置支持 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [JobsSwiftDeviceGuard](./JobsByPods/JobsSwiftDeviceGuard@Pods/README.md) 提供独立的设备越狱风险检测：特征路径、当前进程已加载镜像和显式启用的沙盒外写探测按类别组合，默认两类命中才判定越狱风险；保留单类可疑、检测不完整和不支持环境的独立结果。核心不缓存、不上传、不退出 App；首页“设备安全检测”提供重新检测、可选写探测、完整证据报告与敏感业务门禁演示。检测 Pod 只返回报告和 `shouldRestrict` 建议；宿主已接入启动门禁：`AppDelegate` 在 CrashLog、业务初始化与 `super` 调用前同步只读检测，默认仅 `report.isJailbroken` 为真时停止后续显式业务启动并返回 `true`，每个 Scene 直接创建全屏原生拦截页，不创建正常业务根页面、Flutter 引擎或开屏。`JobsDeviceLaunchGate` 预留启动前判定策略和拦截页工厂，首次判定后冻结，后续 Scene 与恢复入口沿用该结果。`suspicious`、`indeterminate`、`unsupported` 按当前策略继续启动，不构成设备安全证明；现有 Demo 仍只展示单次判定，登录、支付、下单和请求尚未逐项接入独立拦截器。详细接口与流程见[启动接入说明](./JobsSwiftBaseConfigDemo/启动入口/JobsDeviceLaunchGate/README.md)。检测发生在运行期间，无法阻止系统安装 App；未命中特征也不代表设备绝对安全。

设备安全入口使用打包的 `JobsDeviceGuardShield` 模板矢量图，素材为 [**iconfont**](https://www.iconfont.cn/collections/detail?cid=52407) 的 `fontawesome5 / shield-alt`（图标 ID `44771661`），由 Font Awesome 提供，按 [**CC BY 4.0 / Font Awesome Free 许可**](https://fontawesome.com/license/free)署名使用。原始 SVG 从该图标集合下载，仅转换为 PDF 以保留矢量缩放，不在运行时请求图片。

- 首页左上角半屏菜单 → 用户信息：进入“用户与设备信息”页面，保留 `UserData.json` 用户信息与独立 [JobsDeviceInfo](<./JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@一些常见功能模块页面/临时项目页面/个人中心占位/JobsDeviceInfo/JobsDeviceInfo.swift>) 设备信息模块。两组默认展开并可独立收起；内缩圆角卡片、计数、展开动作及主次文字沿宿主主题同步，点击字段复制数值并弹出确认。设备信息先展示本机公开 API 的设备名称与系统版本；UDID 等硬件字段通过[设备采集站](https://jobs-device-info-pages.pages.dev/)获取，未提供或未回传的字段保持明确缺值，不用 IDFV 冒充 UDID。本机设备名称与本次采集的型号名称分开，系统／手工／资料映射／浏览器来源逐项标注。
  - 点击“联网采集”同意后创建短期配对，并打开默认浏览器；请在本机 Safari 完成网页同意、下载描述文件，再到设置安装，返回 App 自动刷新，也可使用“打开采集网页／刷新结果”重试。接口为 `POST /api/pair`、`GET /api/session`、`DELETE /api/session`，复用同一 JobsNetworking agent 的独立内存 Cookie；配对链接不携硬件编号，不转发链接，结果只代表本次采集设备，不能用于设备身份认证。浏览器基础信息缺少真实 UDID 时会提示重新选择苹果系统确认。
  - 默认 HTTPS 地址如上；可通过主 Bundle `JobsDeviceInfoBaseURL` 配置 HTTPS 服务根地址，`JobsDeviceInfoRequestTimeout` 配置单次超时（默认6秒，限制2～15秒），请求零自动重试且禁用业务缓存与日志。每次进入／手动刷新和回到前台查询，等待中前台每8秒查询；收到结果后停止轮询，只保留到期清理，后台／离页取消请求，15分钟过期清除本轮展示和 Cookie。网络失败保留本地公开信息及未过期结果，并保留刷新入口；不会编造硬件编号。清除操作先丢弃本地结果与 Cookie，再请求服务端删除；删除失败或中断时远端仍按原15分钟期限到期。
  - 采集语言入口支持简体中文、繁体中文、藏文、英文、日文、法文、西班牙文、德文、俄罗斯文、韩文和跟随 App；仅保存语言偏好，不持久化 UDID、Cookie 或配对凭据。主题沿宿主当前外观；无服务器或模拟器也可直接离线查看本机公开信息，硬件采集需真机系统确认。此功能不新增网络图片或图标依赖。

**UDID / IMEI 为什么拿不到**

<font color=red>**单靠普通 App 拿不到真实 UDID、IMEI**</font>，因为 iOS 没有开放读取它们的 API。联网或发请求也不会凭空得到这两个值，普通权限弹框不能解除这个限制。

- **UDID**：可另接采集服务：App 发起会话 → [**Safari**](https://www.apple.com/safari/) 打开自有 HTTPS 采集页 → 用户到“设置”确认安装 [**Profile Service**](https://developer.apple.com/library/archive/documentation/NetworkingInternet/Conceptual/iPhoneOTAConfiguration/profile-service/profile-service.html) 描述文件 → iOS 系统回传我们的后端 → App 查询会话并回填。这里需要本机明确操作，也需要后端接收、校验和返回结果；[**蒲公英**](https://www.pgyer.com/doc/view/udid)采用的也是描述文件采集方式。
- **IMEI**：<font color=red>**不能保证同一条流程一定返回。**</font>[**Apple 旧版示例**](https://developer.apple.com/library/archive/documentation/NetworkingInternet/Conceptual/iPhoneOTAConfiguration/ConfigurationProfileExamples/ConfigurationProfileExamples.html)列过它，但不能据此保证现在每台设备都会返回。可以请用户从“设置 → 通用 → 关于本机”复制后粘贴；企业受管设备可由 [**MDM**](https://developer.apple.com/documentation/devicemanagement/deviceinformationresponse/queryresponses-data.dictionary) 服务端按设备注册方式和查询权限获取。

<font color=red>**当前项目还没有接入采集页面和后端**</font>，页面仍显示、复制系统限制说明，不会用 IDFV 冒充 UDID，也不承诺“授权后两项都能拿到”。

- 自建 Pod 使用 [Scripts/Tests/JobsPodsUpgrade/validate_builds.rb](<./Scripts/Tests/JobsPodsUpgrade/validate_builds.rb>) 验证小工程，再验证 workspace 主工程。默认逐 Pod 排查；CI 用 `--batch-pods` 将全部自建根 target 放入同一依赖图构建，减少重复构图。保存 JSON / 编译日志；失败时阻止宿主验收。最低宿主系统已对齐 iOS 15.6。验证入口与行为迁移见本文“自建 Pod 稳定性与编译门禁”。

- 76 个自建 Pod 通过 `test_spec 'Stability'` 与 `:testspecs => ['Stability']` 接入独立 XCTest target。构建本地 OCR 核心后再集成 `JobsRustOCR` 的测试。安装生成测试 target，手动或 CI 显式执行。 [Pod Stability 测试](./Scripts/ScriptsByPods/jobs_swift_pods_tests.rb/README.md)
- [JobsSwiftSearcher](<./JobsByPods/JobsSwiftSearcher@Pods/README.md>) 同时承接首页独占搜索与独立 Demo。输入、可选提交／取消、推荐、历史与账号隔离、JobsEmptyAuto 空态及结果容器由同一个 Pod 管理；首页只处理 Demo 过滤和跳转，沿用旧历史键，取消恢复原导航、滚动、展开、浮控与抽屉手势。空关键词仅看历史，有词只看匹配结果，清空回历史。独立 Demo 提供八个技术词的真实搜索／释义，以及账号 A／B 和仅内存模式；全部消费全局语言与主题。公开入口为 `byQuery(_:recordHistory:)`、`byResultCount(_:)`、`byResultContentView(_:)`、`focus()` 和 `dismissKeyboard()`；输入变化只触发一次，结果数更新不反向触发输入事件。
- [JobsDebugPanel](./JobsByPods/JobsDebugPanel@Pods/README.md) 是仅 Debug 集成的本地调试 Pod：启动默认隐藏，摇动手机后显示可拖动圆形按钮；push 功能列表与 URL 环境二级列表、自定义功能 Model DSL。长按隐藏全部悬浮入口，不弹出 deinit 提示，再次摇动可恢复；重复摇动复用浮层，重启仍等待摇动。圆按钮再次点击会退出菜单及本次工具页面，返回打开前的宿主页面；面板各层、Demo 与已打开页面跟随 JobsThemeCenter 的有效主题，App 与系统外观错配时保持一致；拖动限制在安全区域且不会误触点击或长按。`AppDelegate+JobsDebugPanel.swift` 配置三环境并接入 `JobsNetworking` 的后续相对路径请求；Demo 使用 3 秒超时与本地失败兜底，可无服务器直接预览。首页独占搜索期间通过 `byFloatingEntrySuppressed(true)` 临时阻止调试入口及摇动恢复，取消搜索后按原显隐规则恢复，不改变长按状态或拖动位置。Release 不展示调试入口，弱网测试使用系统 [**Network Link Conditioner**](https://developer.apple.com/library/archive/documentation/FileManagement/Conceptual/On_Demand_Resources_Guide/TestingPerformance.html)。
- 本工程已有 [**Flutter**](https://docs.flutter.dev/testing/build-modes) 内嵌模块，其 Release / Profile 不支持 iOS 模拟器。验证 Swift 宿主的 Release 宏、符号与资源隔离时，`xcodebuild -configuration Release` 可额外传 `FLUTTER_BUILD_MODE=debug`：仅内嵌 Flutter 使用 Debug，原生宿主仍为 Release；该产物不是完整 Flutter Release 包。完整真机 Release 还需现有 Unity 真机依赖及有效代码签名，工程最后的 IPA 保存阶段会拒绝无签名真机包。

- [Podfile](./Podfile) 使用独立的 [CocoaPods 源自动选择模块](<./Scripts/ScriptsByPods/【MacOS】🌐CocoaPods源自动选择.command/README.md>)，在 `pod install` / `pod update` 解析依赖前同步测试官方 CDN 与 GitHub Specs，按真实 podspec 请求结果、耗时与 Git 仓库连接决定公共源；两条线路接近时优先 CDN。模块与其它安装脚本统一放在 `ScriptsByPods`，失败时告警并保留缓存或默认源使用机会。迁移时携带完整脚本包与 Podfile 加载代码，保留 `Podfile.lock`；Specs 测试通过仍不保证后续源码下载成功。

- `Podfile` 的 `post_install` 检查对应 Pods xcconfig：已提供同值 `ENABLE_USER_SCRIPT_SANDBOXING = NO` 时移除 target 覆盖并继承，否则显式设为 `NO`；未集成 Pods 的 UI 测试与 `JobsSwiftWidgetExtension` 保持显式 `NO`。

- 受限网络下的源码下载由 [CocoaPods 网络适配包](<./Scripts/ScriptsByPods/【MacOS】🌐CocoaPods网络适配.command/README.md>)补齐：先验证当前 Git 链路，必要时测试并临时继承机器上已经启用的系统代理；只影响本次安装进程。`AMPopTip 4.12.0` 的已核验官方源码在 Git 网络下载失败后，可回退官方 `codeload.github.com` 归档；外部依赖 `Cache` 克隆遇到空响应等网络故障时，核验原仓库的备用链路并最多重试一次。不修改依赖版本或全局网络配置，未通过探测或下载失败不视为安装成功。

- Flutter SDK 与当前 module 的生成配置均健康、需要只安装原生依赖时，在工程根目录执行：

  ```shell
  JOBS_POD_INSTALL_PURE=1 \
    JOBS_POD_INSTALL_POST_SCRIPTS_CHECK_ONLY=1 \
    pod install \
      --no-repo-update
  ```

  `Podfile` 跳过 Flutter 环境准备、SPM 验证、Unity 缓存清理、第三方兼容源码补丁；依赖解析、正常 Flutter Pod 配置、Xcode 工程集成及安装后的 PIF 解锁仍执行。纯净模式同时跳过前置报告、集成后可选辅助任务和公共 Specs 测速，保留 CocoaPods 自身的下载和重试日志。`--no-repo-update` 跳过安装前的源更新，仍可能创建缺失的源并获取需要的规格，不保证完全离线。

  换电脑后若 `Generated.xcconfig` / `flutter_export_environment.sh` 仍指向旧 SDK 或 module，先按[换电脑排查](./Scripts/ScriptsByPods/【MacOS】拉取Flutter侧三方资源.sh/README.md#machine-migration)正常运行准备流程；`JOBS_POD_INSTALL_PURE=1` 会跳过配置修复，不能用于恢复失效的 Flutter 路径。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">1、开发周边支持 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* [**Jobs的个人技术博客**](https://jobsdocs.ccwu.cc/)

* [**系统相关配置**](https://github.com/JobsKits/JobsConfigOS)

  * `【MacOS】🆕新系统配置.command`
  * [**系统环境变量配置**](https://github.com/JobsKits/JobsMacEnvVarConfig)
  * [**SourceTree脚本配置**](https://github.com/JobsKits/SourceTree.sh)
  * [**Xcode代码块配置**](https://github.com/JobsKits/JobsCodeSnippets)
  * [**热键工具Hammerspoon配置**](https://github.com/JobsKits/JobsConfigHotKeyByHammerspoon)
  * [**常用软件下载**](https://github.com/JobsKits/JobsSoftware.MacOS)
  * [**🦞Openclaw配置**](https://github.com/JobsKits/JobsInstallOpenClaw)

* [**JobsGenesis**](https://github.com/JobsKits/JobsGenesis)

  * [**配置SourceTree脚本**](https://github.com/JobsKits/SourceTree.sh)
  * [**配置Flutter脚本**](https://github.com/JobsKits/JobsCommand-Flutter)
  * [**配置iOS脚本**](https://github.com/JobsKits/JobsCommand-iOS)
  * [**配置Git脚本**](https://github.com/JobsKits/JobsCommand-Gits)
  * [**其他配置脚本**](https://github.com/JobsKits/JobsCommand-Others)
    * [**文件分拆（合并）测试**](https://github.com/JobsKits/JobsCommand-Others/tree/main/【MacOS】文件分拆（合并）测试)

* 工具网站

  * [**CocoaPods**](https://cocoapods.org/)

  * [**uuwallet@虚拟卡**](https://www.uuwallet.com/)

  * [**波测**](https://www.boce.com/)

  * [**Mac破解软件**](https://mac.macxz.com/)

  * [**图片占位符**](https://picsum.photos/)

  * [**帮小忙@腾讯QQ浏览器在线工具箱**](https://tool.browser.qq.com/)

  * [**quicktype**](https://app.quicktype.io/)：从 **JSON** / **GraphQL** /其它数据格式 自动生成对应语言的类型定义➤[**Github@quicktype**](https://github.com/glideapps/quicktype?utm_source=chatgpt.com)

    * ```shell
      $SYSTEM_BIN_DIR/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
      ```

    * ```shell
      brew install npm
      ```

    * ```shell
      npm install -g quicktype
      ```

* 其他工具

  * [**苹果开发者账户续费**](https://account.apple.com/account/manage/section/payment)
  
  * [**Xcode资料下载**](https://developer.apple.com/download/more/)
  
  * iOS模拟器
  
    * [**过期的模拟器配件**](https://github.com/JobsKits/Xcode_Sys_lib)
    
    * iOS模拟器下载@终端
    
      ```shell
      rm -rf ~/Library/Caches/com.apple.dt.Xcode
      rm -rf ~/Library/Developer/CoreSimulator/Caches
      
      xcodebuild -downloadPlatform iOS --verbose
      ```
    
  * [**在线演示**](https://appetize.io) ➤ 上传你的（支持**iOS**/**Android**）包，就能在线运行、演示、调试、自动化测试，还能嵌到网页或内部系统里给客服/销售/培训/QA 用
  
  * [**屏幕分享工具**](https://github.com/mistweaverco/bananas)
  
  * [**Fastlane**](https://fastlane.tools/)：自动化工具集
  
        > 一个开源的 **移动应用（iOS / Android）自动化工具集**，目的是把那些繁琐、重复、容易出错的 App 构建 / 签名 / 发布 / 测试 / 上架 等流程，变成<u>写一个脚本、一键执行</u>的工作
    
  * **注入调试工具**
  
      * 同时支持 [**Swift**](https://developer.apple.com/swift/), **Objc**& **C++** 的代码热重载工具！
  
        * [**InjectionIII**](https://github.com/johnno1962/InjectionIII)
        * [**InjectionNext**](https://github.com/johnno1962/InjectionNext)
  
      * <span id="swift-lookin">[**UI界面调试工具**](https://lookin.work/)</span>（必须是有线连接，并且**`Lookin.app`**要先于项目文件启动）
  
        > ```ruby
        > pod 'LookinServer', :configurations => ['Debug']
        > ```
  
  * [**SwiftLint**](https://github.com/realm/SwiftLint)：[**Swift**](https://developer.apple.com/swift/) 代码静态检查工具。 **自动分析 Swift 源代码，帮助保持统一、规范、可维护的代码风格**。
  
      > 原本要靠团队 Code Review 去发现的细节，[**SwiftLint**](https://github.com/realm/SwiftLint) 都能自动扫出来 ⚡️
  
      ```
      ➜  ~ brew install swiftlint
      ```
  
      * `.swiftlint.yml` 模板
  
        ```yaml
        # =========================================
        # SwiftLint 配置文件（标准模板，含中文注释）
        # 放到仓库根目录，与 .gitignore 同级
        # =========================================
        
        # Swift 版本（有助于规则解析；不写也能跑）
        swift_version: 5.9
        
        # 选择使用哪种报告器：
        # - xcode（默认，警告出现在 Xcode Issues 面板）
        # - json / markdown / emoji 等
        reporter: xcode
        
        # 需要扫描的路径（相对仓库根；不填则扫描全仓库）
        # 一般列出你的 App 源码根目录，避免扫 Pods
        included:
          - JobsSwiftBaseConfigDemo
        
        # 需要忽略的路径（优先级高于 included）
        excluded:
          - Pods
          - Carthage
          - .build
          - DerivedData
          - Generated
          - Scripts
          - fastlane
          - **/*.generated.swift  # 忽略代码生成产物
        
        # 关闭的规则（团队共识下“不想看”的提示）
        disabled_rules:
          - trailing_whitespace           # 行尾空格
          - file_header                   # 文件头注释
          - redundant_objc_available      # 重复的 @available 提示（常与 #available 混用触发）
          - nesting                       # 允许较深的类型/语句嵌套
          - todo                          # 允许 TODO/FIXME 留存
          # - force_cast                  # 如你仍需强转可以关掉，但更推荐保留
          # - force_try                   # 如你仍需 try! 可以关掉
        
        # 选择性开启的“可选规则”（opt-in，不默认开启）
        # 这些通常更严格/更主观；按需取舍
        opt_in_rules:
          - empty_count                   # 建议用 isEmpty 而不是 .count == 0
          - operator_usage_whitespace     # 运算符两边空格
          - closure_spacing               # 闭包内部空格
          - explicit_init                 # 禁止冗余的 .init 调用
          - vertical_parameter_alignment_on_call # 调用对齐
          - discouraged_optional_boolean  # 不推荐 Optional<Bool>
        
        # -------------------- 基础阈值类规则 --------------------
        # 每行最大长度（超过 warning 给黄，超过 error 给红）
        line_length:
          warning: 160
          error: 200
          ignores_urls: true
          ignores_function_declarations: true
          ignores_comments: true
          ignores_interpolated_strings: true
        
        # 单文件最大行数
        file_length:
          warning: 600
          error: 1200
        
        # 类型（class/struct/enum）体积限制
        type_body_length:
          warning: 300
          error: 600
        
        # 函数体积限制（逻辑太多需要拆分）
        function_body_length:
          warning: 60
          error: 120
        
        # 圈复杂度（分支过多建议拆解）
        cyclomatic_complexity:
          warning: 12
          error: 20
          ignores_case_statements: true
        
        # 参数过多（可以推动重构或对象封装）
        function_parameter_count:
          warning: 6
          error: 8
        
        # 嵌套深度（if/for/switch/类型嵌套）
        # 已在 disabled_rules 里关了 nesting，就无需此项；如要启用可放开：
        # nesting:
        #   type_level: 2
        #   statement_level: 5
        
        # -------------------- 命名规范 --------------------
        # 标识符命名长度（变量/常量/参数）
        identifier_name:
          min_length: 2
          max_length: 50
          allowed_symbols: ["_"]          # 允许下划线
          excluded:                       # 以下短名不警告
            - id
            - x
            - y
            - i
            - j
            - w
            - h
            - rx
        
        # 类型命名（类/结构体/枚举/协议）
        type_name:
          min_length: 2
          max_length: 60
          excluded:
            - T
            - U
            - V
        
        # 枚举 case 命名（如需允许大写或特殊前缀可在此配置）
        enum_case_associated_values_count:
          warning: 5
          error: 8
        
        # -------------------- 风格/可读性 --------------------
        # 空行数量（可避免过多空行）
        vertical_whitespace:
          max_empty_lines: 2
        
        trailing_newline: warning          # 文件末尾需要换行
        
        # Swift 导入按来源及模块名长度排序，示例不启用字母序 sorted_imports。
        
        # 明确的访问控制（public/internal/private）可选启用
        # explicit_acl: warning
        
        # 明确 self（仅在闭包中或歧义时要求 self）
        # explicit_self: warning
        
        # -------------------- 分析器规则（需使用 Swift 语义信息，较慢） --------------------
        # analyzer_rules 适合 CI 或本地全量检查，能发现更复杂问题
        analyzer_rules:
          - unused_declaration            # 未使用的声明（变量/函数/类型）
          - unused_import                 # 未使用的 import
        
        # -------------------- 自定义规则（可用正则自定团队风格） --------------------
        # 例如：禁止 print，统一用自家日志工具
        custom_rules:
          no_print:
            included: ".*\\.swift"
            name: "Avoid print"
            regex: "\\bprint\\s*\\("
            message: "请使用日志工具（如 JobsLog / os_log），不要直接使用 print。"
            severity: warning
        
          no_todo_merge:
            name: "No TODO in merge"
            regex: "(TODO|FIXME)"
            match_kinds:
              - comment
            severity: warning
        
        # -------------------- 规则严重级别统一提升/降低（可选） --------------------
        # 自定义 severity 的集中调整（需要时再开）
        # severity_configuration:
        #   warning: error
        
        # =========================================
        # 使用提示：
        # - 运行：swiftlint            # 仅检查
        # - 自动修复：swiftlint autocorrect
        # - 指定文件：swiftlint lint --path path/to/File.swift
        # - 在 Xcode Build Phases 添加 Run Script：swiftlint
        # =========================================
        ```
  
      * 工作原理（底层逻辑）
  
        * [**SwiftLint**](https://github.com/realm/SwiftLint) 读取你的项目源码
        * 根据 `.swiftlint.yml` 配置文件中定义的规则集
        * 使用 **SwiftSyntax / SourceKit** 分析 AST（抽象语法树）
        * 检查每条规则对应的模式
        * 把违反规则的地方以 <u>**warning / error**</u> 形式输出到控制台或 **Xcode**
  
      * 功能

        | 功能            | 说明                                                         |
        | --------------- | ------------------------------------------------------------ |
        | 🔍 代码风格检测  | 自动检查代码是否符合 [**Swift**](https://www.swift.org/) 官方推荐或自定义规范 |
        | 🚫 错误/警告提示 | 在 **Xcode**、终端显示黄色/红色提示                          |
        | 🧠 自动修复      | 可自动修复部分简单问题（如空格、缩进、空行）                 |
        | 🧩 可配置规则    | 通过 `.swiftlint.yml` 自定义规则、忽略目录、排除特例         |
        | 🧱 CI 集成       | 能嵌入到 **Xcode Build**、[**Fastlane**](https://fastlane.tools/)、**GitHub Actions** 中 |
        | 🔕 局部禁用      | 通过注释临时关闭规则，如：`// swiftlint:disable rule_name`   |

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">2、系统环境配置 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **Apple**电脑的芯片分为**`intel芯片`**和**`M系列自研芯片`**。底层区别在于指令集的不同。但是**Apple**停止了对**`intel芯片`**机型的支持，无法更新**MacOS**到最新，间接的导致无法更新到最新版本的**Xcode**。软件开发相关的**SDK**其实也对**MacOS**的系统环境以及**Xcode**版本有关联影响。即：即便是都是使用统一版本的[**Swift**](https://developer.apple.com/swift/)也可能导致某些API报错（找不到）

* 安装 **Rosetta**

  ```shell
  softwareupdate --install-rosetta --agree-to-license
  ```
  
* 如果**Apple**开发者账号，新加入了设备，需要在本地的xcode里面更新**开发描述文件**。否则打出的`*.ipa`包，没有办法在新加入的设备里面安装

  <table style="width:100%; table-layout:fixed;">
    <tr>
      <td><img src="./assets/image-20251003094132519.png" style="width:80%; height:auto;"></td>
      <td><img src="./assets/image-20251003094412609.png" style="width:100%; height:auto;"></td>
    </tr>
  </table>

* [**Swift**](https://developer.apple.com/swift/) SDK 工具链

  * 用 `xcrun` 从「当前选中的 Xcode/CLT 工具链」里找到  [**Swift**](https://developer.apple.com/swift/)，然后打印它的版本。不一定与项目 **Build Settings** 中使用的版本完全一致（项目可选择旧版编译）

    ```shell
    ➜  ~ xcrun swift --version
    swift-driver version: 1.127.14.1 Apple Swift version 6.2 (swiftlang-6.2.0.19.9 clang-1700.3.19.1)
    Target: arm64-apple-macosx26.0
    ```

  * 列出当前这套 Xcode 工具链能用的 SDK 列表

    ```shell
    xcodebuild -showsdks
    ```

  * 直接运行 PATH 里那个 `swift`，并打印版本

    ```shell
    swift --version
    ```

  * 当前 shell 里 [**Swift**](https://developer.apple.com/swift/)  的路径（决定 `swift --version` 用谁）

    ```shell
    which swift
    ```

  * 当前选中的开发者目录（决定 `xcrun`、`xcodebuild` 用谁）

    ```shell
    xcode-select -p
    ```

* 找到 `Swift Language Version`

  ![image-20250929113942861](./assets/image-20250929113942861.png)

* 查项目里的配置：如果项目有多个 target，每个 target 可能定义不同的 `SWIFT_VERSION`，所以可能会有多行输出：

  ```shell
  ➜  MyApp git:(developer) ✗ grep SWIFT_VERSION MyApp.xcodeproj/project.pbxproj
  				SWIFT_VERSION = 5.0;
  				SWIFT_VERSION = 5.0;
  ```

  >```
  >YourProject.xcodeproj/
  > └── project.pbxproj   ✅ 实际配置文件
  >```

* **Mac OS 15** 以后，苹果采取了更加严格的权限写入机制。[**Swift**](https://developer.apple.com/swift/)项目如果要利用[**`Cocoapods`**](https://cocoapods.org/)来集成第三方，就需要在**xcode**里面做如下设置，否则编译失败：

  * <font size=5  color=red>在`xcode`里面设置优先级最高</font>

    `TARGETS`->`Build Settings`->`ENABLE_USER_SCRIPT_SANDBOXING`-><font color=red>`NO`</font>

    ![image-20250616173410872](./assets/image-20250616173410872.png)
  
  * 或者，在 `Podfile` 里配置
  
    ```ruby
    pods_project = installer.pods_project
    pods_project.targets.each do |t|
      t.build_configurations.each do |config|
        config.build_settings['ENABLE_USER_SCRIPT_SANDBOXING'] = 'NO'
        config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.6'
      end
    end
    ```
  
  * 或者，[**脚本处理**](./Scripts/ScriptsByDevTools/【MacOS】⚙️双击禁用沙盒保证Cocoapods构建流程.command/【MacOS】⚙️双击禁用沙盒保证Cocoapods构建流程.command)
  
    ```shell
    # shell: zsh
    
    print_green()  { echo "\033[0;32m$1\033[0m"; }
    print_red()    { echo "\033[0;31m$1\033[0m"; }
    print_yellow() { echo "\033[0;33m$1\033[0m"; }
    
    print_green "🛠️ 脚本功能："
    echo "1️⃣ 自动识别 Flutter 或原生 iOS 工程"
    echo "2️⃣ 自动定位 Xcode 工程（.xcodeproj）文件"
    echo "3️⃣ 修改 ENABLE_USER_SCRIPT_SANDBOXING = NO，防止 CocoaPods 构建失败"
    echo ""
    
    SCRIPT_DIR=$(cd "$(dirname "$0")"; pwd)
    XCODEPROJ=""
    
    # 尝试自动识别 Flutter / iOS 工程路径
    if [[ -d "$SCRIPT_DIR/ios" && -d "$SCRIPT_DIR/lib" ]]; then
      print_green "📦 检测到 Flutter 工程，进入 ios 子目录查找 Xcode 工程..."
      PROJECT_DIR="$SCRIPT_DIR/ios"
    else
      print_green "📱 尝试在当前目录查找原生 iOS 工程..."
      PROJECT_DIR="$SCRIPT_DIR"
    fi
    
    # 自动寻找 .xcodeproj
    XCODEPROJ=$(find "$PROJECT_DIR" -maxdepth 1 -name "*.xcodeproj" | head -n 1)
    
    # 如果找不到，就让用户手动拖入
    if [[ -z "$XCODEPROJ" ]]; then
      print_red "❌ 未自动找到 .xcodeproj 文件"
      echo ""
      read "?➤ 请手动拖入你的 .xcodeproj 工程文件，然后按回车：" XCODEPROJ
      XCODEPROJ=${XCODEPROJ%\"}
      XCODEPROJ=${XCODEPROJ#\"}
    fi
    
    # 校验路径有效性
    PBXPROJ_PATH="$XCODEPROJ/project.pbxproj"
    if [[ ! -f "$PBXPROJ_PATH" ]]; then
      print_red "❌ 找不到 project.pbxproj 文件，请确认路径正确"
      exit 1
    fi
    
    print_yellow "📂 目标工程：$XCODEPROJ"
    print_green  "🔍 正在查找 ENABLE_USER_SCRIPT_SANDBOXING 设置..."
    
    # ✅ 若已存在，则替换为 NO
    grep -q "ENABLE_USER_SCRIPT_SANDBOXING" "$PBXPROJ_PATH"
    if [[ $? -eq 0 ]]; then
      print_green "✅ 已找到 ENABLE_USER_SCRIPT_SANDBOXING，正在替换为 NO..."
      sed -i '' 's/ENABLE_USER_SCRIPT_SANDBOXING = YES;/ENABLE_USER_SCRIPT_SANDBOXING = NO;/g' "$PBXPROJ_PATH"
      sed -i '' 's/ENABLE_USER_SCRIPT_SANDBOXING = YES/ENABLE_USER_SCRIPT_SANDBOXING = NO/g' "$PBXPROJ_PATH"
    else
      print_green "➕ 未显式设置，添加 ENABLE_USER_SCRIPT_SANDBOXING = NO 到所有 buildSettings..."
      sed -i '' '/buildSettings = {/a\
    \        ENABLE_USER_SCRIPT_SANDBOXING = NO;
    ' "$PBXPROJ_PATH"
    fi
    
    print_green "🎉 修改完成！已将 ENABLE_USER_SCRIPT_SANDBOXING 设置为 NO"
    ```
  
### <span id="jobs-toc-heading-12" data-jobs-toc="v2">3、第三方代码管理工具的配置 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **Podfile**

  ```ruby
  # Uncomment the next line to define a global platform for your project
  # ❤️TARGETS->Build Settings->ENABLE_USER_SCRIPT_SANDBOXING->NO❤️
  platform :ios, '13.0'   # ❤️ 顶层直接设 13.0，和 post_install 保持一致
  
  ## 通过 Bundler 运行 CocoaPods 命令
  ## bundle exec pod update
  #begin
  #  require 'bundler/setup'
  #  Bundler.setup(:default)
  #  puts 'Bundler setup completed'
  #  require 'cocoapods-downloader'
  #  puts 'cocoapods-downloader plugin loaded'
  #rescue LoadError => e
  #  puts 'cocoapods-downloader plugin could not be loaded'
  #  puts e.message
  #end
  #puts 'Podfile is being loaded...'
  # 加速 CocoaPods 依赖下载的工具 https://github.com/CocoaPods/cocoapods-downloader
  # 使用前提：gem install cocoapods-downloader
  #plugin 'cocoapods-downloader', {
  #  'https://github.com/CocoaPods/Specs.git' => [
  #    'https://mirrors.aliyun.com/pods/specs.git',
  #    'https://mirrors.tuna.tsinghua.edu.cn/git/CocoaPods/Specs.git',
  #    'https://mirrors.cloud.tencent.com/CocoaPods/Specs.git',
  #    'https://mirrors.ustc.edu.cn/CocoaPods/Specs.git'
  #  ]
  #}
  
  #plugin 'cocoapods-repo-update'
  
  ## 指明依赖库的来源地址
  #source 'https://cdn.cocoapods.org/'# 自动选源候选：官方 CDN
  #source 'https://github.com/CocoaPods/Specs.git'# 自动选源候选：Git Specs，首次使用需要克隆完整 Specs 仓库
  #source 'https://github.com/Artsy/Specs.git'# 使用其他来源地址
  
  # 需要特别说明的：在 post_install 时，为了一些版本的兼容，需要遍历所有 target，调整一部分库的版本；但是如果开启了 generate_multiple_pod_projects 的话，由于项目结构的变化，installer.pod_targets 就没办法获得所有 pods 引入的 target 了
  install! 'cocoapods',# install! 只走一次，多次使用只以最后一个标准执行
    :deterministic_uuids => false,
    # ❤️ 暂时关掉 generate_multiple_pod_projects，避免 SnapKit 等 Swift-only 库 slice 异常
    # :generate_multiple_pod_projects => true,
    :disable_input_output_paths => true
  
  inhibit_all_warnings!
  # 用于指定你的 Pod 项目应使用静态库而不是动态库。
  # 这个选项主要用于解决某些与动态库相关的兼容性和性能问题。
  use_frameworks! :linkage => :static
  
  # 全局 modular headers（和 use_frameworks! 不能同时使用）
  #use_modular_headers!
  
  # 几乎每个App都会用到的
  def swiftAppCommon
    pod 'IQKeyboardManager'
    pod 'Alamofire'
    pod 'Moya', :modular_headers => true
    pod 'SDWebImage'
    pod 'GKNavigationBarSwift'
    pod 'ReactiveSwift'
    pod 'lottie-ios'
    pod 'SnapKit'
    pod 'JXSegmentedView'
    pod "HTMLReader"
    pod 'KakaJSON'
    pod 'RxSwift'                  # 核心
    pod 'RxCocoa'                  # UI 绑定：UIKit、AppKit 的扩展
    pod 'RxRelay'                  # 安全替代 Variable，常用于 ViewModel
    pod 'NSObject+Rx'
  end
  
  # 调试框架
  def debugPods
  # pod 'Bugly'
  # pod 'DoraemonKit'
  # pod 'CocoaDebug'
  # pod 'FLEX'
  # pod 'JJException'
  # pod 'FBRetainCycleDetector'
    #pod 'LookinServer', :configurations => ['Debug']
  end
  
  # 基础的公共配置
  def cocoPodsConfig
    target 'JobsSwiftBaseConfigDemoTests' do
      inherit! :search_paths
    end
    target 'JobsSwiftBaseConfigDemoUITests' do
      inherit! :search_paths
    end
  
    pre_install do |installer|
      # 做一些安装之前的更改
    end
  
    post_install do |installer|
      require 'open3'
      is_apple_silicon = `uname -m`.strip == 'arm64'
  
      installer.pods_project.targets.each do |target|
        puts "!!!! #{target.name}"
        target.build_configurations.each do |config|
          config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '13.0'
          config.build_settings['CODE_SIGNING_ALLOWED'] = 'NO'
          config.build_settings['CODE_SIGNING_REQUIRED'] = 'NO'
          # ✅ 只有 Apple Silicon 模拟器下才排除 arm64
          # ❗️改为：不排除（删除可能被其他地方写入的排除项），保证生成 arm64-apple-ios-simulator slice
          if is_apple_silicon
            config.build_settings.delete('EXCLUDED_ARCHS[sdk=iphonesimulator*]')  # ❤️ 关键修改
          end
        end
      end
  
      installer.pods_project.build_configurations.each do |config|
        config.build_settings['ONLY_ACTIVE_ARCH'] = 'NO'
        # ❗️同理：不排除 arm64 模拟器
        if is_apple_silicon
          config.build_settings.delete('EXCLUDED_ARCHS[sdk=iphonesimulator*]')    # ❤️ 关键修改
        end
      end
    end
  end
  
  # ❤️新工程需要修改这里❤️
  target 'JobsSwiftBaseConfigDemo' do
    debugPods
    swiftAppCommon
    cocoPodsConfig
  end
  ```

* <font color=red id=SPM>**S**</font>wift <font color=red>**P**</font>ackage <font color=red>**M**</font>anager

  <div style="text-align: center;">
    <img src="./assets/image-20250616173604040.png" alt="image-1" style="width:30%; display:inline-block; vertical-align: top;" />
    <img src="./assets/image-20250616174404275.png" alt="image-2" style="width:65%; display:inline-block; vertical-align: top;" />
  </div>

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">4、一些适用于[**Swift**](https://developer.apple.com/swift/)的第三方框架（持续更新...）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-14" data-jobs-toc="v2">4.1、[**DeviceKit**](https://github.com/devicekit/DeviceKit) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-15" data-jobs-toc="v2">4.2、[**HandyJSON**](https://github.com/alibaba/HandyJSON) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1、阿里巴巴开发
>
> 2、 **[Swift](https://developer.apple.com/swift/) 的 JSON 与模型映射库**
>
> 3、**简化 [Swift](https://developer.apple.com/swift/)  与 JSON 数据之间的序列化 / 反序列化过程**，避免传统方式下大量手写 `Codable`、`init(from:)` 或者 `Mappable` 的模板化代码
>
> 4、[**Swift**](https://developer.apple.com/swift/).[**Codable**](https://developer.apple.com/documentation/swift/codable) 🆚 [**HandyJSON**](https://github.com/alibaba/HandyJSON)
>
> ​	4.1、**Codable** 是苹果官方的，类型安全，但需要写 `CodingKeys`，代码量较大。适合 **严格的数据结构、编译期安全** 的项目。
>
> ​	4.2、**HandyJSON** 偏动态映射，更“自动化”，开发效率高，但类型安全性稍差（运行期做解析）。适合 **快速开发 / 需求变动大的场景**。

* 基本用法

  *  **JSON** ↔️ 模型

    定义模型

    ```swift
    import HandyJSON
    
    struct User: HandyJSON {
        var id: Int?
        var name: String?
        var age: Int?
    }
    ```

    JSON → 模型

    ```swift
    let json = "{\"id\":123, \"name\":\"Jobs\", \"age\":18}"
    if let user = User.deserialize(from: json) {
        print(user.name ?? "")  // 输出 "Jobs"
    }
    ```

    模型 → JSON

    ```swift
    let user = User(id: 123, name: "Jobs", age: 18)
    let jsonString = user.toJSONString()
    print(jsonString ?? "")
    ```
    
  * 枚举 + `HandyJSONEnum`： [**HandyJSON**](https://github.com/alibaba/HandyJSON) 对 **枚举序列化 / 反序列化** 的支持

    ```swift
    /**
     让枚举（必须是 原始值枚举，比如 Int 或 String）可以直接和 JSON 中的原始值互转。
     例如 JSON 返回 "status": 2，可以直接映射到 JXLoginStatus.normal_login。
     反过来，枚举转 JSON 时会自动输出原始值。
     */
    enum JXLoginStatus: Int, HandyJSONEnum {
        case didnot_login = 1
        case normal_login = 2
    }
    ```

#### <span id="jobs-toc-heading-16" data-jobs-toc="v2">4.3、[**SnapKit**](https://github.com/SnapKit/SnapKit) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

  * 安装
  
    * [**Cocoapods**](https://cocoapods.org/)
    
      > 在 `Podfile` 中添加：
    
      ```ruby
      pod 'SnapKit'
      ```
    
    * [<font color=red>**S**</font>wift <font color=red>**P**</font>ackage <font color=red>**M**</font>anager](#SPM)
    
      > Xcode → File → Add Packages Dependency → 输入：
    
      ```url
      https://github.com/SnapKit/SnapKit
      ```
    
  * 导入
  
    ```swift
    import SnapKit
    ```
  
  * 调用
    
    * 创建视图并添加约束
    
      > 先加后用
      >
      > ```swift
      > let box = UIView()
      > box.backgroundColor = .red
      > view.addSubview(box)
      > 
      > box.snp.makeConstraints { make in
      >     make.center.equalToSuperview()    // 居中
      >     make.width.height.equalTo(100)    // 宽高 = 100
      > }
      > ```
    
    * 常用约束写法
    
      * 相对父视图
    
        ```swift
        make.top.equalToSuperview().offset(20)      // 距离父视图顶部 20
        make.left.equalToSuperview().offset(15)     // 左边距 15
        make.right.equalToSuperview().inset(15)     // 右边距 15（inset = -offset）
        make.bottom.equalToSuperview().offset(-20)  // 底边距 20
        ```
    
      * 相对其它视图
    
        ```swift
        make.top.equalTo(titleLabel.snp.bottom).offset(10)  // 距离 titleLabel 底部 10
        make.left.equalTo(icon.snp.right).offset(8)         // 距离 icon 右边 8
        ```
    
      * 固定大小
    
        ```swift
        make.width.equalTo(120)
        make.height.equalTo(50)
        ```
    
      * 宽高比
    
        ```swift
        make.width.equalTo(view.snp.height).multipliedBy(0.5) // 宽 = 高 * 0.5
        ```
    
      * 居中
    
        ```swift
        make.center.equalToSuperview()     // 完全居中
        make.centerX.equalToSuperview()    // 横向居中
        make.centerY.equalToSuperview()    // 纵向居中
        ```
    
      * 更新约束（`updateConstraints`）

        > 适合要修改部分约束的情况

        ```swift
        box.snp.updateConstraints { make in
            make.width.equalTo(200)   // 原来100 → 更新为200
        }
        ```

      * 重新设置约束（`remakeConstraints`）

        > 会先移除旧约束，再重新添加

        ```swift
        box.snp.remakeConstraints { make in
            make.center.equalToSuperview()
            make.size.equalTo(CGSize(width: 50, height: 50))
        }
        ```
      
      * 高级用法@优先级

        ```swift
        make.width.lessThanOrEqualTo(300).priority(.high)
        ```

      * 高级用法@SafeArea

        ```swift
        make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(10)
        ```

      * 高级用法@链式多条件

        ```swift
        make.edges.equalToSuperview().inset(UIEdgeInsets(top: 10, left: 15, bottom: 20, right: 15))
        ```

#### <span id="jobs-toc-heading-17" data-jobs-toc="v2">4.4、[**Alamofire**](https://github.com/Alamofire/Alamofire) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> **Alamofire** 是 Swift 社区最流行的 **网络请求库**，基于 **URLSession** 封装，简化了 HTTP 请求、响应处理、JSON 解析、文件上传下载等操作。
>  它的特点是：
>
> - 语法简洁，链式调用
> - 内置 JSON/Plist 参数编码与解析
> - 支持上传/下载（含进度回调）
> - 支持认证（Basic Auth、OAuth Bearer Token 等）
> - 集成了网络请求队列、响应序列化、错误处理等常见功能
>
> 在 iOS 开发中，它相当于 Objective-C 时代的 **AFNetworking** 的 Swift 替代。

* 安装
  
    * [**Cocoapods**](https://cocoapods.org/)
    
      > 在 `Podfile` 中添加：
    
      ```ruby
      pod 'Alamofire'
      ```
    
    * [<font color=red>**S**</font>wift <font color=red>**P**</font>ackage <font color=red>**M**</font>anager](#SPM)
    
      > Xcode → File → Add Packages Dependency → 输入：
    
      ```url
      https://github.com/Alamofire/Alamofire.git
      ```
    
* 导入
  
    ```swift
  import Alamofire
    ```
  
* 调用
  
    * GET 请求
    
      ```swift
      import Alamofire
      
      AF.request("https://api.example.com/users").response { response in
          debugPrint(response)
      }
      ```
    
    * GET + JSON 解析
    
      ```swift
      AF.request("https://api.example.com/users")
          .responseJSON { response in
              switch response.result {
              case .success(let value):
                  print("返回 JSON: \(value)")
              case .failure(let error):
                  print("请求失败: \(error)")
              }
          }
      ```
    
    * POST 请求（带参数）
    
      ```swift
      let params: [String: Any] = [
          "username": "jobs",
          "password": "123456"
      ]
      
      AF.request("https://api.example.com/login",
                 method: .post,
                 parameters: params,
                 encoding: JSONEncoding.default)
          .responseJSON { response in
              print(response)
          }
      ```
    
    * 文件上传
    
      ```swift
      AF.upload(multipartFormData: { formData in
          formData.append(Data("jobs".utf8), withName: "username")
          formData.append(URL(fileURLWithPath: "<path-to>/file.png"), withName: "file")
      }, to: "https://api.example.com/upload")
      .responseJSON { response in
          print(response)
      }
      ```
    
    * 文件下载
    
      ```swift
      let destination: DownloadRequest.Destination = { _, _ in
          let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
          let fileURL = documentsURL.appendingPathComponent("file.zip")
      
          return (fileURL, [.removePreviousFile, .createIntermediateDirectories])
      }
      
      AF.download("https://example.com/file.zip", to: destination)
          .downloadProgress { progress in
              print("下载进度: \(progress.fractionCompleted)")
          }
          .response { response in
              print("下载完成: \(response.fileURL)")
          }
      
      ```
    
    * 全局配置（比如统一 Header、超时设置）
    
      ```swift
      let configuration = URLSessionConfiguration.default
      configuration.timeoutIntervalForRequest = 30
      
      let session = Session(configuration: configuration)
      
      session.request("https://api.example.com/data").responseJSON { response in
          print(response)
      }
      ```
    
    * 链式调用
    
      ```swift
      AF.request("https://api.example.com/user")
          .validate(statusCode: 200..<300)
          .responseDecodable(of: User.self) { response in
              switch response.result {
              case .success(let user):
                  print("用户数据: \(user)")
              case .failure(let error):
                  print("错误: \(error)")
              }
          }

#### <span id="jobs-toc-heading-18" data-jobs-toc="v2">4.5、[**Moya**](https://github.com/Moya/Moya) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> - **定位**：[**Moya**](https://github.com/Moya/Moya) 是一个 **网络抽象层**（Networking Abstraction Layer）。
> - **底层**：它基于 [**Alamofire**](https://github.com/Alamofire/Alamofire) 实现请求发送，但对业务开发者屏蔽了繁琐的配置。
> - **核心思想**：用 **枚举（enum）+ 协议（TargetType）** 来定义接口。
>
> 这样做的好处：
>
> 1. **接口集中管理**：所有 API 路径、参数、请求方式写在一个地方，清晰可维护。
> 2. **避免魔法字符串**：不需要在代码里到处拼接 URL、HTTP 方法。
> 3. **更适合多人协作**：规范化 API 层，降低出错率。

* 安装
  
    * [**Cocoapods**](https://cocoapods.org/)
    
      > 在 `Podfile` 中添加：
    
      ```ruby
      pod 'Moya'
      ```
    
    * [<font color=red>**S**</font>wift <font color=red>**P**</font>ackage <font color=red>**M**</font>anager](#SPM)
    
      > Xcode → File → Add Packages Dependency → 输入：
    
      ```url
      https://github.com/Moya/Moya.git
      ```
    
* 导入
  
    ```swift
  import Moya
    ```

* 调用

  * 定义 API 枚举

    ```swift
    enum MyService {
        case getUser(id: Int)
        case createUser(name: String, age: Int)
    }
    
    // 遵循 TargetType 协议
    extension MyService: TargetType {
        var baseURL: URL { URL(string: "https://api.example.com")! }
    
        var path: String {
            switch self {
            case .getUser(let id):
                return "/user/\(id)"
            case .createUser:
                return "/user"
            }
        }
    
        var method: Moya.Method {
            switch self {
            case .getUser:
                return .get
            case .createUser:
                return .post
            }
        }
    
        var task: Task {
            switch self {
            case .getUser:
                return .requestPlain
            case .createUser(let name, let age):
                return .requestParameters(parameters: ["name": name, "age": age],
                                          encoding: JSONEncoding.default)
            }
        }
    
        var headers: [String: String]? {
            ["Content-Type": "application/json"]
        }
    }
    ```

  * 创建 Provider

    ```swift
    let provider = MoyaProvider<MyService>()
    ```

  * 发送请求

    ```swift
    // GET
    provider.request(.getUser(id: 1)) { result in
        switch result {
        case .success(let response):
            print("返回: \(response.data)")
        case .failure(let error):
            print("错误: \(error)")
        }
    }
    
    // POST
    provider.request(.createUser(name: "Jobs", age: 18)) { result in
        switch result {
        case .success(let response):
            print("创建成功: \(response.data)")
        case .failure(let error):
            print("失败: \(error)")
        }
    }
    ```

  * 插件机制（可以拦截请求/响应，例如统一打印日志、添加 token）

    ```swift
    final class NetworkLogger: PluginType {
        func willSend(_ request: RequestType, target: TargetType) {
            print("➡️ 请求: \(request.request?.url?.absoluteString ?? "")")
        }
    
        func didReceive(_ result: Result<Response, MoyaError>, target: TargetType) {
            print("⬅️ 响应: \(result)")
        }
    }
    
    let provider = MoyaProvider<MyService>(plugins: [NetworkLogger()])
    ```

  * 响应模型解析

    ```swift
    provider.request(.getUser(id: 1)) { result in
        switch result {
        case .success(let response):
            do {
                let user = try JSONDecoder().decode(User.self, from: response.data)
                print("用户: \(user)")
            } catch {
                print("解析失败: \(error)")
            }
        case .failure(let error):
            print("请求错误: \(error)")
        }
    }
    ```

  * **Stub（模拟数据）**：适合写单元测试或本地开发

    ```swift
    let stubProvider = MoyaProvider<MyService>(stubClosure: MoyaProvider.immediatelyStub)
    stubProvider.request(.getUser(id: 1)) { result in
        print(result)
    }
    ```

#### <span id="jobs-toc-heading-19" data-jobs-toc="v2">4.6、[**ESPullToRefresh**](https://github.com/eggswift/pull-to-refresh?tab=readme-ov-file) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 比 [**MJRefresh**](https://github.com/CoderMJLee/MJRefresh) 更现代的 [**Swift**](https://developer.apple.com/swift/) 写法，支持自定义动画。

```swift
import ESPullToRefresh

tableView.es.addPullToRefresh {
    print("下拉刷新")
    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
        self.tableView.es.stopPullToRefresh()
    }
}

tableView.es.addInfiniteScrolling {
    print("上拉加载")
    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
        self.tableView.es.stopLoadingMore()
    }
}
```

#### <span id="jobs-toc-heading-20" data-jobs-toc="v2">4.7、[**RxSwift**](https://github.com/ReactiveX/RxSwift) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> **最小依赖**：只用 `RxSwift`。
>
> **MVVM 开发**：通常 `RxSwift + RxCocoa + RxRelay` 一起用。
>
> ✅ **优点**
>
> - 统一事件流（UI、网络、通知、定时器等）
> - 代码声明式，可读性好
> - 天然适合 MVVM 架构
>
> ⚠️ **缺点**
>
> - 学习曲线陡峭（操作符多）
> - 调试不直观（需要习惯事件流思维）
> - 不注意释放可能导致 **内存泄漏**

* 安装
  
    * [**Cocoapods**](https://cocoapods.org/)
    
      > 在 `Podfile` 中添加：
    
      ```ruby
      # 核心库
      pod 'RxSwift'                  # 核心
      pod 'RxCocoa'                  # UI 绑定：UIKit、AppKit 的扩展
      pod 'RxRelay'                  # 安全替代 Variable，常用于 ViewModel
      ```
    
    * [<font color=red>**S**</font>wift <font color=red>**P**</font>ackage <font color=red>**M**</font>anager](#SPM)
    
      > Xcode → File → Add Packages Dependency → 输入：
    
      ```url
      https://github.com/ReactiveX/RxSwift.git
      ```
    
* 导入
  
    ```swift
  import RxSwift    // 核心 Observable / Observer / Disposable
  import RxCocoa    // UI 控件绑定（如 textField.rx.text、button.rx.tap）
  import RxRelay    // BehaviorRelay / PublishRelay
    ```
  
* 调用
  
    > **按钮**：`tap.throttle + withLatestFrom(最新输入)`
  >
  > **输入**：`debounce + distinctUntilChanged + filter`
  >
  > **UI 绑定**：尽量用 `Driver/Signal`（主线程、无 error、共享）
  >
  > **监听**：`NotificationCenter.default.rx.notification(name[, object])`
  >
  > **解析**：`compactMap` 安全取 `userInfo`
  >
  > **性能**：`debounce/throttle/distinctUntilChanged/share(replay:)`
  >
  > **释放**：`disposed(by: bag)` 即可，无需 `removeObserver`
  
  * 按钮防连点（节流）
  
    ```swift
    loginBtn.rx.tap
        .throttle(.milliseconds(500), scheduler: MainScheduler.instance) // 500ms 内只认第一次
        .withLatestFrom(Observable.combineLatest(vm.username, vm.password)) // 点一下带最新输入
        .subscribe(onNext: { (u, p) in
            // do login(u, p)
        })
        .disposed(by: bag)
    ```
  
  * 输入框实时校验（长度/邮箱等）
  
    ```swift
    let usernameValid = usernameTF.rx.text.orEmpty
        .map { $0.count >= 3 }
        .distinctUntilChanged()
        .share(replay: 1)
    
    let passwordValid = passwordTF.rx.text.orEmpty
        .map { $0.count >= 6 }
        .distinctUntilChanged()
        .share(replay: 1)
    
    // 邮箱示例（可选）
    let emailValid = usernameTF.rx.text.orEmpty
        .map { text in
            let pattern = #"^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$"#
            return text.range(of: pattern, options: [.regularExpression, .caseInsensitive]) != nil
        }
        .share(replay: 1)
    ```
  
  * 启用按钮 + 视觉态
  
    ```swift
    Observable.combineLatest(usernameValid, passwordValid) { $0 && $1 }
        .bind(to: loginBtn.rx.isEnabled)
        .disposed(by: bag)
    
    Observable.combineLatest(usernameValid, passwordValid) { $0 && $1 }
        .map { $0 ? 1.0 : 0.5 }
        .bind(to: loginBtn.rx.alpha)
        .disposed(by: bag)
    ```
  
  * 搜索输入：去抖 + 去重 + 非空
  
    ```swift
    let searchText = searchTF.rx.text.orEmpty
        .debounce(.milliseconds(300), scheduler: MainScheduler.instance) // 停止输入300ms再发
        .distinctUntilChanged()
        .filter { !$0.isEmpty } // 过滤空串
        .share(replay: 1)
    
    searchText
        .subscribe(onNext: { query in
            // fire search(query)
        })
        .disposed(by: bag)
    ```
  
  * 限制最大长度（回写 UI）
  
    ```swift
    let limitedPwd = passwordTF.rx.text.orEmpty
        .map { String($0.prefix(20)) } // 最多 20 位
        .share(replay: 1)
    
    limitedPwd
        .bind(to: passwordTF.rx.text)
        .disposed(by: bag)
    ```
  
  * Return 键行为（下一步 / 提交）
  
    ```swift
    // 用户名回车 -> 焦点移到密码
    usernameTF.rx.controlEvent(.editingDidEndOnExit)
        .subscribe(onNext: { [weak self] in self?.passwordTF.becomeFirstResponder() })
        .disposed(by: bag)
    
    // 密码回车 -> 触发登录（带最新输入）
    passwordTF.rx.controlEvent(.editingDidEndOnExit)
        .withLatestFrom(Observable.combineLatest(vm.username, vm.password))
        .subscribe(onNext: { (u, p) in
            // do login(u, p)
        })
        .disposed(by: bag)
    ```
  
  * 用 Driver 做 UI 绑定（推荐）
  
    ```swift
    let canLogin = Observable.combineLatest(usernameValid, passwordValid) { $0 && $1 }
        .asDriver(onErrorJustReturn: false)
    
    canLogin
        .drive(loginBtn.rx.isEnabled)
        .disposed(by: bag)
    
    canLogin
        .map { $0 ? 1.0 : 0.5 }
        .drive(loginBtn.rx.alpha)
        .disposed(by: bag)
    ```
  
  * 实战最小组合（按钮点击 + 最新值 + 节流）
  
    ```swift
    let creds = Observable.combineLatest(usernameTF.rx.text.orEmpty,
                                         passwordTF.rx.text.orEmpty) { ($0, $1) }
        .share(replay: 1)
    
    loginBtn.rx.tap
        .throttle(.milliseconds(500), scheduler: MainScheduler.instance)
        .withLatestFrom(creds)
        .subscribe(onNext: { (u, p) in
            // do login(u, p)
        })
        .disposed(by: bag)
    ```
  
  * 监听系统通知（NotificationCenter → Rx）
  
    ```swift
    import RxSwift
    import RxCocoa
    
    let bag = DisposeBag()
    
    NotificationCenter.default.rx.notification(UIApplication.didBecomeActiveNotification)
        .subscribe(onNext: { _ in
            print("app 回到前台")
        })
        .disposed(by: bag)
    ```
  
  * 监听 + 取 `userInfo`（安全解包）
  
    ```swift
    extension Notification.Name {
        static let loginStateChanged = Notification.Name("loginStateChanged")
    }
    
    // 监听
    NotificationCenter.default.rx.notification(.loginStateChanged)
        .compactMap { $0.userInfo?["isLogin"] as? Bool }
        .distinctUntilChanged()
        .subscribe(onNext: { isLogin in
            print("登录态：\(isLogin)")
        })
        .disposed(by: bag)
    
    // 发送
    NotificationCenter.default.post(name: .loginStateChanged, object: nil, userInfo: ["isLogin": true])
    ```
  
  * 键盘通知：拿高度 & 动画时长（实战常用）
  
    ```swift
    let willChange = NotificationCenter.default.rx.notification(UIResponder.keyboardWillChangeFrameNotification)
    
    let keyboardInfo = willChange
        .compactMap { note -> (height: CGFloat, duration: TimeInterval) in
            let endFrame = (note.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue ?? .zero
            let duration = (note.userInfo?[UIResponder.keyboardAnimationDurationUserInfoKey] as? NSNumber)?.doubleValue ?? 0.25
            return (height: endFrame.height, duration: duration)
        }
        .share(replay: 1)
    
    keyboardInfo
        .subscribe(onNext: { info in
            // 调整底部约束 / contentInset
            // self.bottomConstraint.constant = info.height
            // UIView.animate(withDuration: info.duration) { self.view.layoutIfNeeded() }
        })
        .disposed(by: bag)
    ```
  
  * 搭配 `Driver`（主线程、无 error，用于驱动 UI）
  
    ```swift
    let becameActiveDriver: Driver<Void> =
        NotificationCenter.default.rx.notification(UIApplication.didBecomeActiveNotification)
            .map { _ in () }
            .asDriver(onErrorDriveWith: .empty())
    
    becameActiveDriver
        .drive(onNext: { print("刷新 UI") })
        .disposed(by: bag)
    ```
  
  * 过滤指定对象的通知（`object:`）
  
    ```swift
    let object = someObject
    
    NotificationCenter.default.rx.notification(.someName, object: object)
        .subscribe(onNext: { _ in print("只响应这个 object 的通知") })
        .disposed(by: bag)
    ```
  
  * throttle / debounce（通知风暴去抖）
  
    ```swift
    NotificationCenter.default.rx.notification(.NSManagedObjectContextDidSave)
        .debounce(.milliseconds(300), scheduler: MainScheduler.instance)
        .subscribe(onNext: { _ in
            // 合并短时间内的多次变更
        })
        .disposed(by: bag)
    ```
  
  * 生命周期通知（常用清单）
  
    ```swift
    NotificationCenter.default.rx.notification(UIApplication.willEnterForegroundNotification)
    NotificationCenter.default.rx.notification(UIApplication.didEnterBackgroundNotification)
    NotificationCenter.default.rx.notification(UIApplication.didReceiveMemoryWarningNotification)
    ```
  
  * 通知更适合**跨模块/系统级广播**；模块内通信优先 `Relay/Subject`。
  
    > **同模块/同层内**传播事件：用 `PublishRelay` / `BehaviorRelay` 比通知更类型安全、可测试。
  
    ```swift
    let evt = PublishRelay<Void>()
    evt.accept(())          // 发送
    evt.asSignal()          // 给 UI 绑定
    ```
  
#### <span id="jobs-toc-heading-21" data-jobs-toc="v2">4.8、<font id=数据库高频IO对比>数据库抽象层与高频 I/O 对比</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

下面的方案大多可以完成普通增删改查，真正拉开差异的是连接 / Context 模型、事务边界、锁等待、对象物化、通知和迁移。表中的“高频 I/O”指消息、事件、缓存索引或同步任务持续读写同一份本地数据；没有统一设备、数据量、索引、事务大小和 Release 配置时，不把任何方案写成绝对速度冠军。

| 方案 | 本质与语言 | 高频读取 | 高频写入 | 并发与事务 | 检索与模型 | 维护边界 |
| --- | --- | --- | --- | --- | --- | --- |
| [**SQLite**](https://sqlite.org/wal.html) | 关系型 C 引擎；iOS 系统自带，直接面向 SQL / 文件 | 建好索引、预编译语句和合理分页后开销可控；WAL 允许读者不阻塞普通写入 | 必须复用连接、分批提交事务；WAL 仍只有一个写者，长事务会放大锁等待 | WAL 支持并发读，但写入仍串行；显式设置 busy timeout、事务和同步级别 | 原生 JOIN、索引、FTS5、聚合和排序最完整 | 表结构、索引、迁移和线程调度由业务负责，文件格式便携 |
| [**GRDB.swift**](https://github.com/groue/GRDB.swift) | Swift 的 SQLite 访问、Record、Query Interface 和迁移层，不是新引擎 | DatabasePool 以一个写连接配多个读连接；适合前台列表读与后台同步并行 | 用 writer 的 write 事务批量提交；DatabaseQueue 会把读写都串行化 | Pool 依赖 SQLite WAL，读者数量可配置；Queue 简单但长事务会挡住读 | SQL、类型安全查询、Record、FTS 和观察均可组合 | 迁移、SQL 和 schema 仍需维护；Swift 版本、Xcode 和 GRDB 版本要一起锁定 |
| [**WCDB**](https://github.com/Tencent/wcdb) | 腾讯基于 SQLite / SQLCipher 的跨语言框架，提供 Swift / Objective-C ORM 与 WINQ | 连接池支持并发读，适合消息列表、索引表和后台同步同时工作 | 批量写入、事务和 SQLite 配置已做移动端封装；仍需控制事务大小 | 官方提供 read-read / read-write 并发连接池，并处理常见锁与性能场景 | ORM、WINQ、全文检索、多语言分词、索引和关系查询 | 依赖体积和学习成本较高；加密、修复、迁移能力强但要持续跟踪 SDK 版本 |
| [**FMDB**](https://github.com/ccgus/FMDB) | Objective-C 对 SQLite 的薄封装，仍以 SQL 为中心 | FMDatabase 不能跨线程共享；FMDatabaseQueue 线程安全但用一个串行队列执行 | 通过 inTransaction 批量提交；每行一次 executeUpdate 会放大队列与提交开销 | FMDatabaseQueue 会阻塞并串行化读写，长查询会影响等待中的 UI 读取 | SQL、JOIN、FTS 等 SQLite 能力都在；没有对象图和自动迁移 | 连接、队列、迁移、映射和错误处理由业务维护 |
| [**JQFMDB**](https://github.com/gaojunquan/JQFMDB) | FMDB 之上的 Objective-C model / dictionary 便捷层 | 方便但不要把“线程安全”当成并发读性能；实际仍取决于底层 FMDB queue 和版本实现 | 必须确认当前版本是否把多行操作包进同一事务；否则逐条封装会隐藏 I/O 成本 | 继承 FMDB 的单连接 / 串行队列约束，不能据包装 API 推断连接池能力 | 适合简单模型映射；复杂 JOIN、FTS 和索引仍回到 SQLite / FMDB | 仓库维护节奏较慢，必须锁定源码版本并审查迁移、事务和异常语义 |
| [**Realm**](https://github.com/realm/realm-swift) | 面向对象的移动数据库；Swift / Objective-C 模型、托管结果和变更通知 | 查询结果可懒加载并持续观察，适合本地对象列表；跨线程不能直接传递托管对象 | 将一批对象放入同一个 write transaction；单写者和通知合并仍需考虑 | 对象、Results 和 Realm 实例有线程 / actor 隔离；用冻结对象或安全引用跨边界 | 对象查询、链接和通知方便；不以 SQL JOIN / FTS 为主要编程模型 | schema version、migration、文件加密和线程交接由应用负责 |
| [**Core Data**](https://developer.apple.com/documentation/coredata) | Apple 对象图与持久化栈；SQLite 只是可选 persistent store | Context 的 fault、fetchBatchSize 和后台 Context 可降低内存与主线程压力 | NSBatchInsertRequest / NSBatchUpdateRequest / NSBatchDeleteRequest 适合大批量；普通逐对象 save 要分批 | 每个 NSManagedObjectContext 遵守自己的 queue；用 perform / performAndWait，不跨 Context 直接传对象 | NSPredicate、关系和对象图强；SQL 不是公开稳定接口 | model version、轻量迁移、合并策略、冲突和 context 生命周期复杂 |
| [**SwiftData**](https://developer.apple.com/documentation/swiftdata) | Swift 原生 @Model、ModelContainer 和 ModelContext；iOS 17+ | FetchDescriptor、batchSize 和 Query 适合分批读取；SwiftUI 环境 Context 默认绑定 MainActor | 用后台 Context / actor 分批 insert、delete、save；避免把高频导入塞进 UI Context | ModelContext 受其 actor / queue 约束；模型实例不能随意跨隔离域传递 | 类型安全 predicate、关系和观察方便；不能依赖 raw SQL 或底层 SQLite 表结构 | schema migration、autosave、CloudKit 配置和系统版本门槛需要一起验证 |
| [**ObjectBox Swift**](https://github.com/objectbox/objectbox-swift) | 生成代码的对象数据库；Swift 实体、Box、Query 和 observer | Query / relation / observer 面向对象，适合按实体和索引读取 | 批量 put 或显式异步事务明显优于每个对象一次隐式事务；导入任务应离开主线程 | 事务保证 ACID；Store、Box、Query 和 observer 的线程使用遵循当前 SDK API | 条件查询、关系和变更观察方便；不提供 SQLite 风格的任意 JOIN | 实体 ID、生成文件、模型 JSON 和 SDK 版本必须一起维护；本工程只落 Swift 生成链 |

#### <span id="jobs-toc-heading-22" data-jobs-toc="v2">4.8.1、<font id=数据库具体场景矩阵>具体高频 I/O 场景选型矩阵</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 具体场景 | 首选方案 | 可选方案 | 必须落实的 I/O 边界 |
| --- | --- | --- | --- |
| 后台同步持续写入，前台消息列表同时滚动读取 | GRDB DatabasePool、WCDB、原生 SQLite WAL | Core Data 后台 Context、Realm | 读写都放后台；写入合并成短事务；记录 busy / lock 等待；FMDatabaseQueue 不要包住长查询 |
| 首次导入 1 万条以上消息、日志或缓存索引 | SQLite / GRDB / WCDB；Swift 项目也可评估 ObjectBox 批量写 | Realm、Core Data batch insert | 预编译、分块和单次事务；不要逐条 commit；导入期间关闭不必要的逐条 UI 通知 |
| 多表 JOIN、全文搜索、排序统计、分页 | SQLite、GRDB、WCDB | FMDB / JQFMDB 直接使用 SQLite SQL | 先设计联合索引 / FTS；限制列和分页窗口；对象型方案不要强行模拟复杂 JOIN |
| 需要对象图和列表自动感知增删改 | Realm、Core Data、SwiftData | ObjectBox observer | 观察回调做去抖和批量刷新；托管对象只在所属线程 / actor 使用 |
| Objective-C 老业务只想快速接入本地 SQL | FMDB；已有 model 封装可用 JQFMDB | WCDB Objective-C、原生 SQLite | 统一 FMDatabaseQueue 或等价队列；所有批量写走 inTransaction；补齐 schema migration |
| Swift model-first，尽量少写 SQL | ObjectBox、Realm | SwiftData、Core Data | 先确认最低 iOS、代码生成、实体 ID、线程 / actor 和观察语义；高频导入使用批量 API |
| 需要本地加密、全文检索和损坏修复工具 | WCDB | Realm 文件加密；SQLite 自行组合 SQLCipher | 分开验证密钥生命周期、备份恢复、迁移耗时和灾备；不能只看 CRUD Demo |
| Swift 与 Objective-C 共享同一份表结构 | SQLite、WCDB、Realm、Core Data | FMDB / GRDB 分别封装同一 SQLite 文件 | 固定 schema、迁移顺序和文件访问策略；SwiftData 与本工程 ObjectBox 生成链按 Swift 边界使用 |
| 只有少量设置项、低频读写 | UserDefaults 或 Keychain | 任一数据库仅在已有数据层统一时使用 | 不要为低频键值读写引入对象图、连接池和迁移成本 |

#### <span id="jobs-toc-heading-23" data-jobs-toc="v2">4.8.2、<font id=数据库高频IO落地规则>高频 I/O 落地规则与实测口径</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- SQLite 系列先决定 WAL、synchronous、busy timeout、连接数、事务大小和索引，再谈性能；GRDB 的 DatabasePool、WCDB 的连接池和 Core Data / SwiftData 的 Context / actor 都不能在主线程承载持续导入。
- 每一类数据库都要把“单条写入”和“批量事务”分开测；至少记录写入吞吐、读取吞吐、p50 / p95 延迟、锁等待或 SQLITE_BUSY、峰值内存、数据库文件大小和耗电。
- 基准固定同一设备、同一 Release 配置、同一数据集、同一索引、同一 payload、同一事务批量大小和同一查询结果数量；通知、日志和 UI 刷新必须单独计入或单独排除。
- 任何托管对象、NSManagedObject、ModelContext 模型或 ObjectBox Query 都不能跨线程 / actor 直接传递；跨隔离域传主键、不可变快照或框架规定的安全引用。
- 迁移、恢复、加密打开、首次建索引和冷启动都要单独记录；不能只用热缓存 CRUD 的结果代表真实 App 行为。

官方资料： [**SQLite WAL**](https://sqlite.org/wal.html)、[**GRDB 并发与 DatabasePool**](https://github.com/groue/GRDB.swift/blob/master/Documentation/WhyAdoptGRDB.md)、[**WCDB 特性与连接池**](https://github.com/Tencent/wcdb)、[**FMDB 队列与线程安全**](https://github.com/ccgus/FMDB#using-fmdatabasequeue-and-thread-safety)、[**Realm Swift**](https://github.com/realm/realm-swift)、[**Core Data**](https://developer.apple.com/documentation/coredata)、[**SwiftData ModelContext**](https://developer.apple.com/documentation/swiftdata/modelcontext)、[**ObjectBox 事务**](https://docs.objectbox.io/transactions)。

#### <span id="jobs-toc-heading-24" data-jobs-toc="v2">4.9、[**ObjectBox Swift**](https://github.com/objectbox/objectbox-swift) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 本工程通过 ObjectBox 的 Apple 平台 Swift SDK 接入本地对象数据库。
- CocoaPods 依赖声明位于 `Podfile.deps`，实际锁定版本以 `Podfile.lock` 为准。
- 工程已包含 `[OBX] Update Sourcery Generated Files` 构建阶段，并对 App Target 关闭 `ENABLE_USER_SCRIPT_SANDBOXING`，保证 ObjectBox 代码生成器可以更新实体信息。
- 从功能实验室首页「数据库 → 第三方数据库 → ObjectBox」进入，示例支持新增、查询、修改和删除。数据保存在 App 沙盒 `Application Support/objectbox-demo/`，重启后重新读取。[Demo 源码](<./JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@ObjectBox/>)
- `model-JobsSwiftBaseConfigDemo.json` 与 `Generated/EntityInfo-JobsSwiftBaseConfigDemo.generated.swift` 属于实体 ID 和代码生成基线，<font color=red>**必须随实体变更一起提交，不能作为普通缓存删除。**</font>

#### <span id="jobs-toc-heading-25" data-jobs-toc="v2">4.10、注入调试 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 同时支持 [**Swift**](https://developer.apple.com/swift/), **Objc**& **C++** 的代码热重载工具！
  * [**InjectionIII**](https://github.com/johnno1962/InjectionIII)
  * [**InjectionNext**](https://github.com/johnno1962/InjectionNext)
* [**UI界面调试工具**](#swift-lookin)

### <span id="jobs-toc-heading-26" data-jobs-toc="v2">5、💥<font id=Info.plist>火力全开配置[**Info.plist**](https://github.com/JobsKits/Info.plist) </font><a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 经实践证明，如果配置多语言化，那么Xcode将会刷新`Info.plist`，<u>导致里面的注释消失</u>。正确的做法是，对`Info.plist`进行备份，随时进行替换

* 工程项目的`Info.plist`文件是对整个工程的配置说明，<u>系统固定读取</u>，所以必须在工程项目根目录的同名文件夹下。否则项目启动会出问题

  ![image-20260408142630839](./assets/image-20260408142630839.png)

### <span id="jobs-toc-heading-27" data-jobs-toc="v2">6、APP名 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 快速自检
>
> ```swift
> let displayName =
>     Bundle.main.object(forInfoDictionaryKey: "CFBundleDisplayName")
>     ?? Bundle.main.object(forInfoDictionaryKey: "CFBundleName")
> print("DisplayName =", displayName ?? "nil")
> ```

#### <span id="jobs-toc-heading-28" data-jobs-toc="v2">6.1、**`CFBundleName`**  <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 内部包名/工程产物名，用户通常看不到；缺省时可能被用来兜底显示。

```xml
<key>CFBundleName</key>
<string>$(PRODUCT_NAME)</string>
```

![image-20251101102516019](./assets/image-20251101102516019.png)

#### <span id="jobs-toc-heading-29" data-jobs-toc="v2">6.2、桌面名  <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 单语言显示名

  ```xml
  <!--Info.plist-->
  <key>CFBundleDisplayName</key>
  <string>你的名字</string>
  ```

* 多语言显示名：在各语言的 **`InfoPlist.strings`** 里写

  ```
  "CFBundleDisplayName" = "中文名或英文名";
  ```

### <span id="jobs-toc-heading-30" data-jobs-toc="v2">7、利用`*.xcconfig`配置Xcode工程项目 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-31" data-jobs-toc="v2">7.1、新建配置文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 正常的生成方式：右键菜单 ➤ **New File from Template** ➤ iOS选项卡 ➤ 输入 config

  <table style="width:100%; table-layout:fixed;">
    <tr>
      <td><img src="./assets/image-20251101105448424.png" alt="image-20251101105448424" style="width:100%; height:auto;"></td>
      <td><img src="./assets/image-20251101105508441.png" alt="image-20251101105508441" style="width:100%; height:auto;"></td>
    </tr>
  </table>

* 通用的生成方式：New Empty File ➤ 改名为`*.xcconfig` ⚠️ Xcode可能不会识别（影响范围：挂载此配置文件到Xcode工程项目的时候，无法被选中）

  * 解决方案 ➤ 拖到别处、删除Xcode对于此`*.xcconfig`的引用、再拖回来

#### <span id="jobs-toc-heading-32" data-jobs-toc="v2">7.2、自动识别关联 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

![image-20251101105957398](./assets/image-20251101105957398.png)

#### <span id="jobs-toc-heading-33" data-jobs-toc="v2">7.3、`*.xcconfig`里面的内容 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
//
//  Config.xcconfig
//  JobsSwiftBaseConfigDemo
//
//  Created by Mac on 11/1/25.
//

// Configuration settings file format documentation can be found at:
// https://developer.apple.com/documentation/xcode/adding-a-build-configuration-file-to-your-project

PRODUCT_NAME = SwiftDemo
APP_DISPLAY_NAME = SwiftDemo
INFOPLIST_KEY_CFBundleDisplayName = $(APP_DISPLAY_NAME)
INFOPLIST_KEY_CFBundleName = $(PRODUCT_NAME)
```

### <span id="jobs-toc-heading-34" data-jobs-toc="v2">8、应用程序图片 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-35" data-jobs-toc="v2">8.1、iOS <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ **@3x 的引入点是 iPhone 6 Plus（iOS 8）**。
>  6/7/8 的 **非 Plus** 机型始终是 **@2x**；6/7/8 **Plus** 是 **@3x**（而且渲染 1242×2208 后再下采样到 1080×1920 显示，这是当年的 downsampling 特性）。
>
> 2️⃣ **后来大量机型是 @3x**：iPhone X、XS/XS Max、11 Pro/Pro Max、12/12 mini/12 Pro/Pro Max、13/13 mini/13 Pro/Pro Max、14/14 Plus/14 Pro/Pro Max、15/15 Plus/15 Pro/Pro Max（以及后续大多数）。
>  **仍是 @2x 的典型**：iPhone XR、iPhone 11、各代 iPhone SE。
>
> 3️⃣ **iPad 到现在都没有 @3x**，都是 **@2x**（含 iPad Pro）。

* 启动图
  * 历史标准
    * **iPhone 3GS**：320×480 → `Default~iphone.png`
    * **iPhone 4/4S**（Retina）：640×960 → `Default@2x~iphone.png`
    * **iPhone 5/5s/SE(1st)**：640×1136 → `Default-568h@2x~iphone.png`
    * **iPhone 6/7/8**：750×1334 → `Default-667h@2x.png`（或 LaunchImage 槽位 `375w-667h@2x`）
    * **iPhone 6/7/8 Plus**：1242×2208（系统缩放到 1080×1920 显示）→ `Default-736h@3x.png` / 槽位 `414w-736h@3x`
    * **iPad（非 Retina）**：768×1024（竖）/ 1024×768（横）。**iPad Retina**：1536×2048（竖）/ 2048×1536（横）
    * **iPhone X / XS**：1125×2436（竖）等刘海机型在静态图时代也有人配，但官方当时已更**鼓励用 Launch Storyboard 适配安全区**。
  * ➤ 当前，苹果已彻底废弃静态 **LaunchImage**，上架App Store多尺寸位图会被拒。必须用 **LaunchScreen.storyboard** 自适应布局（Auto Layout／Safe Area／矢量或等比约束）。<font color=red>**如果非要放品牌图，用约束让它自适应 @2x/@3x，而不是提交一堆固定像素图**</font>
* 应用程序图标
  * App Store（营销图标）：**1024×1024 px**，**不允许透明**（无 alpha）
  * 在设备上的必需尺寸（像素）
    * iPhone 主屏：**180×180**（@3x），**120×120**（@2x）
    * iPad 主屏：**167×167**（iPad Pro），**152×152**（iPad）
    * Spotlight：**120×120**（iPhone @3x）、**80×80**（@2x，含 iPad）
    * 设置（Settings）：**87×87**（@3x iPhone）、**58×58**（@2x，含 iPad）
    * 通知（Notifications）：**60×60**（@3x iPhone）、**40×40**（@2x，含 iPad）

#### <span id="jobs-toc-heading-36" data-jobs-toc="v2">8.2、Android <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> ldpi：（@0.75x）

* 启动图
  * 品牌横幅：**200×80 dp** →
    * mdpi：200×80 （@1x）
    * hdpi：300×120（@1.5x）
    * xhdpi：400×160（@2x）
    * xxhdpi：600×240（@3x）
    * xxxhdpi：800×320（@4x）
* 应用程序图标
  * 带背景的应用图标：**240×240 dp**（内容需装进 **160 dp** 直径圆内）
    * mdpi：240；360；480；720；960 px
  * 无背景的应用图标：**288×288 dp**（内容需装进 **192 dp** 圆内）
    * mdpi：288；432；576；864；1152 px
  * **自适应图标（Adaptive Icon，API 26+）**：前景层 + 背景层 **各 108×108 dp** 画布；**前景可视安全区建议 ≤66×66 dp**，四周 **18 dp** 供蒙版/动效裁切。常见像素导出：
    * mdpi：108 px
    * hdpi：162 px
    * xhdpi：216 px
    * xxhdpi：324 px
    * xxxhdpi：432 px
  * **旧设备（Legacy Launcher 图标）**（如仍需兼容）：48、72、96、144、192 px（mdpi…xxxhdpi）
  * **Google Play 上架图标（商店用）**：**512×512 px, 32-bit PNG, sRGB，≤1MB**（Play 会统一蒙版/投影）。这与启动器图标不同，单独上传。

### <span id="jobs-toc-heading-37" data-jobs-toc="v2">9、📦 [**Swift**](https://developer.apple.com/swift/).<font color=red>Package</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 检查版本

  ```shell
  swift --version
  ```

  > ```shell
  > swift-driver version: 1.127.14.1 Apple Swift version 6.2.1 (swiftlang-6.2.1.4.8 clang-1700.4.4.1)
  > Target: arm64-apple-macosx26.0
  > ```

* 本工程的本地 Package 位于：

  ```text
  JobsBySwiftPackageManager/JobsSPMDemoPackage
  ```

  App 只链接该目录下零远程依赖的 `JobsSPMDemoKit`；`swift-syntax`、Macro、Client 与宏测试位于 `JobsSPMDemoPackage/MacroDemo`，不会进入 App 的 Clean / Build 依赖图。

* 完整验证（解析、构建、测试并运行命令行 Client）：

  ```shell
  JOBS_SKIP_README=1 './Scripts/【MacOS】🧠编译通过方可集成进SPM.command/【MacOS】🧠编译通过方可集成进SPM.command'
  ```

  该脚本也由 `pod install` 的 `pre_install` 阶段可选唤起：直接回车执行，输入任意字符后回车跳过。脚本缺失或主动跳过不影响 Pods 安装；一旦选择执行，验证失败会停止集成。

* 独立 Macro Demo 的宏依赖 [**swift-syntax**](https://github.com/swiftlang/swift-syntax) 由 SwiftPM 锁定官方精确版本，不再依赖容易丢失的同级本地源码目录，也不会影响 App 离线构建。完整说明见 [`SwiftPackageDependence使用指南🧭.md`](./SwiftDoc.md/SwiftPackageDependence使用指南🧭.md/SwiftPackageDependence使用指南🧭.md)。

* 通过Xcode添加进 [**Swift**](https://developer.apple.com/swift/)项目中👇

  <table style="width:100%; table-layout:fixed;">
    <tr>
      <td><img src="./assets/image-20251111112926618.png" style="width:100%; height:auto;"></td>
      <td><img src="./assets/image-20251111113104109.png" style="width:100%; height:auto;"></td>
    </tr>
    <tr>
      <td><img src="./assets/image-20251111113213346.png" style="width:100%; height:auto;"></td>
      <td><img src="./assets/image-20251111113627022.png" style="width:100%; height:auto;"></td>
    </tr>
  </table>
  
* 删除（涉及到3处）

  * `Xcode` ➤ `File` ➤ `Add Package Dependencies`

    ![image-20251114135259050](./assets/image-20251114135259050.png)

  * 工程`x.xcodeproj `➤ `PROJECT` ➤ `Package Dependencies`

    ![image-20251114135317423](./assets/image-20251114135317423.png)

  * 工程`x.xcodeproj `➤ `TARGETS` ➤ `General `➤ `Frameworks,Libraries,and Embedded Content`

    ![image-20251114135325330](./assets/image-20251114135325330.png)

### <span id="jobs-toc-heading-38" data-jobs-toc="v2">10、<font color=red>依赖安装与构建挂载脚本</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

新工程改名时，在 [`Podfile`](./Podfile) 的「目标工程」段同步修改主 target 和测试 target。`Podfile` 先加载 [`Podfile.deps`](./Podfile.deps) 中的依赖分组，再在主 target 中接入 Flutter、调用分组并声明旧版网络 Demo 的 `YTKNetwork` 和 `AFNetworking`。

[工程脚本总览](./Scripts/README.md)集中列出 CocoaPods、开发工具和 [AI Skills 安装入口](./Scripts/ScriptsByAI.command/README.md)。普通 `pod install` 完成集成后，`post_integrate` 同步调用一次 `Scripts/ScriptsByAI.command/ScriptsByAI.command --yes`。它在本工程安装选定的 Skills，输出随安装终端显示。`pod update`、基础模式和 `JOBS_SKIP_AI_SKILLS=1` 跳过这一步。缺少入口、依赖或安装失败时会给出提示，已有的 CocoaPods 集成结果继续保留。

本工程通过 [**CocoaPods**](https://cocoapods.org/) 钩子、[**Xcode**](https://developer.apple.com/xcode) Build Phases 和共享 Scheme 挂载脚本。安装前置任务、安装收尾、目标构建阶段与整个 Scheme 的构建后动作分别触发，不能统一视为“编译成功后执行”。

**Xcode 随时手动安装依赖**

在 `Xcode → Behaviors → 🫘当前工程 · Pod Install` 手动启动[本工程通用入口与完整用法](<./Scripts/ScriptsByPods/【MacOS@Xcode】🫘当前工程Pod Install.command/README.md>)。脚本与说明保存在 `./Scripts/ScriptsByPods/【MacOS@Xcode】🫘当前工程Pod Install.command/`，随 `Scripts/` 一起复制，不依赖工程外脚本库。各工程保留相同实现与同一菜单名称，不新增工程专属行为；Xcode 中仅作文件展示，不为该入口增加 App target、Build Phase 或 Scheme 自动动作。

脚本优先读取 Xcode 本次调用的 `XcodeWorkspacePath`，再读取 `XcodeProjectPath`；在当前工程及仓库边界内的祖先目录寻找最近的 `Podfile`，不遍历其它子工程。没有工程上下文或找不到 `Podfile` 时停止；`Pods`、`.swiftpm` 生成工程及明确声明为非 iOS 的 Podfile 会被拒绝。动态 Ruby DSL 不会在确认前执行或求值，未知平台仍须核对终端展示的目标。

终端先列出工程、Podfile 路径和两种模式的差异，等你选择时只提示一次按键。**直接回车启动基础安装，精确输入大写 `YES` 后回车启动完整流程。两种模式均会自动解锁 PIF。**其它输入、Ctrl+C 或输入结束（EOF）均取消；选择从真实终端的 `/dev/tty` 读取，确认前不运行 `pod` 或写安装日志。基础模式只运行 `pod install`，不先运行 `pod --version`，跳过附加网络 / 选源探测、源码归档回退、依赖报告、CodeGraph 及本工程其它可选辅助脚本；正常依赖声明、必要的 Flutter Ruby 加载、`post_install` 内联工程配置和工程集成仍由 Podfile 执行，不代表无钩子或离线安装。完整模式保留原有 `pod --version` 检查与安装流程，辅助任务继续按目标 Podfile 的配置、既有环境开关及各自确认执行；`YES` 不代替子脚本的危险操作确认。

在支持彩色的交互终端中，Pod Install 和 Pod Update 的确认提示为红色加粗，成功的步骤整行显示为绿色加粗。最终结论按失败、跳过、成功的顺序判定，分别显示红色 `[ERROR]`、黄色 `[SKIP]`、绿色 `[OK]`，保留命令退出码。终端用绿色下划线标出下载源和代理地址，警告与错误行也保留这个标记。「下载出口」后紧跟的地址使用蓝色下划线。手动终端、Xcode、Sourcetree 与 Finder 的显示和纯文本日志规则见[终端输出说明](./Scripts/ScriptsByPods/jobs_pod_output.rb/README.md)。

两种模式均可能下载依赖、更新 `Pods/`、`Podfile.lock` 和工作空间，保留完整输出与真实退出码。基础模式只为本次 `pod install` 子进程设置 `JOBS_POD_INSTALL_PURE=1`、`JOBS_POD_INSTALL_SKIP_EXTERNAL_SCRIPTS=1`、`JOBS_POD_NETWORK_ADAPT=0` 和 `JOBS_POD_GITHUB_ARCHIVE_FALLBACK=0`；完整模式不注入这四项，不强制覆盖用户已有的禁用设置。入口不修改全局或父终端环境；确认后在系统临时目录建立独立 `jobs-xcode-pod-install.log.*`，多个工程互不覆盖。Xcode 成功打开终端仅代表入口已启动。

Behaviors 属于 Xcode 用户设置，本机安装行为的 `Run` 路径登记为工程相对路径 `Scripts/ScriptsByPods/【MacOS@Xcode】🫘当前工程Pod Install.command/【MacOS@Xcode】🫘当前工程Pod Install.command`。Xcode 从当前工作区所在目录定位本地入口；本组四工程的工作区均在工程根目录，切换工程、移动或改名工程后继续使用同一菜单，无需重选绝对路径。换电脑首次仍需登记这项用户级 Behavior，设置不会随工程自动携带；手工使用 `Choose Script…` 可能改写为绝对路径，需保留上述相对值。终端可显式传入 `--xcode-path`，加 `--check` 只读核对定位，不运行 `pod`、不写日志或工程文件；完整配置与参数见包内说明。

**Pod Update 对应入口**

[当前工程 Pod Update](<./Scripts/ScriptsByPods/【MacOS@Xcode】🫘当前工程Pod Update.command/README.md>)与 Pod Install 并列保存在 `Scripts/ScriptsByPods/【MacOS@Xcode】🫘当前工程Pod Update.command/`，内含自包含脚本及 README，随工程整体复制。空回车仅执行基础 `pod update`，精确输入大写 `YES` 才检查 `pod --version` 并走目标 Podfile 对 update 的现有完整流程；其它输入、EOF 或 Ctrl+C 取消。它不指定 Pod 名称，会按 Podfile 允许范围重新解析全部依赖，可能更新 `Pods/`、`Podfile.lock` 和工作空间。

完整更新或单独运行脚本时，若出现「恢复 Xcode PIF 构建会话」提示，直接回车恢复，非空输入（含空格）或输入结束均取消本次恢复。依赖报告、CodeGraph 及 Flutter 和 Unity 辅助脚本的选项会单独占一行，在下一行输入。CodeGraph 工具维护与报告导出默认跳过，项目建图默认执行，全量重建仍须输入 `YES`。

基础更新复用上述四个进程级跳过开关，保留必要依赖声明与工程配置；完整更新保留已有环境开关、实际 update 钩子及子脚本确认，不强制触发仅限 install 的前置任务。入口不加入 App target、Podfile 钩子或构建动作；独立日志为系统临时目录的 `jobs-xcode-pod-update.log.*`，保留真实退出码。可用 `--check --xcode-path` 只读定位。

在支持颜色的交互终端中，手动安装、更新及随 Podfile 运行的辅助脚本将回车、选项、路径和 `YES` 确认等输入提示整段显示为粗体红字。Xcode 行为使用终端记录 CocoaPods 完整输出时，子脚本的彩色提示直接显示在当前终端，落盘日志使用纯文本。提示输出被重定向、`NO_COLOR`（含空值）、`PLAIN_OUTPUT=1`、Sourcetree、无 `TERM` 或 `TERM=dumb` 时使用纯文本提示。

本机已在 `Xcode → Behaviors → 🫘当前工程 · Pod Update` 接入更新入口，与现有 Pod Install 行为并列；`Run` 使用工程相对路径 `Scripts/ScriptsByPods/【MacOS@Xcode】🫘当前工程Pod Update.command/【MacOS@Xcode】🫘当前工程Pod Update.command`。更新脚本与工程展示引用随工程提供，用户级 Behaviors 不会由工程自动部署，换电脑首次仍需登记；完整登记和终端用法见包内 README。

**安装前后：入口与行为**

网络探测、依赖报告和可选辅助任务适用于未设置跳过开关的普通终端安装，或本手动入口选择 `YES` 的完整模式。基础模式跳过可选增强，仍通过 Podfile 生成本地 Swift Package 清单并执行必要的工程配置。

源码网络适配由 [CocoaPods 网络适配包](<./Scripts/ScriptsByPods/【MacOS】🌐CocoaPods网络适配.command/README.md>)管理。Podfile 先同步运行 `JobsCocoaPodsNetwork.apply!`，用 `AMPopTip 4.12.0` 的真实 Git tag 查询测试显式代理、原链路及已启用系统代理；默认每轮最多 6 秒，系统候选并发。验证过的代理仅写入当前进程环境，后续 Git / curl / CocoaPods 继承，退出恢复；不执行 PAC、不猜代理端口、不改系统代理、Git 配置文件或 shell profile。

随后注册 `JobsCocoaPodsDownloadFallback.install!`。克隆 [Cache](https://github.com/hyperoslo/Cache) 遇到空响应、连接重置或超时时，若没有用户指定的代理，则并发检查同一仓库的备用链路，默认限时 12 秒，最多换路克隆一次。临时目录中的 HEAD 必须与探测值相同，随后由 CocoaPods 处理锁定提交。检查失败保留原错误，认证、证书及引用错误不重试。

仅对已核验白名单中的 `AMPopTip 4.12.0` 发布版源码请求，在原 Git 下载出现网络失败时尝试官方归档。保留原 source、tag / commit、版本和锁对象；分支、子模块、依赖 Git 元数据的准备脚本、其它版本 / 仓库及非网络错误不回退。设置 `JOBS_POD_NETWORK_ADAPT=0` 可关闭代理适配，`JOBS_POD_GITHUB_ARCHIVE_FALLBACK=0` 可关闭归档回退；两者独立于原公共 Specs 选源。完整边界与隔离测试入口见脚本包 README。

公共 Specs 由 [CocoaPods 源自动选择模块](<./Scripts/ScriptsByPods/【MacOS】🌐CocoaPods源自动选择.command/README.md>)单独管理。Podfile 顶部同步加载 `jobs_cocoapods_source.rb` 并在 `source` 声明前完成真实 podspec GET 与 Git 连接测试；`pod install` / `pod update` 均按当前网络选源。可用 `JOBS_SPECS_SOURCE=cdn` / `git` 固定本次来源，默认 `auto`；每条候选线路完整测试默认最多 8 秒，可用 `JOBS_SPECS_PROBE_TIMEOUT` 调整。

自动选源时，大陆出口优先使用本机已登记且样本匹配的[清华 Specs 镜像](https://mirrors.tuna.tsinghua.edu.cn/help/CocoaPods/)和可用 CDN。境外和地区未知时，只比较官方 CDN 与 GitHub。即使官方超时或不可用，也不会自动探测本机已登记的大陆镜像。指定 `cdn` 或 `git` 时保持指定源。Git 引用探测达到 3 秒或失败时，若未指定代理，才并发比较系统已启用的代理。保留显式代理及空值。已审核的 GitHub 归档回退连续 12 秒低于 16 KiB/s 时停止，交回原 Git 错误。

选择官方 CDN 时，`Pod Install` 和 `Pod Update` 的基础、完整两种模式都支持请求级回退。若 `trunk` 下载规格遇到 HTTP/2 帧或流错误，CocoaPods 下次重试同一 URL 时改用 HTTP/1.1 新连接。终端和本次命令日志显示 `[Jobs Specs]` 提示。重试次数、私有源和锁文件校验沿用原规则，不重复执行安装或更新。

适配器只在当前进程映射锁文件公共源，保留锁定版本、校验和及私有源；不删除 Pods / 锁文件，不自动升级或二次安装。两条线路均失败时尝试锁文件源、已有缓存或默认 CDN，脚本异常时告警并继续 CocoaPods 自身流程，<font color=red>**不能保证离线安装成功。**</font>迁移时保留 `Scripts/ScriptsByPods/【MacOS】🌐CocoaPods源自动选择.command/` 整包与 Podfile 的加载代码。

[Podfile](./Podfile) 顶部加载 `./Scripts/ScriptsByPods/【MacOS】📦Pod Install离线保护.command/jobs_pod_install_offline_guard.rb/jobs_pod_install_offline_guard.rb`，在依赖解析前同步运行同包调度器的 `--preflight`；`post_integrate` 同步运行 `--post-integrate`。前置报告和 CodeGraph 沿用终端确认。终端、Finder 右键 Pod Install 和 Xcode Behaviors 共用 Podfile 收尾。工作区集成完成后自动解锁，无须再次确认。纯净模式、跳过可选任务及无交互终端都照常执行。遇到活动构建时最多等待 30 秒，空闲后自动继续。等待超时或恢复失败时，安装返回非零并显示诊断。详见[本地脚本保护说明](<./Scripts/ScriptsByPods/【MacOS】📦Pod Install离线保护.command/README.md>)。

| 时机 | 挂载脚本 / 入口 | 实际行为、交互与产物 |
| --- | --- | --- |
| `pod install` 启动及成功退出 | [本地包清单生成](./Scripts/ScriptsByPods/jobs_podspec_to_spm.rb/README.md) | 基础、完整和无交互安装均同步运行。启动读取现有沙盒，成功退出后根据本次锁文件刷新本地适配包、单库清单和根汇总包。[生成清单](<./.项目相关报告/本地 Swift Package 生成清单.md>)记录各库的适配状态。`JobsMobileDB` 仅通过本地 Pod 接入，不参与清单生成。摘要写入安装终端，生成失败仅告警 |
| `pod install` / `pod update` 读取 Podfile 时，公共 Specs 选源前 | [CocoaPods 网络适配](<./Scripts/ScriptsByPods/【MacOS】🌐CocoaPods网络适配.command/README.md>)同步探测并注册归档回退 | 验证当前链路与已有代理，供本次下载继承。Cache 可对原仓库换路克隆一次，只有已审发布请求可回退官方归档。退出后不保留代理配置 |
| `pod install` / `pod update` 读取 Podfile 时，`source` 声明前 | [CocoaPods 源自动选择](<./Scripts/ScriptsByPods/【MacOS】🌐CocoaPods源自动选择.command/README.md>)同步测速 | 测试当前网络并决定本次公共 Specs 源；结果与理由写入系统临时日志 |
| `pod install` 读取 Podfile 时，依赖解析前 | `--preflight` → [查询工程依赖关系](<./Scripts/ScriptsByPods/【MacOS】🔍查询Xcode工程依赖关系.command/README.md>) | 回车确认后用 `dot` 试绘 PNG。在线且 [**Homebrew**](https://brew.sh/) 可用时，自动补装或修复 [**Graphviz**](https://graphviz.org/)。扫描本地 podspec，更新 `./PodspecDependencyReport/` 中的报告与关系图，可选择打开产物 |
| `pod install` 集成完成后，`post_integrate` | [恢复 PIF 构建会话](<./Scripts/ScriptsByPods/【MacOS】🧹恢复Xcode PIF构建会话.command/README.md>) 的 `--pod-install-hook` | 遇到活动构建时最多等待 30 秒。空闲后同步回收当前用户在所选 Xcode 中的空闲 GUI 构建服务，并用 `xcodebuild -list` 验证工作区。等待超时或恢复失败时安装返回非零，诊断写入系统临时目录 |
| PIF 流程结束后，同一前台收尾 | [CodeGraph 初始化脚本](./Scripts/ScriptsByPods/【MacOS】codegraph_init.command/【MacOS】codegraph_init.command) | 完整工具链体检、经确认补齐缺失组件、建立 / 更新代码地图并导出 Markdown；等待结束并显示真实状态，工程锁避免并发更新 |

通用辅助脚本由 `JOBS_POD_INSTALL_INTERACTION` 选择模式：

| 值 | 行为 |
| --- | --- |
| `interactive`（默认） | 保留终端自述和业务确认；没有 TTY 时明确跳过辅助写任务，管道中的回车 / `YES` 不算授权 |
| `check-only` | 只读检查，不安装、不生成依赖报告、不建图或导出；兼容 `JOBS_POD_INSTALL_POST_SCRIPTS_CHECK_ONLY=1` |
| `skip` | 跳过前置和收尾辅助任务 |

`JOBS_POD_INSTALL_HOOK`、`JOBS_SKIP_README` 和 `CODEGRAPH_AUTO_INIT` 描述可选脚本的调用上下文。依赖报告和 CodeGraph 保留各自的回车确认、取消和输入结束处理。

依赖报告会复用能渲染 PNG 的 `dot`。在线时，缺少 Graphviz 会自动执行 `brew install graphviz`，已安装但未链接时优先执行 `brew link --formula graphviz`，不覆盖已有文件。安装损坏时先核查公式及依赖的活动版本，必要时定向重装并复检。安装 Homebrew、执行全局维护和升级已通过检查的 Homebrew 版 Graphviz 均单独询问，回车跳过，非空输入后回车执行。跳过升级不影响补装或修复。离线时只复用现有工具。维护失败会告警，仍生成 [**Markdown**](https://markdown.cn) 和 HTML，继续执行 `pod install`。

手动选择工程时，拖入路径提示的 `←` 返回自述；Homebrew 安装位置页的 `←` 返回安装确认。返回会放弃当前页输入。 Homebrew 尚未安装时，安装位置页按 `←` 返回安装确认页，安装确认页按 `←` 返回自述。 复用已有 Homebrew 时，首次软件源更新选择也可以返回自述。已发现旧索引需要全量重建时，可在精确 `YES` 提示按 `←` 返回地图更新选择。已经尝试增量同步后出现的失败确认沿用恢复流程。

同一次 Pod 操作只检查一次 Homebrew。`pod install` 复用前置依赖报告的检查结果。`pod update` 没有前置报告，确认进入 Flutter / Unity 流程后用 `brew --prefix` 核对可执行文件和前缀。该结果仅在当前进程及子任务间传递。Xcode Behaviors、工程目录终端、Sourcetree 和 Finder 进入相同的 Podfile 辅助流程时都遵循这一规则。

Unity 分卷合并不再弹出 Homebrew / `fzf` 自检页。需要在多个子卷目录间选择且缺少 `fzf` 时，才会询问是否通过已验证的 Homebrew 安装。CodeGraph 复用有效路径，跳过 `brew config`、`brew doctor` 及软件源更新询问。独立执行或路径失效时，CodeGraph 仍会自行检查。FVM 升级与 `brew cleanup` 继续分别确认。

CodeGraph 完整体检覆盖系统 Shell / curl / Git / CLT、Brew 版本 / 配置 / doctor、Node.js 实际执行及 npm 配置、SQLite、CLI 子命令、隔离样例建图，以及目标状态 JSON 的工程路径和索引完整性。Homebrew 没有该官方 CodeGraph 对应 formula；缺失或损坏的 Node/npm 优先经确认用 Brew 的 `node@24` 补齐，CLI 从官方 npm 包 `@colbymchenry/codegraph` 安装到用户独立前缀，操作前展示来源。已有健康工具复用，地图更新 / 旧索引重建与导出遵循子脚本提示，产物为 `./.codegraph/codegraph.db` 和 `./.codegraph/codegraph.md/`。

CodeGraph 状态 JSON 在终端按字段分行并以两个空格缩进，原始 JSON 保留于系统临时目录的 `codegraph_init.<工程摘要>.log`。目标索引完整且通过校验时，`index.filesWithParseErrors` 大于零会显示解析告警，之后仍可按提示选择导出。索引未完成、仍有待处理变更或状态校验失败时，本次地图流程报错并停止导出。详见[CodeGraph 初始化说明](./Scripts/ScriptsByPods/【MacOS】codegraph_init.command/README.md)。

默认不强制离线。显式 `JOBS_POD_INSTALL_OFFLINE=1` 或调度器 `--offline` 才禁止辅助脚本安装 / 升级工具；`CODEGRAPH_ALLOW_INSTALL=0` 单独禁止 CodeGraph 安装。已有工具仍可经确认生成报告或更新地图；<font color=red>**这些开关不保证 CocoaPods 本身完全离线。**</font>`JOBS_SKIP_CODEGRAPH=1` 跳过地图，重复更新由 `.codegraph/.jobs-update.lock` 工程锁控制。

所有辅助任务在前台完成并汇总。子任务失败会继续其余辅助任务、明确告警并返回调度失败状态，Podfile 保留 CocoaPods 自身的安装结果；<font color=red>**辅助报告及地图按各自的结果验收。**</font>PIF 不删除 `Pods`、锁文件、工作空间或 `DerivedData`。网络适配与公共 Specs 选源仍按原顺序同步执行，不受辅助脚本交互开关替代。

`post_install` 还会执行 Podfile 内的构建配置与兼容性修补；`post_integrate` 同时维护 Pods 工程中的 `Podfile` / `Podfile.deps` 引用。这些是 Podfile 内联逻辑，外置收尾脚本的实际调用点是 `post_integrate`。

设置 `JOBS_POD_INSTALL_PURE=1` 或 `JOBS_POD_INSTALL_SKIP_EXTERNAL_SCRIPTS=1` 时，前置依赖报告和安装后的可选辅助任务均跳过；Podfile / Podfile.deps 展示引用与正常工程集成仍按各自内联逻辑维护，不另起报告或地图写任务。

**Swift 额外安装准备**

以下动作发生在安装准备或 `pre_install`，不属于安装完成后的收尾：

| 入口                                                         | 行为 / 条件                                                  |
| ------------------------------------------------------------ | ------------------------------------------------------------ |
| [配置 Flutter 环境](./Scripts/ScriptsByPods/【MacOS】配置Flutter环境.sh/README.md) | 复用健康 [**fvm**](https://fvm.app)，缺失时先尝试已有健康 Homebrew；Homebrew 不可用、安装失败或 FVM 复检失败则自动运行官方 `install.sh`，再按需准备 Flutter SDK、iOS 缓存与模块依赖 |
| [拉取 Flutter 侧三方资源](./Scripts/ScriptsByPods/【MacOS】拉取Flutter侧三方资源.sh/README.md) | module helper、SDK 根 helper、生成配置及导出路径未全部健康时执行；独立发现已有 Flutter / FVM，先 `pub get` 并复检，必要时备份过期配置后交由 Flutter 重建 |
| [SPM 编译门禁](<./Scripts/【MacOS】🧠编译通过方可集成进SPM.command/【MacOS】🧠编译通过方可集成进SPM.command>) / [详细说明](./JobsBySwiftPackageManager/README.md) | `pre_install` 中可选执行本地 Package 解析、编译、测试与 Client 验证；确认前不写日志，无 TTY、输入结束或 `check-only` / `skip` 不执行业务；选择执行后验证失败会中止集成 |
| `./Scripts/ScriptsByPods/【MacOS】清理Unity缓存.sh/【MacOS】清理Unity缓存.sh`、`./Scripts/ScriptsByPods/【MacOS】解压Unity大资源.sh/【MacOS】解压Unity大资源.sh` | 检测到 Unity 集成时清缓存、还原大资源；Podfile 另会清理 Unity 中间构建目录 |

`Podfile` 在 Flutter / Unity 总确认、Unity 中间缓存清理和 SPM 验证三处都会先显示完整问题并刷新输出，再等待输入。总确认直接回车继续，输入其他内容或输入结束跳过。各脚本仍分别确认安装、升级与清理操作。SPM 验证直接回车跳过，输入任意字符后回车执行。选择执行后，验证失败会中止集成。上述可选任务在无可交互终端时默认跳过写操作，`check-only` / `skip` 不下载、不修改配置或清理缓存。Flutter / Unity 外置脚本仍为可选，失败明确告警；离线安装限制只在用户显式设置时生效。

首次进入 Flutter / Unity 子脚本时，自述页的 `←` 返回 Podfile 的辅助脚本总确认。Flutter 主环境脚本在 FVM 安装或升级选择页可返回自述。Unity 缓存脚本列出目录后按 `←` 返回自述，继续后重新检查缓存目标。SPM 编译门禁可在子脚本自述页按 `←` 返回 Podfile 的 SPM 执行选择。

SPM 脚本确认后才初始化日志；`PIPE_FAIL` 保留 `swift package resolve`、`swift build`、`swift test` 和 Client 的真实失败状态，输出经过 `tee` 不会掩盖失败。Podfile 以 `required: true` 挂载该门禁，已选择执行时任何验证失败均阻断集成。

Flutter 配置脚本不再为 FVM 强制安装或更新 Homebrew。FVM 官方默认安装到用户主目录下的 `fvm/bin`，支持 `FVM_INSTALL_DIR`；安装后检查实际二进制并立即刷新当前子进程 `PATH`，不写 shell profile。官方安装器可能迁移旧 FVM 安装，Flutter `versions` 缓存继续保留；已有官方 FVM 的可选升级直接走官方安装器。详见 [FVM 官方安装文档](https://fvm.app/documentation/getting-started/installation)。

[Flutter 环境配置](./Scripts/ScriptsByPods/【MacOS】配置Flutter环境.sh/README.md)优先读取 FVM 的 `versionsCachePath`，从该目录查找 `stable/bin/flutter`。已有 stable 时，**直接回车升级到最新 stable 并设为 FVM 全局版本，输入任意字符后回车跳过**。空格也算输入。跳过升级且 Dart 和 iOS 引擎缓存就绪时，脚本直接验证本机 SDK，无需重新安装或探测下载路线。升级失败不会执行全局绑定。绑定时在当前脚本中优先使用 FVM 缓存下的 `default/bin`，并核对 `flutter` 实际指向 stable。FVM 自身升级与 `flutter pub get` 仍为回车跳过。

`JOBS_POD_INSTALL_HOOK` 和 `JOBS_SKIP_README` 不会跳过 Flutter / Unity 子脚本的终端确认。显式 `JOBS_FLUTTER_AUTO_SETUP=1` 可直接运行 Flutter 配置及资源准备脚本，补齐必需环境、缓存 / module 依赖，并按既有备份恢复流程重建过期路径；非交互运行时跳过已有 FVM 与 Flutter 的可选升级。`check-only` / `skip` 优先，不因自动补齐标记执行写操作；Podfile 的无 TTY 辅助流程仍跳过，CI 必须在独立步骤显式调用这两个入口。FVM 安装或复检失败会停止该脚本后续 Flutter 操作，由 Podfile 记录警告并继续；日志在系统临时目录中的 `配置Flutter环境.log`、`拉取Flutter侧三方资源.log`，配置脚本输出保留在 CocoaPods 输出中。

完整模式下，`pre_install` 先询问是否清理已有的 `.DerivedDataUnity/Build/Intermediates`，[Unity 缓存脚本](./Scripts/ScriptsByPods/【MacOS】清理Unity缓存.sh/README.md)再列出可重建的 `Library` 缓存并单独询问。两处均为**直接回车清理，输入任意字符后回车跳过**。空格和 `YES` 均算输入。跳过 Flutter / Unity 总确认时，两处均不清理。路径含符号链接的目标会跳过，清理后下次构建可能更慢。

检测到 Homebrew 时会单独询问是否执行 `brew cleanup`。**直接回车清理本机 Homebrew 旧版本包和缓存，输入任意字符后回车跳过**。空格也算输入，EOF 跳过。清理失败只警告，不阻断安装或更新。

Flutter 的健康检查同时核对 `Generated.xcconfig` 的 SDK / module 路径、SDK 根 `podhelper.rb`，以及 `flutter_export_environment.sh` 中的两条对应路径；不执行旧电脑带来的导出脚本。默认配置健康才跳过资源准备。第一次 `flutter pub get` 成功但配置仍过期时，将两份配置备份移到系统临时目录后再执行一次；失败时尝试恢复原配置，成功和失败均保留原配置备份。辅助任务失败只告警；默认配置仍不健康时，Podfile 只在内存声明 `install_all_flutter_pods` 和 `flutter_post_install` 两个兼容接口来跳过 Flutter 集成，不生成临时占位 helper 文件。脚本不手动删除 Pods、锁文件或整个 `.ios`，不嵌套执行 `pod install`；Flutter 官方 `pub get` 仍可能根据工具或 pubspec 变更重生成 `.ios`。完整行为与两项隔离验证入口见[资源准备与换机恢复](./Scripts/ScriptsByPods/【MacOS】拉取Flutter侧三方资源.sh/README.md)。

迁移电脑时同时携带最新 Podfile 与 `ScriptsByPods` 中网络适配、选源、Flutter 配置和资源准备的完整脚本包。只复制新脚本，旧 Podfile 仍可能保留旧挂载或仅检查 helper 是否存在的逻辑。在工程根目录确认入口：

```shell
/usr/bin/grep \
  -nE 'JobsCocoaPodsNetwork|JobsCocoaPodsDownloadFallback|JobsCocoaPodsSource|Prepare Flutter environment' \
  ./Podfile
```

输出应包含 `JobsCocoaPodsNetwork.apply!`、`JobsCocoaPodsDownloadFallback.install!`、`JobsCocoaPodsSource.apply!` 和 `Prepare Flutter environment (FVM with official fallback + flutter pub get)`。脚本隔离回归不代表其它电脑的实际依赖下载、`pod install` 或构建已经成功。

**构建阶段与构建后动作**

挂载位置可直接查看[主工程 Build Phases](./JobsSwiftBaseConfigDemo.xcodeproj/project.pbxproj)和[共享 Scheme](./JobsSwiftBaseConfigDemo.xcodeproj/xcshareddata/xcschemes/JobsSwiftBaseConfigDemo.xcscheme)。

| 时机 / 阶段                                              | 脚本 / 配置入口                                              | 实际行为与产物                                               |
| -------------------------------------------------------- | ------------------------------------------------------------ | ------------------------------------------------------------ |
| 构建中：`Package Markdown Documents`                     | [JobsMarkdownPackager.rb](./JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb) | 将项目文档与相对资源打入 App 内的 `JobsMarkdownDocuments.bundle`，供 Markdown Demo 离线阅读 |
| 本地 Pod 编译前：`Generate AppIcon Environment Ribbon`   | [JobsAppIconRibbon.podspec](./JobsByPods/JobsAppIconRibbon@Pods/JobsAppIconRibbon.podspec) → `Scripts/JobsAppIconRibbon.sh` | 从 [JobsAppIconRibbon.config](./JobsAppIconRibbon.config) 指定的 `JobsSwiftBaseConfigDemo/其他/Resources/xcassets/` 读取主图标，生成环境绶带图标 |
| Flutter Build 前的 `Prepare Flutter Package Config` | [拉取 Flutter 侧三方资源](./Scripts/ScriptsByPods/【MacOS】拉取Flutter侧三方资源.sh/README.md#xcode-offline) 的 `--xcode-offline` 模式 | 主目标集成 Flutter 且 `my_flutter/.dart_tool/package_config.json` 缺失、为空或不可读时，使用当前 SDK 的 Dart 和本地缓存按锁文件同步恢复。失败时停止构建，原因见 Xcode 构建日志。 |
| 构建中：Flutter Build / Embed                            | `my_flutter/.ios/Flutter/flutter_export_environment.sh` → Flutter SDK 的 `xcode_backend.sh` | 分别执行 `build`、`embed_and_thin`，构建并嵌入 Flutter 产物  |
| 编译前：`[OBX] Update Sourcery Generated Files`          | Pods 内 ObjectBox 的 Sourcery 工具                           | 生成 `./Generated/EntityInfo-JobsSwiftBaseConfigDemo.generated.swift` 并维护模型 JSON |
| 构建中：Unity Build / Embed                              | `project.pbxproj` 内联脚本                                   | 仅真机构建 UnityFramework，再嵌入 framework 与 Data；模拟器跳过 |
| Pods 资源复制后：`Recompile Assets with Alternate Icons` | `project.pbxproj` 内联脚本调用 `actool`                      | 合并主工程、Pod 图集与 `JobsSwiftBaseConfigDemo/其他/Resources/AppIcons/` 的备用图标，重新生成 `Assets.car` |
| 主 App 最后一个 Build Phase：`Save Build IPA`           | [save_device_ipa_after_build.command](./Scripts/ScriptsByDevTools/save_device_ipa_after_build.command/save_device_ipa_after_build.command)（[说明](./Scripts/ScriptsByDevTools/save_device_ipa_after_build.command/README.md)） | 真机生成 `./build/真机.ipa`，模拟器生成 `./build/模拟器.ipa`；打包成功后先清空 build 全部内容，只保留本次包 |
| Scheme Build 开始 / 结束                                 | `XBT Build Timer Start / End` → 外部 `xbt-build-hook.sh start / end` | 记录开始、结束时间和耗时；写入用户目录下的 `.xcode-build-timer/state/` 状态及历史日志 |

主 App 最后一个 Build Phase `Save Build IPA` 调用 [save_device_ipa_after_build.command](./Scripts/ScriptsByDevTools/save_device_ipa_after_build.command/save_device_ipa_after_build.command)，每次 iOS App 构建都会执行，Xcode 内无须手动确认。脚本与 [README](./Scripts/ScriptsByDevTools/save_device_ipa_after_build.command/README.md) 放在完整同名 `.command` 目录中。按设备平台保存以下产物：

| 构建平台 | 本次唯一产物 |
| --- | --- |
| `iphoneos`（真机） | `./build/真机.ipa` |
| `iphonesimulator`（iOS 模拟器） | `./build/模拟器.ipa` |

1、将本次 `.app` 复制到系统临时目录的 `Payload/<App产品名>.app`，保留 App 原名与资源结构。

2、真机要求有效的 Xcode 签名身份：已有完整有效签名则保留原签名元数据，否则尝试补签，再执行严格签名校验。模拟器允许 `CODE_SIGNING_ALLOWED=NO`，不要求真机签名身份。

3、先在临时目录完成 IPA 压缩。App 不存在、签名失败或压缩失败时，构建阶段报错并保留原 `./build/` 内容。

4、打包成功后，清空 `./build/` 全部内容，包括隐藏文件、子目录、历史 IPA 和另一平台的包，再放入本次 IPA。真机和模拟器包不会同时留存；临时快照在脚本退出时自动清理。

**目录边界：** `./build/` <font color=red>**只存放可丢弃的构建产物，不要放源码、文档或需要保留的文件。**</font>DerivedData、构建中间目录和源 App 必须位于 `./build/` 外；命令行可使用 `-derivedDataPath ./DerivedData`。脚本拒绝清空作为软链接的 build 目录，或包含当前构建工作路径的 build 目录。

**使用边界：** `模拟器.ipa` 是模拟器 `.app` 的 Payload 压缩快照，<font color=red>**不能安装到真机，也不能用于 App Store 分发**</font>；解压后使用其中的 `.app` 安装到兼容的模拟器。`真机.ipa` 的安装范围取决于当前签名及描述文件，不能替代 Archive / 正式分发导出。

`clean`、非 iOS 平台、Tests / Widget 构建不独立输出 IPA；该阶段只挂在主 App，测试触发主 App 重建时仍会更新产物。Build Phase 发生在 Scheme 后置动作之前，产物存在不代表整个 workspace 或测试已成功完成。输入只声明脚本文件，不把整个 App 目录列为输入，避免签名、扩展和测试包造成依赖循环；输出声明 `./build/` 目录，以覆盖平台切换及全部内容清理。

日志同步输出到 Xcode 构建日志与系统临时目录中的 `save_device_ipa_after_build.log`。终端手动运行会先展示内置自述并等待回车，再要求输入 `YES` 授权打包成功后清空 build；其它输入取消，仍需提供本次 App 的构建环境变量。非 Xcode 环境且没有可交互输入时直接退出。

XBT 是仓库外的本机依赖，当前共享 Scheme 使用固定用户绝对路径调用，并未检测脚本是否存在；迁移机器时需在 Scheme 的 Build Pre-actions / Post-actions 中核对路径。状态目录中的 `latest.env`、`builds/*.env` 与 `history.log` 用于计时；`finished` 仅表示结束钩子执行，不是编译成功判据。

<strong id="swift-build-details">模拟器构建环境与测试细节</strong>

[模拟器工作流](./.github/workflows/build_simulator_app.yml)在推送 / 拉取请求到 `main` 或手动触发时运行，使用官方 `xcode-27` 的 arm64 runner，选择镜像内的 Xcode 27.1；Xcode、iOS 真机 SDK 或模拟器 SDK 低于 27.1 时明确失败。`JOBS_XCODE_DEVELOPER_DIR` 可指定其它满足同一版本门禁的开发目录，实际版本与路径写入诊断日志。CI 保留 Flutter 安装准备、SwiftBlock 双架构编译检查、构建验证器回归、核心 / 网络回归和全部自建 Pod 编译。

CI 在 `pod install` 前独立运行 [Flutter 环境配置](./Scripts/ScriptsByPods/【MacOS】配置Flutter环境.sh/README.md)及[资源准备](./Scripts/ScriptsByPods/【MacOS】拉取Flutter侧三方资源.sh/README.md)，仅在该步骤显式设置 `JOBS_FLUTTER_AUTO_SETUP=1` 与 `JOBS_POD_INSTALL_INTERACTION=interactive`。先执行生成配置和交互边界的隔离回归，再准备 FVM / Flutter stable、iOS 缓存与 module，必要时备份并重建 checkout 带来的旧绝对路径。最后由 `podfile_readiness.rb --verify-project` 只读检查当前 SDK / module 路径、`FlutterPluginRegistrant.podspec` 和 iOS engine 缓存；准备失败立即阻断，不能依赖占位 helper 继续编译。此过程不触发 Unity、SPM 或其它可选辅助写操作。

CocoaPods 安装步骤单独设置 `JOBS_SPECS_SOURCE=cdn`，沿用网络测试和进程内锁源适配，但不因小文件测速略快而冷克隆整个 Specs Git 仓库；本机交互安装仍使用默认自动选源。安装保留 `--no-repo-update` 失败后一次 `--repo-update` 重试，不删除锁文件或主动升级依赖。

依赖安装前，[模拟器选择器](./Scripts/Tests/SimulatorRuntime/select_simulator.rb)读取当前 Xcode 的 Simulator SDK 版本，只从同主版本、可用且支持 arm64 的 iOS runtime 中选择 iPhone，按数字版本选最新可用候选；已启动的旧系统设备不会抢占。缺少匹配设备时立即失败并展示 runtime 清单，不自动下载数 GB 的运行时。随后以最低 iOS 15.6 编译并实际运行 [WebKit 加载探针](./Scripts/Tests/SimulatorRuntime/WebKitRuntimeProbe.swift)，在正式构建前确认所选模拟器能加载 Swift WebKit overlay。该检查覆盖 [iOS 18.5 模拟器缺少 WebKit 兼容链接的问题](https://bugs.webkit.org/show_bug.cgi?id=293831)，不提高 App 的最低系统版本，也不修改系统运行时或弱化链接。

自建 Pod 以 `--batch-pods` 生成临时 workspace / 聚合 Scheme，精确引用每个自建根 target（包括 aggregate target），由一次 `xcodebuild` 统一构建及复用依赖；不改写 `Pods.xcodeproj`。图标生成器仍单独编译验证。批次真实成功退出后，成员才记录为通过，并引用同一批次日志，不伪造逐模块耗时；批次失败或中断不能视为成员通过。

Pod 编译、宿主与测试统一使用 arm64、iOS 15.6 和同一份 DerivedData。宿主通过 `build-for-testing` 一次生成 App 与测试包，随后对同一台已启动的 iPhone 模拟器执行 `test-without-building`，运行 UIKit / Timer 宿主测试。测试全部通过后才打包并上传模拟器 App；纯 SwiftBlock 的双架构检查继续覆盖 arm64 / x86_64，上传的 App 供 Apple Silicon 模拟器使用。

共享 Scheme 的 Test action 独立注入 `JOBS_HOSTED_TESTS=1`，通知中心仍配置 delegate，但不在测试启动时弹出首次通知授权窗口；普通 Run / Archive 保持原有授权流程。计时器测试在执行前最多等待 10 秒确认宿主进入真实 `active` 状态，超时直接失败，再执行自动暂停、恢复和倒计时的原有断言。手动更换测试 Scheme 时需保留该环境变量；仅发送前台通知不会改变 `UIApplication.applicationState`，不能解除系统弹窗造成的 `inactive`。

打包仅选择产品目录中的 `JobsSwiftBaseConfigDemo.app`，并校验 Info.plist 的 Bundle ID、主可执行文件名称及文件存在；主 App 缺失或身份不符时直接失败，不能用同目录的 `UITests-Runner.app` 或其它测试宿主替代。日志输出实际打包路径和 Bundle ID，方便与下载产物核对。

任务总时限 240 分钟，Flutter 准备、模拟器准备、依赖安装、自建 Pod 批量编译、Pod Stability 测试、宿主编译与测试分别限时 20 / 10 / 20 / 60 / 50 / 45 / 20 分钟，为首次启动 runtime 和失败诊断预留时间。失败或取消时上传 `flutter-setup.log`、安装日志、SDK 版本、模拟器 runtime / 设备清单与选择结果、WebKit 探针及其链接依赖日志、Pod 批次 / 成员结果、回归结果、构建 / 测试日志及 `.xcresult`，保存 7 天；成功 App 保存 14 天，并替换该分支先前的模拟器 App artifact。源码或回归失败仍会阻断产物发布；runner 排队提示不代表编译错误。

CocoaPods 生成的 `[CP] Check Pods Manifest.lock`、`[CP] Embed Pods Frameworks`、`[CP] Copy Pods Resources` 仍负责锁文件一致性、framework 嵌入和资源复制，属于构建内阶段。

**日志与定位**

- 公共 Specs 选源：系统临时目录中的 `jobs-cocoapods-source-<工程路径摘要>.log`，具体路径随安装输出展示；记录网络测试结果、耗时与选择理由。
- 安装前置输出：直接显示在当前安装终端，手动安装入口还会将其写入该入口的完整日志；不再单独派生后台总日志。
- 调度汇总与索引日志：系统临时目录中的 `【MacOS】📦Pod Install离线保护.<工程摘要>.log`、`codegraph_init.<工程摘要>.log`；PIF 与依赖报告脚本另有各自日志，前台执行结果与日志同时可见。
- IPA 留存：Xcode 构建日志与系统临时目录中的 `save_device_ipa_after_build.log`。
- 排查时先确认触发入口，再检查对应日志；目录中存在脚本，不代表它已被当前 Podfile、target 或 Scheme 挂载。

### <span id="jobs-toc-heading-39" data-jobs-toc="v2">11、其他 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* ➤ [**Swift**](https://developer.apple.com/swift/) 的<u>API 展望（提前声明未来能力）</u>这种机制，**在Objc世界几乎不存在**

  ```
  @available(iOS 26.0, *)
  public static var presentationIntent: UIWritingToolsResultOptions { get }
  ```

  > 1️⃣ `.presentationIntent` 是 Apple 未来（iOS 26.0）才准备开放的能力；
  >
  > 2️⃣` .list`、`.table` 可能会在 **18.x 或 19.x** 的系统中逐步启用；
  >
  > 3️⃣ 当前 18.0 SDK 虽有声明，但实现未激活。

* 个别地区（比如：柬埔寨），需要将浏览器语言改为英文状态，方可进入[**苹果开发者网站**](https://developer.apple.com/)

* 打开苹果的[<font color=red>**反馈助理**</font>](applefeedback://)

  > ```url
  > feedbackassistant://
  > ```

* <font color=red>**C**</font>ommand <font color=red>**L**</font>ine <font color=red>**T**</font>ools <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>
  
  * 安装
  
    * （通过终端）下载安装`Command Line Tools`
  
      ```
      xcode-select --install
      ```
  
    * 通过 Xcode 安装
  
      * 打开 Xcode
      * 在菜单栏选择 **Xcode > Settings > Locations**
      * 在 <font color=red>**C**</font>ommand <font color=red>**L**</font>ine <font color=red>**T**</font>ools 下拉菜单中选择对应的 Xcode 版本
  
  * 卸载
  
    ```shell
    sudo rm -rf $SYSTEM_LIBRARY_DIR/Developer/CommandLineTools
    xcode-select --install
    ```
  
  * 切换
  
    ```shell
    sudo xcode-select -s $APPLICATIONS_DIR/Xcode.app/Contents/Developer
    ```
  
  * 验证命令
  
    ```shell
    ➜  ~ xcode-select -p
    $APPLICATIONS_DIR/Xcode.app/Contents/Developer
    ```
  
  * 查看<font color=red>**C**</font>ommand <font color=red>**L**</font>ine <font color=red>**T**</font>ools版本
  
    ```shell
    ➜  ~ pkgutil --pkg-info=com.apple.pkg.CLTools_Executables
    package-id: com.apple.pkg.CLTools_Executables
    version: 26.0.0.0.1.1757719676
    volume: /
    location: /
    install-time: 1758341956
    ```

### 12、<span id="iphone-duo">iPhone Duo 自适应与验收</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

布局按当前视图和容器的可用空间更新，可用于闭合、展开及分屏窗口的基础适配。正式 Duo 构建基线为 [**Xcode**](https://developer.apple.com/xcode) 27.1 与 iOS 27.1 SDK；主 App 的最低部署版本仍为 iOS 15.6，使用新 SDK 不等于提高最低系统要求。

| 场景 | 原写法 | 当前行为 |
| --- | --- | --- |
| 首页悬浮控件 | 两个底部按钮沿用创建时的宽高，时钟只在首次定位时避开导航 | [首页](<./JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>) 每次按安全区更新默认位置。左右按钮距侧边 15 pt、底边 20 pt，时间浮钟距导航底边 8 pt。主动拖动后保留吸附边。 |
| 朋友圈、媒体九宫格与弹层 | 屏幕宽高、仅初始化时保存尺寸 | 使用当前表格、网格和呈现容器尺寸；窗口宽度改变后重算高度和布局 |
| 登录、注册、找回密码 | 屏幕比例和固定字段高度 | 控制器在布局回调读取逐边安全区与 `keyboardLayoutGuide`，卡片高度限制在可见范围内，表单内容可内部滚动 |
| 自绘导航栏、Tab 栏、选择面板与启动跳过按钮 | 横向内容贴窗口两边，按钮可能进入保留空间 | 独立使用左右安全区；Tab 栏按栏与安全区域的实际交集摆放按钮，滚动容器关闭重复的自动 inset 补偿 |
| 位图、文字图层和 GIF | `UIScreen.main.scale` 或初始化时缓存倍率 | 从使用方 `traitCollection.displayScale` 取值；相关视图在倍率变化时更新图层或重建图像，取消绑定后不重启旧图片请求 |
| 缩放与公共工具 | 只有全局屏幕入口 | 提供 `JobsScale.screenSize(in:)`、`widthScale(in:)`、`heightScale(in:)`、`fontScale(in:)` 以及接收调用方 traits 的绘制入口 |

主 App 已有 Scene 生命周期；[工程配置](./JobsSwiftBaseConfigDemo.xcodeproj/project.pbxproj)的 Debug / Release 均声明自动启动屏和 iPad 四个方向，主 `Info.plist`、工程设置及 `JobsConfig.xcconfig` 未声明 `UIRequiresFullScreen`。以上为配置静态核对，页面自身的方向锁定和真实 resize 仍需运行验收。内嵌 [**Flutter**](https://flutter.dev/) 模块的安全区与短窗口验证见 [my_flutter/README.md](./my_flutter/README.md)。

兼容和维护边界如下：

- `Screen.width/height`、数字 `.w/.h/.fz`、`Double.screenWidth/screenHeight`、`UIApplication.jobsSafeAreaInsets`、`UIWindow.wd`、无 Scene 的窗口工厂与抽屉静态宽度等旧入口仍保留兼容路径。全局入口不能确定调用方 Scene；新增布局应传入实际视图、窗口或 traits，不能把 `UITraitCollection.current` 的兼容包装当作多窗口适配完成。
  - `UIWindow.wd` 与无 Scene 参数的窗口工厂返回可选窗口，iOS 26+ 没有 Scene 时返回空；Toast、弹窗和悬浮入口会安全跳过，Toast 仍完成回调。明确传入 Scene 的工厂继续返回非空窗口，旧系统保留原构造回退。
- `JobsAppDoorConfig` 的无上下文属性、`MethodTBVCell.cellSizeByData(_:)` 等旧签名保留行为并提供上下文入口。方向实验页面仍读取实际 Scene 方向以展示或请求旋转；告警封装仍保留系统 popover 的呈现条件。它们不能据此反推窗口尺寸或硬件机型。
- 根 `Pods/`、`JobsByPods/ManualBySwiftPods@Pods/`、供应商及生成源码不在自有源码修改范围内；其折叠和分屏表现随上游实现单独验证。当前没有宣称第三方组件全部完成 Duo 适配。
- `ReservedRegion`、`UIArrangementViewController`、铰链特效、双屏相机配件及 App Store Duo 素材尚未接入；自绘界面当前采用安全区内的保守布局，不模拟折痕坐标。

验证记录（2026-10-23）：变更清单中的 59 份 Swift 文件通过 `swiftc -frontend -parse`，`git diff --check` 通过。`JobsGetWindow` 真源码模块、`JobsScale` 与键盘几何方法通过 iOS 27.1 模拟器 SDK、iOS 15.6 目标的隔离类型检查；图像加载、Iconfont 和 AppDoor 配置的隔离检查使用依赖签名替身，通过不代表完整依赖图编译通过。未运行 `pod install`、`xcodebuild` 或完整 App。

[首页界面测试](./JobsSwiftBaseConfigDemoUITests/RootWorldClockUITests.swift)先验证当前窗口。模拟器提供铰链时再依次验证 0°、90° 和 180°，最后恢复原角度。测试通过公开选择器读取设备能力，兼容未声明 `hinge` 的 XCTest。宿主测试在 CI 上编译通过不代表已执行折叠步骤。

2026-12-22 使用 iOS 27.3 Duo 模拟器验证首页展开、闭合、半折、转向、再展开和带键盘搜索时折叠。7 项布局测试和 1 项折展界面测试通过，交互及边界见[首页资产盘点](./.项目相关报告/App骨架功能盘点.md#matrix)。左右分屏、注册全部字段、图片倍率切换、多窗口、投屏和真机仍待验证。

## <span id="jobs-toc-heading-41" data-jobs-toc="v2">三、💻代码讲解 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-42" data-jobs-toc="v2">1、平台区分引用库 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
#if os(OSX)
    import AppKit
#endif

#if os(iOS) || os(tvOS)
    import UIKit
#endif
```

### <span id="jobs-toc-heading-43" data-jobs-toc="v2">2、⛓️<font id=懒加载+链式调用>懒加载+链式调用</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-44" data-jobs-toc="v2">2.1、🏷️`UILabel` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* ```swift
  let label = UILabel()
     .byFont(.systemFont(ofSize: 16))
     .byTextColor(.black)
     .byText("目录".localized())
     .byTextAlignment(.center)
     .makeLabelByShowingType(.oneLineTruncatingTail)
     .bgImage(UIImage(named: "bg_pattern"))
     .byNextText(" → More")
    ```

* [给 `UILabel` 里的文字加 **下划线**，并且可以指定下划线的颜色](#给UILabel里的文字加下划线并且可以指定下划线的颜色@实现逻辑)

  > ```swift
  > UILabel().underline(color:PYConst.main_color)
  > ```

#### 2.2、🔘<span id="UIButton">`UIButton`</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

> * **按钮选中/非选中**
>
>   ```swift
>   sender.isSelected.toggle()
>   ```
>
> * **防止用户快速连续点按钮**
>
>   ```swift
>   sender.disableAfterClick(interval: 2)
>   ```
>

##### <span id="jobs-toc-heading-46" data-jobs-toc="v2">2.2.1、🔘普通按钮 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
private lazy var exampleButton: UIButton = {
    UIButton.sys()
        /// 锁死标题颜色：任何 state 都保持同一种颜色，不跟 tint / 系统态自动变化
        .byLockTitleColor(.red)
        /// 图片吃 tint，但 tint 锁死为某个颜色
        .byLockTintColor(.red)
        /// 只锁 Background（背景色不随状态变）
        .byLockBackgroundColor(.red)
        /// 只锁 Border（边框色不随状态变，iOS 15+）
        .byLockBorderColor(.red)
        /// 背景色@按照不同的状态
        .byBackgroundColor(.systemGreen)
        .byBackgroundColor("#2F2F2F".cor, for: .disabled) // 对应按钮不可点击的状态
        /// 背景图片
        .byBackgroundImage("背景图片".img, for: .normal)
        /// 字体颜色渐变@只处理主标题（titleLabel）
        .byGradientMainTitle(colors: [UIColor(r: 221, g: 221, b: 221), UIColor(r: 127, g: 126, b: 126)], direction: .leftToRight)
        /// 字体颜色渐变@只副标题渐变
        .byGradientSubtitle(colors: [UIColor(r: 221, g: 221, b: 221), UIColor(r: 127, g: 126, b: 126)], direction: .topLeftToBottomRight)
        /// 字体颜色渐变@主副一致
        .byGradientTitlesSame(colors: [UIColor(r: 221, g: 221, b: 221), UIColor(r: 127, g: 126, b: 126)], direction: .leftToRight)
        /// 普通字符串@设置主标题
        .byTitle("显示")
        .byTitle("隐藏", for: .selected)
        /// 字体颜色@按照不同的状态
        .byTitleColor("#2F2F2F".cor)
        .byTitleColor("#BBBBBB".cor, for: .disabled) // 对应按钮不可点击的状态
        .byTitleFont(.systemFont(ofSize: 16, weight: .medium))
        /// 普通字符串@设置副标题
        .bySubTitle("显示")
        .bySubTitle("隐藏", for: .selected)
        .bySubTitleColor(.systemBlue)
        .bySubTitleColor(.systemRed, for: .selected)
        .bySubTitleFont(.systemFont(ofSize: 16, weight: .medium))
        /// 富文本字@设置主标题
        .byRichTitle(JobsRichText.make([
            JobsRichRun(.text("¥99")).font(.systemFont(ofSize: 18, weight: .semibold)).color(.systemRed),
            JobsRichRun(.text(" /月")).font(.systemFont(ofSize: 16)).color(.white)
        ]))
         /// 富文本字@设置副标题
        .byRichSubTitle(JobsRichText.make([
            JobsRichRun(.text("原价 ")).font(.systemFont(ofSize: 12)).color(.white.withAlphaComponent(0.8)),
            JobsRichRun(.text("¥199")).font(.systemFont(ofSize: 12, weight: .medium)).color(.systemYellow)
        ]))
        /// 主标题和副标题之间的距离（兼容 iOS12+）
        .byTitlePadding(4.h)
        /// 按钮图片@图文关系
        .byImage("eye.slash".sysImg)                // 未选中图标
        .byImage("eye".sysImg, for: .selected)                    // 选中图标
        /// 清除所有状态下的按钮配置背景
        .byClearConfigurationBackground() 
        /// 按钮@图文位置关系
        .byImagePlacement(.top ,padding: 5)        // 通用（向下兼容）
        .byImagePlacementLegacy(.top, padding: 5)  // 只满足iOS13以下
        /// 按钮图文间距@iOS13（与下文互斥）
        .byTitleEdgeInsets(UIEdgeInsets(top: 0, left: 6, bottom: 0, right: -6)) 
        /// 按钮图文内边距@iOS12（与上文互斥）
        .byContentEdgeInsets(UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8))
        /// 点击@播放声音
        .byTapSound("Sound.wav")    
        /// 普通@点按事件触发
        .onTap { [weak self] sender in
            guard let self else { return }
            sender.isSelected.toggle()
            // 文字与图标自动切换
            self.passwordTF.isSecureTextEntry.toggle()
            self.passwordTF.togglePasswordVisibility()
            print("👁 当前状态：\(sender.isSelected ? "隐藏密码" : "显示密码")")
        }
        /// 追加@点按事件触发
        .onTapAppend{ sender in
            print("追加的点按事件")
        }
        /// 右上角提示文案@小红点
        .byCornerDot(diameter: 10, offset: .init(horizontal: -4, vertical: 4))// 红点
        /// 右上角提示文案@文字
        .byCornerBadgeText("NEW") { cfg in
            cfg.byOffset(.init(horizontal: -6, vertical: 6))
                .byInset(.init(top: 2, left: 6, bottom: 2, right: 6))
                .byBackgroundColor(.systemRed)
                .byFont(.systemFont(ofSize: 11, weight: .bold))
                .byShadow(color: UIColor.black.withAlphaComponent(0.25),
                          radius: 2,
                          opacity: 0.6,
                          offset: .init(width: 0, height: 1))
        }
        /// 普通@长按事件触发
        .onLongPress(minimumPressDuration: 0.8) { btn, gr in
             if gr.state == .began {
                 btn.alpha = 0.6
                 print("长按开始 on \(btn)")
             } else if gr.state == .ended || gr.state == .cancelled {
                 btn.alpha = 1.0
                 print("长按结束")
             }
         }
        /// 追加@长按事件触发
        .onLongPressAppend(minimumPressDuration: 0.8) { btn, gr in
            print("追加的长按事件")
        }
        .byAddTo(view) { [unowned self] make in
            make.top.equalTo(self.view.safeAreaLayoutGuide.snp.top).offset(40)
            make.left.right.equalToSuperview().inset(24)
            make.height.equalTo(44)
        }
        .byBorderColor(.cyan)
        .byBorderWidth(0.5)
        .byMasksToBounds(YES)
        .byClipsToBounds(YES)
        .byCornerRadius(8.h)
        /// UIButtonConfiguration
        if #available(iOS 15.0, *) {
            b.byConfiguration { c in
                c.byTitle("背景图：Base64 / URL")
                    .byBaseForegroundCor(.white)
                    .byContentInsets(.init(top: 16, leading: 16, bottom: 16, trailing: 16))
                    .byCornerStyle(.large)
                    .byImagePlacement(.trailing)
                    .byImagePadding(8)
            }
        } else {
            b.byTitle("背景图：Base64 / URL")
                .byTitleColor(.white)
                .byContentEdgeInsets(.init(top: 16, left: 16, bottom: 16, right: 16))
                .byBackgroundColor(.systemBlue)
        }
}()
```

* <font color=red>风险提示：一旦用了最新的`UIButtonConfiguration`可能影响到老旧的Api的使用（直观感受，老旧Api配置的按钮将会不起效）</font>

* 可视**UI**（向下兼容，且启用`UIButtonConfiguration`）

  * 普通文本配置主副标题（文本内容、文本字体颜色大小）
  * <font color=blue>富文本</font>配置主副标题
  * 设置**背景图**片
  * 设置背景色
  * **前景图**文位置关系（空间位置和距离）
  * 操作Layer层：切角、描边
  * 锁住**tint**
  * [**snapkit**](https://github.com/SnapKit/SnapKit)约束
  * 右上角提示（参考**Objc**库[**PPBadgeView**](https://github.com/jkpang/PPBadgeView)）

* 事件

  * （点按、长按）事件封装 **➤** 绕过<font color=red>**@selector**</font>和**Target**

  * （点按、长按）<font color=blue>**事件追加**</font>

  * 点击播放声音

  * 主副标题的数字动效

    * 小数点后数字的处理（保留多少有效数字、定义小数部分的字体颜色大小）
    * 小数点之前可以选择开启分隔符（国际3位、中国4位）
    
    ```swift
    import JobsByUIKit
    
    private let defaultStart: Double = 1234567890
    /// 数字动效按钮@主标题（普通文本）
    private lazy var btn_1: UIButton = {
        UIButton()
            .byLockBackgroundColor(.clear)
            .byTitle("\(Int(defaultStart))")
            .byTitleColor(.white)
            .byTitleFont(.DINPro.Bold(14.fz))
            .byImage("钱".img)
            .byImagePlacement(.right ,padding: 5.w)        // 通用（向下兼容）
            /// 数字动效按钮@关键配置
            .byAnimationTitleConfig({ cfg in
                cfg.byDuration(10) // 动画的作用时间
                    .byFps(60) //
                    .byTitleColor(.white)
                    .byTitleFont(.DINPro.Bold(14.fz))
                    .byStartValue("\(Int(0))") // 如果这个地方没有配置，则从按钮的主标题取值
                    .byEndValue("\(Int(1000))") // 如果这个地方没有配置，则从按钮的主标题取值
                    .byShowsDecimals(true)// 是否展示小数（默认不展示）
                    .bySeparate(",")// 分隔符是 , 不写也行
                    .byDecimals(2)// 保留2位小数（默认）
                    .byTitleDecimalsCor(.red)
                    .byTitleDecimalsFont(.DINPro.Bold(12.fz))
            })
            .onTap { [weak self] sender in
                guard let self else { return }
                /// 启动动效@回调倒计时行为：进行中（多次）
                sender.byStartAnim { m in
                    print("title:", m.title ?? "nil",
                          "sub:", m.subTitle ?? "nil",
                          "seconds:", m.seconds)
                }
                /// 启动动效@回调倒计时行为：结束（一次）
                .byEndAnim {
                    "动画结束".tr.toast
                }
            }
            .byAddTo(topBarBackgroundView) { [unowned self] make in
                /// TODO
            }
    }()
    /// 数字动效按钮@主标题（富文本）
    private lazy var btn_2: UIButton = {
        UIButton.sys()
            // 初始展示：你原来的 rich title 仍然可以保留（首次显示用）
            .byRichTitle(JobsRichText.make([
                JobsRichRun(.text("¥99")).font(.systemFont(ofSize: 18, weight: .semibold)).color(.systemRed),
                JobsRichRun(.text(" /月")).font(.systemFont(ofSize: 16)).color(.white)
            ]))
            .byTitleColor(.white)
            .byImage("star.fill".sysImg)
            .byImagePlacement(.leading, padding: 8)
            .byBackgroundColor(.systemGreen)
            /// 数字动效按钮@关键配置➤主标题富文本Builder
            .byAnimationTitleConfig { cfg in
                cfg.byDuration(10)
                    .byFps(60)
                    .byStartValue("\(Int(0))")
                    .byEndValue("\(Int(1000))")
                    .byShowsDecimals(true)
                    .bySeparate(",")
                    .byDecimals(2)
                    // 如果仍然希望 plain/fallback 的字体颜色也一致，可以保留
                    .byTitleColor(.white)
                    .byTitleFont(.DINPro.Bold(14.fz))
                    .byTitleDecimalsCor(.red)
                    .byTitleDecimalsFont(.DINPro.Bold(12.fz))
                    // 主标题整体富文本（¥ + 数字 + /月）
                    .byTitleAttributedBuilder { text, decimalsRange, _ in
                        // full: "¥1,234.56 /月"
                        let full = "¥\(text) /月"
                        let attr = NSMutableAttributedString(string: full)
                        // 数字段（含 ¥）：红色 18 semibold
                        let numberRange = NSRange(location: 0, length: 1 + (text as NSString).length) // "¥" + text
                        attr.addAttributes([
                            .font: UIFont.systemFont(ofSize: 18, weight: .semibold),
                            .foregroundColor: UIColor.systemRed
                        ], range: numberRange)
                        // 后缀段：白色 16
                        let suffixStart = numberRange.length
                        let suffixRange = NSRange(location: suffixStart, length: (full as NSString).length - suffixStart)
                        attr.addAttributes([
                            .font: UIFont.systemFont(ofSize: 16),
                            .foregroundColor: UIColor.white
                        ], range: suffixRange)
                        // 小数段（如果存在）：DINPro 12 + 红色（只改小数部分，不影响整数）
                        if let dr = decimalsRange {
                            // decimalsRange 是在 text 里的 range，要平移到 full 里（前面多了一个 "¥"）
                            let shifted = NSRange(location: 1 + dr.location, length: dr.length)
                            attr.addAttributes([
                                .font: UIFont.DINPro.Bold(12.fz),
                                .foregroundColor: UIColor.red
                            ], range: shifted)
                        };return attr
                    }
            }
            .onTap { [weak self] sender in
                guard let self else { return }
    
                // 你这里读 tf 的 start/end 只是业务参数；真正动画起终值由 config 的 startValue/endValue 控制
                // 如果你想“按输入框变更动画起终值”，需要在点击时重新调用 byAnimationTitleConfig 覆盖 start/end
                // 这里先按你原逻辑保留回调即可
                sender.byStartAnim { m in
                    print("title:", m.title ?? "nil",
                          "sub:", m.subTitle ?? "nil",
                          "seconds:", m.seconds)
                }
                .byEndAnim {
                    "动画结束".tr.toast
                }
            }
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(tf3Start.snp.bottom).offset(10)
                make.left.right.equalToSuperview().inset(16)
                make.height.equalTo(56)
            }
    }()
    /// 数字动效按钮@副标题（普通文本）
    private lazy var btn_3: UIButton = {
        UIButton.sys()
            .byTitle("会员价格")
            .byTitleColor(.white)
            .byTitleFont(.systemFont(ofSize: 16, weight: .medium))
            .bySubTitle("原价 ¥199 /月")
            .bySubTitleColor(.white.withAlphaComponent(0.85))
            .bySubTitleFont(.systemFont(ofSize: 13))
            .byBackgroundColor("#2F2F2F".cor)
            /// 数字动效按钮@关键配置
            .byAnimationSubTitleConfig({ cfg in
                cfg.byDuration(10) // 动画的作用时间
                    .byFps(60) //
                    .bySubTitleColor(.blue)
                    .bySubTitleFont(.DINPro.Bold(14.fz))
                    .byStartValue("\(Double(tf1Start.text ?? "") ?? 99)") // 如果这个地方没有配置，则从按钮的主标题取值
                    .byEndValue("\(Double(tf1End.text ?? "") ?? 199)") // 如果这个地方没有配置，则从按钮的主标题取值
                    .byShowsDecimals(true)// 是否展示小数（默认不展示）
                    .bySeparate(",")// 分隔符是 , 不写也行
                    .byDecimals(2)// 保留2位小数（默认）
                    .bySubTitleDecimalsCor(.red)
                    .bySubTitleDecimalsFont(.DINPro.Bold(12.fz))
            })
            .onTap { [weak self] sender in
                guard let self else { return }
                /// 启动动效@回调倒计时行为：进行中（多次）
                sender.byStartAnim { m in
                    print("title:", m.title ?? "nil",
                          "sub:", m.subTitle ?? "nil",
                          "seconds:", m.seconds)
                }
                /// 启动动效@回调倒计时行为：结束（一次）
                .byEndAnim {
                    "动画结束".tr.toast
                }
            }
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(tf2Start.snp.bottom).offset(10)
                make.left.right.equalToSuperview().inset(16)
                make.height.equalTo(64)
            }
    }()
    /// 数字动效按钮@副标题（富文本）
    private lazy var btn_4: UIButton = {
        UIButton.sys()
            .byTitle("限时折扣")
            .byTitleColor(.white)
            .byTitleFont(.systemFont(ofSize: 16, weight: .medium))
            // 初始展示：先给一个普通副标题（首次显示用）
            .bySubTitle("倒计时 199 秒")
            .bySubTitleColor(.white.withAlphaComponent(0.85))
            .bySubTitleFont(.systemFont(ofSize: 13))
            .byImage("clock".sysImg)
            .byImagePlacement(.leading, padding: 8)
            .byBackgroundColor(.systemPurple)
            .byCornerRadius(10)
            /// 数字动效按钮@关键配置➤副标题富文本Builder
            .byAnimationSubTitleConfig { cfg in
                cfg.byDuration(10)
                    .byFps(60)
    
                    // 这里的 start/end 才是副标题动画的数值来源
                    .byStartValue("199")
                    .byEndValue("9")
    
                    // 倒计时一般不需要小数，这里关掉
                    .byShowsDecimals(false)
    
                    // 可选：给副标题的基础样式（非 builder 场景兜底）
                    .bySubTitleColor(.white.withAlphaComponent(0.85))
                    .bySubTitleFont(.systemFont(ofSize: 13))
    
                    // ✅ 副标题整体富文本： "倒计时 199 秒"
                    .bySubTitleAttributedBuilder { text, _, _ in
                        let prefix = "倒计时 "
                        let suffix = " 秒"
                        let full = prefix + text + suffix
                        let attr = NSMutableAttributedString(string: full)
    
                        // 全段默认（灰白 13）
                        attr.addAttributes([
                            .font: UIFont.systemFont(ofSize: 13),
                            .foregroundColor: UIColor.white.withAlphaComponent(0.85)
                        ], range: NSRange(location: 0, length: (full as NSString).length))
    
                        // 数字段强调（白色 13 medium，或你想要的高亮色）
                        let numberRange = NSRange(location: (prefix as NSString).length,
                                                  length: (text as NSString).length)
                        attr.addAttributes([
                            .font: UIFont.systemFont(ofSize: 13, weight: .semibold),
                            .foregroundColor: UIColor.white
                        ], range: numberRange)
    
                        return attr
                    }
            }
    
            .onTap { [weak self] sender in
                guard let self else { return }
                sender.byStartAnim { m in
                    print("title:", m.title ?? "nil",
                          "sub:", m.subTitle ?? "nil",
                          "seconds:", m.seconds)
                }
                .byEndAnim {
                    "动画结束".tr.toast
                }
            }
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(tf4Start.snp.bottom).offset(10)
                make.left.right.equalToSuperview().inset(16)
                make.height.equalTo(64)
                make.bottom.equalToSuperview().offset(-24)
            }
    }()
    ```

##### <span id="jobs-toc-heading-47" data-jobs-toc="v2">2.2.2、⏰ <font color=red id=计数按钮>**计数按钮**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> ```swift
>import JobsByUIKit
> /// 正/倒计时配置
>guard isCountdownTime else {
>     btn.startTimer(
>         total: 60,// ❤️ 这里的参数如果不传（nil） => 则为正计时
>         interval: 1,
>         kind: nil) { [weak self] btn in
>             guard let self else { return }
>             isCountdownTime = YES
>                             /// TODO
>        };return
> }
>```

###### <span id="jobs-toc-heading-48" data-jobs-toc="v2">2.2.2.1、⏰ 计时按钮（创建方案一） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
import JobsByUIKit

private lazy var startButton: UIButton = {
    UIButton(type: .system)
        .byTitle("开始")
        .byTitleFont(.systemFont(ofSize: 22, weight: .bold))
        .byTitleColor(.white)
        .byBackgroundColor(.systemBlue)
        .byCornerRadius(10)
        .byMasksToBounds(true)
        // 每 tick：更新时间 & 最近触发时间
        .onCountdownTick({ button, remain, total, kind in
            /// TODO
        })
        // 状态变化：驱动控制键（暂停/继续/Fire/停止）的可用与配色
        .onTimerStateChange({ [weak self] button, old, new in
            guard let self else { return }
            /// TODO
        })
        // 点击开始：不传 total => 正计时
        .onTap { [weak self] btn in
            guard let self else { return }
            /// 正/倒计时配置
            guard isCountdownTime else {
                btn.startTimer(
                    total: 60,// ❤️ 这里的参数如果不传（nil） => 则为正计时
                    interval: 1,
                    kind: nil) { [weak self] btn in
                        guard let self else { return }
                        isCountdownTime = YES
                                        /// TODO
                    };return
            }
        }
        .byAddTo(view) { [unowned self] make in
            /// TODO
        }
}()
```

###### <span id="jobs-toc-heading-49" data-jobs-toc="v2">2.2.2.2、⏰ 计时按钮（创建方案二） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
import JobsCountdownButton

private lazy var countdownButton: UIButton = {
    UIButton()
        /// 倒计时按钮核心配置
        .byCountdown { cfg in
            cfg.mode = .down(from: 12)
            cfg.clickableWhileRunning = true
            cfg.onTapWhileRunning = { btn, _ in
                "运行中被点击！".toast
            }
            cfg.renderConfiguration = { sec, base in
                var c = base
                c.title = "可点 \(sec)s"
                return c
            }
        }
        /// 把「点击按钮」和「启动倒计时」自动绑定起来
        //.byCountdownOnTapAuto()
        .onTap { [weak self] sender in
            guard let self = self,
                  let ctrl = sender.jobsCountdownController
            else { return }

            if ctrl.isRunning {
                // 正在跑
                if ctrl.config.clickableWhileRunning {
                    ctrl.config.onTapWhileRunning?(sender, ctrl.config)
                } else {
                    // 不可点就直接吞掉点击
                }
            } else {
                // 未运行 -> 开始
                ctrl.start()
            }
        }
    
        .byAddTo(self) { [unowned self] make in
            /// TODO
        }
        .byBorderColor(.cyan)
        .byBorderWidth(0.5)
        .byMasksToBounds(YES)
        .byClipsToBounds(YES)
        /// 切角@平面四个角全切
        .byCornerRadius(8.h)
        /// 切角@切固定角，iOS11及其以后可用。需要再配合layer.cornerRadius以生效
        .byMaskedCorners([.layerMinXMinYCorner, .layerMaxXMinYCorner])
        /// 切角@切固定角，兼容旧版本iOS系统
        .byCornerRaduis(corner: [.bottomLeft, .bottomRight], raduis: 4)
}()
```

##### <span id="jobs-toc-heading-50" data-jobs-toc="v2">2.2.3、🔘 <font id=网络图按钮>**网络图按钮**</font>@背景图/前景图</span><!-- jobs-toc:heading-end -->

* [**SDWebImage**](https://github.com/SDWebImage/SDWebImage)

  ```swift
  /// 按钮网络背景图@SDWebImage
  private lazy var btnBG: UIButton = {
      UIButton.sys()
          .byCornerRadius(12)
          .byClipsToBounds(true)
          .byTitle("我是主标题@SDWebImage")
          .bySubTitle("我是副标题@SDWebImage")
          .sd_imageURL("https://picsum.photos/3000/2000")
          .sd_placeholderImage(nil)
          .sd_options([.scaleDownLargeImages, .retryFailed])
          .sd_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
          .byAddTo(scrollView) { [unowned self] make in
              make.top.equalTo(wrapperImgViewSD.snp.bottom).offset(24)
              make.left.equalTo(scrollView.frameLayoutGuide.snp.left).offset(20)
              make.right.equalTo(scrollView.frameLayoutGuide.snp.right).inset(20)
              make.height.equalTo(64)
          }
  }()
  ```

  ```swift
  /// 按钮网络前景图@SDWebImage
  private lazy var btnImage: UIButton = {
      UIButton.sys()
          .byCornerRadius(12)
          .byBorderWidth(1)
          .byBorderColor(UIColor.systemGray3)
          .byClipsToBounds(true)
          .byTitle("我是主标题@SDWebImage")
          .bySubTitle("我是副标题@SDWebImage")
          .sd_imageURL("https://picsum.photos/200")
          .sd_placeholderImage(nil)
          .sd_options([.retryFailed, .highPriority, .scaleDownLargeImages])
          .sd_normalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
          .byAddTo(scrollView) { [unowned self] make in
              make.top.equalTo(btnBG.snp.bottom).offset(16)
              make.left.equalTo(scrollView.frameLayoutGuide.snp.left).offset(20)
              make.right.equalTo(scrollView.frameLayoutGuide.snp.right).inset(20)
              make.height.greaterThanOrEqualTo(56)
          }
  }()
  ```

* [**Kingfisher**](https://github.com/onevcat/Kingfishe)

  ```swift
  /// 按钮网络背景图@Kingfisher
  private lazy var btnBG_KF: UIButton = {
      UIButton.sys()
          .byCornerRadius(12)
          .byClipsToBounds(true)
          .byTitle("我是主标题@Kingfisher")
          .bySubTitle("我是副标题@Kingfisher")
          .kf_imageURL("https://picsum.photos/300/200")
          .kf_placeholderImage(nil)
          .kf_options([
              .processor(DownsamplingImageProcessor(size: CGSize(width: 500, height: 200))),
              .scaleFactor(UIScreen.main.scale),
              .cacheOriginalImage,
              .transition(.fade(0.25)),
              .retryStrategy(DelayRetryStrategy(maxRetryCount: 2, retryInterval: .seconds(1)))
          ])
          .kf_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
          .byAddTo(scrollView) { [unowned self] make in
              make.top.equalTo(btnImage.snp.bottom).offset(24)
              make.left.equalTo(scrollView.frameLayoutGuide.snp.left).offset(20)
              make.right.equalTo(scrollView.frameLayoutGuide.snp.right).inset(20)
              make.height.equalTo(64)
          }
  }()
  ```

  ```swift
  /// 按钮网络前景图@Kingfisher
  private lazy var btnImage_KF: UIButton = {
      UIButton.sys()
          .byCornerRadius(12)
          .byBorderWidth(1)
          .byBorderColor(UIColor.systemGray3)
          .byClipsToBounds(true)
          .byTitle("我是主标题@Kingfisher")
          .bySubTitle("我是副标题@Kingfisher")
          .kf_imageURL("https://picsum.photos/200")
          .kf_placeholderImage(nil)
          .kf_options([
              .processor(DownsamplingImageProcessor(size: CGSize(width: 64, height: 64))),
              .scaleFactor(UIScreen.main.scale),
              .cacheOriginalImage,
              .transition(.fade(0.25)),
              .retryStrategy(DelayRetryStrategy(maxRetryCount: 2, retryInterval: .seconds(1)))
          ])
          .kf_normalLoad() // 之前是配置项，这里才是真正决定渲染背景图/前景图
          .byAddTo(scrollView) { [unowned self] make in
              make.top.equalTo(btnBG_KF.snp.bottom).offset(16)
              make.left.equalTo(scrollView.frameLayoutGuide.snp.left).offset(20)
              make.right.equalTo(scrollView.frameLayoutGuide.snp.right).inset(20)
              make.height.equalTo(64)
          }
  }()
  ```

##### <span id="jobs-toc-heading-51" data-jobs-toc="v2">2.2.4、🔘 旋转图形与动态时钟图标（内核基于`JobsSwiftTimer`） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

按钮前景图或任意 `UIView` 的定时旋转统一使用 `JobsImageRotation`。默认方向为 `.clockwise`，默认速度为 `JobsImageRotator.defaultInterval`（`1.0 / 60.0` 秒）；业务倒计时结束时调用 `stop()` 即可复位图标。无数字、无刻度、固定时针且只旋转分针的入口图标使用 `JobsClockIconView`，外界可传顺 / 逆时针和 tick 间隔。

```swift
let rotator = JobsImageRotator(
    targetView: button.imageView ?? button,
    direction: .counterclockwise,
    interval: 1.0 / 60.0
)
rotator.start()
```

```swift
let clockIcon = JobsClockIconView(
    direction: .counterclockwise,
    interval: JobsClockIconView.defaultInterval
)
clockIcon.start()
```

```swift
private lazy var suspendSpinBtn: UIButton = {
    UIButton(type: .system)
        .byTitle("0") // 中间数字：秒
        .byTitleFont(.systemFont(ofSize: 22, weight: .bold))
        .byTitleColor(.white)
        .byBackgroundColor(.systemOrange)
        .byCornerRadius(25)
        .byMasksToBounds(true)

        // 正计时：每秒触发一次
        .startTimer(total: nil, interval: 1.0, kind: .gcd)

        // 每 tick：更新中心数字
        .onTimerTick { [weak self] btn, elapsed, _, _ in
            guard let _ = self else { return }
            let sec = Int(elapsed)             // 累计秒
            // 只有变化时才刷新，避免不必要的重绘
            if btn.title(for: .normal) != "\(sec)" {
                btn.byTitle("\(sec)")
                    .bySetNeedsUpdateConfiguration()
            }
        }
        // 长按：原逻辑
        .onLongPress(minimumPressDuration: 0.8) { btn, _ in
            JobsToast.show(
                text: "长按了悬浮按钮",
                config: JobsToast.Config()
                    .byBackgroundColor(.systemGreen.withAlphaComponent(0.9))
                    .byCornerRadius(12)
            )
        }
        // 点击：保持原来的 Toast（不改动计时逻辑）
        .onTap { [weak self] btn in
            guard let _ = self else { return }
            btn.playTapBounce(haptic: .light)  // 👈 临时放大→回弹（不注册任何手势/事件）
            if btn.jobs_isSpinning {
                // 暂停旋转
                btn.bySpinPause()
                // 暂停计时（保留已累计秒，不重置）
                btn.timer?.pause()        // ✅ 推荐：你的统一内核挂在 button.timer 上
                // 如果你有封装方法，则用：btn.pauseTimer()
                JobsToast.show(
                    text: "已暂停旋转 & 计时",
                    config: .init().byBackgroundColor(.systemGreen.withAlphaComponent(0.9)).byCornerRadius(12)
                )
            } else {
                // 恢复旋转
                btn.bySpinStart()
                // 恢复计时（从暂停处继续累加）
                btn.timer?.resume()       // ✅ 推荐
                // 如果你有封装方法，则用：btn.resumeTimer()
                JobsToast.show(
                    text: "继续旋转 & 计时",
                    config: .init().byBackgroundColor(.systemGreen.withAlphaComponent(0.9)).byCornerRadius(12)
                )
            }
        }
        // 悬浮配置
        .bySuspend { cfg in
            cfg
                .byContainer(view)
//                    .byStart(.bottomRight)
                .byStart(.point(CGPoint(x: 300.w, y: 500))) // 起始点（可用区域坐标）
                .byFallbackSize(CGSize(width: 50, height: 50))
                .byHapticOnDock(true)
        }
}()
```

##### <span id="jobs-toc-heading-52" data-jobs-toc="v2">2.2.5、`JobsButton` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 解决在某些iOS版本向下兼容的情况下，无法把握`UIButton`内部控件的生命周期，导致UI错版的问题

```swift
private lazy var btn1: JobsButton = {
    JobsButton()
        .byMode(.imageTopTextBottom)
        .byTitleLabel { lab in
            lab.byText("上图下文")
                .byTextColor(.red)
        }
        .bySubTitleLabel { lab in
            lab.byText("image -> title -> subtitle")
                .byTextColor(.blue)
        }
        // 前景图：内部 foregroundImageView（链式不丢 self）
        .byForegroundImageView { iv in
            iv.byContentMode(.scaleAspectFill)
                .byClipsToBounds()
                .kf_setImage("https://picsum.photos/200?random=111", placeholder: "Ani".img)
        }
        // 背景图：JobsButton 自己是 UIImageView
        .byContentMode(.scaleAspectFill)
        .byClipsToBounds()
        .kf_setImage("https://picsum.photos/600/200?random=11", placeholder: "Ani".img)
        .byImageTitleSpacing(6)
        .byTitleSubtitleSpacing(2)
        .byContentInsets(.zero)
        .byForegroundImageFixedSize(true)
        .addTapActionAppend { _ in
            print("btn1 tap #1")
            "点击了悬浮按钮：上图下文（tap #1）".toast
        }
        .addTapActionAppend { _ in
            print("btn1 tap #2 (append)")
            "点击了悬浮按钮：上图下文（tap #2 叠加）".toast
        }
        .addLongPressActionAppend { gr in
            guard gr.state == .began else { return }
            print("btn1 longPress #1 began")
            "长按了悬浮按钮：上图下文（longPress #1）".toast
        }
        .addLongPressActionAppend { gr in
            guard gr.state == .began else { return }
            print("btn1 longPress #2 began (append)")
            "长按了悬浮按钮：上图下文（longPress #2 叠加）".toast
        }
        .byBorderColor(.cyan)
        .byBorderWidth(0.5)
        .byMasksToBounds(YES)
        .byClipsToBounds(YES)
        .byCornerRadius(8.h)
        .byAddTo(view) { [unowned self] make in
            make.top.equalTo(self.hintLabel.snp.bottom).offset(18)
            make.left.equalToSuperview().offset(horizontalInset)
            make.right.equalToSuperview().inset(horizontalInset)
            make.height.equalTo(itemHeight)
        }
}()
```

#### <span id="jobs-toc-heading-53" data-jobs-toc="v2">2.3、`UITableView` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
private lazy var tableView: UITableView = {
    UITableView(frame: .zero, style: .insetGrouped)
        .byDataSource(self)
        .byDelegate(self)
        .byRegisterCell(UITableViewCell.self)
        .byNoContentInsetAdjustment()
        .bySeparatorStyle(.singleLine)
        .byNoSectionHeaderTopPadding()
        .byContentInsetTop(8)
        .byExpandVerticalScrollDistance(200.h)
        .byTableHeaderView(
          UIView()
              .byHeight(65)
              .byBackgroundColor(.clear)
        )
        // 非正式协议闭包化
        .byTarget(self)
        .numberOfRowsInSection { [weak self] (obj: AnyObject, tv: UITableView, section: Int) -> Int in
            self?.rows ?? 0
        }
        .cellForRowAt { _, tv, indexPath in
            let c = tv.dequeueReusableCell(withIdentifier: "cell") ??
                    UITableViewCell(style: .default, reuseIdentifier: "cell")
            var cfg = c.defaultContentConfiguration()
            cfg.text = "Row \(indexPath.row)"
            c.contentConfiguration = cfg
            return c
        }
        .didSelectRowAt { _, tv, indexPath in
            tv.deselectRow(at: indexPath, animated: true)
            print("点选逻辑")
        }
         // 空态按钮
        .byEmptyButtonProvider { [unowned self] in
            UIButton(type: .system)
                .byTitle("暂无数据")
                .bySubTitle("点我填充示例数据")
                .byImage("tray".sysImg)
                .byImagePlacement(.top)
                .onTap { [weak self] _ in
                    guard let self else { return }
                    self.items = (1...10).map { "Row \($0)" }
                    self.tableView.reloadData()   // ✅ reload 后会自动评估空态，无需你再手动调用
                }
                // 可选：不满意默认居中 -> 自定义布局
                .byEmptyLayout { btn, make, host in
                    make.centerX.equalTo(host)
                    make.centerY.equalTo(host).offset(-40)
                    make.leading.greaterThanOrEqualTo(host).offset(16)
                    make.trailing.lessThanOrEqualTo(host).inset(16)
                    make.width.lessThanOrEqualTo(host).multipliedBy(0.9)
                }
        }

//            .byContentInset(UIEdgeInsets(
//                top: UIApplication.jobsSafeTopInset + 30,
//                left: 0,
//                bottom: 0,
//                right: 0
//            ))
        // 下拉刷新 Header
        .byRefreshHeader(component: JobsDefaultHeader(),
                         container: self,
                         trigger: 66) { [weak self] in
            guard let self else { return }
            jobsRunOnMain {
                self.tableView.byReloadData()
                self.tableView.switchRefreshHeader(to: .normal)
                self.tableView.switchRefreshFooter(to: .normal) // 复位“无更多”
            }
        }
        // 上拉加载 Footer
        .byRefreshFooter(component: JobsDefaultFooter(),
                         container: self,
                         trigger: 66) { [weak self] in
            guard let self else { return }
            jobsRunOnMain {
                self.tableView.switchRefreshFooter(to: .noMoreData)
            }
        }
        .byAddTo(view) {[unowned self] make in
            if view.jobs_hasVisibleTopBar() {
                make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
                make.left.right.bottom.equalToSuperview()
            } else {
                make.edges.equalToSuperview()
            }
        }
//        .showRefreshHeaderInfo(NO)   // 竖向Header + 横向Left
//        .showRefreshFooterInfo(YES)  // 竖向Footer + 横向Right
        .setLeftLottie(.custom(.init(animationName: "9squares_AlBoardman")))
        .setRightLottie(.inherit)     // 继承全局（没有全局就回退菊花）
        // 左侧拉：比如“上一页/回退”
        .configSideRefresh(with: JobsDefaultLeftRefresher(),
                           container: self,
                           at: .left,
                           trigger: 70) { [weak self] in
            guard let self else { return }
            jobsRunOnMain(self) { vc in
                try? await Task.sleep(nanoseconds: 900_000_000)
                // 模拟“刷新完成”：减少一个 item 并刷新
                self.hItems = max(8, self.hItems - 1)
                self.collectionView.byReloadData()
                self.collectionView.switchSideRefresh(.left, to: .normal)
            }
       }
       // 右侧拉：比如“下一页/加载更多卡片”
       .configSideRefresh(with: JobsDefaultRightRefresher(),
                          container: self,
                          at: .right,
                          trigger: 70) { [weak self] in
           guard let self else { return }
           jobsRunOnMain(self) { vc in
               try? await Task.sleep(nanoseconds: 900_000_000)
               self.hItems += 3
               self.collectionView.byReloadData()
               self.collectionView.switchSideRefresh(.right, to: .normal)
           }
       }
      .setHeaderLottie(.custom(.init(animationName: "LottieLogo1")))
      .setFooterLottie(.disabled) // 强制 footer 回退菊花（即使全局配置了）
      .enableRefreshHaptics(true)
      .setRefreshSound("Sound.wav")
}()
```

#### <span id="jobs-toc-heading-54" data-jobs-toc="v2">2.4、`UICollectionView` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* [**`UICollectionViewFlowLayout`**](#UICollectionViewFlowLayout)

* **`UICollectionView`**

  ```swift
  private lazy var collectionView: UICollectionView = {
      UICollectionView(frame: .zero, collectionViewLayout: flowLayout)
          .byDataSource(self)
          .byDelegate(self)
          .byRegisterCell(UICollectionViewCell.self)
          .byBackgroundView(nil)
          .byDragInteractionEnabled(false)
          .byContentInsetTop(8)
          .byExpandVerticalScrollDistance(200.h)
          // 非正式协议闭包化
          .byTarget(self)
          .numberOfItemsInSection { [weak self] (obj: AnyObject, cv: UICollectionView, section: Int) -> Int in
              self?.hItems ?? 0
          }
          .cellForItemAt { _, cv, indexPath in
              cv
                  .dequeueCell(HCell.self, for: indexPath)
                  .byData(indexPath.item)
                  .onResult { _ in }
          }
          .didSelectItemAt({ obj, cv, idx in
              cv.deselectItem(at: idx, animated: true)
              print("点选逻辑")
          })
          // 空态按钮
          .byEmptyButtonProvider { [unowned self] in
              UIButton.sys()
                  .byTitle("暂无数据")
                  .bySubTitle("点我填充示例数据")
                  .byImage(UIImage(systemName: "square.grid.2x2"))
                  .byImagePlacement(.top)
                  .onTap { [weak self] _ in
                      guard let self else { return }
                      self.items = (1...12).map { "Item \($0)" }
                      self.collectionView.byReloadData()        // ✅ reload 后自动评估空态
                  }
                  // 可选：自定义空态按钮布局
                  .byEmptyLayout { btn, make, host in
                      make.centerX.equalTo(host)
                      make.centerY.equalTo(host).offset(-40)
                      make.leading.greaterThanOrEqualTo(host).offset(16)
                      make.trailing.lessThanOrEqualTo(host).inset(16)
                      make.width.lessThanOrEqualTo(host).multipliedBy(0.9)
                  }
          }
          .byAddTo(view) { [unowned self] make in
              if view.jobs_hasVisibleTopBar() {
                  make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
                  make.left.right.bottom.equalToSuperview()
              } else {
                  make.edges.equalToSuperview()
              }
          }
  //        .showRefreshHeaderInfo(NO)   // 竖向Header + 横向Left
  //        .showRefreshFooterInfo(YES)  // 竖向Footer + 横向Right
          .setLeftLottie(.custom(.init(animationName: "9squares_AlBoardman")))
          .setRightLottie(.inherit)     // 继承全局（没有全局就回退菊花）
          .enableRefreshHaptics(true)
          .setRefreshSound("Sound.wav") 
          // 下拉刷新
          .byRefreshHeader(component: JobsDefaultHeader(),
                           container: self,
                           trigger: 66) { [weak self] in
              guard let self else { return }
              jobsRunOnMain(self) { vc in
                  self.items = self.makeMockItems(count: 12)
                  self.collectionView.byReloadData()
                  self.collectionView.switchRefreshHeader(to: .normal)
                  self.collectionView.switchRefreshFooter(to: .normal)
              }
          }
          // 上拉加载
          .byRefreshFooter(component: JobsDefaultFooter(),
                           container: self,
                           trigger: 66) { [weak self] in
              guard let self else { return }
              jobsRunOnMain(self) { vc in
                  if self.items.count < 60 {
                      self.items.append(contentsOf: self.makeMockItems(count: 12, startAt: self.items.count + 1))
                      self.collectionView.byReloadData()
                      self.collectionView.switchRefreshFooter(to: .normal)
                  } else {
                      self.collectionView.switchRefreshFooter(to: .noMoreData)
                  }
              }
          }
          // 左侧拉：比如“上一页/回退”
          .configSideRefresh(with: JobsDefaultLeftRefresher(),
                             container: self,
                             at: .left,
                             trigger: 70) { [weak self] in
              guard let self else { return }
              jobsRunOnMain(self) { vc in
                  try? await Task.sleep(nanoseconds: 900_000_000)
                  // 模拟“刷新完成”：减少一个 item 并刷新
                  self.hItems = max(8, self.hItems - 1)
                  self.collectionView.byReloadData()
                  self.collectionView.switchSideRefresh(.left, to: .normal)
              }
         }
         // 右侧拉：比如“下一页/加载更多卡片”
         .configSideRefresh(with: JobsDefaultRightRefresher(),
                            container: self,
                            at: .right,
                            trigger: 70) { [weak self] in
             guard let self else { return }
             jobsRunOnMain(self) { vc in
                 try? await Task.sleep(nanoseconds: 900_000_000)
                 self.hItems += 3
                 self.collectionView.byReloadData()
                 self.collectionView.switchSideRefresh(.right, to: .normal)
             }
         }
        .setHeaderLottie(.custom(.init(animationName: "LottieLogo1")))
        .setFooterLottie(.disabled) // 强制 footer 回退菊花（即使全局配置了）
        .enableRefreshHaptics(true)
        .setRefreshSound("Sound.wav")
  }()
  ```
  
* 协议：**`UICollectionViewDataSource`**、**`UICollectionViewDelegate`**、**`UICollectionViewDelegateFlowLayout`**

  ```swift
  // ============================== UICollectionViewDataSource ==============================
  func numberOfSections(in collectionView: UICollectionView) -> Int { 1 }
  
  func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
      items.count
  }
  
  func collectionView(_ collectionView: UICollectionView,
                      cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
      collectionView
          .dequeueCell(HCell.self, for: indexPath)
          .byData(indexPath.item)
          .onResult { _ in
  
          }
  }
  // ============================== UICollectionViewDelegate ==============================
  func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
      print("✅ didSelect Item: \(indexPath.item)")
      collectionView.deselectItem(at: indexPath, animated: true)
  }
  
  // ============================== UICollectionViewDelegateFlowLayout ==============================
  func collectionView(_ collectionView: UICollectionView,
                      layout collectionViewLayout: UICollectionViewLayout,
                      sizeForItemAt indexPath: IndexPath) -> CGSize {
      // 计算 2 列卡片宽度（考虑 sectionInset / interItemSpacing）
      guard let layout = collectionViewLayout as? UICollectionViewFlowLayout else {
          return CGSize(width: 100, height: 60)
      }
      let inset = layout.sectionInset
      let spacing = layout.minimumInteritemSpacing
      let columns: CGFloat = 2
      let totalH = inset.left + inset.right + (columns - 1) * spacing
      let w = floor((collectionView.bounds.width - totalH) / columns)
      return CGSize(width: w, height: 64)
  }
  ```

##### <span id="jobs-toc-heading-55" data-jobs-toc="v2">2.4.1、钱包卡片堆叠 ➤ `JobsWalletCard`</span><!-- jobs-toc:heading-end -->

`JobsWalletCard` 把银行卡 Cell、Header、添加入口、堆叠布局、动画和开合状态统一放入本地 Pod。业务层只传 `JobsWalletCardModel` 与回调，不再自行维护 `UICollectionViewDataSource` / `UICollectionViewDelegate`。

```swift
private lazy var walletCardView: JobsWalletCardView = {
    JobsWalletCardView()
        .byCards(cards)
        .byExpansionMode(.individual) // 缺省值，可省略
        .onSelectCard { card, index in
            print(card.bankName, index)
        }
        .onAddCard {
            print("添加银行卡")
        }
        .byAddTo(view) { make in
            make.edges.equalToSuperview()
        }
}()
```

- `.individual`：只开合当前点击卡片与下一张卡片之间的间距，是缺省模式。
- `.all`：点击任意银行卡都会统一切换全部展开 / 全部收起。

#### <span id="jobs-toc-heading-56" data-jobs-toc="v2">2.5、<font id=UICollectionViewFlowLayout>`UICollectionViewFlowLayout`</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
private lazy var flowLayout: UICollectionViewFlowLayout = {
    UICollectionViewFlowLayout()
        .byScrollDirection(.vertical)
        .byMinimumLineSpacing(10)
        .byMinimumInteritemSpacing(10)
        .bySectionInset(UIEdgeInsets(top: 10, left: 12, bottom: 10, right: 12))
}()
```

#### <span id="jobs-toc-heading-57" data-jobs-toc="v2">2.6、`UIImageView` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 字符串本地图

  ```swift
  /// UIImageView@字符串本地图
  private lazy var localImgView: UIImageView = {
      UIImageView()
          .byImage("Ani".img)
          .byContentMode(.scaleAspectFill)
          .byClipsToBounds()
          .onTap { iv in
              toastBy("单击图片：\(iv)")
           }
          .onLongPress(minDuration: 0.8, movement: 12, touches: 1, name: "customLongPress") { iv, gr in
              switch gr.state {
              case .began:
                  toastBy("长按开始 on \(iv)")
              case .ended, .cancelled, .failed:
                  toastBy("长按结束 on \(iv)")
              default:
                  break
              }
          }
          .byAddTo(scrollView) { [unowned self] make in
              make.top.equalTo(scrollView.contentLayoutGuide.snp.top).offset(10.h)
              make.left.equalTo(scrollView.frameLayoutGuide.snp.left).offset(20.w)
              make.right.equalTo(scrollView.frameLayoutGuide.snp.right).inset(20.w)
              make.height.equalTo(180.h)
          }
  }()
  ```
  
* [**Kingfisher**](https://github.com/onevcat/Kingfishe)

  ```swift
  /// UIImageView字符串网络图@Kingfisher
  private lazy var asyncImgView: UIImageView = {
      UIImageView()
          .byAsyncImageKF("https://picsum.photos/200/300", fallback: "唐老鸭".img)
          .byContentMode(.scaleAspectFill)
          .byClipsToBounds()
          .onTap { iv in
              toastBy("单击图片：\(iv)")
           }
          .onLongPress(minDuration: 0.8, movement: 12, touches: 1, name: "customLongPress") { iv, gr in
              switch gr.state {
              case .began:
                  toastBy("长按开始 on \(iv)")
              case .ended, .cancelled, .failed:
                  toastBy("长按结束 on \(iv)")
              default:
                  break
              }
          }
          .byAddTo(scrollView) { [unowned self] make in
              make.top.equalTo(localImgView.snp.bottom).offset(20.h)
              make.left.equalTo(scrollView.frameLayoutGuide.snp.left).offset(20.w)
              make.right.equalTo(scrollView.frameLayoutGuide.snp.right).inset(20.w)
              make.height.equalTo(180.h)
          }
  }()
  ```

  ```swift
  /// UIImageView网络图（失败兜底图）@Kingfisher
  private lazy var wrapperImgView: UIImageView = {
      UIImageView()
          .byContentMode(.scaleAspectFill)
          .byClipsToBounds()
          .kf_setImage("https://picsum.photos/200", placeholder: "Ani".img)
          .onTap { iv in
              toastBy("单击图片：\(iv)")
           }
          .onLongPress(minDuration: 0.8, movement: 12, touches: 1, name: "customLongPress") { iv, gr in
              switch gr.state {
              case .began:
                  toastBy("长按开始 on \(iv)")
              case .ended, .cancelled, .failed:
                  toastBy("长按结束 on \(iv)")
              default:
                  break
              }
          }
          .byAddTo(scrollView) { [unowned self] make in
              make.top.equalTo(asyncImgViewSD.snp.bottom).offset(20.h)
              make.left.equalTo(scrollView.frameLayoutGuide.snp.left).offset(20.w)
              make.right.equalTo(scrollView.frameLayoutGuide.snp.right).inset(20.w)
              make.height.equalTo(180.h)
          }
  }()
  ```

* [**SDWebImage**](https://github.com/SDWebImage/SDWebImage)

  ```swift
  /// UIImageView字符串网络图@SDWebImage
  private lazy var asyncImgViewSD: UIImageView = {
      UIImageView()
          .byAsyncImageSD("https://picsum.photos/400/300", fallback: "唐老鸭".img)
          .byContentMode(.scaleAspectFill)
          .byClipsToBounds()
          .onTap { iv in
              toastBy("单击图片：\(iv)")
           }
          .onLongPress(minDuration: 0.8, movement: 12, touches: 1, name: "customLongPress") { iv, gr in
              switch gr.state {
              case .began:
                  toastBy("长按开始 on \(iv)")
              case .ended, .cancelled, .failed:
                  toastBy("长按结束 on \(iv)")
              default:
                  break
              }
          }
          .byAddTo(scrollView) { [unowned self] make in
              make.top.equalTo(asyncImgView.snp.bottom).offset(20.h)
              make.left.equalTo(scrollView.frameLayoutGuide.snp.left).offset(20.w)
              make.right.equalTo(scrollView.frameLayoutGuide.snp.right).inset(20.w)
              make.height.equalTo(180.h)
          }
  }()
  ```
  
  ```swift
  /// UIImageView网络图（失败兜底图）@SDWebImage
  private lazy var wrapperImgViewSD: UIImageView = {
      UIImageView()
          .byContentMode(.scaleAspectFill)
          .byClipsToBounds()
          .sd_setImage(from: "https://picsum.photos/200", placeholder: "Ani".img)
          .onTap { iv in
              toastBy("单击图片：\(iv)")
           }
          .onLongPress(minDuration: 0.8, movement: 12, touches: 1, name: "customLongPress") { iv, gr in
              switch gr.state {
              case .began:
                  toastBy("长按开始 on \(iv)")
              case .ended, .cancelled, .failed:
                  toastBy("长按结束 on \(iv)")
              default:
                  break
              }
          }
          .byAddTo(scrollView) { [unowned self] make in
              make.top.equalTo(wrapperImgView.snp.bottom).offset(20.h)
              make.left.equalTo(scrollView.frameLayoutGuide.snp.left).offset(20.w)
              make.right.equalTo(scrollView.frameLayoutGuide.snp.right).inset(20.w)
              make.height.equalTo(180.h)
          }
  }()
  ```

#### <span id="jobs-toc-heading-58" data-jobs-toc="v2">2.7、`UIToolbar` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```
private lazy var passwordAccessory: UIToolbar = {
    UIToolbar().byItems([
        UIBarButtonItem()
            .byTitle("清空")
            .byTitleFont(.systemFont(ofSize: 15))
            .byTitleColor(.systemRed)
            .byStyle(.plain)
            .onTap { [weak self] _ in
                guard let self = self else { return }   // ✅ 确保生命周期安全
                /// TODO
            },
        UIBarButtonItem(systemItem: .flexibleSpace),
        UIBarButtonItem()
            .byTitle("完成")
            .byTitleFont(.systemFont(ofSize: 15))
            .byTitleColor(.systemYellow)
            .byStyle(.done)
            .onTap { [weak self] _ in
                guard let self = self else { return }   // ✅ 确保生命周期安全
                view.endEditing(true)
            },
    ])
    .bySizeToFit()
    .byAddTo(view) { [unowned self] make in
        make.top.equalTo(self.view.safeAreaLayoutGuide.snp.top).offset(40)
        make.left.right.equalToSuperview().inset(24)
        make.height.equalTo(44)
    }
}()
```

#### <span id="jobs-toc-heading-59" data-jobs-toc="v2">2.8、`UIBarButtonItem`  <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
private lazy var barButtonItem: UIBarButtonItem = {
    UIBarButtonItem()
        .byTitle("完成")
        .byTitleFont(.systemFont(ofSize: 15))
        .byTitleColor(.systemYellow)
        .byStyle(.done)
        .onTap { [weak self] _ in
            guard let self = self else { return }   // ✅ 确保生命周期安全
            view.endEditing(true)
    }
}()
```

#### <span id="jobs-toc-heading-60" data-jobs-toc="v2">2.9、🌍`WKWebView` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
import WebKit

private lazy var webView: WKWebView = {
    // ✅ 关键：强制使用非持久数据仓库（每个 BaseWebView 实例都是全新 session，零共享 Cookie/缓存）
    let cfg = WKWebViewConfiguration()
    // ✅ 内部默认：非持久数据仓库（每个 BaseWebView 实例都是全新 session，零共享 Cookie/缓存）
    let internalDefaultStore: WKWebsiteDataStore = .nonPersistent()
    // ✅ 外部优先：外部设置了就覆盖，否则用内部默认
    cfg.websiteDataStore = overrideWebsiteDataStore ?? internalDefaultStore
    cfg.allowsInlineMediaPlayback = true
    let ucc = WKUserContentController()
    ucc.addUserScript(Self.makeBridgeUserScript())
    if #available(iOS 14.0, *) {
        // contentWorld 由 addScriptMessageHandler 时再设置
    }
    cfg.userContentController = ucc
    // ✅ 外部注入：允许外层通过闭包配置 WKWebViewConfiguration
    webViewConfigurationHook?(cfg)
    // ✅ 若外层通过 byWebsiteDataStore 显式设置，则以它为最终值（避免被内部/闭包覆盖回去）
    if let store = overrideWebsiteDataStore { cfg.websiteDataStore = store }
    let w = WKWebView(frame: .zero, configuration: cfg)
    return w
}()
```

#### <span id="jobs-toc-heading-61" data-jobs-toc="v2">2.10、🌍`BaseWebView` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 在` Info.plist `添加👇（更通用的 **ATS** 配置，避免为某域名单独开洞）
>
> ```xml
> <key>NSAppTransportSecurity</key>
> <dict>
> <!-- 仅放开 Web 内容，其他网络请求仍受 ATS 约束 -->
> <key>NSAllowsArbitraryLoadsInWebContent</key><true/>
> </dict>
> ```

```swift
private lazy var web: BaseWebView = { [unowned self] in
    BaseWebView()
//            .byBackgroundColor(.clear)
        .byAllowedHosts([])                  // 不限域
        .byOpenBlankInPlace(true)
        .byDisableSelectionAndCallout(false)
        .byUserAgentSuffixProvider { _ in
            // 按请求动态追加 UA 后缀；nil = 使用系统默认 UA。
            // 需要区分页面时在此 return "YourApp/1.0"
            return nil
        }
//            .byNormalizeMToWWW(false)               // ❗️关闭 m→www
//            .byForceHTTPSUpgrade(false)             // ❗️关闭 http→https
//            .bySafariFallbackOnHTTP(false)          // ❗️关闭 Safari 兜底
//            .byInjectRedirectSanitizerJS(false)     // 可关，避免干涉 H5 自己跳转
        /// URL 重写策略（默认不重写；这里保持关闭）
        .byURLRewriter { _ in
            // 例如要做 http→https 升级：检测 url.scheme == "http" 再返回新 URL
            // 现在返回 nil 表示不改写
            return nil
        }
        /// Safari 兜底（默认不开）；返回 true 即交给 Safari 打开
        .bySafariFallbackRule { _ in
            return false
        }
        /// 一键开导航栏（默认标题=webView.title，默认有返回键）
        .byNavBarEnabled(true)
        .byNavBarStyle { s in
            s.byHairlineHidden(false)
             .byBackgroundColor(.systemBackground)
             .byTitleAlignmentCenter(true)
        }
        /// 自定义返回键（想隐藏就：.byNavBarBackButtonProvider { nil }）
        .byNavBarBackButtonProvider {
            UIButton(type: .system)
                .byBackgroundColor(.clear)
                .byImage(UIImage(systemName: "chevron.left"))
                .byTitle("返回".tr)
                .byTitleFont(.systemFont(ofSize: 16, weight: .medium))
                .byTitleColor(.label)
                .byContentEdgeInsets(.init(top: 6, left: 10, bottom: 6, right: 10))
                .byTapSound("Sound.wav")
        }
        /// 返回行为：优先后退，否则关闭当前控制器
        .byNavBarOnBack { [weak self] in
            guard let self else { return }
            goBack("")
        }
        .byAddTo(view) { [unowned self] make in
            make.left.right.bottom.equalToSuperview()
            if view.jobs_hasVisibleTopBar() {
                make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
            } else {
                make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
            }
        }
        /// 以下是依据前端暴露的自定义方法进行的JS交互
        .registerMobileAction("navigateToHome") {  [weak self] body, reply in
            /// 跳转到首页
            self!.goBack("")
            reply(nil)
        }
        .registerMobileAction("getToken") {  [weak self] body, reply in

            reply(nil)
        }
        .registerMobileAction("navigateToSecurityCenter") {  [weak self] body, reply in
            /// 跳转福利中心
            reply(nil)
        }
        .registerMobileAction("navigateToLogin") {  [weak self] body, reply in
            /// 跳转到登录页
            reply(nil)
        }
        .registerMobileAction("navigateToDeposit") {  [weak self] body, reply in
            /// 跳转到充值页
            reply(nil)
        }
        .registerMobileAction("closeWebView") {  [weak self] body, reply in
            /// 关闭WebView
            reply(nil)
        }
        .registerMobileAction("showToast") {  [weak self] body, reply in
            /// 显示Toast
            (body.stringValue(for: "message") ?? "").toast
            reply(nil)
        }
}()
```

* 加载线上 URL

  ```swift
  web.loadBy("https://www.baidu.com")
  /// 或者
  web.loadBy(URL(string: "https://www.baidu.com")!)
  ```

* 加载[**内置的HTML代码**](#内置的HTML代码)

  ```swift
  web.loadHTMLBy(Self.demoHTML, baseURL: nil)
  ```

* 加载本地**`*.HTML`**文件@[**bundle**](#bundle)

  ```swift
  web.loadBundleHTMLBy(named: "BaseWebViewDemo")
  ```

#### <span id="jobs-toc-heading-62" data-jobs-toc="v2">2.11、✍️`UITextField` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> ```swift
> override func loadView() {
>    super.loadView()
>    // 建议在 App 启动时调用一次
>    UITextField.enableDeleteBackwardBroadcast()
> }
> ```

##### <span id="jobs-toc-heading-63" data-jobs-toc="v2">2.11.1、📮 邮箱输入框 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 一般性封装 

  ```swift
  /// 邮箱输入框
  private lazy var emailTF: UITextField = {
      UITextField()
          .byPlaceholder("请输入邮箱（去空格 / 最长 8）")
          .byFont(.systemFont(ofSize: 16))
          .byTextColor(.label)
          .byKeyboardType(.emailAddress)
          .byReturnKeyType(.next)
          .byClearButtonMode(.whileEditing)
          .byDelegate(self)
          .byLeftView(UIView(frame: CGRect(x: 0, y: 0, width: 12, height: 1)))
          .byLeftViewMode(.always)
          .byRightView(
              UIView(frame: CGRect(x: 0, y: 0, width: 20, height: 20))
                  .byAddSubviewRetSuper(
                      UIButton.sys()
                          .bySize(CGSizeMake(20, 20))
                          /// 背景图片
                          .byBackgroundImage("删除".img, for: .normal)
                          /// 普通@点按事件触发
                          .onTap { [weak self] sender in
                              guard let self else { return }
                              sender.isSelected.toggle()
                              titleTF.text = ""
                          }
                  )
          )
          .byRightViewMode(.whileEditing)
          /// 父系方法@UIControl.byAddAction
          .byAddAction(for: .editingChanged, { [weak self] tf in
              guard let self else { return }
              /// TODO
          })
          /// 输入框由不活跃状态 ➤ 活跃状态 只调用一次
          .byBeginEditing { value in
              print("✍️ email begin:", value)
          }
          /// 效果@等于父系方法UIControl.byAddAction.editingChanged，只不过比父系方法先调用
          .byOnInput(limit: 8) { [weak self] char, value, mode, isLimited ,text ,tf in
              // text 就是当前 UITextField.text（保证不是 nil，空就是 ""）
              // value 仍然是“本次变更后的值”（由监听器计算出来的 new）
              // char：删除/回车时为 ""
              // mode：space/delete/return/normal
              // isLimited：是否设置了限制（limit != nil）
              guard let self else { return }
              let trimmed = value.trimmingCharacters(in: .whitespaces)
              if trimmed != value {
                  self.emailTF.text = trimmed
              }
              let current = self.emailTF.text ?? trimmed
              let ok = current.count >= 3 && current.contains("@")
              print("📧 char='\(char)' value='\(current)' mode=\(mode) limited=\(isLimited) ok=\(ok)")
          }
          .byEndEditing { value in
              print("✅ email end:", value)
          }
          .byAddTo(view) {[unowned self] make in
              make.left.equalToSuperview().offset(16)
              make.right.equalToSuperview().offset(-16)
              make.height.equalTo(44)
              if view.jobs_hasVisibleTopBar() {
                  make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
              } else {
                  make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
              }
          }
          .byBorderColor(.cyan)
          .byBorderWidth(0.5)
          .byMasksToBounds(YES)
          .byClipsToBounds(YES)
          .byCornerRadius(8.h)
  }()
  ```

* 输入监听

  ```swift
  UITextField()
       /// 效果@等于父系方法UIControl.byAddAction.editingChanged，只不过比父系方法先调用
      .byOnInput(limit: 8) { [weak self] char, value, mode, isLimited ,text ,tf in
          // text 就是当前 UITextField.text（保证不是 nil，空就是 ""）
          // value 仍然是“本次变更后的值”（由监听器计算出来的 new）
          // char：删除/回车时为 ""
          // mode：space/delete/return/normal
          // isLimited：是否设置了限制（limit != nil）
          guard let self else { return }
          let trimmed = value.trimmingCharacters(in: .whitespaces)
          if trimmed != value {
              self.emailTF.text = trimmed
          }
          let current = self.emailTF.text ?? trimmed
          let ok = current.count >= 3 && current.contains("@")
          print("📧 char='\(char)' value='\(current)' mode=\(mode) limited=\(isLimited) ok=\(ok)")
      }
  ```

##### <span id="jobs-toc-heading-64" data-jobs-toc="v2">2.11.2、🔒 密码输入框 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 一般性封装（`.byLimitLength(5)// 输入长度限制`）

  > ```swift
  > passwordTF.isSecureTextEntry.toggle()/// 切换输入框 明文/密文
  > ```

  ```swift
  /// 密码输入框
  private lazy var tf1: UITextField = {
      UITextField()
          .byDelegate(self) // 数据源
          .byPlaceholder("请输入密码（6-20 位）")
          .bySecureTextEntry(true)
          .byInputAccessoryView(UIToolbar().byItems([
              UIBarButtonItem()
                  .byTitle("清空")
                  .byTitleFont(.systemFont(ofSize: 15))
                  .byTitleColor(.systemRed)
                  .byStyle(.plain)
                  .onTap { [weak self] _ in
                      guard let self = self else { return }   // ✅ 确保生命周期安全
                      /// TODO
                  },
              UIBarButtonItem(systemItem: .flexibleSpace),
              UIBarButtonItem()
                  .byTitle("完成")
                  .byTitleFont(.systemFont(ofSize: 15))
                  .byTitleColor(.systemYellow)
                  .byStyle(.done)
                  .onTap { [weak self] _ in
                      guard let self = self else { return }   // ✅ 确保生命周期安全
                      view.endEditing(true)
                  },
          ])
          .bySizeToFit())                                     // ✅ 给密码框自定义 inputAccessoryView
          .byBorderStyle(.roundedRect)
          .byReturnKeyType(.done)
          .byTextContentType(.password)
          .byPasswordRules(nil) // 也可自定义
      //            .byLeftView(Self.makeIcon("lock"), mode: .always)
          .byLeftIcon(UIImage(systemName: "lock"),
                      tint: .secondaryLabel,
                      size: .init(width: 18, height: 18),
                      leading: 12, spacing: 8)
          .byRightView(UIButton(type: .system)
                       // 普通文字：未选中状态标题
                       .byTitle("显示")
                       // 选中状态标题
                       .byTitle("隐藏", for: .selected)
                       // 文字颜色：区分状态
                       .byTitleColor(.systemBlue)
                       .byTitleColor(.systemRed, for: .selected)
                       // 字体统一
                       .byTitleFont(.systemFont(ofSize: 16, weight: .medium))
                       // 图标（SF Symbol）
                       .byImage(UIImage(systemName: "eye.slash"))   // 未选中图标
                       .byImage(UIImage(systemName: "eye"), for: .selected)       // 选中图标
                       // 图文内边距
                       .byContentEdgeInsets(UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8))
                       // 图标与文字间距
                       .byTitleEdgeInsets(UIEdgeInsets(top: 0, left: 6, bottom: 0, right: -6))
                       // 点按事件（统一入口）
                       .onTap { [weak self] sender in
                           guard let self else { return }
                           sender.isSelected.toggle()
                           // 文字与图标自动切换
                           self.passwordTF.isSecureTextEntry.toggle()
                           self.passwordTF.togglePasswordVisibility()
                           print("👁 当前状态：\(sender.isSelected ? "隐藏密码" : "显示密码")")
                       }, mode: .always)
          .byInputView(datePicker) // 演示自定义 inputView：点密码框弹日期（纯展示，不建议真实项目这么用）
          // MARK: Jobs 输入监听（无 Rx）—— 密码：最长 5，只做监听
          .byBeginEditing { value in
              print("✍️ password begin:", value)
          }
          /// 效果@等于父系方法UIControl.byAddAction.editingChanged，只不过比父系方法先调用
          .byOnInput(limit: 5) { [weak self] char, value, mode, isLimited ,text ,tf in
              // text 就是当前 UITextField.text（保证不是 nil，空就是 ""）
              // value 仍然是“本次变更后的值”（由监听器计算出来的 new）
              // char：删除/回车时为 ""
              // mode：space/delete/return/normal
              // isLimited：是否设置了限制（limit != nil）
              guard let self else { return }
              let current = self.passwordTF.text ?? value
              print("🔐 char='\(char)' value='\(current)' mode=\(mode) limited=\(isLimited)")
          }
          .byEndEditing { value in
              print("✅ password end:", value)
          }
          .byAddTo(view) { [unowned self] make in
              make.top.equalTo(textField.snp.bottom).offset(12)
              make.centerX.equalToSuperview()
              make.height.equalTo(36)
          }
  }()
  ```

* 功能性封装

  ```swift
  UITextField()
      .byBeginEditing { value in
          print("✍️ password begin:", value)
      }
      /// 效果@等于父系方法UIControl.byAddAction.editingChanged，只不过比父系方法先调用
      .byOnInput(limit: 5) { [weak self] char, value, mode, isLimited ,text ,tf in
          // text 就是当前 UITextField.text（保证不是 nil，空就是 ""）
          // value 仍然是“本次变更后的值”（由监听器计算出来的 new）
          // char：删除/回车时为 ""
          // mode：space/delete/return/normal
          // isLimited：是否设置了限制（limit != nil）
          guard let self else { return }
          let current = self.passwordTF.text ?? value
          print("🔐 char='\(char)' value='\(current)' mode=\(mode) limited=\(isLimited)")
      }
      .byEndEditing { value in
          print("✅ password end:", value)
      }
  ```

##### <span id="jobs-toc-heading-65" data-jobs-toc="v2">2.11.3、`JobsTextField`</span><!-- jobs-toc:heading-end -->

> 在`UITextField`下面加了一个`UImageView`作为父视图，方便设置边距

```swift
private lazy var titleTF: JobsTextField = {
    JobsTextField()
        .byTextFieldConfig({ textField in
            textField
                .byPlaceholder("请输入内容（必填）")
                .byPlaceholderFont(.PingFangSC.Regular(14))
                .byPlaceholderColor("#BBBBBB".cor)
                .byFont(.PingFangSC.Regular(14))
                .byTextColor("#BBBBBB".cor)
                .byKeyboardType(.default)
                .byReturnKeyType(.next)
                .byClearButtonMode(.whileEditing)
                .byRightView(
                    UIView(frame: CGRect(x: 0, y: 0, width: 20, height: 20))
                        .byAddSubviewRetSuper(
                            UIButton.sys()
                                .bySize(CGSizeMake(20, 20))
                                /// 背景图片
                                .byBackgroundImage("删除".img, for: .normal)
                                /// 普通@点按事件触发
                                .onTap { [weak self] sender in
                                    guard let self else { return }
                                    sender.isSelected.toggle()
                                    titleTF.text = ""
                                }
                        )
                )
                .byRightViewMode(.whileEditing)
                /// 输入框由不活跃状态 ➤ 活跃状态 只调用一次
                .byBeginEditing { value in
                    self.titleTF.byBorderColor("#C33E2D".cor)
                        .byBorderWidth(0.5)
                        .byMasksToBounds(YES)
                    print("✍️ email begin:", value)
                }
                /// 效果@等于父系方法UIControl.byAddAction.editingChanged，只不过比父系方法先调用
                .byOnInput(limit: nil) { [weak self] char, value, mode, isLimited in
                    guard let self else { return }
                    self.buttonStatusToChange()
                }
                .byEndEditing { value in
                    print("✅ email end:", value)
                    self.titleTF.byBorderColor("#eaeaea".cor)
                }
        })
        .byInsetTop(14)
        .byInsetLeft(12)
        .byInsetRight(12)
        .byInsetBottom(14)
        .byAddTo(cardView) { [unowned self] make in
            make.top.equalTo(typeRowView.snp.bottom).offset(AD(0))
            make.leading.equalTo(cardView).offset(AD(16))
            make.trailing.equalTo(cardView).offset(AD(-16))
            make.height.equalTo(AD(44))
        }
        .byBorderColor("#eaeaea".cor)
        .byBorderWidth(0.5)
        .byMasksToBounds(YES)
        .byClipsToBounds(YES)
        .byCornerRadius(4.h)
    }()
```

#### <span id="jobs-toc-heading-66" data-jobs-toc="v2">2.12、✍️`UITextView` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

##### <span id="jobs-toc-heading-67" data-jobs-toc="v2">2.12.1、基础样式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
private lazy var textView: UITextView = {
    UITextView()
        .byFont(.systemFont(ofSize: 16))
        .byKeyboardType(.default)
        .byEditable(true)
        .bySelectable(true)
        .byTextContainerInset(UIEdgeInsets(top: 8, left: 10, bottom: 8, right: 10))
        .byRoundedBorder(color: .systemGray4, width: 1, radius: 8)
        .byPlaceHolder("哈哈哈哈".tr)
        .byPlaceHolderCor(.blue)
        .byPlaceHolderFont(.boldSystemFont(ofSize: 15))
        .byHintLimit(12) { lb in
            lb.byFont(.monospacedDigitSystemFont(ofSize: 11, weight: .semibold))
                .byTextColor(.red)
        }
        .byOnInput(limit: nil) { [unowned self] char, value, mode, isLimited, text ,tv in
            guard let self else { return }
            // text 就是当前 UITextView.text（保证不是 nil，空就是 ""）
            // value 仍然是“本次变更后的值”（由监听器计算出来的 new）
            // char：删除/回车时为 ""
            // mode：space/delete/return/normal
            // isLimited：是否设置了限制（limit != nil）
            print("✏️ char='\(char)' value='\(value)' mode=\(mode) limited=\(isLimited) text='\(text)'")
        }
        .byBeginEditing { value in
            print("✍️ begin:", value)
        }
        .byEndEditing { value in
            print("✅ end:", value)
        }
        .byAddTo(contentView) { [unowned self] make in
            make.top.equalTo(title1.snp.bottom).offset(8)
            make.left.equalToSuperview().offset(16)
            make.right.equalToSuperview().offset(-16)
            make.height.equalTo(100)
        }
    }()
```

##### <span id="jobs-toc-heading-68" data-jobs-toc="v2">2.12.2、**富文本**展示 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
private lazy var tvBlue: UITextView = { [unowned self] in
    return UITextView()
        .byAttributedText(NSMutableAttributedString(
            string: "🔗 默认蓝色链接（系统样式）：",
            attributes: [
                .font: UIFont.systemFont(ofSize: 15),
                .foregroundColor: UIColor.secondaryLabel
            ])
            .byAdd(NSAttributedString(
                string: " Apple 官网",
                attributes: [
                    .link: URL(string: "https://www.apple.com")!,
                    .font: UIFont.boldSystemFont(ofSize: 16)
                ]))
            .byAdd(NSAttributedString(
                string: "\n客服电话：400-123-4567",
                attributes: [.font: UIFont.systemFont(ofSize: 15)]
            )))
        .byEditable(false)
        .bySelectable(true)
        .byDataDetectorTypes([.link, .phoneNumber])   // 系统自动识别
        .byTextContainerInset(UIEdgeInsets(top: 8, left: 10, bottom: 8, right: 10))
        .byRoundedBorder(color: .systemGray4, width: 1, radius: 8)
        .byAddTo(self.view) { [unowned self] make in
            make.top.equalTo(self.tv.snp.bottom).offset(12)   // 紧跟在 tv 下面
            make.centerX.equalToSuperview()
            make.height.equalTo(36)
        }
}()
```

#### <span id="jobs-toc-heading-69" data-jobs-toc="v2">2.13、`GKNavigationBarSwift` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

从 `RootListVC` Demo 根列表进入的每个导航 / 模态子页面，以及类名以 `DemoVC` 结尾的独立演示页，都会由 `jobsSetupGKNav(...)` / 默认导航补齐链路统一管理右上角：导航栏最多只显示一个透明背景的主题入口；页面没有业务动作时直接切换主题，月亮 / 太阳图标与无障碍文案描述下一次点击会切换到的主题；存在业务动作时则使用 Demo 总入口同款 `ellipsis.circle` 展开下拉列表，展开后切换为填充图标与“收起”语义，把主题切换与全部页面动作放进列表。

主题入口调用 `JobsThemeCenter.shared.toggle()`；公共能力位于 `JobsSwiftBaseDefines` / `JobsSwiftDSL`，主工程在 `Resources/Json文件/JobsThemeResources.json` 维护业务色值和显式主题图片映射。切换时重放通过 `JobsCor` / `byTheme*` 标记过的背景色、文字色和主题图片，不遍历 Scene、Window 或控制器树，也不改布局与全局 `overrideUserInterfaceStyle`。原生 Cell 箭头由 `byAccessoryType(...)` / `byEditingAccessoryType(...)` 绑定 Cell 局部外观，保持系统形状并跟随 App 主题；移除箭头或改用自定义附件时恢复原外观，调用方显式指定的外观优先。缓存到 `CGColor`、`CALayer` 或自绘上下文的背景 / 文字颜色，需要用 `JobsThemeCenter.bind(...)` 显式登记。

```swift
jobsSetupGKNav(
    title: "Demo 列表",
    leftButton:UIButton.sys()
        .byFrame(CGRect(x: 0, y: 0, width: 32.w, height: 32.h))
        /// 按钮图片@图文关系
        .byImage("list.bullet".sysImg)
        .byImage("list.bullet".sysImg, for: .selected)
        /// 事件触发@点按
        .onTap { [weak self] sender in
            guard let self else { return }
            sender.isSelected.toggle()
            debugOnly {  // 仅 Debug 执行
                JobsToast.show(
                    text: "点按了列表按钮",
                    config: JobsToast.Config()
                        .byBackgroundColor(.systemGreen.withAlphaComponent(0.9))
                        .byCornerRadius(12)
                )
            }
        }
        /// 事件触发@长按
        .onLongPress(minimumPressDuration: 0.8) { btn, gr in
             if gr.state == .began {
                 btn.alpha = 0.6
                 print("长按开始 on \(btn)")
             } else if gr.state == .ended || gr.state == .cancelled {
                 btn.alpha = 1.0
                 print("长按结束")
             }
        },
    rightButtons: [
        UIButton.sys()
            /// 按钮图片@图文关系
            .byImage("globe".sysImg)
            .byImage("globe".sysImg, for: .selected)
            /// 事件触发@点按
            .onTap { [weak self] sender in
                guard let self else { return }
                sender.isSelected.toggle()
                print("🌐 切换语言 tapped（占位）")
            },
        UIButton.sys()
            /// 按钮图片@图文关系
            .byImage("stop.circle.fill".sysImg)
            .byImage("stop.circle.fill".sysImg, for: .selected)
            /// 事件触发@点按
            .onTap { [weak self] sender in
                guard let self else { return }
                sender.isSelected.toggle()
                print("🛑 手动停止刷新")
                isPullRefreshing = false
                isLoadingMore    = false
                tableView.pullDownStop()
                tableView.pullUpStop()
            }
    ]
)
```

#### <span id="jobs-toc-heading-70" data-jobs-toc="v2">2.14、👋 手势的封装（使用）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 因为手势只能添加到**UIView**及其子类上，所以我们对**UIView**进行扩充

* **链式调用**

  * 直接设置手势（未锚定视图）

    * Tap（点击）

      ```swift
      // MARK: - 点击 Tap
      UIView().jobs_addGesture(
          UITapGestureRecognizer
              .byConfig { gr in
                  print("Tap 触发 on: \(String(describing: gr.view))")
              }
              .byTaps(2)                       // 双击
              .byTouches(1)                    // 单指
              .byCancelsTouchesInView(true)
              .byEnabled(true)
              .byName("customTap")
      )
      ```

      ```swift
      final class DemoInnerView: UIView {
          override init(frame: CGRect) {
              super.init(frame: frame)
      
              isUserInteractionEnabled = true
              jobs_addGesture(
                  UITapGestureRecognizer
                      .byConfig { gr in
                          DemoDetailVC()
                              .byData(DemoModel(id: 7, title: "详情"))
                              .onResult { id in
                                  print("回来了 id=\(id)")
                              }
                              .byPush(self)           // 自带防重入，连点不重复
                      }
              )
          }
      
          required init?(coder: NSCoder) {
              fatalError("init(coder:) has not been implemented")
          }
      }
      ```

    * 长按 LongPress

      ```swift
      // MARK: - 长按 LongPress
      UIView().addGestureRecognizer(
          UILongPressGestureRecognizer
              .byConfig { gr in
                  if gr.state == .began {
                      print("长按开始")
                  } else if gr.state == .ended {
                      print("长按结束")
                  }
              }
              .byMinDuration(0.8)              // 最小按压时长
              .byMovement(12)                  // 允许移动距离
              .byTouches(1)                    // 单指
      )
      ```

    * 拖拽 Pan

      ```swift
      // MARK: - 拖拽 Pan
      UIView().jobs_addGesture(
          UIPanGestureRecognizer
              .byConfig { gr in
                  let p = (gr as! UIPanGestureRecognizer).translation(in: gr.view)
                  if gr.state == .changed {
                      print("拖拽中: \(p)")
                  } else if gr.state == .ended {
                      print("拖拽结束")
                  }
              }
              .byMinTouches(1)
              .byMaxTouches(2)
              .byCancelsTouchesInView(true)
      )
      ```

    * 轻扫 Swipe（单方向）

      ```swift
      // MARK: - 轻扫 Swipe（单方向）
      UIView().jobs_addGesture(
          UISwipeGestureRecognizer
              .byConfig { _ in
                  print("➤ 右滑触发")
              }
              .byDirection(.right)
              .byTouches(1)
      )
      ```

    * 轻扫 Swipe（多方向）

      ```swift
      // MARK: - 轻扫 Swipe（多方向）
      let swipeContainer = UIView()
      swipeContainer.jobs_addGesture(
          UISwipeGestureRecognizer
              .byConfig { _ in print("← 左滑") }
              .byDirection(.left)
      )
      swipeContainer.jobs_addGesture(
          UISwipeGestureRecognizer
              .byConfig { _ in print("→ 右滑") }
              .byDirection(.right)
      )
      swipeContainer.jobs_addGesture(
          UISwipeGestureRecognizer
              .byConfig { _ in print("↑ 上滑") }
              .byDirection(.up)
      )
      swipeContainer.jobs_addGesture(
          UISwipeGestureRecognizer
              .byConfig { _ in print("↓ 下滑") }
              .byDirection(.down)
      )
      ```

    * 捏合 Pinch

      ```swift
      // MARK: - 捏合 Pinch
      UIView().jobs_addGesture(
          UIPinchGestureRecognizer
              .byConfig { _ in }
              .byOnScaleChange { gr, scale in
                  if gr.state == .changed {
                      print("缩放比例: \(scale)")
                  }
              }
              .byScale(1.0)
      )
      ```

    * 旋转 Rotate

      ```swift
      // MARK: - 旋转 Rotate
      UIView().jobs_addGesture(
          UIRotationGestureRecognizer
              .byConfig { _ in }
              .byOnRotationChange { gr, r in
                  if gr.state == .changed {
                      print("旋转角度(弧度): \(r)")
                  }
              }
              .byRotation(0)
      )
      ```

  * 直接设置手势（已锚定视图）

    ```swift
    let views = UIView()
        .addTapAction { gr in
            print("点击 \(gr.view!)")
        }
        .addLongPressAction { gr in
            if gr.state == .began { print("长按开始") }
        }
        .addPanAction { gr in
            let p = (gr as! UIPanGestureRecognizer).translation(in: gr.view)
            print("拖拽中: \(p)")
        }
        .addPinchAction { gr in
            let scale = (gr as! UIPinchGestureRecognizer).scale
            print("缩放比例：\(scale)")
        }
        .addRotationAction { gr in
            let rotation = (gr as! UIRotationGestureRecognizer).rotation
            print("旋转角度：\(rotation)")
        }
    ```

* <font color=red>在已有的手势触发事件里面新增手势行为：`byAction`</font>

  ```swift
  UIView().jobs_addGesture(UISwipeGestureRecognizer()
      .byDirection(.left)
      .byAction { gr in print("左滑 \(gr.view!)") })
  ```

* **多个方向的 swipe 并存**

  ```swift
  // 同一 view 上同时添加四个方向的 swipe
  let idL = view.addSwipeActionMulti(direction: .left)  { gr in print("←") }
  let idR = view.addSwipeActionMulti(direction: .right) { gr in print("→") }
  let idU = view.addSwipeActionMulti(direction: .up)    { gr in print("↑") }
  let idD = view.addSwipeActionMulti(direction: .down)  { gr in print("↓") }
  
  // 指定 id，方便链式与管理
  view.addSwipeActionMulti(use: "swipe.left", direction: .left) { _ in }
      .addSwipeActionMulti(use: "swipe.right", direction: .right) { _ in }
  
  // 精确移除某一个
  view.removeSwipeActionMulti(id: idL)
  // 或批量移除该类手势
  view.removeAllSwipeActionsMulti()
  ```

#### <span id="jobs-toc-heading-71" data-jobs-toc="v2">2.15、进度条<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

##### <span id="jobs-toc-heading-72" data-jobs-toc="v2">2.15.1、系统进度条 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
/// 进度条（显示剩余/已完成比例，取决于 progressMode）
private lazy var progressView: UIProgressView = {
    UIProgressView(progressViewStyle: .default)
        .byProgress(0)
        .byAddTo(view) { [unowned self] make in
            make.top.equalTo(self.timeLabel.snp.bottom).offset(20)
            make.left.equalToSuperview().offset(horizontalInset)
            make.right.equalToSuperview().inset(horizontalInset)
        }
}()
```

##### <span id="jobs-toc-heading-73" data-jobs-toc="v2">2.15.2、自定义进度条 ➤ `JobsProgressBar`（内核基于`JobsSwiftTimer`） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
/// 自定义进度条
private lazy var progressView: JobsProgressBar = {
    JobsProgressBar()
        .byDirection(.leftToRight)
        .byValueMode(.countDown)           // 初始：显示为 100→0
        .byTrackColor(JobsCor.systemGray5) // 你外层灰条在父视图，这里清空即可
        .byTrackHorizontalInset(0)         // ✅ 不要内部留边
        .byTrackVerticalInset(0)           // ✅ 不要内部留边
        .byTrackThickness(nil)             // ✅ 厚度 = JobsProgressBar.height（也就是父视图高度）
        .byProgressBubblePlacement(.top)   // 气泡也可放在 .bottom
        .byProgressBubbleDisplayMode(.whileChanging) // 默认仅在进度变化时显示；.always 为常显
        .byProgressBubbleHideDelay(0.8)
        .byAutoHideLabel(false)
        .byLabelMinVisibleHeight(18)
        .byLabelBackgroundColor(JobsCor.secondarySystemBackground)
        .byLabelFont(JobsFont.monospacedDigitSystemFont(ofSize: 12, weight: .medium))
        .byAddTo(view) { [unowned self] make in
            make.top.equalTo(modeToggleButton.snp.bottom).offset(48.h)
            make.left.equalToSuperview().offset(40.w)
            make.right.equalToSuperview().inset(40.w)
            make.height.equalTo(20.h)
        }
}()
```

#### <span id="jobs-toc-heading-74" data-jobs-toc="v2">2.16、带箭头的对话框 ➤ `JobsDialogBox` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
UIView().byDialogBoxContent { dialogBoxView in
    UITextView()
        .byBackgroundColor(.clear)
        .byText(
            "1.电话、QQ、微信号、乱码、全数字皆、不雅字眼、辱骂 词汇带、负面情绪字眼、标点符号皆会审核失败"
                .add("\n")
                .add("2. 中文字母8个为限、全英文字母或全拼音、中文字母或拼 音加数字、字母数字最多2个、超过、一律拒绝")
                .add("\n")
                .add("3. 昵称30日内仅能更改一次")
        )
        .byTextColor(.white)
        .byFont(.systemFont(ofSize: 16))
        .byEditable(NO)
        .byAddTo(dialogBoxView) { [unowned self] make in
            make.edges.equalToSuperview()
        }
}
```

#### <span id="jobs-toc-heading-75" data-jobs-toc="v2">2.16、动效数字标签（内核基于`JobsSwiftTimer`） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
private lazy var valueLabel: UILabel = {
    UILabel()
        .byTextAlignment(.center)
        .byFont(.systemFont(ofSize: 52, weight: .bold))
        .byTextColor(.label)
        .byText("\(Int(defaultStart))")
        .byNumberOfLines(1)
        /// 配置@数字动效
        .byAnimatedTextNumber(duration: 0.9, minimumInterval: 1.0 / 60.0)
        .byAddTo(cardView) { [unowned self] make in
            make.top.equalToSuperview().offset(24)
            make.left.equalToSuperview().offset(self.cardInset)
            make.right.equalToSuperview().inset(self.cardInset)
        }
}()
```

```swift
/// 启动@数字动效
self.valueLabel
    .byStopAnimatedTextNumber()
    .byAnimatedTextNumber(
        start: startValue,
        step: nil,
        duration: 0.9,
        minimumInterval: 1.0 / 60.0,
        completion: nil
    )
    .byStartAnimatedTextNumber(endText)
```

#### <span id="jobs-toc-heading-76" data-jobs-toc="v2">2.17、<font id=UIAlertController>`UIAlertController`</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 最简单的 Alert：主/副标题 + 取消_确定@按钮行为监听 + 中间弹出 + 点击空白区域不可取消

  ```swift
  // MARK: 最简单的 Alert：主/副标题 + 取消_确定@按钮行为监听 + 中间弹出 + 点击空白区域不可取消
  private lazy var simpleAlert: UIAlertController = {
      UIAlertController
          .makeAlert("提示", "这是一条简单提示")
          .byAddCancel { [weak self] _ in
              guard let self else { return }
              print("Cancel")
              // TODO: 这里写你的取消逻辑
          }
          .byAddOK { [weak self] _ in
              guard let self else { return }
              print("OK")
              // TODO: 这里写你的确认逻辑
          }
  }()
  ```

* 最简单的 Alert：主/副标题 + 取消_确定@按钮行为监听 + 中间弹出 + 点击空白区域不可取消

  ```swift
  // MARK: 最简单的 Alert：主/副标题 + 取消_确定@按钮行为监听 + 中间弹出 + 点击空白区域不可取消
  private lazy var simpleAlert: UIAlertController = {
      UIAlertController
          .makeAlert("重命名", "请输入新的名称")
  //        .bySDBgImageView("https://picsum.photos/800/600",
  //                         image: "唐老鸭".img,
  //                         hideSystemBackdrop: true)
  //        .byKFBgImageView("https://picsum.photos/800/600",
  //                         image: "唐老鸭".img,
  //                         hideSystemBackdrop: true)
          .byBgImage("唐老鸭".img)                      // 本地图背景（同步阶段，无动画）
          .byCardBorder(width: 1, color: .systemBlue)   // 外层卡片描边
          .byAddTextField(placeholder: "新名称",
                          borderWidth: nil,             // ← 不给 tf 自身描边
                          borderColor: nil,
                          cornerRadius: 8) { alert, tf, input, oldText, isDeleting in
              let ok = alert.actions.first { $0.title == "确定" }
              ok?.isEnabled = !(tf.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
          }
          .byTextFieldOuterBorder(at: 0, width: 1, color: .systemBlue, cornerRadius: 10, insets: .init(top: 6, left: 12, bottom: 6, right: 12)) // ← 给灰色容器描边
          .byAddCancel { _ in                          // ✅ 一个回调（只给 action）
              print("Cancel tapped")
          }
          .byAddOK{ alert, _ in                 // 需要 alert + action 的回调
              let name = alert.textField(at: 0)?.text ?? ""
              print("new name =", name)
          }
          .byTintColor(.systemBlue)
          .byPresent(self)
  }()
  ```

* 主标题 + 相机_相册_取消@按钮行为监听 + 屏幕底部弹出 + 点击空白区域可取消

  ```swift
  // MARK: 主标题 + 相机_相册_取消@按钮行为监听 + 屏幕底部弹出 + 点击空白区域可取消
  private lazy var simpleAlert: UIAlertController = {
      UIAlertController
          .makeActionSheet("选择来源", nil)
          .byAddAction(title: "相机") { _ in
              print("camera")
          }
          .byAddAction(title: "相册") { _ in
              print("photos")
          }
          .byAddCancel { _ in
              print("Cancel tapped")
          }
          .byPresent(self)
  }()
  ```

* 主标题 + 删除_取消@按钮行为监听 + 从按钮自身位置（锚点）弹出 + 点击空白区域可取消

  ```swift
  // MARK: 主标题 + 删除_取消@按钮行为监听 + 从按钮自身位置（锚点）弹出 + 点击空白区域可取消
  private lazy var simpleAlert: UIAlertController = {
      UIAlertController
          .makeActionSheet("操作", nil)
          .byAddDestructive("删除") { _ in
              print("delete")
          }
          .byAddCancel { _ in
              print("Cancel tapped")
          }
          .byPresent(self, anchor: .view(sender, sender.bounds)) // 指定锚点
  }()
  ```

### <span id="jobs-toc-heading-77" data-jobs-toc="v2">3、📏 设备尺寸相关 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-78" data-jobs-toc="v2">3.1、📏 [按比例（默认比例1）获取屏幕宽高@兼容设备横竖屏](#获取屏幕尺寸@实现逻辑) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
let w = ScreenWidth()
let h = ScreenHeight()
```

#### <span id="jobs-toc-heading-79" data-jobs-toc="v2">3.2、📏 [**全局比例尺**](#全局比例尺@实现逻辑) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 入口配置

  ```swift
  import UIKit
  
  @main
  class AppDelegate: UIResponder, UIApplicationDelegate {
  
      func application(
          _ application: UIApplication,
          didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
      ) -> Bool {
          JXScale.setup(designWidth: 375, designHeight: 812, useSafeArea: false)
          return true
      }
  
      /// 窗口配置由 Info.plist 的 UIApplicationSceneManifest 声明，交给 SceneDelegate 创建。
  }
  ```

* 调用

  ```swift
  CGRect(x: 20.w, y: 100.h, width: 200.w, height: 40.h)
  ```

### <span id="jobs-toc-heading-80" data-jobs-toc="v2">4、🖨️ 日志打印工具的封装使用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 时间+文件全名+当前的打印触发行数+当前所在方法名+顶层main+具体的打印内容

```swift
// MARK: - 打印示例
private func printDemo() {
    // 1) 普通文本 / 参数混合
    log("你好，世界", 123, true)
    // 2) JSON：自动识别 String/Data/字典/数组（默认 pretty + 中文还原）
    log(#"{"key":"\u7231\u60c5"}"#)                 // String JSON
    log(["user": "张三", "tags": ["iOS","Swift"]])  // 字典/数组
    log(DataFromNetwork(
        statusCode: 200,
        message: "OK",
        url: URL(string: "https://api.example.com/users")!,
        headers: ["Content-Type": "application/json"],
        body: #"{"user":"\u5f20\u4e09","tags":["iOS","Swift"],"ok":true}"#.data(using: .utf8),
        receivedAt: Date(),
        retryable: false
    ))                            // Data
    // 3) 对象：自动反射为 JSON（防环、可控深度）
    struct User { let id: Int; let name: String }
    let u = User(id: 1, name: "张三")
    log(u)                      // .auto 下会转对象 JSON
    log(u, mode: .object)       // 强制对象模式（不走 stringify）
    // 4) 指定级别（仍是一个入口）
    log("启动完成", level: .info)
    log("接口慢",  level: .warn)
    log(["err": "timeout"], level: .error)
    log(["arr": ["\\u7231\\u60c5", 1]], level: .debug)
}
```

> ```swift
> 📝 10:16:56 | CNIDDemoVC.swift:97 | printDemo() | main → 你好，世界 123 true
> 📝 10:16:56 | CNIDDemoVC.swift:99 | printDemo() | main → {
>   "key" : "爱情"
> }
> 📝 10:16:56 | CNIDDemoVC.swift:100 | printDemo() | main → {
>   "user" : "张三",
>   "tags" : [
>     "iOS",
>     "Swift"
>   ]
> }
> 📝 10:16:56 | CNIDDemoVC.swift:101 | printDemo() | main → {
>   "_type" : "DataFromNetwork",
>   "_props" : {
>     "body" : {
>       "<Data>" : 56
>     },
>     "statusCode" : 200,
>     "headers" : {
>       "Content-Type" : "application\/json"
>     },
>     "url" : "https:\/\/api.example.com\/users",
>     "message" : "OK",
>     "receivedAt" : "2025-10-03T03:16:56Z",
>     "retryable" : false
>   }
> }
> 📝 10:16:56 | CNIDDemoVC.swift:113 | printDemo() | main → {
>   "_props" : {
>     "name" : "张三",
>     "id" : 1
>   },
>   "_type" : "User"
> }
> 📝 10:16:56 | CNIDDemoVC.swift:114 | printDemo() | main → {
>   "_props" : {
>     "name" : "张三",
>     "id" : 1
>   },
>   "_type" : "User"
> }
> ℹ️ 10:16:56 | CNIDDemoVC.swift:116 | printDemo() | main → 启动完成
> ⚠️ 10:16:56 | CNIDDemoVC.swift:117 | printDemo() | main → 接口慢
> ❌ 10:16:56 | CNIDDemoVC.swift:118 | printDemo() | main → {
>   "err" : "timeout"
> }
> 🐞 10:16:56 | CNIDDemoVC.swift:119 | printDemo() | main → {
>   "arr" : [
>     "爱情",
>     1
>   ]
> }
> ```

### <span id="jobs-toc-heading-81" data-jobs-toc="v2">5、避免从 `XIB`/`Storyboard` 初始化 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
required init?(coder: NSCoder) {
    fatalError()
}
```

### <span id="jobs-toc-heading-82" data-jobs-toc="v2">6、🖼️ <font color=red>**使用`Color Set`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 选中图片以后，跳到第四个选项卡

  ```swift
  if #available(iOS 11.0, *) {
      UIColor(named: "TextColor0")
  }
  ```

  <p align="center">
    <img src="./assets/image-20250924174836800.png" width="20%"/>
    <img src="./assets/image-20250924175446796.png" width="60%"/>
  </p>

* 支持暗黑模式

  > Dark优先级高一些，如果在Dark里面没有找到对应的图片，会去Any找
  >
  > ```swift
  > self.nameLabel.textColor = .textColor1// 代码里面只对应一个值。但是在textColor1这个资源包里面区分 白天/黑夜
  > ```

![image-20251001161600357](./assets/image-20251001161600357.png)

### <span id="jobs-toc-heading-83" data-jobs-toc="v2">7、网络鉴权`Code`的封装 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> - `r0.code` 是 `Int?`
>
> - `JXAuthCode.tokenEmpty` 是一个 **枚举值 (`JXAuthCode`)**
>
> - [**Swift**](https://developer.apple.com/swift/) 不允许直接比较 `Int` 和 `JXAuthCode`。
>
>   ```swift
>   if r0.code == JXAuthCode.tokenEmpty.rawValue
>       || r0.code == JXAuthCode.tokenInvalid.rawValue
>       || r0.code == JXAuthCode.loginExpired.rawValue
>       || r0.code == JXAuthCode.authorizationFail.rawValue {
>       print("需要重新登录")
>   }
>   ```

* 定义封装

  ```swift
  // MARK: -网络鉴权
  public enum JXAuthCode: UInt {
      case tokenEmpty        = 10006  // 令牌为空
      case tokenInvalid      = 10007  // 令牌错误
      case loginExpired      = 10008  // 登陆过期
      case authorizationFail = 10014  // 授权失败
      case success           = 10000  // 成功
  }
  ```

  ```swift
  // MARK: - 扩展 Int 与 JXAuthCode 的比较。避免写rawValue
  public func ==(lhs: Int?, rhs: JXAuthCode) -> Bool {
      guard let lhs = lhs else { return false }
      return lhs == Int(rhs.rawValue)
  }
  
  public func ==(lhs: Int, rhs: JXAuthCode) -> Bool {
      return lhs == Int(rhs.rawValue)
  }
  
  public func ==(lhs: JXAuthCode, rhs: Int?) -> Bool {
      guard let rhs = rhs else { return false }
      return Int(lhs.rawValue) == rhs
  }
  
  public func ==(lhs: JXAuthCode, rhs: Int) -> Bool {
      return Int(lhs.rawValue) == rhs
  }
  
  // MARK: - 扩展 Int 与 JXAuthCode 的不等于
  public func !=(lhs: Int?, rhs: JXAuthCode) -> Bool {
      !(lhs == rhs)
  }
  
  public func !=(lhs: Int, rhs: JXAuthCode) -> Bool {
      !(lhs == rhs)
  }
  
  public func !=(lhs: JXAuthCode, rhs: Int?) -> Bool {
      !(lhs == rhs)
  }
  
  public func !=(lhs: JXAuthCode, rhs: Int) -> Bool {
      !(lhs == rhs)
  }
  ```

* 使用

  Demo 根列表导航流中的演示子页面及类名以 `DemoVC` 结尾的独立演示页会自动获得唯一的全局主题入口，无需在 `rightButtons` 中重复创建。传入的 `rightButtons` 会作为页面业务动作收进该入口的下拉列表，入口图标和无障碍文案随菜单展开或收起而更新。专门的设置页右上角留空，应用主题通过正文“主题切换”一行按跟随系统 → 白天 → 黑夜 → 跟随系统循环。

  Demo 根列表支持拖拽调整普通分组顺序；“其他”作为兜底分组始终固定在列表末尾，不参与拖拽，也不会因历史持久化顺序恢复到中间。

  演武堂根列表紧贴导航栏下沿布局，仅由列表顶部内容边距保留 `8pt` 间隔；初次进入与关闭搜索后使用相同位置。

  Demo 根列表的二级入口统一使用 `50pt` 固定行高；主标题和副标题由“设置 → 列表主/副标题”统一选择一般裁切、省略号、缩小字体、连续跑马灯或左右来回滚动，短文仍走 UILabel 原生绘制，深浅色下与同层普通 Label 保持同色。设置中的开屏内容、应用语言和列表文字策略均以一级 Cell 展示当前值，点击展开缩进的二级选项后再点选。Swift / OC 的 Label 分组统一覆盖动效数字、四种定尺寸文字策略、UILabel 与 UIButton.titleLabel 表现列表、可交互自定义 Label、圆点文本和文字旋转。

  根列表可点击的二级 Cell 与右上角功能菜单 Cell 使用主题语义选中背景；功能菜单使用独立的明暗圆角表面与柔和投影，内层列表裁切圆角、外层保留阴影，主题切换时同步刷新。

  进度条相关二级入口（系统、自定义与兼容入口）的主标题前展示三格循环充电动效，只刷新当前可见入口，折叠或离屏时不更新不可见 Cell。

  ```swift
  if (r0.code == JXAuthCode.tokenEmpty // 令牌为空
   || r0.code == 10007 // 令牌错误
   || r0.code == 10008 // 登陆过期
   || r0.code == 10056
   || r0.code == 10014)// 授权失败
  {/*TODO*/}
  ```

### <span id="jobs-toc-heading-84" data-jobs-toc="v2">8、<font id=富文本>富文本</font>相关 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-85" data-jobs-toc="v2">8.1、数据层（转换）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 把普通字符串**升格**为富文本字符串

  ```swift
  NSAttributedString(string: s)
  ```

*  把富文本字符串**降格**为普通字符串

  ```swift
  a.string
  ```

#### <span id="jobs-toc-heading-86" data-jobs-toc="v2">8.2、UI层（设置）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

  * ```swift
    UILabel().richTextBy(runs, paragraphStyle: ps)
    ```

  * ```swift
    UIButton.sys()
        /// 富文本字@设置主标题
        .byRichTitle(JobsRichText.make([
            JobsRichRun(.text("¥99")).font(.systemFont(ofSize: 18, weight: .semibold)).color(.systemRed),
            JobsRichRun(.text(" /月")).font(.systemFont(ofSize: 16)).color(.white)
        ]))
         /// 富文本字@设置副标题
        .byRichSubTitle(JobsRichText.make([
            JobsRichRun(.text("原价 ")).font(.systemFont(ofSize: 12)).color(.white.withAlphaComponent(0.8)),
            JobsRichRun(.text("¥199")).font(.systemFont(ofSize: 12, weight: .medium)).color(.systemYellow)
        ]))
    ```

  * ```swift
    UITextView().richTextBy(runs, paragraphStyle: ps)
    ```

    ```swift
    UITextView()
            .byAttributedText(NSMutableAttributedString(
                string: "🔗 默认蓝色链接（系统样式）：",
                attributes: [
                    .font: UIFont.systemFont(ofSize: 15),
                    .foregroundColor: UIColor.secondaryLabel
                ])
                .byAdd(NSAttributedString(
                    string: " Apple 官网",
                    attributes: [
                        .link: URL(string: "https://www.apple.com")!,
                        .font: UIFont.boldSystemFont(ofSize: 16)
                    ]))
                .byAdd(NSAttributedString(
                    string: "\n客服电话：400-123-4567",
                    attributes: [.font: UIFont.systemFont(ofSize: 15)]
                )))
    ```

  * ```swift
    UITextField().richTextBy(runs, paragraphStyle: ps)
    ```

#### <span id="jobs-toc-heading-87" data-jobs-toc="v2">8.3、配置层 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 富文本@图

    ```swift
    // 图标附件
    let image = UIImage(systemName: "paperclip", withConfiguration: config)!
    let att = NSTextAttachment()
    att.image = image
    
    let ps = jobsMakeParagraphStyle {
        $0.alignment = .center
        $0.lineSpacing = 2
    }
    
    let runs: [JobsRichRun] = [
        JobsRichRun(.attachment(att, CGSize(width: 16, height: 16))),
        JobsRichRun(.text("  附件说明"))
            .font(.systemFont(ofSize: 15))
            .color(.secondaryLabel)
    ]
  ```
  
* 下划线

    ```swift
    // 段落样式
    let ps = jobsMakeParagraphStyle {
        $0.alignment = .center
        $0.lineSpacing = 6
    }
    // 富文本配置数组
    let runs: [JobsRichRun] = [
        JobsRichRun(.text("欢迎使用 "))
            .font(.systemFont(ofSize: 18))
            .color(.secondaryLabel),
    
        JobsRichRun(.text("JobsRichText "))
            .font(.boldSystemFont(ofSize: 18))
            .color(.systemBlue)
            .underline(.single, color: .systemBlue),
    
      JobsRichRun(.text("封装示例"))
          .font(.systemFont(ofSize: 18))
          .strike(.single, color: .systemRed)
  ]
  ```

* 超链接
  
    ```swift
    let ps = jobsMakeParagraphStyle {
        $0.alignment = .center
        $0.lineSpacing = 4
    }
    
    let runs: [JobsRichRun] = [
        JobsRichRun(.text("如需帮助，请联系 "))
            .font(.systemFont(ofSize: 15))
            .color(.secondaryLabel),
    
        JobsRichRun(.text("专属客服"))
            .font(.systemFont(ofSize: 15))
            .color(.systemBlue)
            .link("click://customer")
    ]
    ```
  
* 富文本点击事件
  
    * 利用 **`UITextViewDelegate`** 处理点击事件
    
      ```swift
      extension RichTextDemoVC: UITextViewDelegate {
          // MARK: ✅ iOS17+ 新 API
          @available(iOS 17.0, *)
          func textView(_ textView: UITextView,
                        textItemMenuConfiguration configuration: UITextItem.MenuConfiguration,
                        for textRange: UITextRange,
                        point: CGPoint) -> UITextItem.MenuConfiguration? {
              // 可自定义菜单行为（复制/打开/分享）
              return configuration
          }
      
          @available(iOS 17.0, *)
          func textView(_ textView: UITextView,
                        primaryActionFor textItem: UITextItem) -> UIAction? {
      
              switch textItem.content {
              case .link(let url):
                  if url.scheme == "click" {
                      print("点击事件")
                      // 返回 nil 表示不执行系统默认行为
                      return nil
                  }
                  return nil
      
              default:
                  // 非 link 类型的内容，保持默认
                  return nil
              }
          }
          // MARK: ✅ iOS16 及以下旧 API
          @available(iOS, introduced: 10.0, deprecated: 17.0, message: "Use textView(_:primaryActionFor:) on iOS17+ instead")
          func textView(_ textView: UITextView,
                        shouldInteractWith URL: URL,
                        in characterRange: NSRange,
                        interaction: UITextItemInteraction) -> Bool {
              if URL.scheme == "click" {
                  print("点击事件")
                  return false
              }
              return true
          }
      }
      ```
    
    * 利用 [**RxSwift**](https://github.com/ReactiveX/RxSwift)/[**RxCocoa**](https://github.com/ReactiveX/RxSwift) 处理点击事件
    
      ```swift
      // 🔹订阅点击（RAC风格）
      textView.linkTap
              .observe(on: MainScheduler.instance)
              .subscribe(onNext: { [weak self] url in
                  guard let self else { return }
                  if url.scheme == "click" {
                      self.presentAlert(for: url.absoluteString)
                  }
              })
              .disposed(by: disposeBag)
      ```

#### <span id="jobs-toc-heading-88" data-jobs-toc="v2">8.4、将不同的数据合二为一 ➤ 普通字符串➕富文本字符串 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

  * 协议层

    ```swift
    /// MARK: - 统一的「任意配置」协议（覆盖 UIView / UIViewController）
    ///  正向：byData（单参 + 不定参）
    ///  逆向：onResult + sendResult（单参 + 不定参）
    @MainActor
    public protocol ViewDataProtocol: AnyObject {
        /// 正向@单（入）参数
        @discardableResult
        func byData(_ any: Any?) -> Self
        /// 逆向@单（入）参数
        func sendResult(_ any: Any?)
        /// 逆向@单（出）参数
        @discardableResult
        func onResult(_ callback: @escaping (Any?) -> Void) -> Self
    }
    
    public extension ViewDataProtocol {
        /// 正向@不定（入）参数
        @_disfavoredOverload
        @discardableResult
        func byData(_ items: Any?...) -> Self {
            items.count == 1 ? byData(items[0]) : byData(items)
        }
        /// 逆向@不定（入）参数
        @_disfavoredOverload
        func sendResult(_ items: Any?...) {
            if items.count == 1 { sendResult(items[0]) }
            else { sendResult(items) }
        }
        /// 逆向@无（入）参数
        func sendResult() {
            sendResult(nil as Any?)
        }
        /// 逆向@不定（出）参数
        @_disfavoredOverload
        @discardableResult
        func onResult(_ callback: @escaping ([Any?]) -> Void) -> Self {
            onResult { payload in
                if let arr = payload as? [Any?] {
                    callback(arr)
                } else {
                    callback([payload])
                }
            }
        }
    }
    ```

  * 应用层

    * ```swift
      private enum JobsViewResultKey {
          static var callback: UInt8 = 0
      }
      /// ✅ 覆盖所有 View（UIView 及其子类）
      extension UIView: ViewDataProtocol {}
      @MainActor
      public extension ViewDataProtocol where Self: UIView {
          // ================================== 正向：传值即渲染（默认 no-op） ==================================
          /// 默认实现：什么都不做，留给自定义 View/Cell 在自己的类里实现 `byData(_:)`
          @discardableResult
          func byData(_ any: Any?) -> Self { self }
          // ================================== 逆向：回传 ==================================
          @discardableResult
          func onResult(_ callback: @escaping jobsByAnyBlock) -> Self {
              objc_setAssociatedObject(self, &JobsViewResultKey.callback, callback, .OBJC_ASSOCIATION_COPY_NONATOMIC)
              return self
          }
      
          func sendResult(_ any: Any?) {
              (objc_getAssociatedObject(self, &JobsViewResultKey.callback) as? jobsByAnyBlock)?(any)
          }
      }
      ```

    * ```swift
      @MainActor
      public extension ViewDataProtocol where Self: UICollectionViewCell {
          @discardableResult
          func byData(_ any: Any?) -> Self { self }
      }
      ```

    * ```swift
      #endif
      @MainActor
      public extension ViewDataProtocol where Self: UITableViewCell {
          @discardableResult
          func byData(_ any: Any?) -> Self {
              guard let cfg = any as? JobsCellConfig else { return self }
              if #available(iOS 14.0, *) {
                  return self
                      .byJobsText(cfg.title)
                      .bySecondaryJobsText(cfg.detail)
                      .byImage(cfg.image)
              } else {
                  if let title = cfg.title { textLabel?.byJobsAttributedText(title) }
                  if let detail = cfg.detail { detailTextLabel?.byJobsAttributedText(detail) }
                  if let image = cfg.image { imageView?.byImage(image) }
                  return self
              }
          }
      }
      ```

    * ```swift
      private enum JobsAssocKey {
          static var callback: UInt8 = 0
      }
      /// ✅ 覆盖所有 ViewController（UIViewController 及其子类）
      extension UIViewController: ViewDataProtocol {}
      @MainActor
      public extension ViewDataProtocol where Self: UIViewController {
          // ================================== 正向：传值即渲染（默认 no-op） ==================================
          /// 默认实现：什么都不做，留给子类 VC 自己实现 `byData(_:)` 去解析/渲染
          @discardableResult
          func byData(_ any: Any?) -> Self { self }
          // ================================== 逆向：回传 ==================================
          @discardableResult
          func onResult(_ callback: @escaping jobsByAnyBlock) -> Self {
              objc_setAssociatedObject(self, &JobsAssocKey.callback, callback, .OBJC_ASSOCIATION_COPY_NONATOMIC)
              return self
          }
          func sendResult(_ any: Any?) {
              (objc_getAssociatedObject(self, &JobsAssocKey.callback) as? jobsByAnyBlock)?(any)
          }
      }
      ```

  * 自定义数据（模型）层**`JobsCellConfig`**

    * 数据模型里面的数据类型是**`JobsText`**

      ```swift
      // MARK: - 通用于 UITableViewCell 和 UICollectionViewCell 的模型组件
      public struct JobsCellConfig {
          public let title: JobsText?
          public let detail: JobsText?
          public let image: UIImage?
          public let data: Any?
      
          public init(title: JobsText? = nil,
                      detail: JobsText? = nil,
                      image: UIImage? = nil,
                      data: Any? = nil) {
              self.title = title
              self.detail = detail
              self.image = image
              self.data = data
          }
      }
      ```

    * 枚举里面的值的类型是**`JobsText`**

      ```swift
      // MARK: - 行模型
      private enum EditProfileRow: CaseIterable {
          case avatar
          case nickname
          case gender
      
          var title: JobsText {
              switch self {
              case .avatar:     return "头像"
              case .nickname:   return "昵称"
              case .gender:     return "性别"
              }
          }
      		/// ❤️ 这里的字段“detail”，既可以是String类型，也可以是NSAttributedString类型。合二为一
          var detail: JobsText? {
              switch self {
              case .avatar:
                  return nil
              case .nickname:
                	/// 富文本
                  return JobsText(JobsRichText.make([
                      JobsRichRun(.text("等级达到2级才能修改昵称"))
                          .font(.systemFont(ofSize: 14))
                          .color(.systemRed),
                      JobsRichRun(.text("Eric"))
                          .font(.systemFont(ofSize: 14, weight: .semibold))
                          .color(.secondaryLabel)
                  ]))
              case .gender:
                  /// 普通文本
                  return "female"
          }
      }
      ```

  * 数据灌入

    ```swift
    tableView.byDequeueReusableCell(withType: BaseTableViewCellByValue1.self, for: indexPath)
        .byTitleFont(.systemFont(ofSize: 16))
        .byDetailTitleFont((.systemFont(ofSize: 14)))
        .bySelectionStyle(.none)
        .byAccessoryType(.disclosureIndicator)
        .bySeparatorInset(.init(top: 0, left: 16, bottom: 0, right: 16))
        .byData(JobsCellConfig(title: row.title,detail:row.detail))
    ```

    ```swift
    tableView.byDequeueReusableCell(withType: UITableViewCell.self, for: indexPath)
        .byText(items[indexPath.row])
        .bySecondaryText("Section \(indexPath.section) · Row \(indexPath.row)")
    ```

  * <font color=red>**数据解析（核心）**</font>

    * 解析数据到`UILabel`

      ```swift
      extension UILabel {
          @discardableResult
          func byJobsAttributedText(_ text: JobsText?) -> Self {
              guard let text else { return self }
              self.attributedText = text.asAttributed
              return self
          }
          @discardableResult
          func byJobsText(_ text: JobsText?) -> Self {
              guard let text else { return self }
              self.text = text.asString
              return self
          }
      }
      ```

    * 解析数据到`UITableViewCell`

      ```swift
      public extension UITableViewCell {
          /// 解析为富文本
          func byJobsAttributedText(_ text: JobsText?) -> Self {
              guard let text else { return self }
              if #available(iOS 14.0, *) {
                  return byContentConfiguration { $0.attributedText = text.asAttributed }
              } else {
                  self.textLabel?.attributedText = text.asAttributed
                  return self
              };
          }
          /// 解析为普通文本
          func byJobsText(_ text: JobsText?) -> Self {
              guard let text else { return self }
              if #available(iOS 14.0, *) {
                  return byContentConfiguration { $0.text = text.asString }
              } else {
                  self.textLabel?.text = text.asString
                  return self
              };
          }
      }
      ```

#### <span id="jobs-toc-heading-89" data-jobs-toc="v2">8.5、Markdown 文档浏览器 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`JobsSwiftMarkdown` 通过 `WKWebView` 组合本地固化的 Markdown、代码高亮、Mermaid、KaTeX 和 HTML 净化运行时，支持 `[toc]`、表格、任务列表、代码块、数学公式、Mermaid、常用 HTML、深浅色及自定义 CSS。它不是读取开发机目录：App 构建阶段会把当前仓库内 Jobs 自有 `*.md` 及其相对本地资源打入 `JobsMarkdownDocuments.bundle`，设备端再通过 `JobsMarkdownCatalog` 读取清单。

Demo 根列表中的“Markdown 文档浏览器”会展示每一份已打包文档；Cell 标题按 YAML `title`、首个一级标题、文件名依次回退，副标题显示仓库相对路径，点按态使用主题语义背景色。点击后详情导航栏显示当前文档标题，正文经 UTF-8 安全传输后渲染；原有 Typora 主题可以把 CSS 作为 `JobsMarkdownConfiguration.customCSS` 继续适配。

```swift
import JobsSwiftMarkdown

let catalog = try JobsMarkdownCatalog.bundled()
let markdownView = JobsMarkdownView()
    .byConfiguration(.init())
    .byLoad(catalog.documents[0])
```

### <span id="jobs-toc-heading-90" data-jobs-toc="v2">9、<font id=弱引用的等价写法>**弱引用的等价写法**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* ```swift
  guard let `self` = self else { return }
  ```

  * 传统写法，[用了反引号 ``self``，把关键字 <font color=red>**`self`**</font> 当作常量名，避开关键字冲突](#swift关键字用作变量名) 

  * 实际意义：

    ```swift
    if let tmp = self {
        let `self` = tmp   // 临时强引用
    } else {
        return
    }
    ```

  * 后续用的就是新的强引用 `self`

* ```swift
  someAsync { [weak self] in
      self?.doSomething()// 每次都要写 ?，如果要调用多行逻辑就会很啰嗦。
  }
  ```

* ```swift
  guard let self else { return }
  ```

  * [**Swift**](https://developer.apple.com/swift/) 5.7+ 简写写法，更简洁

  * 相当于

    ```swift
    guard let self = self else { return }
    ```

  * 编译器自动把右边的 `self` 当作可选（`Self?`），左边的 `self` 当作新的解包常量。

* ```swift
  guard let strongSelf = self else { return }
  ```

  * 兼容**Objc**的代码风格
  * 命名不同，读起来更直观，避免关键字混淆
  * 后续用`strongSelf`

* 模式匹配

  ```swift
  someAsync { [weak self] in
      guard case let self? = self else { return }
      self.doSomething()
  }
  ```

* 更函数式

  > 可读性差，不常见。

  ```swift
  someAsync { [weak self] in
      self.map { $0.doSomething() }// 这里 self 是 Optional，用 map 只在有值时执行。
  }
  ```

### <span id="jobs-toc-heading-91" data-jobs-toc="v2">10、对通知名的封装 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* ```swift
  import Foundation
  /// 通知分类
  extension Notification.Name {
      /// 用户登陆
      static let userDidLogin = Notification.Name("userDidLogin")
      /// 跳转在线客服通知
      static let pushOnlineCustomerService = Notification.Name("pushOnlineCustomerService")
  }
  ```

  > ```swift
  > Notification.Name.userDidLogin
  > NotificationCenter.default.post(name: .userDidLogin, object: nil)
  > ```

* ```swift
  import Foundation
  /// 通知分类
  extension Notification {
      struct Jobs {
      /// 用户登陆
      static let userDidLogin = Notification.Name("userDidLogin")
      /// 跳转在线客服通知
      static let pushOnlineCustomerService = Notification.Name("pushOnlineCustomerService")
      }
  }
  ```

  > ```swift
  > Notification.Jobs.userDidLogin
  > NotificationCenter.default.post(name: .userDidLogin, object: nil)
  > ```

### <span id="jobs-toc-heading-92" data-jobs-toc="v2">11、<font id=回调主线程>回调主线程（2大手段）</font><a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 若调用点本身在主线程：**立即**执行（不延迟）。若调用点不在主线程/不在主 Actor：需要一次**actor hop**，通常要求 `await` 才能调用。
>
> ```swift
> /// 这个函数必须在主线程运行
> /// 主线程隔离的声明
> @MainActor
> func updateUI() {
>     // UI 更新
> }
> ```

#### <span id="jobs-toc-heading-93" data-jobs-toc="v2">11.1、**C.GCD系列**@传统轻量 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ **GCD 的底层实现** → 在 **`libdispatch`** 里（C 语言库），属于 **Darwin** 系统的一部分
>
> 2️⃣ **在 iOS / macOS 上** → GCD 是 **系统级 API**，不是 `Foundation` 提供的
>
> 3️⃣ **[Swift](https://developer.apple.com/swift/) 里使用 `DispatchQueue`** → 其实是 Apple 在 `Dispatch` 模块里给 GCD 做的 [**Swift**](https://developer.apple.com/swift/) 封装
>
> 4️⃣ 底层调度框架，性能好、粒度细，API 偏底层
>
> 5️⃣ 特点：**只管时机与排队**，不提供并发隔离

* ```swift
  /// 强制下一帧（哪怕当前已在主线程，也要等一等）：
  // ⚠️ 别在主线程用 main.sync，会死锁
  DispatchQueue.main.async {
      // UI 更新
  }
  ```

  * ⚠️ 别在主线程用 **`main.sync`**，会死锁🔒

    ```swift
    ❌ 错误示例1
    final class DeadlockVC: UIViewController {
        override func viewDidLoad() {
            super.viewDidLoad()
            // 🚨 当前就在主线程执行
            DispatchQueue.main.sync {
                // 这个 block 会排到主队列，但调用方“同步等待”它完成
                // 主队列又被当前这行代码占着 -> 永远轮不到执行 -> 死锁卡死
                self.view.backgroundColor = .systemRed
            }
        }
    }
    ❌ 错误示例2
    @IBAction func onTap(_ sender: UIButton) {
        print("A")
        // 🚨 UI 事件回调在主线程
        DispatchQueue.main.sync {
            print("B") // 永远到不了这里 -> 死锁
        }
        print("C")
    }
    ```

* **`Foundation`.OperationQueue**

  > 高层封装（基于**Objc**/[**Swift**](https://developer.apple.com/swift/)），内部默认还是用 **GCD** 调度

  ```swift
  /// 封装在 GCD 之上，多了依赖/取消/QoS/暂停
  OperationQueue.main.addOperation {
      // UI 更新
  }
  ```

* 遗留 API

  ```swift
  performSelector(onMainThread:)
  ```

#### <span id="jobs-toc-heading-94" data-jobs-toc="v2">11.2、**[Swift](https://developer.apple.com/swift/).Concurrency.MainActor（执行器层）**@<font color=red>**现代推荐方式**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 立刻切主线程并等结果

  ```swift
  let value = await MainActor.run { /* UI 读写 */ }
  ```

* `Task` 是把工作丢进 [**Swift**](https://developer.apple.com/swift/) **Concurrency** 的任务系统里异步执行

  * ```swift
    Task {
        print(Thread.isMainThread) // 不保证 true
        await updateUI()           // 这里跳到 MainActor
        print(Thread.isMainThread) // 这里也不保证 true
    }
    ```
    
  * ```swift
    Task { @MainActor in
        /// UI 更新
    }
    ```

### <span id="jobs-toc-heading-95" data-jobs-toc="v2">12、`Block/闭包` 的安全调用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 以下为等价调用

* **Objc**

  ```objective-c
  if (success) {
      success(YES);
  }
  ```

* [**Swift**](https://developer.apple.com/swift/)

  * ```swift
    if let success = success {
        success(true)
    }
    ```

  * ```swift
    success?(true)
    ```

### <span id="jobs-toc-heading-96" data-jobs-toc="v2">13、Then（自定义/使用）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 定义

  ```swift
  // MARK: - 少量便捷 then（可选）
  public protocol Then {}
  extension Then where Self: AnyObject {
      @discardableResult
      func then(_ block: (Self) -> Void) -> Self {
          block(self)
          return self
      }
  }
  extension NSObject: Then {}
  ```

* 使用

  ```swift
  let label = UILabel().then {
      $0.text = "Hello"
      $0.textColor = .red
      $0.textAlignment = .center
  }
  ```

### <span id="jobs-toc-heading-97" data-jobs-toc="v2">14、对[**SnapKit**](https://github.com/SnapKit/SnapKit)的封装使用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 集成

  ```ruby
  pod 'SnapKit'
  ```

* 使用

  ```swift
  import SnapKit
  
  private lazy var view: UIView = {
      UIView().byAddTo(subView) { [unowned self] make in
              make.top.equalTo(self.view.safeAreaLayoutGuide.snp.top).offset(40)
              make.left.right.equalToSuperview().inset(24)
              make.height.equalTo(44)
          }   
  }()
  ```

### <span id="jobs-toc-heading-98" data-jobs-toc="v2">15、🧭 自定义导航栏 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-99" data-jobs-toc="v2">15.1、[**基于控制器层的自定义导航栏@GKNavigationBarSwift**](https://github.com/QuintGao/GKNavigationBarSwift)的二次封装和使用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 集成

  ```ruby
  pod 'GKNavigationBarSwift'
  ```

* 使用

  ```swift
  import GKNavigationBarSwift
  
  override func viewDidLoad() {
      super.viewDidLoad()
          jobsSetupGKNav(
              title: "Demo 列表",
              leftButton:UIButton.sys()
                  .byFrame(CGRect(x: 0, y: 0, width: 32.w, height: 32.h))
                  /// 按钮图片@图文关系
                  .byImage(UIImage(systemName: "list.bullet"))
                  .byImage(UIImage(systemName: "list.bullet"), for: .selected)
                  /// 事件触发@点按
                  .onTap { [weak self] sender in
                      guard let self else { return }
                      sender.isSelected.toggle()
                      debugOnly {  // 仅 Debug 执行
                          JobsToast.show(
                              text: "点按了列表按钮",
                              config: JobsToast.Config()
                                  .byBackgroundColor(.systemGreen.withAlphaComponent(0.9))
                                  .byCornerRadius(12)
                          )
                      }
                  }
                  /// 事件触发@长按
                  .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                       if gr.state == .began {
                           btn.alpha = 0.6
                           print("长按开始 on \(btn)")
                       } else if gr.state == .ended || gr.state == .cancelled {
                           btn.alpha = 1.0
                           print("长按结束")
                       }
                  },
              rightButtons: [
                  UIButton.sys()
                      /// 按钮图片@图文关系
                      .byImage(UIImage(systemName: "globe"))
                      .byImage(UIImage(systemName: "globe"), for: .selected)
                      /// 事件触发@点按
                      .onTap { [weak self] sender in
                          guard let self else { return }
                          sender.isSelected.toggle()
                          print("🌐 切换语言 tapped（占位）")
                      },
                  UIButton.sys()
                      /// 按钮图片@图文关系
                      .byImage(UIImage(systemName: "stop.circle.fill"))
                      .byImage(UIImage(systemName: "stop.circle.fill"), for: .selected)
                      /// 事件触发@点按
                      .onTap { [weak self] sender in
                          guard let self else { return }
                          sender.isSelected.toggle()
                          print("🛑 手动停止刷新")
                      }
              ]
          )
  }
  ```

#### <span id="jobs-toc-heading-100" data-jobs-toc="v2">15.2、基于视图层的自定义导航栏 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
// 🔽 一键开导航栏（默认标题=webView.title，默认有返回键）
UIView().byNavBarEnabled(true)
    .byNavBarStyle { s in
        s.byHairlineHidden(false)
            .byBackgroundColor(.systemBackground)
            .byTitleAlignmentCenter(true)
    }
    // 自定义返回键（想隐藏就：.byNavBarBackButtonProvider { nil }）
    .byNavBarBackButtonProvider {
        UIButton(type: .system)
            .byBackgroundColor(.clear)
            .byImage(UIImage(systemName: "chevron.left"))
            .byTitle("返回")
            .byTitleFont(.systemFont(ofSize: 16, weight: .medium))
            .byTitleColor(.label)
            .byContentEdgeInsets(.init(top: 6, left: 10, bottom: 6, right: 10))
            .byTapSound("Sound.wav")
    }
    // 返回行为：优先后退，否则 pop
    .byNavBarOnBack { [weak self] in
        guard let self else { return }
        closeByResult("") /// 系统的通用返回
    }
    .byAddTo(view) { [unowned self] make in
        if view.jobs_hasVisibleTopBar() {
            make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10) // 若你确信此时已存在，才去取
            make.left.right.bottom.equalToSuperview()
        } else {
            make.edges.equalToSuperview()
        }
    }
```

### <span id="jobs-toc-heading-101" data-jobs-toc="v2">16、获取高频系统关键量 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* `jobsNearestVC` ➤ 从任意 **UIResponder**（View / VC）向上找到最近的宿主 VC；若全程找不到则兜底到 **`keyWindow`** 的 **root**

* `UIApplication.jobsKeyWindow()?` ➤ 统一的 **KeyWindow** 获取（**支持 iOS 13 多场景；老系统兜底**）

* ` UIApplication.jobsTopMostVC()` ➤（递归解析）获取当前“最顶层可见”的 **UIViewController**
* `UIResponder.jobsCurrentFirstResponder()` ➤ 定位当前第一响应者

### <span id="jobs-toc-heading-102" data-jobs-toc="v2">17、<font color=red>推页面@带参数</font>（`push`/`present`）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ 封装在`UIResponder`层，能全覆盖：**任意控制器**和**任意视图**
>
> 2️⃣ 设计只有一个入参，当多参数的时候，建议封装成一个模型，进行整体传入，方便管理
>
> 3️⃣ 这个参数可以是：字符串、基本数据类型、自定义模型（类/结构体）、字典、数组
>
> 4️⃣ <font color=red>**框架内部防止了多次点击造成的多次推出页面的问题**</font>
>
> ```swift
> .byData(DemoModel(id: 7, title: "详情"))// 自定义模型类 DemoModel（类/结构体）
> .byData(["id": 7, "title": "详情", "price": 9.9])// 字典
> .byData(["大树","小草","太阳"])// 数组
> .byData("Jobs")// 字符串
> .byData(3.14)// 基本数据类型
> ```

* 强行`push`页面进行展示。发起者可以是：任意控制器（**即便这个控制器目前是不具备导航控制器的**）、任意视图

  ```swift
  DemoDetailVC()
      .byData(Data)
      .onResult { id in
          print("回来了 id=\(id)")
      }
      .byPush(self)           // 自带防重入，连点不重复
      .byCompletion{
          print("结束")
      }
  ```

* 强行`present`页面进行展示。发起者可以是：任意控制器（**即便这个控制器目前是不具备导航控制器的**）、任意视图

  * 系统默认高度

    ```swift
    DemoDetailVC()
        .byData(Data)
        .onResult { name in
            print("回来了 \(name)")
        }
        .byPresent(self)           // 自带防重入，连点不重复
        .byCompletion{
            print("结束")
        }
    ```
  
  * 自定义`present`的页面高度
  
    ```swift
    HalfSheetDemoVC()
        .byModalPresentationStyle(.custom)
        .byTransitioningDelegate(self)
        .byData(Data)
        .onResult { id in
            print("回来了 \(id)")
        }
        .byPresent(self)           // 自带防重入，连点不重复
        .byCompletion{
            print("结束")
        }
    ```

### <span id="jobs-toc-heading-103" data-jobs-toc="v2">18、<font id=字符串加载图片资源>依据<font color=red>**字符串**</font>加载图片资源</font>（本地/网络）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-104" data-jobs-toc="v2">18.1、取本地图片 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
/// 本地图像名（在 Assets 中放一张叫 "Ani" 的图）
localImageView.image = "Ani".img
```

#### <span id="jobs-toc-heading-105" data-jobs-toc="v2">18.2、取网络图片@[**Kingfisher**](https://github.com/onevcat/Kingfisher) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> ```ruby
> pod 'Kingfisher'                         # https://github.com/onevcat/Kingfisher             ❤️ Swift平台上的SDWebImage平替
> ```
>
> ```swift
> import Kingfisherx
> ```

* 直接取，不处理失败兜底

  ```swift
  /// UIImageView字符串网络图@Kingfisher
  private lazy var asyncImgView: UIImageView = {
      let imageView = UIImageView()
          .byContentMode(.scaleAspectFill)
          .byClipsToBounds()
          .byAddTo(scrollView) { [unowned self] make in
              make.top.equalTo(localImgView.snp.bottom).offset(20)
              make.left.equalTo(scrollView.frameLayoutGuide.snp.left).offset(20)
              make.right.equalTo(scrollView.frameLayoutGuide.snp.right).inset(20)
              make.height.equalTo(180)
          }
      Task {
          do {
              imageView.byImage(try await "https://picsum.photos/200/300".kfLoadImage())
              print("✅ 加载成功 (KF async)")
          } catch {
              print("❌ 加载失败 (KF async)：\(error)")
          }
      }
      return imageView
  }()
  ```

* 失败兜底处理

  ```swift
  /// UIImageView网络图（失败兜底图）@Kingfisher
  private lazy var wrapperImgView: UIImageView = {
      UIImageView()
          .byContentMode(.scaleAspectFill)
          .byClipsToBounds()
          .kf_setImage("https://picsum.photos/200", placeholder: "Ani".img)
          .byAddTo(scrollView) { [unowned self] make in
              make.top.equalTo(asyncImgViewSD.snp.bottom).offset(20)
              make.left.equalTo(scrollView.frameLayoutGuide.snp.left).offset(20)
              make.right.equalTo(scrollView.frameLayoutGuide.snp.right).inset(20)
              make.height.equalTo(180)
          }
  }()
  ```

#### <span id="jobs-toc-heading-106" data-jobs-toc="v2">18.3、取网络图片@[**SDWebImage**](https://github.com/SDWebImage/SDWebImage) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

>```ruby
>pod 'SDWebImage'                         # https://github.com/SDWebImage/SDWebImage          ❤️
>```
>
>```swift
>import SDWebImage
>```

* 直接取，不处理失败兜底

  ```swift
  /// UIImageView字符串网络图@SDWebImage
  private lazy var asyncImgViewSD: UIImageView = {
      let imageView = UIImageView()
          .byContentMode(.scaleAspectFill)
          .byClipsToBounds()
          .byAddTo(scrollView) { [unowned self] make in
              make.top.equalTo(asyncImgView.snp.bottom).offset(20)
              make.left.equalTo(scrollView.frameLayoutGuide.snp.left).offset(20)
              make.right.equalTo(scrollView.frameLayoutGuide.snp.right).inset(20)
              make.height.equalTo(180)
          }
      Task {
          do {
              imageView.byImage(try await "https://picsum.photos/400/300".sdLoadImage())
              print("✅ 加载成功 (SD async)")
          } catch {
              print("❌ 加载失败 (SD async)：\(error)")
          }
      }
      return imageView
  }()
  ```

* 失败兜底处理

  ```swift
  /// UIImageView网络图（失败兜底图）@SDWebImage
  private lazy var wrapperImgViewSD: UIImageView = {
      UIImageView()
          .byContentMode(.scaleAspectFill)
          .byClipsToBounds()
          .sd_setImage(from: "https://picsum.photos/200", placeholder: "Ani".img)
          .byAddTo(scrollView) { [unowned self] make in
              make.top.equalTo(wrapperImgView.snp.bottom).offset(20)
              make.left.equalTo(scrollView.frameLayoutGuide.snp.left).offset(20)
              make.right.equalTo(scrollView.frameLayoutGuide.snp.right).inset(20)
              make.height.equalTo(180)
          }
  }()
  ```

#### <span id="jobs-toc-heading-107" data-jobs-toc="v2">18.4、[**JobsIconfont**](https://www.iconfont.cn/) 全功能门面 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`JobsIconfont` 由本地 Pod 管理。业务层只选择语义资源或语义图标，不直接维护远程 URL、Unicode、字体文件名、加载框架与失败兜底：

```swift
imageView.byJobsIconfont(.logo) { event in
    print(event)
}
glyphLabel.byJobsIconfont(.verified, size: 28, color: .systemBlue)
titleLabel.byJobsIconfontText(size: 32)
JobsIconfont.shared.clearImageCache()
```

Demo 总入口下包含远程成功 / 错误 URL、本地占位、列表复用防串图、缓存清理与重载、Icon Font / Unicode / UIImage，以及阿里妈妈文字字体六类场景。每个具体 Demo 页的导航栏主标题直接继承所点击入口 Cell 的主标题。框架运行时只访问内置资源清单里的公开静态地址，不抓取 iconfont 网页，也不依赖登录态或未公开接口。

### <span id="jobs-toc-heading-108" data-jobs-toc="v2">19、点击事件的封装 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-109" data-jobs-toc="v2">19.1、封装在`UIControl` 层的点击事件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* ```swift
  private lazy var toggle: UISwitch = {
      UISwitch()
          .onJobsChange { (sw: UISwitch) in
              print("开关状态：\(sw.isOn)")
          }
  }()
    ```
  
* ```swift
  private lazy var datePicker: UIDatePicker = {
      UIDatePicker()
          .byDatePickerMode(.date)
          .onJobsChange { (picker: UIDatePicker) in
              print("选择日期：\(picker.date)")
          }
  }()
  ```
  
* ```swift
  private lazy var slider: UISlider = {
      UISlider()
          .onJobsChange { (slider: UISlider) in
              print("滑块值：\(slider.value)")
          }
  }()
  ```
  
* ```swift
  private lazy var textField: UITextField = {
      UITextField()
          .onJobsEvent(.editingChanged) { (tf: UITextField) in
              print("文字变化：\(tf.text ?? "")")
          }
  }()
  ```
  
* ```swift
  private lazy var kindSeg: UISegmentedControl = {
      UISegmentedControl(items: ["Foundation", "GCD", "DisplayLink", "RunLoopCore"])
          .bySelectedSegmentIndex(0)
          .byAddTo(view) { [unowned self] make in
              make.top.equalTo(self.view.safeAreaLayoutGuide.snp.top).offset(16)
              make.left.right.equalToSuperview().inset(16)
              make.height.equalTo(34)
          }
          .onJobsChange { [weak self] (_: UISegmentedControl) in
              self?.onKindChanged()
          }
  }()
  ```

#### <span id="jobs-toc-heading-110" data-jobs-toc="v2">19.2、[**封装在`UIButton` 层的点击事件**](#UIButton) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
let button = UIButton(type: .system)
    .byTitle("提交")
    .onTap { btn in
        print("✅ 使用 UIButton 专属 UIAction 实现")
    }
```

### <span id="jobs-toc-heading-111" data-jobs-toc="v2">20、🌡️ 启动检测 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
AppLaunchManager.handleLaunch(
    firstInstall: {
        log("🚀 新用户引导 / 初始化配置")
    },
    firstToday: {
        log("☀️ 每日签到弹窗 / 刷新缓存")
    },
    normal: {
        log("➡️ 正常启动 / 常规逻辑")
    }
)
```

### <span id="jobs-toc-heading-112" data-jobs-toc="v2">21、🍡 （普通）字符串 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-113" data-jobs-toc="v2">21.1、🍡 通用格式的转换  <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **`String`** → **`Int`**

  ```swift
  "123".toInt()   
  // ✅ 输出：123
  // 📘 说明：将字符串转为 Int，如果包含非数字字符则返回 nil
  ```

* **`String`** → **`Int64`**

  ```swift
  "9876543210".toInt64()   
  // ✅ 输出：9876543210
  // 📘 说明：适用于超出 Int 范围的大整数
  ```

* **`String`** → **`Double`**

  ```swift
  "3.14159".toDouble()   
  // ✅ 输出：3.14159
  // 📘 说明：支持小数点与千分位（如 "1,234.56" → 1234.56）
  ```

* **`String`** → **`Double`**（带精度控制）

  ```swift
  "3.1".toDouble(2, 2)   
  // ✅ 输出：3.10
  // 📘 说明：限制最多 2 位小数，最少也显示 2 位（自动补零）
  ```

* **`String`** → **`Float`**

  ```swift
  "123.45".toFloat()   
  // ✅ 输出：123.45
  // 📘 说明：浮点数版本（精度略低于 Double）

* **`String`** → **`Bool`**

  ```swift
  "true".toBool()     // ✅ true
  "False".toBool()    // ✅ false
  "YES".toBool()      // ✅ true
  "no".toBool()       // ✅ false
  "1".toBool()        // ✅ true
  "0".toBool()        // ✅ false
  "maybe".toBool()    // ❌ nil（无法识别）
  // 📘 说明：大小写不敏感
  ```

* **`String`** → **`NSString`**

  ```swift
  "你好".toNSString   
  // ✅ 输出：NSString("你好")
  // 📘 说明：Swift String 转 Foundation NSString
  ```

* <font color=red>**`String`** → **`NSAttributedString`**</font>

  ```swift
  "Hello".rich   
  // ✅ 输出：NSAttributedString("Hello")
  // 📘 说明：将普通字符串转为富文本（无样式）
  ```

* <font color=red>**`String`** → **`NSAttributedString`**</font> 带属性

  ```swift
  "红色加粗".rich([
      .foregroundColor: UIColor.red,
      .font: UIFont.boldSystemFont(ofSize: 18)
  ])
  // ✅ 输出：红色加粗（富文本样式）
  // 📘 说明：附加字体与颜色属性
  ```

#### <span id="jobs-toc-heading-114" data-jobs-toc="v2">21.2、🍡 [**字符串加载图片资源**](#字符串加载图片资源) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-115" data-jobs-toc="v2">21.3、🍡 字符串打开 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 打开网站 / **`Scheme`**（带参）

  ```swift
  "www.baidu.com".open()
  "https://example.com/search?q=中文 关键词".open()
  ```

* 打电话（仅支持真机）

  ```swift
  "13434343434".call()
  ```

* 发邮件（带参）

  ```swift
  "test@qq.com".mail()
  ```

  ```swift
  "ops@company.com".mail(
      subject: "反馈",
      body: "你好，遇到一个问题..."
  )
  ```

  ```swift
  "a@b.com,c@d.com".mail(
      subject: "日报",
      body: "<b>今天完成：</b><br/>1. xxx<br/>2. yyy",
      isHTML: true,
      cc: ["pm@company.com"],
      bcc: ["boss@company.com"]
  ) { result in
      print("mail result = \(result)")
  }
  ```

#### <span id="jobs-toc-heading-116" data-jobs-toc="v2">21.4、🍡 字符串取色🎨（校验规定格式）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
/// 支持格式：
/// "#RRGGBB" / "RRGGBB" / "0xRRGGBB"
/// "#RGB"   / "RGB"
/// "#AARRGGBB" / "AARRGGBB"

"#353a3e".cor          // OK → 正常色
"353a3e".cor           // OK
"0x353a3e".cor         // OK
"#FFF".cor             // OK → 展开成 #FFFFFF
"80FF0000".cor         // OK → alpha=0x80, red
"乱七八糟".cor         // ❌ → 直接红色

"80FF0000".cor(alpha: 1) // alpha 走字符串里的 0x80，而不是你传的 1
"垃圾".cor(.black)        // 非法 → black
```

#### <span id="jobs-toc-heading-117" data-jobs-toc="v2">21.5、[**对全局普通的字符串进行多语言国际化的处理**](#国际化) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-118" data-jobs-toc="v2">21.6、条形码 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* `Code128 条形码`（可指定目标尺寸；自动无插值放大）

  ```swift
  UIImageView().byImage(barContent.code128BarcodeImage(size: CGSize(width: 260, height: 100)))
  ```

* 生成带底部文字的人类可读 `Code128 条形码`

  ```swift
  UIImageView().byImage(barContent.code128ByText(width: 260, barHeight: 100))
  ```

#### <span id="jobs-toc-heading-119" data-jobs-toc="v2">21.7、二维码 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 纯二维码（中间无Logo）

  ```swift
  UIImageView().byImage(qrContent.qrcodeImage(260))
  ```

* 生成带中心 Logo 的二维码

  ```swift
  UIImageView().byImage(
      "https://www.google.com".qrcodeImage(
          260,
          correction: "H",
          centerLogo: "Ani".img,
          logoRatio: 0.22,
          logoCornerRadius: 10,
          borderWidth: 6,
          borderColor: .white
      )
  )
  ```

#### <span id="jobs-toc-heading-120" data-jobs-toc="v2">21.8、字符串裁剪 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 去掉首尾空白 / 换行

  ```swift
  let raw = "  Hello World \n"
  let cleaned = raw.byTrimmed
  print(cleaned)  // "Hello World"
  ```

* 裁剪后非空才要这个字符串（否则用 nil）

  ```swift
  let input = "   \n  "              // 用户乱输入的东西
  let value = input.byTrimmedOrNil  // -> nil
  
  let input2 = "  Jobs  "
  let value2 = input2.byTrimmedOrNil // -> "Jobs"
  ```

* 判断一个字符串是不是非空的 http/https URL

  ```swift
  let urlString = "  https://example.com/path  "
  
  if urlString.isNonEmptyHttpURL {
      print("这是一个 http(s) URL")
  } else {
      print("不是合法的 http(s) URL 字符串")
  }
  ```

* 只要 http(s) 字符串，其他一律当 nil

  ```swift
  let input = "  www.example.com  "
  let httpString = input.asHttpURLOrNil   // -> nil
  
  let input2 = "  https://example.com  "
  let httpString2 = input2.asHttpURLOrNil // -> "https://example.com"
  ```

### <span id="jobs-toc-heading-121" data-jobs-toc="v2">22、⏰ 计时器（按钮）的封装 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ 将 iOS系统内置的4大基本计时器（`NSTimer`/`GCD`/`DisplayLink`/`RunLoop`）以协议的方式进行统一封装：开始、暂停、重启、停止、销毁
>
> 2️⃣ 按钮当前的状态 **`TimerState`** 置于按钮内部（外界依据按钮当前状态来进行业务安排）
>
> 3️⃣ 正计时与倒计时的差异就在于是否传值**`total`**
>
> 4️⃣ 纯链式调用，代码块，方便调试

#### <span id="jobs-toc-heading-122" data-jobs-toc="v2">22.1、⏰[（`NSTimer`/`GCD`/`DisplayLink`/`RunLoop`）统一协议方便调用](#定时器) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
import Foundation
// MARK: - 统一协议
public protocol JobsSwiftTimerProtocol: AnyObject {
    /// 计时器当前是否处于运行中
    var isRunning: Bool { get }
    /// 启动计时器
    @discardableResult
    func start() -> Self
    /// 暂停计时器
    @discardableResult
    func pause() -> Self
    /// 恢复计时器
    @discardableResult
    func resume() -> Self
    /// 停止计时器（销毁@有回调）
    @discardableResult
    func fireOnce() -> Self
    /// 停止计时器（销毁@无回调）
    @discardableResult
    func stop() -> Self
    /// 注册回调（每 tick 执行一次）
    @discardableResult
    func onTick(_ block: @escaping JobsTimerCallback) -> Self
    /// 注册完成回调（用于一次性定时器或倒计时）
    @discardableResult
    func onFinish(_ block: @escaping JobsTimerCallback) -> Self
}
// MARK: - 标识协议（建议用于 Manager ID 管理）
public protocol JobsSwiftTimerIdentifiable {
    var identifier: String? { get }
}
```

#### <span id="jobs-toc-heading-123" data-jobs-toc="v2">22.2、`JobsSwiftTimer` 的使用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
let t = JobsTimer(kind: kind, config: config) { [weak self] in
    guard let self else { return }
    guard self.state == .running else { return }
    guard let start = self.startDate else { return }
		/// TODO
}

timer?.stop()
timer = t
t.start()
```

#### <span id="jobs-toc-heading-124" data-jobs-toc="v2">22.3、`JobsSwiftTimerMgr` 列表与页面生命周期治理 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- Cell 复用清理使用 `stopAndRemove(identifier:expectedTimer:)`，同时核对 Model ID 与 Timer 实例，旧 Cell 不会取消同 ID 的新注册项。
- 页面为同组 Timer 传入唯一 `scopeIdentifier`；`viewWillDisappear` 暂停 Scope，`viewWillAppear` 只恢复 Scope 暂停项，`deinit` 整组停止并移除。
- 倒计时 Model 保存绝对 `endAt`，每次刷新重新计算剩余时间，页面隐藏、系统调度延迟和不同 tick 间隔都不会把开奖时间向后推。

对应可见 Demo 为根列表“时时彩”，一行一个 Model、可见 Cell 持有自己的受管 Timer。

#### <span id="jobs-toc-heading-125" data-jobs-toc="v2">22.4、[计数按钮](#计数按钮)（内核基于`JobsSwiftTimer`） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-126" data-jobs-toc="v2">23、跑马灯+轮播图（内核基于`JobsSwiftTimer`）  <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 跑马灯

  ```swift
  // MARK: - 1. 向上连续滚动
  private lazy var upContinuousMarquee: JobsMarqueeView = { [unowned self] in
      JobsMarqueeView()
          .byDirection(.up)
          .byScrollMode(.continuous(speed: 40))
          .byItemSizeMode(.fitContent)   // 典型公告跑马灯
          .byDataSourceButtons([
              UIButton.sys()
                  .byBackgroundColor(.systemYellow.withAlphaComponent(0.2))
                  .byTitle("向上连续 · 公告 1")
                  .byTitleColor(.label)
                  .byTitleFont(.systemFont(ofSize: 14, weight: .medium))
                  .bySubTitle("更多内容 1")
                  .bySubTitleColor(.secondaryLabel)
                  .bySubTitleFont(.systemFont(ofSize: 11, weight: .regular))
                  .byImage("megaphone.fill".sysImg)
                  .byContentEdgeInsets(UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8))
                  .byTitleEdgeInsets(UIEdgeInsets(top: 0, left: 6, bottom: 0, right: -6))
                  .byTapSound("Sound.wav")
                  .onTap { sender in
                      print("🔔 向上连续 · 公告 1 tapped, selected=\(sender.isSelected)")
                      toastBy(sender.title!)
                  }
                  .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                      if gr.state == .began {
                          btn.alpha = 0.6
                          print("长按开始 on \(btn)")
                      } else if gr.state == .ended || gr.state == .cancelled {
                          btn.alpha = 1.0
                          print("长按结束")
                      }
                  },
              UIButton.sys()
                  .byBackgroundColor(.systemYellow.withAlphaComponent(0.2))
                  .byTitle("向上连续 · 公告 2")
                  .byTitleColor(.label)
                  .byTitleFont(.systemFont(ofSize: 14, weight: .medium))
                  .bySubTitle("更多内容 2")
                  .bySubTitleColor(.secondaryLabel)
                  .bySubTitleFont(.systemFont(ofSize: 11, weight: .regular))
                  .byImage("megaphone.fill".sysImg)
                  .byContentEdgeInsets(UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8))
                  .byTitleEdgeInsets(UIEdgeInsets(top: 0, left: 6, bottom: 0, right: -6))
                  .byTapSound("Sound.wav")
                  .onTap { sender in
                      print("🔔 向上连续 · 公告 2 tapped, selected=\(sender.isSelected)")
                      toastBy(sender.title!)
                  }
                  .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                      if gr.state == .began {
                          btn.alpha = 0.6
                          print("长按开始 on \(btn)")
                      } else if gr.state == .ended || gr.state == .cancelled {
                          btn.alpha = 1.0
                          print("长按结束")
                      }
                  },
              UIButton.sys()
                  .byBackgroundColor(.systemYellow.withAlphaComponent(0.2))
                  .byTitle("向上连续 · 公告 3")
                  .byTitleColor(.label)
                  .byTitleFont(.systemFont(ofSize: 14, weight: .medium))
                  .bySubTitle("更多内容 3")
                  .bySubTitleColor(.secondaryLabel)
                  .bySubTitleFont(.systemFont(ofSize: 11, weight: .regular))
                  .byImage("megaphone.fill".sysImg)
                  .byContentEdgeInsets(UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8))
                  .byTitleEdgeInsets(UIEdgeInsets(top: 0, left: 6, bottom: 0, right: -6))
                  .byTapSound("Sound.wav")
                  .onTap { sender in
                      print("🔔 向上连续 · 公告 3 tapped, selected=\(sender.isSelected)")
                      toastBy(sender.title!)
                  }
                  .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                      if gr.state == .began {
                          btn.alpha = 0.6
                          print("长按开始 on \(btn)")
                      } else if gr.state == .ended || gr.state == .cancelled {
                          btn.alpha = 1.0
                          print("长按结束")
                      }
                  }
          ])
          .byBackgroundColor(.randomColor)
          .byAddTo(self.scrollView) { [unowned self] make in
              if #available(iOS 11.0, *) {
                  make.top.equalTo(self.scrollView.contentLayoutGuide.snp.top).offset(10)
                  make.left.equalTo(self.scrollView.frameLayoutGuide.snp.left).offset(self.horizontalInset)
                  make.right.equalTo(self.scrollView.frameLayoutGuide.snp.right).inset(self.horizontalInset)
              } else {
                  make.top.equalTo(self.scrollView.snp.top).offset(10)
                  make.left.equalTo(self.scrollView).offset(self.horizontalInset)
                  make.right.equalTo(self.scrollView).inset(self.horizontalInset)
              }
              make.height.equalTo(self.marqueeHeight)
          }
  }()
  ```

* 轮播图

  ```swift
  // MARK: - 13. Kingfisher@背景图
  private lazy var kingfisherImageButtonsMarquee: JobsMarqueeView = { [unowned self] in
      JobsMarqueeView()
          .byDirection(.left)
          .byScrollMode(.frequency(interval: 1.0))
          .byItemSizeMode(.fillBounds)
          .byDataSourceButtons ([
              UIButton.sys()
                  .byTitle("我是UIButton主标题@Kingfisher").byTitleColor(.red)
                  .bySubTitle("我是UIButton副标题@Kingfisher").bySubTitleColor(.yellow)
                  .kf_imageURL("https://picsum.photos/" + ScreenWidth().toString(0) + "/" + self.marqueeHeight.toString(0))
                  .kf_placeholderImage("唐老鸭".img)
                  .kf_options([
                      .processor(DownsamplingImageProcessor(size: CGSize(width: 500, height: 200))),
                      .scaleFactor(UIScreen.main.scale),
                      .cacheOriginalImage,
                      .transition(.fade(0.25)),
                      .retryStrategy(DelayRetryStrategy(maxRetryCount: 2, retryInterval: .seconds(1)))
                  ])
                  .kf_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
                  .byTapSound("Sound.wav")
                  .onTap { sender in
                      print("🔴 Kingfisher@背景图 1 tapped, selected=\(sender.isSelected)")
                      toastBy("点击了Kingfisher@背景图")
                  }
                  .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                      if gr.state == .began {
                          btn.alpha = 0.6
                          print("长按开始 on \(btn)")
                      } else if gr.state == .ended || gr.state == .cancelled {
                          btn.alpha = 1.0
                          print("长按结束")
                      }
                  },
              UIButton.sys()
                  .byTitle("我是UIButton主标题@Kingfisher").byTitleColor(.red)
                  .bySubTitle("我是UIButton副标题@Kingfisher").bySubTitleColor(.yellow)
                  .kf_imageURL("https://picsum.photos/" + ScreenWidth().toString(0) + "/" + self.marqueeHeight.toString(0))
                  .kf_placeholderImage("唐老鸭".img)
                  .kf_options([
                      .processor(DownsamplingImageProcessor(size: CGSize(width: 500, height: 200))),
                      .scaleFactor(UIScreen.main.scale),
                      .cacheOriginalImage,
                      .transition(.fade(0.25)),
                      .retryStrategy(DelayRetryStrategy(maxRetryCount: 2, retryInterval: .seconds(1)))
                  ])
                  .kf_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
                  .byTapSound("Sound.wav")
                  .onTap { sender in
                      print("🔴 Kingfisher@背景图 2 tapped, selected=\(sender.isSelected)")
                      toastBy("点击了Kingfisher@背景图")
                  }
                  .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                      if gr.state == .began {
                          btn.alpha = 0.6
                          print("长按开始 on \(btn)")
                      } else if gr.state == .ended || gr.state == .cancelled {
                          btn.alpha = 1.0
                          print("长按结束")
                      }
                  },
              UIButton.sys()
                  .byTitle("我是UIButton主标题@Kingfisher").byTitleColor(.red)
                  .bySubTitle("我是UIButton副标题@Kingfisher").bySubTitleColor(.yellow)
                  .kf_imageURL("https://picsum.photos/" + ScreenWidth().toString(0) + "/" + self.marqueeHeight.toString(0))
                  .kf_placeholderImage("唐老鸭".img)
                  .kf_options([
                      .processor(DownsamplingImageProcessor(size: CGSize(width: 500, height: 200))),
                      .scaleFactor(UIScreen.main.scale),
                      .cacheOriginalImage,
                      .transition(.fade(0.25)),
                      .retryStrategy(DelayRetryStrategy(maxRetryCount: 2, retryInterval: .seconds(1)))
                  ])
                  .kf_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
                  .byTapSound("Sound.wav")
                  .onTap { sender in
                      print("🔴 Kingfisher@背景图 3 tapped, selected=\(sender.isSelected)")
                      toastBy("点击了Kingfisher@背景图")
                  }
                  .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                      if gr.state == .began {
                          btn.alpha = 0.6
                          print("长按开始 on \(btn)")
                      } else if gr.state == .ended || gr.state == .cancelled {
                          btn.alpha = 1.0
                          print("长按结束")
                      }
                  },
          ])
          .byBackgroundColor(.randomColor)
          .byAddTo(self.scrollView) { [unowned self] make in
              make.top.equalTo(self.sdWebImageButtonsMarquee.snp.bottom).offset(self.verticalSpacing)
              make.left.right.height.equalTo(self.upContinuousMarquee)
              // 🔚 最后一条封底，决定 scrollView.contentSize.height
              if #available(iOS 11.0, *) {
                  make.bottom.equalTo(self.scrollView.contentLayoutGuide.snp.bottom).inset(20)
              } else {
                  make.bottom.equalTo(self.scrollView.snp.bottom).inset(20)
              }
          }
  }()
  ```

### <span id="jobs-toc-heading-127" data-jobs-toc="v2">24、计划任务（内核基于`JobsSwiftTimer`） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
import JobsSwiftTaskCenter

let task = JobsPlan.after(.second * 2).do {
    print("2 秒后执行")
}
```

### <span id="jobs-toc-heading-128" data-jobs-toc="v2">25、红包雨（内核基于`JobsSwiftTimer`）  <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
private lazy var rainView: RedPacketRainView = {
      RedPacketRainView
          .dsl(
              config: RedPacketRainConfig(
                  // 你可以改成 .default，或者继续用这套 Demo 配置
                  spawnInterval: 0.2,
                  minFallDuration: 5.5,
                  maxFallDuration: 8.0,
                  packetSize: CGSize(width: 44, height: 54),
                  maxConcurrentCount: 80,
                  spawnInsets: .init(top: 0, left: 10, bottom: 0, right: 10),
                  tapEnabled: true,
                  packetImage: nil
              ),
              timerKind: .gcd
          )
          .onPacketTap { [weak self] _, count in
              guard let self else { return }
              self.countLabel.byText("已抢到：\(count) 个")
          }
          .byAddTo(view) { [unowned self] make in
              make.edges.equalToSuperview()
          }
  }()
```

### <span id="jobs-toc-heading-129" data-jobs-toc="v2">26、网络数据的监听（内核基于`JobsSwiftTimer`）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

![image-20251117172827722](./assets/image-20251117172827722.png)

#### <span id="jobs-toc-heading-130" data-jobs-toc="v2">26.1、监听：数据来源 + 上行⬆️ / 下载⬇️ <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
networkNormalListenerBy(view) // 普通文本
networkRichListenerBy(view) // 富文本
```

```swift
/// 手动移除
deinit {
    JobsNetworkTrafficMonitorStop()  /// 停止网络实时监听
}
```

#### <span id="jobs-toc-heading-131" data-jobs-toc="v2">26.2、监听第一次数据源 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
jobsWaitNetworkDataReady(
   onWiFiReady: {
       print("✅ Wi-Fi 已有真实流量")
   },
   onCellularReady: {
       print("✅ 蜂窝已实际可用，可以走后续逻辑")
       // 比如这里再去重试接口、发起播放等
   }
)
```

```swift
/// 手动移除
deinit {
    JobsCancelWaitNetworkDataReady()       /// 停止网络数据源监听
}
```

### <span id="jobs-toc-heading-132" data-jobs-toc="v2">27、旋转的抽奖轮盘（内核基于`JobsSwiftTimer`）  <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* ```swift
  private lazy var wheelView: LuckyWheelView = {
      LuckyWheelView()
          .bySegments([
              .init(text: "一等奖".tr,
                    textFont: .systemFont(ofSize: 12, weight: .medium),
                    textColor: .randomColor,
                    backgroundColor: .randomColor,
                    placeholderImage: "globe".sysImg,
                    imageURLString:"https://picsum.photos/30"),
              .init(text: "二等奖".tr,
                    textFont: .systemFont(ofSize: 12, weight: .medium),
                    textColor: .randomColor,
                    backgroundColor: .randomColor,
                    placeholderImage: "plus".sysImg,
                    imageURLString:"https://picsum.photos/30"),
              .init(text: "三等奖".tr,
                    textFont: .systemFont(ofSize: 12, weight: .medium),
                    textColor: .randomColor,
                    backgroundColor: .randomColor,
                    placeholderImage: "message".sysImg,
                    imageURLString:"https://picsum.photos/30"),
              .init(text: "谢谢参与".tr,
                    textFont: .systemFont(ofSize: 12, weight: .medium),
                    textColor: .randomColor,
                    backgroundColor: .randomColor,
                    placeholderImage: "tray".sysImg,
                    imageURLString:"https://picsum.photos/30"),
          ])
          .byPointerDirection(.right) // 停止锚点作为中奖结果
          .bySpinDuration(3.0)
          .byInitialVelocity(25.0)
          .byPanRotationEnabled(true)
          .onSegmentTap { segment in
              /// 短按和旋转停止后的中奖结果
              toastBy("🍀 短按扇形 \(String(describing: segment.text?.rnl))")
          }
          .onSegmentLongPress { segment, gr in
              if gr.state == .began {
                  toastBy("👆 长按开始 \(String(describing: segment.text?.rnl))")
              }
          }
          .byAddTo(view) { make in
              make.center.equalToSuperview()
              make.width.height.equalTo(300)
          }
  }()
  ```

* ```swift
   wheelView.stopSpin() // 停止
  ```

### <span id="jobs-toc-heading-133" data-jobs-toc="v2">28、自定义进度条（内核基于`JobsSwiftTimer`）  <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 解决痛点：系统进度条（不能定义前进方向以及实时进度值）

* 快捷创建

  ```swift
  /// 自定义进度条：实时进度值、前进方向、进度头气泡
  private lazy var progressView: JobsProgressBar = {
      JobsProgressBar()
          .byDirection(.leftToRight)
          .byValueMode(.countDown)   // 初始：显示为 100→0
          .byTrackColor(JobsCor.systemGray5)
          .byProgressBubblePlacement(.top)
          .byProgressBubbleDisplayMode(.whileChanging)
          .byProgressBubbleHideDelay(0.8)
          .byAutoHideLabel(false)
          .byLabelBackgroundColor(JobsCor.secondarySystemBackground)
          .byLabelFont(JobsFont.monospacedDigitSystemFont(ofSize: 12, weight: .medium))
          .byAddTo(view) { [unowned self] make in
              make.top.equalTo(modeToggleButton.snp.bottom).offset(48.h)
              make.left.equalToSuperview().offset(40.w)
              make.right.equalToSuperview().inset(40.w)
              make.height.equalTo(20.h)
          }
  }()
  ```

* 手动设置进度（动画呈现）

  ```swift
  private var currentProgress: CGFloat = 0
  progressView.setProgress(currentProgress, animated: true)
  ```

### <span id="jobs-toc-heading-134" data-jobs-toc="v2">29、控制器添加背景图 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 本地背景图

  ```swift
  bgImageView().byImage("唐老鸭".img)
  ```

* 网络背景图

  ```swift
  Task { @MainActor in
      bgImageView().byImage(await "https://picsum.photos/400/300".sdLoadImage(fallbackImage: "唐老鸭".img))
  }
  ```

  ```swift
  Task { @MainActor in
      bgImageView().byImage(await "https://picsum.photos/400/300".kfLoadImage(fallbackImage: "唐老鸭".img))
  }
  ```

### <span id="jobs-toc-heading-135" data-jobs-toc="v2">30、弹出窗 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-136" data-jobs-toc="v2">30.1、**`JobsToast`** <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 自定义持续动画时间

  ```swift
  JobsToast.show(
      text: "当前控制器销毁成功",
      config: JobsToast.Config()
          .byBackgroundColor(.systemGreen.withAlphaComponent(0.9))
          .byCornerRadius(12)
          .duration = 2.5       // ⬅️ 停留 2.5s
  )
  ```

* 自定义入场动画时间

  ```swift
  JobsToast.show(
      text: "已保存",
      showDuration: 0.30   // ⬅️ 入场动画 0.30s（默认 0.18）
  )
  ```

* 自定义事件

  ```swift
  JobsToast.show(
      text: "点我重试",
      tap: { btn in
          print("用户点击了 Toast 按钮：\(btn)")
          /// TODO
      }
  )
  ```

#### <span id="jobs-toc-heading-137" data-jobs-toc="v2">30.2、[`UIAlertController`](#UIAlertController) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a> </span><!-- jobs-toc:heading-end -->

* 最简单的 Alert：主/副标题 + 取消_确定@按钮行为监听 + 中间弹出 + 点击空白区域不可取消

  ```swift
  // MARK: 最简单的 Alert：主/副标题 + 取消_确定@按钮行为监听 + 中间弹出 + 点击空白区域不可取消
  private lazy var simpleAlert: UIAlertController = {
      UIAlertController
          .makeAlert("提示", "这是一条简单提示")
          .byAddCancel { [weak self] _ in
              guard let self else { return }
              print("Cancel")
              // TODO: 这里写你的取消逻辑
          }
          .byAddOK { [weak self] _ in
              guard let self else { return }
              print("OK")
              // TODO: 这里写你的确认逻辑
          }
  }()
  ```

* 最简单的 Alert：主/副标题 + 取消_确定@按钮行为监听 + 中间弹出 + 点击空白区域不可取消

  ```swift
  // MARK: 最简单的 Alert：主/副标题 + 取消_确定@按钮行为监听 + 中间弹出 + 点击空白区域不可取消
  private lazy var simpleAlert: UIAlertController = {
      UIAlertController
          .makeAlert("重命名", "请输入新的名称")
  //        .bySDBgImageView("https://picsum.photos/800/600",
  //                         image: "唐老鸭".img,
  //                         hideSystemBackdrop: true)
  //        .byKFBgImageView("https://picsum.photos/800/600",
  //                         image: "唐老鸭".img,
  //                         hideSystemBackdrop: true)
          .byBgImage("唐老鸭".img)                      // 本地图背景（同步阶段，无动画）
          .byCardBorder(width: 1, color: .systemBlue)   // 外层卡片描边
          .byAddTextField(placeholder: "新名称",
                          borderWidth: nil,             // ← 不给 tf 自身描边
                          borderColor: nil,
                          cornerRadius: 8) { alert, tf, input, oldText, isDeleting in
              let ok = alert.actions.first { $0.title == "确定" }
              ok?.isEnabled = !(tf.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
          }
          .byTextFieldOuterBorder(at: 0,
                                  width: 1,
                                  color: .systemBlue,
                                  cornerRadius: 10,
                                  insets: .init(top: 6, left: 12, bottom: 6, right: 12)) // ← 给灰色容器描边
          .byAddCancel { _ in                          // ✅ 一个回调（只给 action）
              print("Cancel tapped")
          }
          .byAddOK{ alert, _ in                 // 需要 alert + action 的回调
              let name = alert.textField(at: 0)?.text ?? ""
              print("new name =", name)
          }
          .byTintColor(.systemBlue)
          .byPresent(self)
  }()
  ```

* 主标题 + 相机_相册_取消@按钮行为监听 + 屏幕底部弹出 + 点击空白区域可取消

  ```swift
  // MARK: 主标题 + 相机_相册_取消@按钮行为监听 + 屏幕底部弹出 + 点击空白区域可取消
  private lazy var simpleAlert: UIAlertController = {
      UIAlertController
          .makeActionSheet("选择来源", nil)
          .byAddAction(title: "相机") { _ in
              print("camera")
          }
          .byAddAction(title: "相册") { _ in
              print("photos")
          }
          .byAddCancel { _ in
              print("Cancel tapped")
          }
          .byPresent(self)
  }()
  ```

* 主标题 + 删除_取消@按钮行为监听 + 从按钮自身位置（锚点）弹出 + 点击空白区域可取消

  ```swift
  // MARK: 主标题 + 删除_取消@按钮行为监听 + 从按钮自身位置（锚点）弹出 + 点击空白区域可取消
  private lazy var simpleAlert: UIAlertController = {
      UIAlertController
          .makeActionSheet("操作", nil)
          .byAddDestructive("删除") { _ in
              print("delete")
          }
          .byAddCancel { _ in
              print("Cancel tapped")
          }
          .byPresent(self, anchor: .view(sender, sender.bounds)) // 指定锚点
  }()
  ```

### <span id="jobs-toc-heading-138" data-jobs-toc="v2">31、调用系统设备（内部有鉴权@需配置[**`Info.plist`**](#Info.plist) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-139" data-jobs-toc="v2">31.1、调用iOS系统相机@照相 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
#if targetEnvironment(simulator)
  showToast("模拟器无法使用相机"); return
  #else
  guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
      showToast("此设备不支持相机"); return
  }
  pickFromCamera(allowsEditing: false) { [weak self] img in
      guard let self else { return }
      showToast("已拍照 1 张")
      self.showCameraImage(img)
  }
#endif
```

#### <span id="jobs-toc-heading-140" data-jobs-toc="v2">31.2、调用iOS系统相机@录像 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
#if targetEnvironment(simulator)
showToast("模拟器无法录制视频"); return
#else
MediaPickerService.recordVideo(from: self, maxDuration: 30, quality: .typeHigh) { [weak self] url in
    guard let self else { return }
    showToast("已录制 1 段视频")
    self.showCameraVideo(url)
}
#endif
```

#### <span id="jobs-toc-heading-141" data-jobs-toc="v2">31.3、调用iOS系统相册@选照片 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
/// maxSelection:最大可选
pickFromPhotoLibrary(maxSelection: imageMaxSelection, imagesOnly: true) { [weak self] imgs in
    guard let self else { return }
    showToast(imgs.isEmpty ? "未选择图片" : "已选择 \(imgs.count) 张")
    self.showAlbumImages(imgs)
}
```

#### <span id="jobs-toc-heading-142" data-jobs-toc="v2">31.4、调用iOS系统相册@选视频 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
/// maxSelection:最大可选
pickVideosFromLibrary(maxSelection: 1) { [weak self] urls in
    guard let self, let u = urls.first else { return }
    showToast("已选择 1 个视频")
    self.showCameraVideo(u)
}
```

### <span id="jobs-toc-heading-143" data-jobs-toc="v2">32、[📖](https://sdwebimage.github.io/documentation/sdwebimage/) [**`SDWebImage`**](https://github.com/SDWebImage/SDWebImage) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-144" data-jobs-toc="v2">32.1、`SDAnimatedImage` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **SDAnimatedImage 是 [`SDWebImage`](https://github.com/SDWebImage/SDWebImage) 提供的“可播放的动态图像对象”**（继承自 `UIImage`），搭配 **`SDAnimatedImageView`** 来播放。它解决了 `UIImage.animatedImage…` 一次性把所有帧解码进内存、容易内存暴涨/掉帧的问题
  
  * **按需解码**：不是把 **GIF**/**APNG**/**WebP** 全部帧一次性放进内存，而是“边播边解码 + 帧缓存策略”，显著降低峰值内存
  * **多格式动画**：不仅是 **GIF**，还支持 **APNG**、**WebP**、**HEIC**/**HEIF**、**AVIF** 等（通过对应 coder 插件）
  * **可控缓存**：有最大缓冲区、帧复用等策略，平衡 **CPU 解码** 🆚 **内存占用**
  * **即插即用**：API 形态跟 `UIImage` 相近；只要把 `SDAnimatedImage` 赋给 `SDAnimatedImageView.image` 就能平滑播放
  * **更顺滑**：基于 `CADisplayLink` 的驱动，按每帧的真实 duration 播放，不容易掉帧或节奏不对
  
* 和系统 `UIImage.animatedImage…` 的差异

  | 点       | `UIImage.animatedImage` | `SDAnimatedImage`                                     |
  | -------- | ----------------------- | ----------------------------------------------------- |
  | 解码策略 | 预解所有帧              | 按需解码 + 帧缓存                                     |
  | 内存峰值 | 高（帧数×分辨率×通道）  | 低很多                                                |
  | 支持格式 | 主要 **GIF**            | **GIF**/**APNG**/**WebP**/**HEIC**/**AVIF**（配插件） |
  | 播放视图 | `UIImageView`           | `SDAnimatedImageView`（更顺滑、控件化）               |

* 使用方式

  * 基本用法

    ```swift
    import SDWebImage
    import SDWebImageWebPCoder // 如果需要 WebP 动画
    
    // 1) 可选：注册额外的 coder（一次性）
    SDImageCodersManager.shared.addCoder(SDImageWebPCoder.shared)
    
    // 2) 构造动态图像对象
    let data: Data = /* 来自网络或本地 */
    let animated = SDAnimatedImage(data: data)   // 也可 SDAnimatedImage(named: "xxx.gif")
    
    // 3) 用 SDAnimatedImageView 播放
    let imageView = SDAnimatedImageView(frame: .zero)
    imageView.contentMode = .scaleAspectFit
    imageView.image = animated                   // 关键：不是 UIImageView
    imageView.startAnimating()                   // 可省略：设置 image 后会自动播放
    
    // 常见控制
    // imageView.stopAnimating()
    // imageView.animationRepeatCount = 0 // 0 = 无限循环（和 UIImageView 一致）
    ```

  * 从 URL 加载（最常见）

    ```swift
    let iv = SDAnimatedImageView()
    iv.sd_setImage(with: URL(string: "https://example.com/a.webp")) // 自动识别动图并按需解码
    ```

* 特别注意

  * **一定用 `SDAnimatedImageView`** 来播 `SDAnimatedImage`，不要用系统 `UIImageView`。
  * 需要 **WebP**/**AVIF** 等，**别忘装对应 coder 插件并注册**。
  * 超大、超长动图仍会吃 CPU，必要时**限制尺寸/帧率或懒加载**。

### <span id="jobs-toc-heading-145" data-jobs-toc="v2">33、悬浮视图 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Demo 根列表左下角显示“按”的悬浮按钮，短按会保留原有声音反馈，并使用滚动 DSL 在列表顶部与尾部之间动画切换；首次短按前往尾部，长按手写动画保持不变。

首页时间浮控使用 `#1565C0` 深蓝与白字（对比约5.746），按当前语言标题与等宽 `HH:mm:ss` 的真实字体测量，基准18pt粗体随系统字号，两侧各16pt、上下各10pt留白。宽度由内容决定并受当前安全区约束；窄屏或大字换行增高，不再使用166pt固定宽度或缩字。每秒只更新秒值，语言／字号／旋转引起尺寸变化时保留原吸附边并重新约束位置；仅首次真实布局把初始点放在导航下，浮钟位于导航上方。短按进入标题居中的世界时钟。原地长按 0.45 秒后松手直接隐藏并暂停计时，可从「设置 → 悬浮时间」重新开启。长按后移出 8 pt 即可拖动，松手吸边，拖回起点或手势取消都不会隐藏。

首页“功能实验室”保留项目来源副标题；短按时间浮控 push 世界时钟，不增Demo条目或最近记录。世界页当前本地独立置顶，世界按当前有效UTC偏移各选1个城市代表，包含半小时、45分钟与UTC−12…+14；巴黎／纽约优先，日期、星期、秒值和夏令时由系统时区计算。原生“12小时制”开关默认关闭，切换后全部行立即刷新并记忆选择，AM／PM明确大写；只影响世界页，首页仍24h。页面可见且App前台时每秒刷新，离开或后台暂停，时区及显著时间变化重算；复用JobsSwiftTimerMgr及全局语言／主题。当前时区使用顶部独立圆角强调卡片，大号时间随系统字号，城市／IANA／UTC偏移与日期星期完整保留；制式开关左标题随当前值显示“24小时制”或“12小时制”，默认24小时，开启明确AM／PM。

设置中的“返回首页时收缩分组”默认开启并保存在UserDefaults；仅具体Demo返回首页时收缩，关闭后优先保留原展开与滚动位置，不被旧“回顶部并刷新”清空。设置／搜索／世界时钟返回不触发收缩，手动展开收缩仍可用。开屏实际呈现期间浮钟隐藏并停止接收触摸，真实结束且首页可交互后恢复，原全屏拖动范围不变。首页时间Timer按每首页实例唯一标识注册，避免开屏暂停或销毁干扰另一首页。

```swift
UIView().bySuspend { cfg in
    cfg
        .byContainer(view)
        .byFallbackSize(CGSize(width: 88, height: 44))
        .byDocking(.nearestEdge)
        .byInsets(UIEdgeInsets(top: 20, left: 16, bottom: 34, right: 16))
        .byHapticOnDock(true)
}

/// 或

UIView().suspend(
    .default
        .byContainer(view)
        .byFallbackSize(CGSize(width: 88, height: 44))
        .byDocking(.nearestEdge)
        .byInsets(UIEdgeInsets(top: 20, left: 16, bottom: 34, right: 16))
        .byHapticOnDock(true)
)
```

### <span id="jobs-toc-heading-146" data-jobs-toc="v2">34、旋转视图 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
btn.onTap { [weak self] btn in
			 guard let _ = self else { return }
       btn.playTapBounce(haptic: .light)  // 👈 临时放大→回弹（不注册任何手势/事件）
       if btn.jobs_isSpinning {
           // 暂停旋转
           btn.bySpinPause()
           // 暂停计时（保留已累计秒，不重置）
           btn.timer?.pause()        // ✅ 推荐：你的统一内核挂在 button.timer 上
           // 如果你有封装方法，则用：btn.pauseTimer()
           JobsToast.show(
               text: "已暂停旋转 & 计时",
               config: .init().byBackgroundColor(.systemGreen.withAlphaComponent(0.9)).byCornerRadius(12)
           )
       } else {
           // 恢复旋转
           btn.bySpinStart()
           // 恢复计时（从暂停处继续累加）
           btn.timer?.resume()       // ✅ 推荐
           // 如果你有封装方法，则用：btn.resumeTimer()
           JobsToast.show(
               text: "继续旋转 & 计时",
               config: .init().byBackgroundColor(.systemGreen.withAlphaComponent(0.9)).byCornerRadius(12)
           )
       }
}
```

### <span id="jobs-toc-heading-147" data-jobs-toc="v2">35、角标提示@右上角提示文案 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 展示

  * 右上角自定义文字

    ```swift
    UIView().byCornerBadgeText("NEW") { cfg in
                cfg.byOffset(.init(horizontal: -6, vertical: 6))
                    .byInset(.init(top: 2, left: 6, bottom: 2, right: 6))
                    .byBackgroundColor(.systemRed)
                    .byFont(.systemFont(ofSize: 11, weight: .bold))
                    .byShadow(color: UIColor.black.withAlphaComponent(0.25),
                              radius: 2,
                              opacity: 0.6,
                              offset: .init(width: 0, height: 1))
            }
    ```

  * 右上角小红点

    ```swift
    UIView().byCornerDot(diameter: 10, offset: .init(horizontal: -4, vertical: 4))// 红点
    ```

* 关闭

  ```swift
  UIButton(type: .system)
      /// 事件触发@点按
      .onTap { [weak self] sender in
          guard let self else { return }
          sender.isSelected.toggle()
          if sender.isSelected {
              sender.byCornerDot(diameter: 10, offset: .init(horizontal: -4, vertical: 4))
          } else {
              sender.removeCornerBadge()
          }
          JobsToast.show(
              text: "优惠@点按事件",
              config: JobsToast.Config()
                  .byBackgroundColor(.systemGreen.withAlphaComponent(0.9))
                  .byCornerRadius(12)
          )
      }
  ```

### <span id="jobs-toc-heading-148" data-jobs-toc="v2">36、条件编译 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-149" data-jobs-toc="v2">36.1、`DEBUG` 模式下才允许做的事 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 定义

  ```swift
  // MARK: - DEBUG 模式下才允许做的事
  @inline(__always)
  func debugOnly(_ work: @escaping @MainActor () -> Void) {
      #if DEBUG
      Task { @MainActor in work() }
      #endif
  }
  ```

* 使用

  ```swift
  debugOnly {  // 仅 Debug 执行
      JobsToast.show(
          text: "当前控制器销毁成功",
          config: JobsToast.Config()
              .byBackgroundColor(.systemGreen.withAlphaComponent(0.9))
              .byCornerRadius(12)
      )
  }
  ```

#### <span id="jobs-toc-heading-150" data-jobs-toc="v2">36.2、代码启用（当引入某第三方后）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
#if canImport(Kingfisher)
import UIKit
import Kingfisher
import ObjectiveC.runtime
/// TODO
#endif
```

### <span id="jobs-toc-heading-151" data-jobs-toc="v2">37、💼 <font color=green id=bundle>**Bundle**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 打印当前**Bundle**的路径

  ```swift
  print("Bundle:", Bundle.main.bundlePath)
  ```

* 查找当前的**Bundle**包里面是否存在后缀名为**html**的文件

  ```swift
  let all = Bundle.main.urls(forResourcesWithExtension: "html", subdirectory: nil) ?? []
  print("SomeThing in bundle:", all.map { $0.lastPathComponent })
  ```

### <span id="jobs-toc-heading-152" data-jobs-toc="v2">38、返回到上一页 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* [**定义在控制器层的返回功能**](#关闭页面@实现逻辑)

  ```swift
  closeByResult("")
  ```

### <span id="jobs-toc-heading-153" data-jobs-toc="v2">39、给控制器带上导航控制器 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else {
            return
        }
        window = UIWindow.jobsMake(
            scene: windowScene,
            root: RootListPreferences.makeAppRootViewController()
        )
    }
}
```

#### <span id="jobs-toc-heading-154" data-jobs-toc="v2">39.1、SceneDelegate 多场景与窗口会话 Demo <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 根列表“系统能力与硬件通信”提供独立入口 `JobsSceneDelegateDemoVC`，不是静态说明页：
  * 新建 Scene 窗口，并通过 `NSUserActivity` 直接路由到 Demo
  * 激活已有 Scene、关闭当前 Scene、请求刷新 `UISceneSession`
  * 展示 `supportsMultipleScenes`、`connectedScenes`、`openSessions`、会话 ID、角色和激活状态
  * 用每个 Scene 独立计数验证状态隔离，并由 `stateRestorationActivity(for:)` 恢复
  * 实时记录连接、前后台、活跃、失活、断开等 Scene 生命周期事件
* 进程级启动能力仍由 `AppDelegate` 管理；每个窗口的 `UIWindow` 和 UI 生命周期归自己的 `SceneDelegate`。
* `JobsSceneCoordinator` 只按 `UISceneSession.persistentIdentifier` 管理 Demo 状态，不缓存全局 `SceneDelegate` 指针，也不通过 `connectedScenes.first` 猜测当前窗口。
* `NSUserActivity` 使用 `NSUserActivity.make(activityType:configure:)` 完成带参创建，并在 closure 内继续 `byTitle`、`byUserInfo`、handoff / prediction 等实例 DSL；`DateFormatter` 使用 `DateFormatter.make(configure:)`，调用方不直接写系统构造器。
* `UIApplicationSupportsMultipleScenes` 只是声明；运行时还要以 `UIApplication.shared.supportsMultipleScenes` 为准。建议在支持多窗口的 iPad 环境验证完整流程。
* 场景操作按钮始终保留点击能力；当前设备不支持多窗口、没有可激活的其它 Scene、只剩最后一个 Scene，或页面尚未绑定当前 Scene 时，会立即通过 Toast 说明原因，不再静默禁用。
* 深入研究入口：[Supporting multiple windows on iPad](https://developer.apple.com/documentation/uikit/supporting-multiple-windows-on-ipad)、[Managing your app's life cycle](https://developer.apple.com/documentation/uikit/managing-your-app-s-life-cycle)、[UISceneSession](https://developer.apple.com/documentation/uikit/uiscenesession)。

#### <span id="jobs-toc-heading-155" data-jobs-toc="v2">39.2、[**Xcode**](https://developer.apple.com/xcode) 27 / iOS 27 SDK 生命周期配置 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 宿主使用纯代码窗口：`Info.plist` 的 `UIApplicationSceneManifest` 是唯一场景配置源，指定 `UIWindowScene` 和 `$(PRODUCT_MODULE_NAME).SceneDelegate`；不再声明 `UISceneStoryboardFile`，避免系统先加载 `Main.storyboard` 后又手动创建窗口。`UIApplicationSupportsMultipleScenes` 继续为 `true`，迁移不要求关闭多窗口。
* `AppDelegate` 保留进程初始化、会话丢弃和终止处理；前台 / 后台行为进入 `SceneDelegate`。每个 Scene 使用回调传入的 `UIWindowScene` 创建自己的 Window，断开时释放 Window；崩溃诊断在 `willEnterForeground` 即标记运行，覆盖通知授权框导致的前台 inactive 阶段，只在其它窗口均不处于前台时记录后台安全点。
* 现有 Scene Demo 的 `NSUserActivity` 同时覆盖冷连接、热继续活动和状态恢复。宿主当前没有注册 URL scheme 或原生深链业务；`openURLContexts` 与快捷操作回调只转发给已有 Flutter 插件，不能据此宣称原生深链已实现。
* 内嵌 [**Flutter**](https://flutter.dev/) 使用 `FlutterSceneLifeCycleProvider`：每个 Scene 独立持有 `FlutterPluginSceneLifeCycleDelegate`，转发连接、前后台、URL、活动和快捷操作。转发器保留连接参数，Flutter 页面进入该 Scene 后自动关联引擎并补发连接信息；共享预热引擎不手工注册到所有 Scene。需要 Flutter 3.38 或更高版本；原生多窗口不代表 Flutter 已完整支持并发多场景。参考 [Flutter UIScene adoption](https://docs.flutter.dev/release/breaking-changes/uiscenedelegate)。
* 第三方 `LiveChat.windowScene` 仍是单一窗口入口，宿主在 Scene 激活时更新，断开时清理相同引用；未修改外援源码，也不将其视为完整多窗口聊天能力。
* 验证时检查最终 `.app/Info.plist` 的 manifest 和展开后的代理类名，再验证冷启动、前后台、iPad 多窗口独立计数、活动恢复与 Flutter 页面。模拟器可验证原生启动；Flutter 插件、推送和真机跳转仍需各自业务路径验收。

### <span id="jobs-toc-heading-156" data-jobs-toc="v2">40、**`NavigationBar`**的显隐控制 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-157" data-jobs-toc="v2">40.1、对系统的导航栏 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 官方姿势

  ```swift
  override func viewWillAppear(_ animated: Bool) {
      super.viewWillAppear(animated)
      navigationController?.setNavigationBarHidden(true, animated: animated)
  }
  
  override func viewWillDisappear(_ animated: Bool) {
      super.viewWillDisappear(animated)
      navigationController?.setNavigationBarHidden(false, animated: animated)
  }
  ```

* 进入本页隐藏；离开自动还原

  ```swift
  override func viewDidLoad() {
      super.viewDidLoad()
      byNavBarHiddenLifecycle(true)   // 进入本页隐藏；离开自动还原
  }
  ```

* 随时随地显隐

  ```
  override func viewDidLoad() {
      super.viewDidLoad()
      self.byNavBarHidden(true)
  }
  ```

#### <span id="jobs-toc-heading-158" data-jobs-toc="v2">40.2、对[**`GKNavigationBarSwift`**]( https://github.com/QuintGao/GKNavigationBarSwift) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
override func viewWillAppear(_ animated: Bool) {
    super.viewWillAppear(animated)
    byGKNavBarHidden(true)          // 彻底隐藏
    // 或：byGKNavTransparent(true)  // 透明沉浸式
}

override func viewWillDisappear(_ animated: Bool) {
    super.viewWillDisappear(animated)
    byGKNavBarHidden(false)         // 还原
    // 或：byGKNavTransparent(false)
}
```

### <span id="jobs-toc-heading-159" data-jobs-toc="v2">41、修改状态栏颜色@当前控制器页面 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 修改**Info.plist**

  ```xml
  <!--  默认 UIViewControllerBasedStatusBarAppearance 就是 YES  -->
  <key>UIViewControllerBasedStatusBarAppearance</key>
  <true/>
  ```

* **`UIViewController`**

  ```swift
  override func viewDidLoad() {
      super.viewDidLoad()
      view.backgroundColor = .systemBackground
  }
  
  override func viewWillAppear(_ animated: Bool) {
      super.viewWillAppear(animated)
      overrideUserInterfaceStyle = .dark
      setNeedsStatusBarAppearanceUpdate()
  }
  
  override var preferredStatusBarStyle: UIStatusBarStyle {
      // 深色外观时，常用白字
      .lightContent   // 浅色外观用 .darkContent
  }
  ```

### <span id="jobs-toc-heading-160" data-jobs-toc="v2">42、动画 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **`UIView`**点击放大动画

  ```swift
  btn.playTapBounce(haptic: .light)  // 👈 临时放大→回弹（不注册任何手势/事件）
  ```

* **`UIView`**旋转动画

  * 开始旋转（基于 CALayer，不改 view.transform；与点击放大可叠加）
    
    ```swift
    btn.bySpinStart()
    ```
    
  * 暂停旋转（保持当前角度）

    ```swift
    btn.bySpinPause()
    ```

  * 恢复旋转（从暂停角度继续）

    ```swift
    btn.bySpinResume()
    ```

  * 停止并移除旋转动画

    ```swift
    btn.bySpinStop()
    ```

### <span id="jobs-toc-heading-161" data-jobs-toc="v2">43、多语言国际化 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-162" data-jobs-toc="v2">43.1、对`info.plist`文件里面用到的字符串进行多语言国际化的处理 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 只能靠 **`InfoPlist.strings` 做多语言**，不能用 `NSLocalizedString` 那一套在运行时切。

* 新建语言映射文件`InfoPlist.strings`

  <table style="width:100%; table-layout:fixed;">
    <tr>
      <td><img src="./assets/image-20251117141745486.png" style="width:110%; height:auto;"></td>
      <td><img src="./assets/image-20251117141820620.png" style="width:50%; height:auto;"></td>
    </tr>
  </table>

  * `InfoPlist.strings (English)`

    ```
    /* 
     InfoPlist.strings (English)
      JobsSwiftBaseConfigDemo
    
      Created by Jobs on 11/17/25.
      
    */
    
    /* ====== Camera / Microphone / Photo Library ====== */
    "NSCameraUsageDescription" = "This app requires access to the camera to take photos and record videos.";
    "NSMicrophoneUsageDescription" = "This app requires access to the microphone to record audio and videos.";
    "NSPhotoLibraryUsageDescription" = "This app requires access to your photo library to select and read your photos and videos.";
    "NSPhotoLibraryAddUsageDescription" = "This app requires permission to save photos and videos to your photo library.";
    
    /* ====== Location (When In Use / Always / Temporary Precise) ====== */
    "NSLocationWhenInUseUsageDescription" = "To provide location-based services, this app needs access to your location while you are using it.";
    "NSLocationAlwaysAndWhenInUseUsageDescription" = "To support continuous location features (navigation, geofencing, etc.), this app needs access to your location in the foreground and background.";
    "NSLocationAlwaysUsageDescription" = "This app needs access to your location in the foreground and background to provide full location services.";
    
    /* iOS 14+ temporary precise location reasons */
    "NavigationPrecise" = "Used for precise navigation and route planning.";
    "NearbySearch" = "Used to find nearby services and devices.";
    "ARAnchors" = "Used for precise positioning and anchors in augmented reality experiences.";
    
    /* ====== Bluetooth ====== */
    "NSBluetoothAlwaysUsageDescription" = "This app needs Bluetooth access to connect to and manage nearby devices.";
    "NSBluetoothPeripheralUsageDescription" = "This app needs Bluetooth access to discover, connect to, and communicate with nearby devices.";
    
    /* ====== Contacts / Calendars / Reminders ====== */
    "NSContactsUsageDescription" = "This app needs access to your contacts to select people or autofill their information.";
    
    "NSCalendarsUsageDescription" = "This app needs access to your calendars to read and write your events.";
    "NSCalendarsFullAccessUsageDescription" = "This app needs full access to your calendars to read, create, and edit your events.";
    "NSCalendarsWriteOnlyAccessUsageDescription" = "This app needs permission to add events to your calendars (write-only, without reading existing events).";
    
    "NSRemindersUsageDescription" = "This app needs access to your reminders to read and create tasks.";
    "NSRemindersFullAccessUsageDescription" = "This app needs full access to your reminders to read, create, and edit tasks.";
    "NSRemindersWriteOnlyAccessUsageDescription" = "This app needs permission to add tasks to your reminders (write-only, without reading existing tasks).";
    
    /* ====== Health / Motion & Fitness ====== */
    "NSHealthShareUsageDescription" = "This app needs to read your health data to provide health-related features and analysis.";
    "NSHealthUpdateUsageDescription" = "This app needs to write health data to log your activities and vital signs.";
    "NSHealthClinicalHealthRecordsShareUsageDescription" = "This app needs to read your clinical health records to provide related services and suggestions.";
    "NSMotionUsageDescription" = "This app needs access to motion and fitness data (accelerometer, step count, etc.) to track and analyze your activity.";
    
    /* ====== Speech / Siri / Face ID ====== */
    "NSSpeechRecognitionUsageDescription" = "This app needs speech recognition to convert your voice into text.";
    "NSSiriUsageDescription" = "This app uses Siri to perform voice commands and shortcuts.";
    "NSFaceIDUsageDescription" = "This app uses Face ID to quickly and securely verify your identity.";
    
    /* ====== HomeKit / Local Network / Bonjour ====== */
    "NSHomeKitUsageDescription" = "This app needs access to your home data to control and manage your HomeKit devices.";
    "NSLocalNetworkUsageDescription" = "This app needs access to your local network to discover and connect to devices or services on your LAN.";
    
    /* ====== NFC ====== */
    "NFCReaderUsageDescription" = "This app needs to use NFC to read and interact with supported nearby tags and devices.";
    
    /* ====== Apple Music / Media Library ====== */
    "NSAppleMusicUsageDescription" = "This app needs access to your media library to read and play your music.";
    
    /* ====== App Tracking Transparency (ATT) ====== */
    "NSUserTrackingUsageDescription" = "To provide more personalized content and ads, this app requests permission to track your activity; your privacy will not be misused.";
    
    /* ====== Nearby Interaction ====== */
    "NSNearbyInteractionUsageDescription" = "This app needs Nearby Interaction to enable ultra-short-range positioning and device interactions.";
    
    /* ====== TV Provider (Video Subscriber Account) ====== */
    "NSVideoSubscriberAccountUsageDescription" = "This app needs access to your TV provider account to verify your subscription and play content.";
    
    /* ====== Critical Alerts ====== */
    "NSCriticalAlertsUsageDescription" = "This app needs to send critical alerts so important events can be notified even in Silent or Do Not Disturb mode.";
    
    /* ====== Focus Status ====== */
    "NSFocusStatusUsageDescription" = "This app needs to read your Focus status so it can send notifications and messages at appropriate times.";
    
    /* ====== Exposure Notification ====== */
    "NSExposureNotificationUsageDescription" = "This app needs Exposure Notifications to alert you to possible contact risks (enabled only where authorized).";
    ```

  * `InfoPlist.strings (Chinese, Simplified)`

    ```
    /* 
     InfoPlist.strings (Chinese, Simplified)
      JobsSwiftBaseConfigDemo
    
      Created by Jobs on 11/17/25.
      
    */
    
    /* ====== 相机 / 麦克风 / 相册 ====== */
    "NSCameraUsageDescription" = "需要访问相机用于拍摄照片或视频。";
    "NSMicrophoneUsageDescription" = "需要访问麦克风用于录音或视频录制。";
    "NSPhotoLibraryUsageDescription" = "需要访问相册以选择和读取您的照片与视频。";
    "NSPhotoLibraryAddUsageDescription" = "需要写入相册以保存您拍摄或编辑的图片/视频。";
    
    /* ====== 定位（使用期间 / 始终 / 临时精确） ====== */
    "NSLocationWhenInUseUsageDescription" = "为提供与位置相关的服务，需要在您使用 App 期间访问位置信息。";
    "NSLocationAlwaysAndWhenInUseUsageDescription" = "为实现持续定位（导航/地理围栏等），需要在前台与后台访问位置信息。";
    "NSLocationAlwaysUsageDescription" = "需要在前台与后台访问位置信息以提供完整定位服务。";
    
    /* iOS 14+ 临时“精确定位”用途声明 */
    "NavigationPrecise" = "用于精确导航与路线规划。";
    "NearbySearch" = "用于查找附近的服务与设备。";
    "ARAnchors" = "用于增强现实场景的精确定位与锚点。";
    
    /* ====== 蓝牙（旧/新） ====== */
    "NSBluetoothAlwaysUsageDescription" = "需要使用蓝牙以连接或管理附近的设备。";
    "NSBluetoothPeripheralUsageDescription" = "需要使用蓝牙以发现、连接或与周边设备通信。";
    
    /* ====== 通讯录 / 日历 / 提醒事项 ====== */
    "NSContactsUsageDescription" = "需要访问通讯录以选择联系人或自动填充信息。";
    
    "NSCalendarsUsageDescription" = "需要访问日历以读取或写入您的日程。";
    "NSCalendarsFullAccessUsageDescription" = "需要完整访问您的日历以读取、创建与修改日程。";
    "NSCalendarsWriteOnlyAccessUsageDescription" = "需要向您的日历添加事件（仅写入，不读取已有事件）。";
    
    "NSRemindersUsageDescription" = "需要访问提醒事项以读取或创建待办。";
    "NSRemindersFullAccessUsageDescription" = "需要完整访问提醒事项以读取、创建与修改待办。";
    "NSRemindersWriteOnlyAccessUsageDescription" = "需要向提醒事项添加待办（仅写入，不读取已有待办）。";
    
    /* ====== 健康 / 运动与健身 ====== */
    "NSHealthShareUsageDescription" = "需要读取健康数据以提供健康相关功能与分析。";
    "NSHealthUpdateUsageDescription" = "需要写入健康数据以记录您的运动或体征。";
    "NSHealthClinicalHealthRecordsShareUsageDescription" = "需要读取您的临床健康记录以提供相关服务与建议。";
    "NSMotionUsageDescription" = "需要访问运动与健身数据（加速度计/步数）以统计与分析活动。";
    
    /* ====== 语音 / Siri / Face ID ====== */
    "NSSpeechRecognitionUsageDescription" = "需要进行语音识别以将您的语音转换为文本。";
    "NSSiriUsageDescription" = "需要使用 Siri 以执行语音指令或快捷操作。";
    "NSFaceIDUsageDescription" = "需要使用 Face ID 以快速完成安全验证。";
    
    /* ====== 家庭(HomeKit) / 本地网络 / Bonjour ====== */
    "NSHomeKitUsageDescription" = "需要访问家庭数据以控制或管理您的家庭设备。";
    "NSLocalNetworkUsageDescription" = "需要访问本地网络以发现和连接局域网中的设备或服务。";
    
    /* ====== NFC ====== */
    "NFCReaderUsageDescription" = "需要使用 NFC 以读取或交互支持的近场标签/设备。";
    
    /* ====== Apple Music / 媒体库 ====== */
    "NSAppleMusicUsageDescription" = "需要访问您的媒体库以读取或播放音乐。";
    
    /* ====== 广告跟踪（ATT） ====== */
    "NSUserTrackingUsageDescription" = "为提供更个性化的内容与广告体验，需要请求跟踪权限；我们不会滥用您的隐私。";
    
    /* ====== Nearby Interaction（U1/超宽带） ====== */
    "NSNearbyInteractionUsageDescription" = "需要使用近距离交互以实现超近距定位与设备交互。";
    
    /* ====== TV Provider（视频订阅账户） ====== */
    "NSVideoSubscriberAccountUsageDescription" = "需要访问您的电视供应商账户以验证订阅并播放内容。";
    
    /* ====== 关键提醒（Critical Alerts） ====== */
    "NSCriticalAlertsUsageDescription" = "需要发送关键提醒以在静音或勿扰模式下也能通知重要事件。";
    
    /* ====== 专注状态共享（Focus Status） ====== */
    "NSFocusStatusUsageDescription" = "需要读取您的专注状态以在合适的时机发送通知或消息。";
    
    /* ====== 暴露通知（Exposure Notification） ====== */
    "NSExposureNotificationUsageDescription" = "需要使用暴露通知以提醒可能的接触风险（仅在获得授权的地区与用途下启用）。";
    ```

* `Info.plist`

  ```xml
  <?xml version="1.0" encoding="UTF-8"?>
  <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
  <plist version="1.0">
  <dict>
  
      <key>UIApplicationSceneManifest</key>
      <dict>
          <key>UIApplicationSupportsMultipleScenes</key>
          <true/>
          <key>UISceneConfigurations</key>
          <dict>
              <key>UIWindowSceneSessionRoleApplication</key>
              <array>
                  <dict>
                      <key>UISceneConfigurationName</key>
                      <string>Default Configuration</string>
                      <key>UISceneClassName</key>
                      <string>UIWindowScene</string>
                      <key>UISceneDelegateClassName</key>
                      <string>$(PRODUCT_MODULE_NAME).SceneDelegate</string>
                  </dict>
              </array>
          </dict>
      </dict>
  
      <key>NSAppTransportSecurity</key>
      <dict>
        <!-- ATS 配置：仅放开 WebView 内容的任意加载，其他网络请求仍受 ATS 约束 -->
        <key>NSAllowsArbitraryLoadsInWebContent</key>
        <true/>
      </dict>
  
      <!-- 适配 iOS 16+ 的 UI 兼容开关，不是隐私权限 -->
      <key>UIDesignRequiresCompatibility</key>
      <true/>
  
      <!-- ====== 相机 / 麦克风 / 相册 ====== -->
  
      <!-- 相机权限：用于拍照、扫码、视频录制等需要调用摄像头的场景 -->
      <key>NSCameraUsageDescription</key>
      <string>NSCameraUsageDescription</string>
  
      <!-- 麦克风权限：用于录音、视频通话、语音消息等需要采集声音的场景 -->
      <key>NSMicrophoneUsageDescription</key>
      <string>NSMicrophoneUsageDescription</string>
  
      <!-- 相册读取权限：从系统相册中选择、读取照片或视频 -->
      <key>NSPhotoLibraryUsageDescription</key>
      <string>NSPhotoLibraryUsageDescription</string>
  
      <!-- 相册写入权限：将拍摄或编辑后的图片/视频保存到系统相册 -->
      <key>NSPhotoLibraryAddUsageDescription</key>
      <string>NSPhotoLibraryAddUsageDescription</string>
  
      <!-- ====== 定位（使用期间 / 始终 / 临时精确） ====== -->
  
      <!-- 仅“使用期间”定位：App 在前台使用时访问位置信息（常见导航、附近服务） -->
      <key>NSLocationWhenInUseUsageDescription</key>
      <string>NSLocationWhenInUseUsageDescription</string>
  
      <!-- 始终 + 使用期间定位：前台 + 后台都可访问位置信息（持续导航、地理围栏） -->
      <key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
      <string>NSLocationAlwaysAndWhenInUseUsageDescription</string>
  
      <!-- 旧系统兼容的“始终定位”描述，和上面的键配合使用 -->
      <key>NSLocationAlwaysUsageDescription</key>
      <string>NSLocationAlwaysUsageDescription</string>
  
      <!-- iOS 14+ 临时“精确定位”用途声明，需要详细说明每个用途场景 -->
  
      <!-- 精确导航：比如驾车/步行导航时需要高精度定位 -->
      <key>NSLocationTemporaryUsageDescriptionDictionary</key>
      <dict>
          <key>NavigationPrecise</key>
          <string>NavigationPrecise</string>
  
          <!-- 附近搜索：查找周边服务、设备、门店等 -->
          <key>NearbySearch</key>
          <string>NearbySearch</string>
  
          <!-- AR 锚点：在增强现实场景中进行精确定位和放置锚点 -->
          <key>ARAnchors</key>
          <string>ARAnchors</string>
      </dict>
  
      <!-- ====== 蓝牙（旧/新） ====== -->
  
      <!-- 始终蓝牙权限：App 在前台或后台都可与蓝牙设备交互 -->
      <key>NSBluetoothAlwaysUsageDescription</key>
      <string>NSBluetoothAlwaysUsageDescription</string>
  
      <!-- 旧键：蓝牙外设权限，用于发现/连接/通信附近的蓝牙设备 -->
      <key>NSBluetoothPeripheralUsageDescription</key>
      <string>NSBluetoothPeripheralUsageDescription</string>
  
      <!-- ====== 通讯录 / 日历 / 提醒事项 ====== -->
  
      <!-- 通讯录权限：读取联系人用于选择联系人、自动填充等 -->
      <key>NSContactsUsageDescription</key>
      <string>NSContactsUsageDescription</string>
  
      <!-- 日历基础权限：读取/写入日历事件（旧键，兼容性用途） -->
      <key>NSCalendarsUsageDescription</key>
      <string>NSCalendarsUsageDescription</string>
  
      <!-- iOS 17+ 日历“完全访问”：可读、可写、可修改所有日历事件 -->
      <key>NSCalendarsFullAccessUsageDescription</key>
      <string>NSCalendarsFullAccessUsageDescription</string>
  
      <!-- iOS 17+ 日历“仅写入”：只能往日历里添加事件，不能读取已有事件 -->
      <key>NSCalendarsWriteOnlyAccessUsageDescription</key>
      <string>NSCalendarsWriteOnlyAccessUsageDescription</string>
  
      <!-- 提醒事项基础权限：读取/创建提醒（旧键，兼容性用途） -->
      <key>NSRemindersUsageDescription</key>
      <string>NSRemindersUsageDescription</string>
  
      <!-- iOS 17+ 提醒事项“完全访问”：读、写、改所有待办/提醒 -->
      <key>NSRemindersFullAccessUsageDescription</key>
      <string>NSRemindersFullAccessUsageDescription</string>
  
      <!-- iOS 17+ 提醒事项“仅写入”：只能添加新的待办，不读取已有记录 -->
      <key>NSRemindersWriteOnlyAccessUsageDescription</key>
      <string>NSRemindersWriteOnlyAccessUsageDescription</string>
  
      <!-- ====== 健康 / 运动与健身（HealthKit） ====== -->
  
      <!-- 健康数据读取权限：从 HealthKit 读取健康/体征/运动数据 -->
      <key>NSHealthShareUsageDescription</key>
      <string>NSHealthShareUsageDescription</string>
  
      <!-- 健康数据写入权限：向 HealthKit 写入运动记录、健康指标等 -->
      <key>NSHealthUpdateUsageDescription</key>
      <string>NSHealthUpdateUsageDescription</string>
  
      <!-- 临床健康档案读取：访问医院/诊所等来源的临床健康记录 -->
      <key>NSHealthClinicalHealthRecordsShareUsageDescription</key>
      <string>NSHealthClinicalHealthRecordsShareUsageDescription</string>
  
      <!-- 运动与健身权限：访问加速度计、步数等运动数据 -->
      <key>NSMotionUsageDescription</key>
      <string>NSMotionUsageDescription</string>
  
      <!-- ====== 语音 / Siri / Face ID ====== -->
  
      <!-- 语音识别权限：将语音实时转成文字（非录音本身） -->
      <key>NSSpeechRecognitionUsageDescription</key>
      <string>NSSpeechRecognitionUsageDescription</string>
  
      <!-- Siri 权限：使用 Siri 执行语音指令、快捷指令 -->
      <key>NSSiriUsageDescription</key>
      <string>NSSiriUsageDescription</string>
  
      <!-- Face ID 权限：用面容识别进行登录、支付或敏感操作验证 -->
      <key>NSFaceIDUsageDescription</key>
      <string>NSFaceIDUsageDescription</string>
  
      <!-- ====== 家庭(HomeKit) / 本地网络 / Bonjour ====== -->
  
      <!-- HomeKit 权限：控制和管理智能家居设备（灯、门锁等） -->
      <key>NSHomeKitUsageDescription</key>
      <string>NSHomeKitUsageDescription</string>
  
      <!-- 本地网络权限：在局域网中发现并连接其它设备或服务 -->
      <key>NSLocalNetworkUsageDescription</key>
      <string>NSLocalNetworkUsageDescription</string>
  
      <!-- Bonjour 服务列表：声明需要发现的局域网服务类型 -->
      <key>NSBonjourServices</key>
      <array>
          <!-- 按需添加你真实使用的服务类型；下面是示例 -->
          <string>_http._tcp.</string>
          <string>_airplay._tcp.</string>
          <string>_yourservice._tcp.</string>
      </array>
  
      <!-- ====== NFC ====== -->
  
      <!-- NFC 权限：读取 NFC 标签或与支持 NFC 的设备交互 -->
      <key>NFCReaderUsageDescription</key>
      <string>NFCReaderUsageDescription</string>
  
      <!-- ====== Apple Music / 媒体库 ====== -->
  
      <!-- 媒体库权限：访问系统音乐库，读取/播放音乐 -->
      <key>NSAppleMusicUsageDescription</key>
      <string>NSAppleMusicUsageDescription</string>
  
      <!-- ====== 广告跟踪（ATT） ====== -->
  
      <!-- App Tracking 权限：用于跨 App / 网站的广告归因与个性化推荐 -->
      <key>NSUserTrackingUsageDescription</key>
      <string>NSUserTrackingUsageDescription</string>
  
      <!-- ====== Nearby Interaction（U1/超宽带） ====== -->
  
      <!-- 近距离交互权限：利用 UWB/超宽带进行超近距离定位与设备协同 -->
      <key>NSNearbyInteractionUsageDescription</key>
      <string>NSNearbyInteractionUsageDescription</string>
  
      <!-- ====== TV Provider（视频订阅账户） ====== -->
  
      <!-- 电视供应商账户权限：验证用户订阅，用于播放付费频道/视频 -->
      <key>NSVideoSubscriberAccountUsageDescription</key>
      <string>NSVideoSubscriberAccountUsageDescription</string>
  
      <!-- ====== 关键提醒（Critical Alerts，需要特权能力） ====== -->
  
      <!-- 关键提醒权限：在静音/勿扰模式下仍可发出高优先级通知 -->
      <key>NSCriticalAlertsUsageDescription</key>
      <string>NSCriticalAlertsUsageDescription</string>
  
      <!-- ====== 专注状态共享（Focus Status） ====== -->
  
      <!-- 读取专注状态：根据当前专注模式调整通知/消息的发送时机 -->
      <key>NSFocusStatusUsageDescription</key>
      <string>NSFocusStatusUsageDescription</string>
  
      <!-- ====== 暴露通知（Exposure Notification，需要特权能力） ====== -->
  
      <!-- 暴露通知权限：用于疫情等场景下的接触风险提醒（需官方授权） -->
      <key>NSExposureNotificationUsageDescription</key>
      <string>NSExposureNotificationUsageDescription</string>
  
  </dict>
  </plist>
  ```

#### <span id="jobs-toc-heading-163" data-jobs-toc="v2">43.2、<font id=国际化>对全局普通的字符串进行多语言国际化的处理</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 新建语言映射文件`*.strings`
 ![image-20251101165105182](./assets/image-20251101165105182.png)

* `Localizable.strings (English)` **中文为键**

   ```
   "🔑 注册登录" = "🔑 Sign in / Register";
   ```

* `Localizable.strings (Chinese, Simplified)`

   ```
   "🔑 注册登录" = "🔑 注册登录";
   ```

* 启动配置
  
  ```swift
  func application(_ application: UIApplication, didFinishLaunchingWithOptions
                   launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
    
      // MARK: - 语言跟随系统
      LanguageManager.shared.followSystemLanguage()
    
      // MARK: - 语言切换成固定的
      Bundle.enableLanguageOverride()
      /// 先切语言（会更新 localizedBundle）
      LanguageManager.shared.switchTo("vi")
      /// 再把 Bundle.main 指到你的语言 bundle（让 storyboard/xib 也变）
      Bundle.setLanguageBundle(LanguageManager.shared.localizedBundle)
    
      print("✅ currentLanguageCode =", LanguageManager.shared.currentLanguageCode)
      print("✅ preferredLanguages =", Locale.preferredLanguages)
      print("✅ bundlePath =", Bundle.main.path(forResource: LanguageManager.shared.currentLanguageCode, ofType: "lproj") ?? "nil")
  }
  ```
  
* 使用方式，Api类[**Flutter**](https://flutter.dev)

   ```swift
   "🔑 注册登录".tr
   ```

* 说明

  * 切换语言的时候，是通过发通知来转换的
  * 对于已经赋值的UI控件，还是需要重新赋值。**`*.tr`**只是改变字符串

### <span id="jobs-toc-heading-164" data-jobs-toc="v2">44、PDF <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
import PDFKit // 系统API

private lazy var pdfView: PDFView = {
    PDFView()
        .byAutoScales(NO) // 交给我们手动控制
        .byDisplayMode(.singlePageContinuous)
        .byDisplayDirection(.vertical)
        .byBackgroundColor(.secondarySystemBackground)
        .byAddTo(view) { [unowned self] make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
            make.leading.trailing.equalTo(view.safeAreaLayoutGuide)
            make.bottom.equalTo(thumbnailView.snp.top)
        }
}()

private lazy var thumbnailView: PDFThumbnailView = { [unowned self] in
    PDFThumbnailView()
        .byLayoutMode(.horizontal)
        .byThumbnailSize(CGSize(width: 60, height: 80))
        .byBackgroundColor(.tertiarySystemBackground)
        .byContentInset(UIEdgeInsets(top: 6, left: 8, bottom: 6, right: 8))
        .byAddTo(view) { [unowned self] make in
            make.leading.trailing.equalTo(view.safeAreaLayoutGuide)
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
            make.height.equalTo(96)
        }
}()

thumbnailView.byPDFView(to: pdfView)

override func viewDidLayoutSubviews() {
    super.viewDidLayoutSubviews()
    pdfView.byFitScale(max: 4.0)
        .byFitNow(maxScale: 4.0)
}
/// 可选增强（避免旋转后又变样）：
override func viewWillTransition(to size: CGSize, with coordinator: UIViewControllerTransitionCoordinator) {
    super.viewWillTransition(to: size, with: coordinator)
    coordinator.animate(alongsideTransition: { _ in
        let fit = self.pdfView.scaleFactorForSizeToFit
        self.pdfView.minScaleFactor = fit
        self.pdfView.maxScaleFactor = max(fit, 4.0)
        self.pdfView.scaleFactor   = fit
    })
}
```

### <span id="jobs-toc-heading-165" data-jobs-toc="v2">45、软键盘退出 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
jobsDismissKeyboard()
```

### <span id="jobs-toc-heading-166" data-jobs-toc="v2">46、`UITableViewCell`  的数据配置体系（`UICollectionViewCell` 同理）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* Jobs 应用层配置 `UITableViewCell` 时使用“一镜到底”：`cell` 只作为链起点出现一次，标题、副标题、图片、`contentView` 和选择状态继续从 Cell 级 DSL 点出。

  ```swift
  return cell
      .byText("关闭".tr)
      .byTitleCor(JobsCor.systemBlue)
      .byTitleTextAlignment(.center)
      .byTitleFont(JobsFont.systemFont(ofSize: 16, weight: .semibold))
      .byDetailText(nil)
      .bySelectionStyle(.default)
      .byContentView { $0.byBackgroundColor(JobsCor.systemBackground) }
  ```

* 此协议用于 `UITableViewCell` 亦可用于`UICollectionViewCell` 

  ```swift
  // MARK: - 统一的「任意配置」协议
  public protocol JobsConfigCellProtocol: AnyObject {
      /// any 可以是任意类型（struct / enum / tuple / dict），
      /// 在具体 cell 里自己去解包。
      @discardableResult
      func byConfigure(_ any: Any?) -> Self
  }
  ```

* 通过一束**数据束**进行管理，除了能携带必要的配置信息以外，**还可以携带一些特定的数据（data: Any?）**

  ```swift
  // MARK: - 通用于 UITableViewCell 和 UICollectionViewCell 的模型组件
  public struct JobsCellConfig {
      public let title: String?
      public let detail: String?
      public let image: UIImage?
      public let data: Any?
  
      public init(title: String? = nil,
                  detail: String? = nil,
                  image: UIImage? = nil,
                  data: Any? = nil) {
          self.title = title
          self.detail = detail
          self.image = image
          self.data = data 
      }
  }
  ```

* 给所有的`UITableViewCell`添加此协议（**`JobsConfigCellProtocol`**）所赋予的方法（**`byConfigure`**）,以传递数据模型（**`JobsCellConfig`**）

  ```swift
  extension UITableViewCell: JobsConfigCellProtocol {
      @discardableResult
      @objc
      public func byConfigure(_ any: Any?) -> Self {
          // 如果不是给普通 value1 用的，直接忽略
          guard let cfg = any as? JobsCellConfig else { return self }
          if #available(iOS 14.0, *) {
              return byContentConfiguration { content in
                  // 你自己的 UIListContentConfiguration DSL 写法
                  content
                      .byText(cfg.title)
                      .bySecondaryText(cfg.detail)
                      .byImage(cfg.image)
              }
          } else {
              // 旧系统依赖 textLabel / detailTextLabel
              if let title = cfg.title {
                  textLabel?.byText(title)
              }
              if let detail = cfg.detail {
                  detailTextLabel?.byText(detail)
              }
              if let image = cfg.image {
                  imageView?.byImage(image)
              };return self
          }
      }
  }
  ```

* 在自定义的`UITableViewCell`里面进行自我解析

  ```swift
  final class AvatarCell: UITableViewCell {
  
      private lazy var avatarView: UIImageView = {
          UIImageView()
              .byContentMode(.scaleAspectFill)
              .byClipsToBounds(true)
              .byCornerRadius(22)
              .byBackgroundColor(.systemGray5)
              .byAddTo(contentView) { [unowned self] make in
                  make.size.equalTo(CGSize(width: 44, height: 44))
                  make.centerY.equalToSuperview()
                  // 预留 disclosureIndicator 的空间
                  make.trailing.equalToSuperview().inset(16)
              }
      }()
  
      override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
          super.init(style: .value1, reuseIdentifier: reuseIdentifier)
          bySelectionStyle(.none)
              .byAccessoryType(.disclosureIndicator)
  
          textLabel?.byFont(.systemFont(ofSize: 16)).byTextColor(.label)
          detailTextLabel?.byFont(.systemFont(ofSize: 14)).byTextColor(.secondaryLabel)
          avatarView.byVisible(YES)
      }
  
      required init?(coder: NSCoder) {
          fatalError("init(coder:) has not been implemented")
      }
  
      @discardableResult
      @objc
      override func byConfigure(_ any: Any?) -> Self {
          guard let cfg = any as? JobsCellConfig else { return self }
  
          // 头像行只关心 title + image，detail 直接忽略
          if let title = cfg.title {
              textLabel?.byText(title)
          }
          if let image = cfg.image {
              avatarView.byImage(image)
          }
          return self
      }
  }
  ```

### <span id="jobs-toc-heading-167" data-jobs-toc="v2">47、真机/模拟器区分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 只能按照**CPU**架构来进行区分，具体设备要在真机代码部分，再进行详细区分

* ```swift
  #if targetEnvironment(simulator) 
  /// 模拟器专用代码
  #else
  /// 真机（iPhone / iPad 设备）代码
  #endif
  ```

* ```swift
  #if os(iOS) && !targetEnvironment(simulator)
  // 只有 iOS 真机（iPhone / iPad）代码
  #endif
  
  #if !targetEnvironment(simulator)
  // 只有真机（iPhone / iPad）会编译到这里
  #endif
  ```

* ```swift
  #if targetEnvironment(simulator) 
  /// 模拟器专用代码
  #endif
    ```

### <span id="jobs-toc-heading-168" data-jobs-toc="v2">48、有序字典 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

iOS 的原生字典，在打印的时候不会按照键值对的添加先后顺序打印。此时需要用到[**OrderedDictionary**](https://github.com/apple/swift-collections#)

```ruby
pod 'swift-collections'                  # https://github.com/apple/swift-collections#       ❤️ 有序字典
```

```swift
/// https://github.com/apple/swift-collections#
/// 同一个类型，不同接入方式的 module 名不一样
#if canImport(Collections)
import Collections          // ✅ Pod 或 SPM 直接接 apple/swift-collections
#elseif canImport(OrderedCollections)
import OrderedCollections   // ✅ SPM 只接 OrderedCollections product 的情况
#endif
```

![image-20251118154055795](./assets/image-20251118154055795.png)

### <span id="jobs-toc-heading-169" data-jobs-toc="v2">49、[**安全取值**](#Subscript) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 安全取字符

  ```swift
  let s = "Jobs"
  print(s[1] as Any)   // Optional("o")
  print(s[10] as Any)  // nil
  ```

* 安全取数组

  ```swift
  let arr = [10, 20, 30]
  
  let a = arr[safe:1]              // Optional(20)
  let b = arr[safe:99]             // nil
  print(a as Any)   // Optional(20)
  print(b as Any)  // nil
  ```

* 安全取字典

  ```swift
  let dict = ["a": 1, "b": 2]
  
  let x = dict[safe: "a"]                 // Optional(1)
  let y = dict[safe: "zzz"]               // nil
  
  print(x as Any)   // Optional("o")
  print(y as Any)   // nil
  ```
  
* 安全取`UICollectionViewCell`

  ```swift
  let cell = collectionView[section: 0, item: 3]
  let cell1 = collectionView[section: 0, item: 300]
  print("")
  ```
  
* 安全取`UITableViewCell`

  ```swift
  let cell = tableView[section: 0, row: 3]
  let cell1 = tableView[section: 12, row: 3]
  print("")
  ```

### <span id="jobs-toc-heading-170" data-jobs-toc="v2">50、`UserDefaults.standard` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
public let UD = UserDefaults.standard

struct UserInfoModel: Codable {
    let id: Int
    let name: String
    let isVIP: Bool
}
```

#### <span id="jobs-toc-heading-171" data-jobs-toc="v2">50.1、存取对象 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **存对象**

  ```swift
  func udSave(){
      UD.save(UserInfoModel(id: 1001, name: "Jobs", isVIP: true), forKey: "kUserInfo")
  }
  ```

* **取对象**

  ```swift
  func udRead(){
      // 读取时指定类型
      if let loadedUser = UD.load(UserInfoModel.self, forKey: "kUserInfo") {
          print(loadedUser.id)     // 1001
          print(loadedUser.name)   // Jobs
          print(loadedUser.isVIP)  // true
      } else {
          print("还没有存过用户信息")
      }
  }
  ```

#### <span id="jobs-toc-heading-172" data-jobs-toc="v2">50.2、存取[**Swift**](https://developer.apple.com/swift/)的基本数据类型 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **存 Int**

  ```swift
  func udSaveAge() {
      let age = 18
      UD.save(age, forKey: "kUserAge")   // T = Int（Int: Codable）
  }
  ```

* **取 Int**

  ```swift
  func udReadAge() {
      let age: Int? = UD.load(Int.self, forKey: "kUserAge")
      if let age {
          print("当前年龄：\(age)")
      } else {
          print("还没有存过年龄")
      }
  }
  ```

### <span id="jobs-toc-heading-173" data-jobs-toc="v2">51、屏幕常亮 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
// MARK: - 屏幕常亮
public extension NSObject {
    /// 屏幕是否保持常亮
    var isScreenAlwaysOn: Bool {
        get { UIApplication.shared.isIdleTimerDisabled }
        set { UIApplication.shared.isIdleTimerDisabled = newValue }
    }
    /// 开启常亮
    func keepScreenOn() {
        UIApplication.shared.isIdleTimerDisabled = true
    }
    /// 关闭常亮
    func endScreenOn() {
        UIApplication.shared.isIdleTimerDisabled = false
    }
}
```

### <span id="jobs-toc-heading-174" data-jobs-toc="v2">52、（全局）协议传参（支持不定参数） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-175" data-jobs-toc="v2">52.1、正向传参数：<font size=5>**`byData`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **VC / View**

  ```swift
  /// 正向传入
  DemoDetailVC().byData("https://www.baidu.com")
  /// 获取（使用）
  private var input: Any?
  @discardableResult
  func byData(_ any: Any?) -> Self {
      input = any
      return self
  }
  ```

* **Cell**

  ```swift
  /// UITableViewDataSource
  func tableView(_ tableView: UITableView,
                 cellForRowAt indexPath: IndexPath) -> UITableViewCell {
      let row = sections[indexPath.section][indexPath.row]
  
      switch row {
      case .avatar:
          /// 用自定义的 AvatarCell 子类，在其子类中覆写byData
          return tableView.byDequeueReusableCell(
              withType: AvatarCell.self,
              for: indexPath
          ).byData(JobsCellConfig(title: row.title))
      default:
          /// 用系统默认的 UITableViewCell，在分类中统一处理数据
          return tableView.byDequeueReusableCell(withType: BaseTableViewCellByValue1.self, for: indexPath)
              .byTitleFont(.systemFont(ofSize: 16))
              .byDetailTitleFont((.systemFont(ofSize: 14)))
              .bySelectionStyle(.none)
              .byAccessoryType(.disclosureIndicator)
              .bySeparatorInset(.init(top: 0, left: 16, bottom: 0, right: 16))
              .byData(JobsCellConfig(title: row.title,detail:row.detail))
      }
  }
  ```

  ```swift
  /// 覆写 byData
  final class AvatarCell: UITableViewCell {
      @discardableResult
      /// 富文本的优先级比普通文本高。即，如果同时设置富文本和普通文本，优先展示富文本
      func byData(_ any: Any?) -> Self {
          guard let cfg = any as? JobsCellConfig else { return self }
          if let title = cfg.title {
              textLabel?.byJobsAttributedText(title)
          }
          if let detail = cfg.detail {
              detailTextLabel?.byJobsAttributedText(detail)
          }
          if let image = cfg.image {
              avatarView.byImage(image)
          };return self
      }
  }
  ```

  ```swift
  #if os(OSX)
  import AppKit
  #elseif os(iOS) || os(tvOS)
  import UIKit
  #endif
  @MainActor
  public extension ViewDataProtocol where Self: UITableViewCell {
      @discardableResult
      func byData(_ any: Any?) -> Self {
          guard let cfg = any as? JobsCellConfig else { return self }
          if #available(iOS 14.0, *) {
              return self
                  .byJobsText(cfg.title)
                  .bySecondaryJobsText(cfg.detail)
                  .byImage(cfg.image)
          } else {
              if let title = cfg.title { textLabel?.byJobsAttributedText(title) }
              if let detail = cfg.detail { detailTextLabel?.byJobsAttributedText(detail) }
              if let image = cfg.image { imageView?.byImage(image) }
              return self
          }
      }
  }
  ```

#### <span id="jobs-toc-heading-176" data-jobs-toc="v2">52.2、逆向传参数：<font size=5>**`sendResult`**</font> ➤ <font size=5>**`onResult`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
/// 逆向传入
sendResult("Jobs")
/// 获取（使用）
DemoDetailVC().onResult { name in
		print("回来了 \(name)")
}
```

### <span id="jobs-toc-heading-177" data-jobs-toc="v2">53、`JXSegmentedView` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **数据源**

  ```swift
  private var titleData: [String] {
      let data = ["体育".tr, "DB体育".tr, "游戏".tr, "直播".tr]
      guard GameStatusManager.isLoginThisPlatform() else { return data }
      return data.add("广场".tr)
  }
  
  private lazy var segmentedDataSource: JXSegmentedTitleImageDataSource = {
      JXSegmentedTitleImageDataSource()
          .byTitles(titleData)
          .byTitleColorGradientEnabled(YES)
          .byTitleNormalColor("#FFFFFF".cor)
          .byTitleSelectedColor("#C33E2D".cor)
          .byTitleNormalFont(.PingFangSC.Semibold(14.fz))
          .byTitleSelectedFont(.PingFangSC.Semibold(16.fz))
          .byTitleColorGradientEnabled(YES)
          .byTitleImageType(.leftImage)
          .byTitleImageSpacing(3.w)
          .byNormalImages([
              "B体育（未选择）白天",
              "DB（未选择）白天",
              "游戏（未选择）白天",
              "直播（未选择）白天",
              "广场（未选择）白天"])
          .bySelectedImages([
              "B体育（已选择）白天",
              "DB（已选择）白天",
              "游戏（已选择）白天",
              "直播（已选择）白天",
              "广场（已选择）白天"])
  }()
  ```

* **UI**

  ```swift
  lazy var segmentedView: JXSegmentedView = {
      JXSegmentedView()
          .byContentEdgeInsetLeft(0)
          .byContentEdgeInsetRight(0)
          .byDefaultSelectedIndex(0)
          .byBackgroundColor(.clear)
          .byClickTransitionAnimationEnabled(false)
          .byContentScrollViewConfig({ scrollView in
              scrollView.byBounces(false).byDecelerationRate(.fast)
          })
          .byListContainer(JXSegmentedListContainerView(dataSource: self)
              .byIndexChange()
              .byDidIndexChanged { from, to in
                  "切换完成：\(from) -> \(to)".toast
              }
              .byBackgroundColor(.clear)
              .byAddTo(contentView) { [unowned self] make in
                  make.top.equalTo(topBarBackgroundView.snp.bottom)
                  make.left.right.bottom.equalToSuperview()
              }, defaultIndex: 0)
          .byIndicators([JXSegmentedIndicatorLineView()
              .byIndicatorWidth(26.w)
              .byIndicatorHeight(3.h)
              .byVerticalOffset(10.h)
              .byLineStyle(.normal)
              .byIndicatorColor("#C33E2D".cor)])
          .byDataSource(segmentedDataSource)
          .byAddTo(topBarBackgroundView) { [unowned self] make in
              make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(0.h)
              make.height.mas_equalTo(50.w)
              if GameStatusManager.isLoginThisPlatform() {
                  make.centerX.equalToSuperview()
                  make.left.equalTo(btn.mas_right).offset(11.5.h)
                  make.right.equalTo(onLineBtn.mas_left).offset(-11.5.h)
              } else {
                  make.left.equalTo(btn.mas_right).offset(11.5.h)
                  make.right.equalTo(loginBtn.mas_left).offset(-11.5.h)
              }
          }
  }()
  ```

* `JXSegmentedView` 的代理协议

  ```swift
  // MARK: - JXSegmentedListContainerViewDataSource
  extension BSportHomeVC: JXSegmentedListContainerViewDataSource {
      
      func numberOfLists(in listContainerView: JXSegmentedListContainerView) -> Int {
          segmentedDataSource.titles.count
      }
      
      func listContainerView(_ listContainerView: JXSegmentedListContainerView, initListAt index: Int) -> any JXSegmentedListContainerViewListDelegate {
          [
              BSportHomeListBSportSubVC(),   // 体育
              BSportHomeDBSportSubVC(),   // DB体育
              BSportHomeGameSubVC(),  // 游戏
              BSportHomeLiveSubVC(),  // 直播
              BSportHomePlazaSubVC(), // 广场
          ][index]
      }
  }
  ```

### <span id="jobs-toc-heading-178" data-jobs-toc="v2">54、**Debug** <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-179" data-jobs-toc="v2">54.1、Debug模式下弹窗检测是否释放`UIViewController` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 引入框架 **`JobsSwiftDebugTools`**

  ```swift
  #if DEBUG
  import JobsSwiftDebugTools
  #endif
  ```

* App入口处进行调用 **➤**  **`AppDelegate.swift`**

  ```swift
  #if DEBUG
  VCDebugDeallocDebug.install()
  #endif
  ```

* `VCDebugDeallocDebug.temporarilySuppressesDeinitTips` 用于独占搜索期间临时隐藏销毁调试 Toast；进入设为 `true`，退出或销毁时恢复 `false`，调用放在 `#if DEBUG` 内。它不改持久 `showsDeinitTips`，也不拦截业务 Toast。完整示例见 [JobsSwiftDebugTools](<./JobsByPods/JobsSwiftDebugTools@Pods/README.md>)。

## <span id="jobs-toc-heading-180" data-jobs-toc="v2">四、[**Swift**](https://developer.apple.com/swift/) 语言特性 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Swift 导入按系统框架、第三方依赖、Jobs 自维护模块紧凑排列。同组按模块名从短到长。第三方及 Jobs 模块在对齐的行尾写中文用途说明。

### <span id="jobs-toc-heading-181" data-jobs-toc="v2">1、注解 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> [**Swift**](https://developer.apple.com/swift/) 不支持运行时反射注解
>
> 随着[**Swift**](https://developer.apple.com/swift/)版本的不断更新，也会出现新的注解。比如：<font color=red>**`@freestanding`**</font> **从 [Swift](https://developer.apple.com/swift/) 5.9 开始** 才正式可用的（也就是 Xcode 15 对应的那个 [**Swift**](https://developer.apple.com/swift/) 版本）。

#### <span id="jobs-toc-heading-182" data-jobs-toc="v2">1.1、系统注解 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

##### <span id="jobs-toc-heading-183" data-jobs-toc="v2">1.1.1、<font color=red>**`@available(...)`**</font>/ <font color=red>**`@unavailable(...)`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 控制平台/版本可用性、弃用信息

```swift
@available(iOS 14, *) 
func foo() {}

@available(*, deprecated, message: "Use newFoo()")
func oldFoo() {}

@unavailable(iOS, message: "Not on iOS")
func macOnly() {}
```

##### <span id="jobs-toc-heading-184" data-jobs-toc="v2">1.1.2、<font color=red>**`@main`**</font>指定程序入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 取代旧的 `@UIApplicationMain` / `@NSApplicationMain`

```swift
@main
struct AppMain {
  static func main() { /* ... */ }
}
```

##### <span id="jobs-toc-heading-185" data-jobs-toc="v2">1.1.3、<font color=red>**`@inlinable`**</font>/ <font color=red>**`@usableFromInline`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 跨模块内联/符号可见性微控（发布库时常用）

```swift
@inlinable public func add(_ a:Int,_ b:Int)->Int { a+b }
@usableFromInline internal let cache = ...
```

##### <span id="jobs-toc-heading-186" data-jobs-toc="v2">1.1.4、<font color=red>**`@frozen`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> * 冻结 `enum` 的布局，保证 **ABI** 稳定（库作者用）
>   *  [**API 🆚 ABI**](#API🆚ABI)
>   * [**ABI不兼容**](#ABI不兼容)

```swift
@frozen public enum ColorSpace { case srgb, displayP3 }
```

##### <span id="jobs-toc-heading-187" data-jobs-toc="v2">1.1.5、<font color=red>**`@discardableResult`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 允许丢弃返回值（链式 API 常用）

```swift
@discardableResult
func setTitle(_ s:String) -> Self { /* ... */ return self }
```

##### <span id="jobs-toc-heading-188" data-jobs-toc="v2">1.1.6、<font color=red>**`@escaping`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 标记逃逸闭包参数

```swift
func asyncOp(_ block: @escaping ()->Void) { /* store & call later */ }
```

##### <span id="jobs-toc-heading-189" data-jobs-toc="v2">1.1.7、<font color=red>**`@autoclosure`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 调用端可省略 `{}` 延迟求值

```swift
func assert(_ cond: @autoclosure ()->Bool) {}
assert(1 < 2)   // 等价于 { 1 < 2 }
```

##### <span id="jobs-toc-heading-190" data-jobs-toc="v2">1.1.8、<font color=red>**`@Sendable`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 并发安全闭包（跨 **actor**/线程）

```swift
func run(_ job: @Sendable ()->Void) {}
```

##### <span id="jobs-toc-heading-191" data-jobs-toc="v2">1.1.9、<font id=@MainActor color=red>**`@MainActor`**</font>/ 自定义 <font color=red>**`@globalActor`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 它代表了一个**特殊的 actor**，这个 actor 绑定在 **主线程（主 runloop）** 上
>
> 被标记为 <font color=red>**`@MainActor`**</font> 的函数 / 属性 / 类型，**逻辑上归属于这个 actor 的隔离域**
>
> 如果标注在类型上，这个类型里的 **所有存储属性和实例方法**，默认都视为 <font color=red>**`@MainActor`**</font>
>
> 如果标注在属性 / 全局变量上，只会针对这个属性 / 全局变量 <font color=red>**`@MainActor`**</font>

* 编译器层面的效果（静态检查）

  ```swift
  @MainActor
  class MyViewModel {
      var title: String = ""
      func updateUI() {
          // 就算 updateUI 写的是 func（同步函数），对别的 actor 来说它也是“逻辑异步”的，
        	// 因为要先 hop 到 MainActor 的执行器，这一步本身就是异步的，所以你还是要 await。这不是“标注”，是实打实改变了调用方式。
      }
  }
  
  actor Worker {
      func doWork(vm: MyViewModel) async {
          vm.title = "xxx"      // ❌ 跨 actor 访问 main actor 隔离的属性
          vm.updateUI()         // ❌ 跨 actor 调用 main actor 隔离的方法
      }
  }
  /// 必须 通过 await + 自动 hop 来调用：
  actor Worker {
      func doWork(vm: MyViewModel) async {
          await vm.updateUI()   // ✅ 编译器知道：这里要 hop 到 MainActor
      }
  }
  ```

* 运行时层面的效果（线程/执行器切换）

  * 发现你在非 <font color=red>**`@MainActor`**</font> 上 `await` 一个 `@MainActor` 函数
  * 自动做一件有点像 `DispatchQueue.main.async` 的事：**跳到主 actor（主线程）上执行这段代码**
  * 确保这段代码在主线程运行

* <font color=red>**`@MainActor(unsafe)`**</font>

  * 告诉编译器“这玩意算 <font color=red>**`@MainActor`**</font> 的”，但是 **实际运行时不保证真在主线程**，主要是为了一些过渡场景做兼容
  * 这个一般不推荐乱用，尤其是在搞 UI 的时候

* `nonisolated` 打洞

  ```swift
  /// 如果把一个类标记为 @MainActor，但有些方法又明确希望任何线程都能调用，可以：
  @MainActor
  final class MyViewModel {
      var state: String = ""
      nonisolated func logState() {
          // 这里不能直接访问 state（因为打破了隔离）
          // 但可以做不依赖隔离的逻辑，比如打印
          print("log")
      }
  }
  ```

##### <span id="jobs-toc-heading-192" data-jobs-toc="v2">1.1.10、<font color=red>**`@preconcurrency`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 为旧接口提供向后兼容的并发注释（迁移期会见到）

##### <span id="jobs-toc-heading-193" data-jobs-toc="v2">1.1.11、<font color=red>**`@objc`**</font>/ <font color=red>**`@objcMembers`**</font>/ <font color=red>**`@nonobjc`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* <font color=red>**`@objc`**</font>

  * 把 **[Swift](https://developer.apple.com/swift/) 符号暴露给 Objc运行时** 用的标记。只有暴露后，才能用 **selector / KVC / KVO / 目标-动作** 等基于 Obj-C Runtime 的机制。

  * 仅 `@objc` 只是“可见”，**不强制动态派发**；需要消息发送（`objc_msgSend`）就用 `dynamic`（`dynamic` 会隐式带上 `@objc`）。

  * 什么时候必须用❓

    * **Target-Action**（按钮、手势、定时器等）

      ```
      @objc func didTap(_ sender: UIButton) { ... }
      button.addTarget(self, action: #selector(didTap(_:)), for: .touchUpInside)
      ```

    * KVO / KVC

      ```
      @objc dynamic var titleText: String = ""   // KVO 需要动态派发
      ```

    * selector 版通知回调

      ```
      @objc private func onLangChanged(_ n: Notification) { ... }
      NotificationCenter.default.addObserver(self,
                                             selector: #selector(onLangChanged(_:)),
                                             name: .JobsLanguageDidChange, object: nil)
      ```

    * **可选协议方法**（只有 `@objc protocol` 才能 `optional`）

      ```
      @objc protocol JobsDelegate: AnyObject {
          @objc optional func didFinish(_ vc: UIViewController)
      }
      ```

  * 什么时候不需要❓

    * 全是 **纯 [Swift](https://developer.apple.com/swift/)** 闭包回调（你自己的 `.onTap { }` / Rx / Combine）。
    * 纯 [**Swift**](https://developer.apple.com/swift/) 调用、没有 selector/KVO/KVC 的场景。
    * 不对外暴露给 ObjC 的类型/方法。

  * 特别注意

    * **忘了继承 `NSObject`**：即使 `@objc` 了，某些机制仍用不了。
    * **KVO 只写了 `@objc`**：没 `dynamic` 不会触发。
    * **方法重载** 导致 selector 冲突：用 `@objc(customName:)` 指定。
    * **扩展里暴露**：在 extension 成员上单独加 `@objc`，或对类用 `@objcMembers`（同文件）。
    * **可见性**：`private` 成员给 Obj-C 用不到；一般用 `internal`/`@objc` 即可（必要时 `@objc public`）。

* <font color=red>**`@objcMembers`**</font>

  * 写在 **类** 上，让**该类的成员默认都暴露**到 ObjC（同文件内的扩展也受影响）。
  * 风险：暴露过多，ABI/二进制体积膨胀，调度开销↑。**不建议全开**，精确标注更好。

* <font color=red>**`@nonobjc`**</font>

##### <span id="jobs-toc-heading-194" data-jobs-toc="v2">1.1.12、<font color=red>**`@warn_unqualified_access`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 未加类型前缀调用时产生警告，逼调用方加前缀，避免 API 名称冲突

```swift
@warn_unqualified_access
func ambiguous() {}
```

##### <span id="jobs-toc-heading-195" data-jobs-toc="v2">1.1.13、<font color=red>**`@dynamicMemberLookup `**</font>& <font color=red>**`@dynamicCallable`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 让类型支持 `obj.someName` 动态解析或像函数一样被“调用”

```swift
@dynamicMemberLookup
struct JSON {
  subscript(dynamicMember key: String) -> JSON { /* ... */ JSON() }
}
```

##### <span id="jobs-toc-heading-196" data-jobs-toc="v2">1.1.14、<font color=red>**`@resultBuilder`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> **SwiftUI** 等 **DSL** 背后的机制。你用到的多是框架提供的具体 **builder**

```swift
@resultBuilder
struct HTMLBuilder { /* ... */ }
```

##### <span id="jobs-toc-heading-197" data-jobs-toc="v2">1.1.15、<font color=red>**`@testable`**</font> **import ModuleName**  <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 允许测试访问目标模块的 **internal** 成员

##### <span id="jobs-toc-heading-198" data-jobs-toc="v2">1.1.16、<font color=red>**`@IBAction`**</font>/ <font color=red>**`@IBOutlet`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 连接 storyboard/xib

```swift
@IBAction func didTap(_ sender: UIButton) {}
@IBOutlet weak var titleLabel: UILabel!
```

##### <span id="jobs-toc-heading-199" data-jobs-toc="v2">1.1.17、<font color=red>**`@IBInspectable`**</font>/ <font color=red>**`@IBDesignable`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 在 IB 可编辑/实时渲染自定义视图属性

```swift
@IBDesignable
class CardView: UIView {
  @IBInspectable var corner: CGFloat = 8
}
```

##### <span id="jobs-toc-heading-200" data-jobs-toc="v2">1.1.18、<font color=red>**`@NSManaged`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> **Core Data**动态解析属性/方法（不需要自己实现存取器）

```swift
class User: NSManagedObject {
  @NSManaged var name: String
}
```

##### <span id="jobs-toc-heading-201" data-jobs-toc="v2">1.1.19、<font color=red>**`@NSCopying`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 属性赋值时自动拷贝（要求值类型实现 `NSCopying`）

```swift
class Foo: NSObject {
  @NSCopying var path: NSString = ""
}
```

##### <span id="jobs-toc-heading-202" data-jobs-toc="v2">1.1.20、<font color=red>**`@State`**</font>/<font color=red>**`@Binding`**</font>/<font color=red>**`@StateObject`**</font>/<font color=red>**`@ObservedObject`**</font>/<font color=red>**`@Environment`**</font>/<font color=red>**`@EnvironmentObject`**</font>/<font color=red>**`@AppStorage`**</font>/<font color=red>**`@SceneStorage`**</font>/<font color=red>**`@FocusState`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
struct Counter: View {
  @State private var count = 0
  var body: some View { Text("\(count)") }
}
```

##### <span id="jobs-toc-heading-203" data-jobs-toc="v2">1.1.21、<font color=red>**`@Published`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
class VM: ObservableObject {
  @Published var name = ""
}
```

##### <span id="jobs-toc-heading-204" data-jobs-toc="v2">1.1.22、<font color=red>**`@unchecked`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 它是 **[Swift](https://developer.apple.com/swift/) 的一个属性修饰符**，目前主要和 **协议 `Sendable`** 结合使用
>
> 本质就是 [**Swift**](https://developer.apple.com/swift/) 提供的一个 **安全逃生口**

```swift
/// 跳过编译器的并发安全检查，由开发者自己保证。
@unchecked Sendable
```

* 背景：并发安全检查

  > 从 [**Swift**](https://developer.apple.com/swift/) 5.5 引入并发（`async/await`、`Task` 等）开始，苹果为了防止 **数据竞争**，提出了一个协议：
  >
  > ```swift
  > protocol Sendable { }
  > ```
  >
  > 一个类型如果要在 **多线程 / 并发任务** 中安全传递，就必须是 `Sendable`
  >
  > - 值类型（`struct`，内部全是 `Sendable` 成员） → 自动符合 `Sendable`。
  > - 引用类型（`class`） → 默认 **不是 `Sendable`**，因为引用可能被多线程同时访问，造成数据竞争。

##### <span id="jobs-toc-heading-205" data-jobs-toc="v2">1.1.23、<font color=red>**`@resultBuilder`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

##### <span id="jobs-toc-heading-206" data-jobs-toc="v2">1.1.24、<font color=red>**`@ViewBuilder`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

##### <span id="jobs-toc-heading-207" data-jobs-toc="v2">1.1.25、<font color=red>**`@SceneBuilder`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

##### <span id="jobs-toc-heading-208" data-jobs-toc="v2">1.1.26、<font color=red>**`@ToolbarContentBuilder`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

##### <span id="jobs-toc-heading-209" data-jobs-toc="v2">1.1.27、<font color=red>**`@CommandsBuilder`**</font>  <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

##### <span id="jobs-toc-heading-210" data-jobs-toc="v2">1.1.28、<font color=red>**`@LibraryContentBuilder`**</font>  <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-211" data-jobs-toc="v2">1.2、🙋 <font color=red>**自定义注解**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 宏 ([**Swift**](https://developer.apple.com/swift/) 5.9+ / [**Swift**](https://developer.apple.com/swift/) Macros)

  > [**Swift**](https://developer.apple.com/swift/) 5.9 引入了 **宏系统**，可以写类似 `@CodingKeys`、`@AddCompletionHandler` 的 **编译期注解/代码生成**。
  >  例如 Apple 提供的 `@freestanding(expression)` / `@attached(peer)` 等。
  >  未来这就是 [**Swift**](https://developer.apple.com/swift/) 版的“注解系统”。

  ```swift
  @MyMacro
  struct Foo { ... }
  ```

### <span id="jobs-toc-heading-212" data-jobs-toc="v2">2、协议 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* [**Swift**](https://developer.apple.com/swift/) 的系统协议大概分几大类

  * **值语义**：`RawRepresentable`, `CaseIterable`（几乎只在 <font color=red>**enum**</font> 上有意义）

    * 类型 <-> 原始值 双向映射，常用于枚举和 ID 包装类型

      ```swift
      protocol RawRepresentable {
          associatedtype RawValue
          init?(rawValue: RawValue)
          var rawValue: RawValue { get }
      }
      ```

    * 让枚举自动生成 `allCases`，可以遍历所有 case

      ```swift
      protocol CaseIterable {
          associatedtype AllCases: Collection where AllCases.Element == Self
          static var allCases: AllCases { get }
      }
      ```

  * **比较/哈希**：`Equatable`, `Comparable`, `Hashable`

    * 定义判等逻辑，`==` 运算符

      ```swift
      protocol Equatable {
          static func == (lhs: Self, rhs: Self) -> Bool
      }
      ```

    * 提供 `<` 实现，编译器能推导出 `>`, `<=`, `>=`

      ```swift
      protocol Comparable : Equatable {
          static func < (lhs: Self, rhs: Self) -> Bool
      }
      ```

    * 可作为 `Set` 元素或 `Dictionary` key，要和 `Equatable` 保持一致性

      ```swift
      protocol Hashable : Equatable {
          func hash(into hasher: inout Hasher)
      }
      ```

  * **集合**：`Sequence`, `Collection`

    * 可以被 `for-in` 遍历

      ```swift
      protocol Sequence {
          associatedtype Iterator: IteratorProtocol
          func makeIterator() -> Iterator
      }
      ```

    * 支持下标、索引

      ```swift
      /// Array、Dictionary、Set 都符合
      protocol Collection : Sequence {
          associatedtype Index : Comparable
          var startIndex: Index { get }
          var endIndex: Index { get }
          subscript(position: Index) -> Element { get }
          func index(after i: Index) -> Index
      }
      ```

  * **表示/调试**：`CustomStringConvertible`

    * 自定义 print() 显示的内容

      ```swift
      protocol CustomStringConvertible {
          var description: String { get }
      }
      ```

  * **序列化**：`Codable`

    * 自动/手动 JSON / Plist 序列化与反序列化

      ```swift
      typealias Codable = Decodable & Encodable
      
      protocol Encodable {
          func encode(to encoder: Encoder) throws
      }
      protocol Decodable {
          init(from decoder: Decoder) throws
      }
      ```

  * **并发**：`Sendable`

    * 表示类型在并发中安全传递。Swift Concurrency 的一部分

      ```swift
      protocol Sendable { }
      ```

  * **Foundation桥接**：`NSCopying`, `NSSecureCoding`

    * 用于对象复制 `copy()`

      ```swift
      @objc protocol NSCopying {
          func copy(with zone: NSZone? = nil) -> Any
      }
      ```

    * 用于持久化、传输

      ```swift
      /// 支持安全归档 / 解档 
      @objc protocol NSSecureCoding : NSCoding {
          static var supportsSecureCoding: Bool { get }
      }
      ```

*  `associatedtype`

  * `associatedtype` 表示 **协议里的占位类型**。
  * 它不是具体的类型，而是“类型参数”，等到**某个具体类型去遵守协议时再指定**。
  * 可以理解为 **泛型的协议版**。
  
*  在 [**Swift**](https://developer.apple.com/swift/) 里，**没实现**协议要求（包括属性的 getter/setter）会<font color=red>**编译期报错**</font>，**不会**等到运行期才“野指针崩溃”。只有走 **`@objc` 可选协议** 的老路，且**强行解包/不做判断**，才可能在运行期崩。

*  [**Swift**](https://developer.apple.com/swift/)  ↔ **Objc** 协议对照

  | Swift 协议                                                   | 作用                     | [**Swift**](https://developer.apple.com/swift/) 用法      | Objc 对应                                                    |
  | ------------------------------------------------------------ | ------------------------ | --------------------------------------------------------- | ------------------------------------------------------------ |
  | <font color=red>`Equatable`</font>                           | 判等                     | `struct A: Equatable { let id:Int }`                      | 覆写 `-isEqual:`                                             |
  | <font color=red>`Comparable`</font>                          | 排序比较                 | `struct A: Comparable { static func < (...) -> Bool }`    | 实现 `-compare:`（返回 `NSComparisonResult`），或提供排序 block |
  | <font color=red>`Hashable`</font>                            | 可做 `Set`/字典键        | `struct A: Hashable { var id:Int }`                       | 覆写 `-isEqual:` + `-hash`                                   |
  | <font color=red>`Identifiable`</font>                        | 唯一标识（SwiftUI/List） | `struct Row: Identifiable { let id: UUID }`               | 自定义 `-identifier` 方法（无统一协议），或用主键字段        |
  | `RawRepresentable`                                           | 原始值映射               | `enum T:Int { case a=1 }`（自动符合）                     | `NS_ENUM(NSInteger, T){ T_a=1 }` + 自写“原始值 ↔ 枚举”转换函数 |
  | `CaseIterable`                                               | 枚举遍历                 | `enum T: CaseIterable { case a,b }`                       | 无等价；手写 `+allValues` 返回数组                           |
  | <font color=green>`CustomStringConvertible`</font>           | 打印友好文案             | `var description:String { ... }`                          | 覆写 `-description`                                          |
  | <font color=green>`CustomDebugStringConvertible`</font>      | 调试文案                 | `var debugDescription:String { ... }`                     | 覆写 `-debugDescription`                                     |
  | <font color=purple >`Error`</font>                           | 可抛出错误               | `enum E: Error { case bad }`                              | 约定 `NSError`（域/码/信息），或自定义 `NSError` 工厂        |
  | <font color=purple >`LocalizedError`</font>                  | 本地化错误               | `var errorDescription:String?`                            | 用 `NSError` 的 `localizedDescription`                       |
  | `Codable` (`Encodable`/`Decodable`)                          | JSON/Plist 编解码        | `struct A: Codable { ... }`                               | `NSSecureCoding`（归档）或第三方 JSON（YYModel/MJExtension），或手写 KVC |
  | <font color=blue>`Sequence`</font>                           | 可 for-in                | `struct S: Sequence { func makeIterator()->I }`           | 遵循 `NSFastEnumeration`（如 `NSArray`）                     |
  | <font color=blue>`IteratorProtocol`</font>                   | 迭代器                   | `struct I: IteratorProtocol { mutating func next()->T? }` | 自定义枚举器对象，配合 `NSFastEnumeration`                   |
  | <font color=blue>`Collection`</font>/<br>`BidirectionalCollection`/<br>`RandomAccessCollection` | 可下标/索引集合          | `struct C: Collection { ... }`                            | `NSArray`/`NSDictionary` 系列；自定义需实现 `NSFastEnumeration` + 下标方法 |
  | `ExpressibleBy*Literal` 系列                                 | 字面量初始化             | `struct A: ExpressibleByStringLiteral { ... }`            | 无等价；提供工厂方法或分类初始化                             |
  | `Sendable`                                                   | 并发可安全传递           | `struct A: Sendable { ... }`                              | 无等价；靠线程安全约束（不可变/锁/队列）                     |
  | `NSCopying`                                                  | 拷贝                     | `class A: NSCopying { -copyWithZone: }`                   | 同名协议（Foundation）                                       |
  | `NSMutableCopying`                                           | 可变拷贝                 | `-mutableCopyWithZone:`                                   | 同名协议（Foundation）                                       |
  | `NSSecureCoding`                                             | 安全归档                 | `+supportsSecureCoding` / 编解码                          | 同名协议（Foundation）                                       |
  | `NSObjectProtocol`                                           | 基础行为                 | ——                                                        | 同名协议（Objc 基础）                                        |

### <span id="jobs-toc-heading-213" data-jobs-toc="v2">3、属性 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-214" data-jobs-toc="v2">3.1、`存储属性` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ 真正存放在内存里的变量/常量。可以是 `var`（可变）或 `let`（不可变）
>
> 2️⃣ <font color=red>只能定义在 **类** 和 **结构体** 里</font>。<font color=blue>不能定义在拓展（**extension**）里</font>
>
> 3️⃣ `let` 的存储属性只能在初始化时赋值
>
> 4️⃣ 类里的存储属性如果不是可选，就必须在 `init` 前全部初始化

```swift
struct User {
    var name: String      // 可变存储属性
    let id: Int           // 不可变存储属性
}
```

#### <span id="jobs-toc-heading-215" data-jobs-toc="v2">3.2、`计算属性` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ 不直接存储值，而是通过 **getter/setter** 计算出来。**每次访问都会重新计算**
>
> 2️⃣ 计算属性不支持 `async throws`
>
> 3️⃣ <font color=red>可以定义在 **类、结构体、枚举**里</font>

```swift
struct Rectangle {
    var width: Double
    var height: Double
    
    var area: Double {        // 只读计算属性
        width * height
    }
    
    var halfWidth: Double {   // 可读写计算属性
        get { width / 2 }
        set { width = newValue * 2 }
    }
}
```

#### <span id="jobs-toc-heading-216" data-jobs-toc="v2">3.3、`类型属性` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ 属于 **类型本身**，而不是实例。类似于 **ObjC**/**Java** 的 `static` 成员。
>
> 2️⃣ 用关键字： <font color=red>**`static`**</font>（值不可被子类重写） 或 <font color=red>**`class`**</font> （只能用于类，允许子类重写）。

```swift
struct Config {
    static let maxCount = 10   // 类型属性
}

print(Config.maxCount)   // 直接通过类型访问
```

#### <span id="jobs-toc-heading-217" data-jobs-toc="v2">3.4、`延迟存储属性`（懒加载） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 用 `lazy` 修饰，<font color=red>**只有第一次访问时才初始化**</font>。
>
> 常用于初始化成本较高，或者依赖外部数据的属性。

* [**懒加载+链式调用**](#懒加载+链式调用)

#### <span id="jobs-toc-heading-218" data-jobs-toc="v2">3.5、<font id=属性观察器>`属性观察器`</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ 可以给存储属性加 `willSet` / `didSet`。用于监控属性值变化
>
> 2️⃣ <font color=red>**不能直接用在计算属性上**</font>（计算属性可以直接在 `set` 里写逻辑）

* 默认名

  > 在 [**Swift**](https://developer.apple.com/swift/) 的 **属性观察器** 里，如果不写参数名，系统默认给两个名字
  >
  > - `willSet` 里面的新值叫 **`newValue`**
  > - `didSet` 里面的旧值叫 **`oldValue`**

  ```swift
  var score: Int = 0 {
      willSet {   // 这里的 newValue 默认存在
          print("即将改成 \(newValue)")
      }
      didSet {    // 这里的 oldValue 默认存在
          print("从 \(oldValue) 改成 \(score)")
      }
  }
  ```

* 懒加载 + 属性观察器

  ```swift
  final class Demo {
      lazy var cache: [Int] = {
          print("lazy init")
          return [1, 2, 3]
      }() {
          willSet { print("willSet cache ->", newValue) }
          didSet  { print("didSet cache  <-", oldValue) }
      }
  }
  ```

* 自定义参数名

  ```swift
  var score: Int = 0 {
      willSet(newScore) {
          print("即将改成 \(newScore)")   // 用 newScore 代替 newValue
      }
      didSet(previousScore) {
          print("从 \(previousScore) 改成 \(score)") // 用 previousScore 代替 oldValue
      }
  }
  ```
  
* 与初始化 / 析构的关系

  ```swift
  final class X {
      var a: Int = 0 {
          willSet { print("willSet a ->", newValue) }
          didSet  { print("didSet  a <-", oldValue) }
      }
  
      init() {
          a = 1            // 不触发 willSet/didSet（构造期间）
      }
  
      deinit {
          a = 2            // 不触发 willSet/didSet（析构期间）
      }
  }
  ```

### <span id="jobs-toc-heading-219" data-jobs-toc="v2">4、属性包装器 <font color=red>**@propertyWrapper**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* <font color=red>**`@propertyWrapper`**</font>看起来像“注解”，但它**不是纯元数据**，而是**一段可执行、带状态的包装类型**，会真实改写这个属性的存取过程。它也不是给编译器看的静态标签

* 干预（拦截并自定义）属性的**`init`** / **`set`** / **`get`**过程，将同质化操作提取出来，便于代码的解耦。多用于架构层面，以下是使用对比👇

  * 不使用属性包装器

    ```swift
    struct Settings_NoWrapper {
        var enableHaptics: Bool {
            get { UserDefaults.standard.object(forKey: "enableHaptics") as? Bool ?? true }
            set { UserDefaults.standard.set(newValue, forKey: "enableHaptics") }
        }
        var username: String {
            get { UserDefaults.standard.string(forKey: "username") ?? "guest" }
            set { UserDefaults.standard.set(newValue, forKey: "username") }
        }
    }
    ```

  * 使用属性包装器

    ```swift
    @propertyWrapper
    struct Defaults<T> {
        let key: String
        let defaultValue: T
        var wrappedValue: T {
            get { (UserDefaults.standard.object(forKey: key) as? T) ?? defaultValue }
            set { UserDefaults.standard.set(newValue, forKey: key) }
        }
    }
    
    struct Settings {
        @Defaults(key: "enableHaptics", defaultValue: true)  var enableHaptics: Bool
        @Defaults(key: "username",      defaultValue: "guest") var username: String
    }
    ```

### <span id="jobs-toc-heading-220" data-jobs-toc="v2">5、💼 [**Swift**](https://developer.apple.com/swift/) 闭包 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-221" data-jobs-toc="v2">5.1、**闭包表达式** <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* `{ (参数) -> 返回 in 语句 }`

#### <span id="jobs-toc-heading-222" data-jobs-toc="v2">5.2、[**Swift**](https://developer.apple.com/swift/) 里的闭包分类 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

##### <span id="jobs-toc-heading-223" data-jobs-toc="v2">5.2.1、🌪️ <font id=尾随闭包>**尾随闭包（语法糖）**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 纯粹是 **语法糖**，和闭包本质没区别。
> 用在函数的最后一个参数是闭包时，让代码更简洁。

* 单个闭包参数

  ```swift
  func doSomething(action: () -> Void) { action() }
  
  // 尾随闭包写法
  doSomething {
      print("尾随闭包执行")
  }
  ```

* 多个参数 + 最后一个是闭包

  ```swift
  func fetchData(from url: String, completion: (String) -> Void) {
      print("开始请求：\(url)")
      completion("服务端返回数据")
  }
  
  // 调用：只有最后一个闭包能用尾随闭包语法
  fetchData(from: "https://api.xxx.com") { data in
      print("结果：\(data)")
  }
  ```

* 多个参数，闭包不在最后

  ```swift
  func doSomething(first: () -> Void, second: () -> Void) {
      first()
      second()
  }
  
  // 调用
  doSomething(first: {
      print("第一个闭包")
  }, second: {
      print("第二个闭包")
  })
  ```

* 多个闭包参数，最后一个用尾随闭包

  ```swift
  func animate(duration: Double,
               animations: () -> Void,
               completion: () -> Void) {
      print("动画开始，持续 \(duration)s")
      animations()
      completion()
  }
  
  // 调用：最后一个闭包可以尾随
  animate(duration: 0.3, animations: {
      print("执行动画内容")
  }) {
      print("动画结束")
  }
  ```

* 多个尾随闭包（[**Swift**](https://developer.apple.com/swift/) 5.3+ 新语法）

  ```swift
  func animate(duration: Double,
               animations: () -> Void,
               completion: () -> Void) {
      print("动画开始，持续 \(duration)s")
      animations()
      completion()
  }
  
  // 调用：两个闭包都能用尾随闭包写法
  animate(duration: 0.3) {
      print("执行动画内容")
  } completion: {
      print("动画结束")
  }
  ```

##### <span id="jobs-toc-heading-224" data-jobs-toc="v2">5.2.2、逃逸<font color=red>**`@escaping`**</font>/非逃逸闭包 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ 当一个闭包在函数**返回之后**还会被**持有或执行**时，这个闭包就是「逃逸闭包」。
>
> 2️⃣ 逃逸闭包用 <font color=red>**`@escaping`**</font> 标记，会在函数返回后才调用
>
> 3️⃣ 常见于 **异步回调/存储/跨越生命周期**、任务完成时通知
>
> 4️⃣ **默认**：参数闭包是**非逃逸**（函数体内调用完就结束）
>
> 5️⃣ **判断口诀**：闭包被**保存**（属性/数组）或**异步**调用 ⇒ <font color=red>**`@escaping`**</font>

* 逃逸闭包

  ```swift
  /// asyncOperation 调用结束时函数体已经返回；
  /// 但闭包 completion 还被 DispatchQueue 保存起来；
  /// 所以闭包在函数结束后才被执行；
  /// 因此必须标记为 @escaping。
  func asyncOperation(completion: @escaping (String) -> Void) {
      DispatchQueue.global().async {
          print("正在执行耗时任务...")
          sleep(2)
          completion("done")// 函数早已返回，这里闭包延迟执行
      }
  }
  ```

  > ```swift
  > asyncOperation {
  >     print("任务完成")
  > }
  > ```

* 非逃逸闭包（默认）

  ```swift
  /// 如果闭包在函数内部立即执行，不需要逃逸
  /// 不需要 @escaping，因为闭包会在函数返回前执行完毕
  func performNow(task: () -> Void) {
      task()
  }
  ```

##### <span id="jobs-toc-heading-225" data-jobs-toc="v2">5.2.3、自动（惰性）闭包<font color=red>**`@autoclosure`**</font>  <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ 用 <font color=red>**`@autoclosure`**</font> 标记，**把一个表达式自动包装成闭包**。**用到才执行**；**不缓存**。
>
> 2️⃣ 常用于懒执行、断言、日志。

```swift
func debugLog(_ msg: @autoclosure () -> String, enabled: Bool) {
    guard enabled else { return } // 不需要就不执行 msg()
    print(msg())
}

debugLog("expensive build \(verySlow())", enabled: false) // 不触发 verySlow()
```

#### <span id="jobs-toc-heading-226" data-jobs-toc="v2">5.3、闭包的简写 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* [**尾随闭包的调用简写**](#尾随闭包)

* ```swift
  // 完整
  let f: (Int, Int) -> Int = { (a: Int, b: Int) -> Int in return a + b }
  
  // 省类型 + 省 return（单表达式自动返回）
  let f1 = { a, b in a + b }
  
  // 参数占位简写
  let f2: (Int, Int) -> Int = { $0 + $1 }
  
  // 运算符函数（此时涉及到运算符/函数的重载）
  // Swift 里的 + 所有定义都是二元函数：(T, T) -> T。
  let f3 = (+)
  
  // KeyPath 转函数（Swift 5.2+）
  struct User { let name: String }
  let names = [User(name:"A"), User(name:"B")].map(\.name)
    ```

#### <span id="jobs-toc-heading-227" data-jobs-toc="v2">5.4、[**避免循环引用**](#避免循环引用) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-228" data-jobs-toc="v2">6、[**Swift**](https://developer.apple.com/swift/) 运算符重载 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ 运算符重载本质就是函数调用，性能没有特别损耗
>
> 2️⃣ 过度滥用会降低可读性
>
> 3️⃣ Apple 的 API 指南建议：只有在“语义非常明确”的情况下才定义运算符。复杂操作建议用函数方法而不是运算符。

* **本质**：运算符就是一个函数，只是有特殊符号写法而已

* **运算符重载**：给已有的运算符（如 `+`、`-`、`==`）提供新的实现，或者为自定义类型添加支持

* 自定义运算符

  > [**Swift**](https://developer.apple.com/swift/)  运算符分类：
  >
  > - `prefix` 前缀运算符
  > - `postfix` 后缀运算符
  > - `infix` 中缀运算符（要定义优先级组）

  ```swift
  // 声明一个中缀运算符
  infix operator **: MultiplicationPrecedence
  
  // 定义实现
  func ** (lhs: Int, rhs: Int) -> Int {
      return Int(pow(Double(lhs), Double(rhs)))
  }
  
  print(2 ** 3) // 8
  ```

* 示例

  * 重载等于号

    > [**Swift**](https://developer.apple.com/swift/) 更推荐让类型遵守 `Equatable` / `Comparable` 协议，编译器会自动合成 `==` 和 `<`

    ```swift
    struct User {
        let id: Int
    }
    
    func == (lhs: User, rhs: User) -> Bool {
        lhs.id == rhs.id
    }
    ```

### <span id="jobs-toc-heading-229" data-jobs-toc="v2">7、<font color=red>**单例**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-230" data-jobs-toc="v2">7.1、无法主动销毁的单例 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

##### <span id="jobs-toc-heading-231" data-jobs-toc="v2">7.1.1、推荐写法 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ <font color=red>**`static let` **</font>**懒加载**： [**Swift**](https://developer.apple.com/swift/) 中 `static let` 天生就是线程安全的懒加载。不会提前初始化，也不用额外加锁。
>
> 2️⃣ <font color=red>**`final` **</font>**修饰类**：防止被继承，避免子类化破坏单例模式。
>
> 3️⃣ <font color=red>**`private` **</font>**私有化 init**：避免 `MySingleton()` 被外部直接调用，保证唯一性。

```swift
/// 线程安全懒加载单例
final class MySingleton {
    // 唯一实例（静态常量，懒加载 + 线程安全）
    static let shared = MySingleton()
    
    // 私有化初始化方法，避免外部 new
    private init() {
        print("MySingleton 初始化了")
    }
    
    // 你可以在这里写各种方法或属性
    func doSomething() {
        print("做点事情")
    }
}

MySingleton.shared.doSomething()
```

##### <span id="jobs-toc-heading-232" data-jobs-toc="v2">7.1.2、其他写法（对比） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 不推荐，代码更复杂

  ```swift 
  /// 延迟存储属性 + static var
  class MySingleton {
      static var shared: MySingleton = {
          let instance = MySingleton()
          return instance
      }()
      private init() {}
  }
  ```

* **ObjC** 风格的 `dispatch_once`（[**Swift**](https://developer.apple.com/swift/) 1/2 时代用的，现在多余）本质等价于 `static let`

  ```swift 
  class MySingleton {
      static let shared: MySingleton = {
          return MySingleton()
      }()
      private init() {}
  }
  ```

#### <span id="jobs-toc-heading-233" data-jobs-toc="v2">7.2、可以主动销毁的单例 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 需要**自己维护引用**，而不是 `static let`：

```swift
final class MySingleton {
    static var shared: MySingleton? = MySingleton()
    private init() { print("初始化") }
    
    static func destroy() {
        print("销毁单例")
        shared = nil
    }
}

MySingleton.shared?.doSomething()
MySingleton.destroy()
```

### <span id="jobs-toc-heading-234" data-jobs-toc="v2">8、[**Swift**](https://developer.apple.com/swift/)派发（Dispatch）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 🔹 性能对比 (快 → 慢)
> * **静态派发**（最优化，可能内联）
> * **虚拟派发**（vtable 查表）
> * **协议 witness table 派发**
> * **动态派发**（objc_msgSend）
>
> 🔹 开发中常用的修饰符与派发关系
> * `final` → 强制静态派发（不能被 override）
> * `private` / `fileprivate` → 静态派发
> * `dynamic` → 强制动态派发（objc runtime）
> * `@objc` → 走 objc runtime
> * 协议方法 → witness table
> * 值类型 (struct/enum) → 静态派发

#### <span id="jobs-toc-heading-235" data-jobs-toc="v2">8.1、静态派发 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ 编译期就确定调用哪个方法。
>
> 2️⃣ 运行时不需要查表，最快。
>
> 3️⃣ 适用场景：
>
> - `struct` / `enum`（值类型的方法）
> - `final class` 或 `final` 方法
> - `private` / `fileprivate` 方法
> - `static` 方法

 ```swift
 struct Foo {
     func bar() { print("bar") }
 }
 
 let foo = Foo()
 foo.bar()   // 静态派发，编译器直接内联
 ```

#### <span id="jobs-toc-heading-236" data-jobs-toc="v2">8.2、虚拟派发 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ 经典的 **vtable (虚函数表)** 派发。
>
> 2️⃣ 编译器会生成一个方法表，运行时查表决定调用哪个实现。
>
> 3️⃣ 适用场景：
>
> - class 的实例方法（默认）

```swift
class A {
    func foo() { print("A") }
}
class B: A {
    override func foo() { print("B") }
}

let a: A = B()
a.foo()   // 虚拟派发，通过 vtable 查找 -> "B"
```

#### <span id="jobs-toc-heading-237" data-jobs-toc="v2">8.3、动态派发 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ 通过 **Objective-C runtime 的消息发送机制 (`objc_msgSend`)**。
>
> 2️⃣ 性能比 vtable 慢，但更灵活。
>
> 3️⃣ 适用场景：
>
> - `@objc` 方法
> - `dynamic` 修饰的方法

```swift
class C: NSObject {
    @objc dynamic func foo() { print("C") }
}
let c = C()
c.foo()   // objc_msgSend 动态派发
```

#### <span id="jobs-toc-heading-238" data-jobs-toc="v2">8.4、直接派发 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ 用在 **协议的默认实现**，通过 **witness table (见证表)** 来调用。
>
> 2️⃣ 编译时不能确定实现，运行时查表决定。

```swift
protocol P {
    func foo()
}

extension P {
    func foo() { print("default") }
}

struct S: P {}
let p: P = S()
p.foo()   // witness table 派发
```

### <span id="jobs-toc-heading-239" data-jobs-toc="v2">9、[**Swift**](https://developer.apple.com/swift/) 高阶函数<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-240" data-jobs-toc="v2">9.1、`joined()` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 正常拼接

  ```Swift
  let words = ["Hello", "World", "Swift"]
  
  let sentence = words.joined()
  print(sentence)   // HelloWorldSwift
  ```

* 指定拼接时的分隔符

  ```Swift
  let words = ["Hello", "World", "Swift"]
  
  let sentence = words.joined(separator: " ")
  print(sentence)   // Hello World Swift
  ```

### <span id="jobs-toc-heading-241" data-jobs-toc="v2">10、[**Swift**](https://developer.apple.com/swift/) 没有直接的<font color=red>**KVO**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* <font color=red>**KVO**</font>的特点
  * 依赖 **runtime 动态生成子类（isa-swizzling）** 来拦截属性 setter
  * 能监听几乎任意属性（只要符合<font color=red>**KVO**</font>规则）
  * 写法繁琐（`addObserver/removeObserver`）
  * 崩溃风险大（没移除、属性没标<font color=red>**KVO**</font>）
  * 不透明（调试时很难看出背后发生了啥）
* [**Swift**](https://developer.apple.com/swift/) 为什么不直接给出<font color=red>**KVO**</font>？
  * [**Swift**](https://developer.apple.com/swift/) 的核心设计理念是 **类型安全 + 可预测性**
  * 因此 [**Swift**](https://developer.apple.com/swift/) 并没有把 **ObjC** 那套 runtime hack 级的东西搬过来，而是提供了 **更安全的选择**。
* 🔑[**Swift**](https://developer.apple.com/swift/) 中替代 <font color=red>**KVO**</font> 的方式
  *  <a href="#属性观察器" style="font-size:17px; color:green;"><b>属性观察器</b></a>
  * `ObservableObject` + `@Published`（SwiftUI / Combine）
  * 桥接**ObjC**后使用<font color=red>**KVO**</font>
  * 开源库支持：[**Bond**](https://github.com/DeclarativeHub/Bond)、[**RxSwift**](https://github.com/ReactiveX/RxSwift)、[**ReactiveSwift**](https://github.com/ReactiveCocoa/ReactiveSwift)

### <span id="jobs-toc-heading-242" data-jobs-toc="v2">11、`throw`/`do`/`try`/`catch`/`finally` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* <font color=red>**`throw`**</font>

  > 抛出一个错误（必须是 `Error` 协议类型）

  ```swift
  enum MyError: Error { case bad }
  func work() throws {
      throw MyError.bad
  }
  ```

* <font color=red>**`do`**</font>

  ```swift
do {
      let data = try encoder.encode(self)  // 可能抛错
      print("成功: \(data)")
  } catch {
      print("失败: \(error)")
  }
  ```

* <font color=red>**`try`**</font>

  * `try` → 正常抛错，必须在 `do-catch` 或者 `throws` 函数里
  * `try?` → 错误转成 `nil`
  * `try!` → 错误会直接崩溃

* <font color=red>**`catch`**</font>

  ```swift
  do {
      try work()
  } catch MyError.bad {
      print("捕获到 bad 错误")
  } catch {
      print("未知错误: \(error)")
  }
  ```

* **`finally`**（[**Swift**](https://developer.apple.com/swift/) 用 <font color=red>**`defer`**</font> 实现）

  > **[Swift](https://developer.apple.com/swift/) 没有 `finally`关键字**

  ```swift
  // 进入 test → 注册 defer
  // 执行 do/try，如果抛错跳到 catch
  // 在作用域退出时，defer 一定会执行（不管有没有抛错）
  func test() {
      defer {
          print("一定会执行（类似 finally）")
      }
  
      do {
          try work()
          print("这里可能抛错")
      } catch {
          print("捕获错误: \(error)")
      }
  }
  ```

### <span id="jobs-toc-heading-243" data-jobs-toc="v2">12、⏰ <font id=定时器>定时器</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ UI 层、简单重复 → `Timer`（配合 `.common` 模式 & `tolerance`）
>
> 2️⃣ 对精度稳定性更敏感、跑在后台队列 → `DispatchSourceTimer`
>
> 3️⃣ 动画或逐帧逻辑 → `CADisplayLink`（或 Core Animation）
>
> 4️⃣ SwiftUI/声明式 → Combine 的 `Timer.publish(...).autoconnect()` 或 `Task` 循环
>
> 5️⃣ 纯异步任务、易取消 → `Task.sleep` 循环，或（更现代）基于 `Clock`

#### <span id="jobs-toc-heading-244" data-jobs-toc="v2">12.1、定时器分类 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

##### <span id="jobs-toc-heading-245" data-jobs-toc="v2">12.1.1、Foundation.Timer（`NSTimer`）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ **RunLoop 依赖**：`Timer` 只会在其所附的 RunLoop 运行时触发。
>
> - 放主线程：默认 OK。
> - 放子线程：你得自己让该线程有 RunLoop 且在跑（`RunLoop.current.run()` 或有别的事件源）。
>
> 2️⃣ **RunLoop 模式**：
>
> - `.default`：滚动 UIScrollView 等 UI 追踪时会暂停。
> - `.common`：把定时器加入 Common Modes，滚动时也会跑。**通常业务推荐 `.common`**。
>
> 3️⃣ **强引用循环**：闭包里要用 `[weak self]`；selector 风格中 Timer 会强持有 target。
>
> 4️⃣ **销毁/停止**：调用 `invalidate()`；否则重复定时器会一直占着 RunLoop & 内存。
>
> 5️⃣ **容忍度 `tolerance`**：让系统合并唤醒，省电；一般设为 `≤ timeInterval * 0.1`。
>
> 6️⃣ **精度与漂移**：主线程卡顿/RunLoop 被占用 → 触发会延后；Timer 会按时间推进而非追帧补发。
>
> 7️⃣ **后台限制**：App 进后台后，普通 `Timer` 触发会被系统挂起（除非特定后台模式）。不要指望后台长期走时钟，改用推送、`BGTaskScheduler`、VoIP、定位等系统能力。

* 闭包风格（推荐）

  ```swift
  class Foo {
      private var timer: Timer?
  
      func start() {
          timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] t in
              guard let self else { return }
              // 你的逻辑
              print("tick: \(Date())")
          }
          // 注意 RunLoop 模式（见下方）
          RunLoop.current.add(timer!, forMode: .common)
          // 可选：容忍度，省电
          timer?.tolerance = 0.1
      }
  
      func stop() {
          timer?.invalidate()
          timer = nil
      }
  }
  ```

* `selector` 风格（**ObjC** 兼容）

  * 创建/定义 定时器

    ```swift
    timer = Timer.scheduledTimer(timeInterval: 1.0,
                                 target: self,
                                 selector: #selector(tick),
                                 userInfo: nil,
                                 repeats: true)
    ```

  * 手动添加到 RunLoop

    ```swift
    RunLoop.current.add(timer!, forMode: .common)
    ```

  * 定时器方法实现

    ```swift
    @objc private func tick() {
        // ...
    }
    ```

##### <span id="jobs-toc-heading-246" data-jobs-toc="v2">12.1.2、`DispatchSourceTimer`（GCD 计时器） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ **不依赖 RunLoop**，任何队列都能准点触发；更适合“服务型”任务。
>
> 2️⃣ **必须 `resume()` 一次**（新建时是 suspended）。
>
> 3️⃣ **`leeway` 非常重要**：合适的 leeway 能显著省电。
>
> 4️⃣ **线程安全**：回调在你指定的队列上，不要在里头做重 UI；要回主线程就 `DispatchQueue.main.async {}`。
>
> 5️⃣ **取消后不可复用**：取消即废，需重建。

```swift
final class Ticker {
    private var timer: DispatchSourceTimer?

    func start() {
        let queue = DispatchQueue(label: "com.example.ticker")
        let t = DispatchSource.makeTimerSource(queue: queue)
        t.schedule(deadline: .now() + 1.0,        // 首次延迟
                   repeating: 1.0,                 // 周期
                   leeway: .milliseconds(100))     // 容忍度（省电）
        t.setEventHandler { [weak self] in
            // 后台队列执行
            self?.doWork()
        }
        t.resume()     // ⚠️ 必须 resume 一次
        timer = t
    }

    func stop() {
        timer?.cancel()  // 终止事件源
        timer = nil
    }

    private func doWork() { /* ... */ }
}
```

##### <span id="jobs-toc-heading-247" data-jobs-toc="v2">12.1.3、`CADisplayLink`（逐帧定时）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ **用途**：自绘动画、游戏循环、进度条平滑更新。
> 2️⃣ **不要用它** 做“每 1s 一次”的业务定时，浪费电。

```swift
class DisplayDriver {
    private var link: CADisplayLink?

    func start() {
        link = CADisplayLink(target: self, selector: #selector(step))
        // 跟随 UI 交互，用 common 模式
        link?.add(to: .main, forMode: .common)
        // iOS 15+（可选）更细的帧率范围
        // link?.preferredFrameRateRange = CAFrameRateRange(minimum: 30, maximum: 120, preferred: 60)
    }

    func stop() {
        link?.invalidate()
        link = nil
    }

    @objc private func step() {
        // 每帧调用；受屏幕刷新率影响
    }
}
```

##### <span id="jobs-toc-heading-248" data-jobs-toc="v2">12.1.4、`Combine` 的 `Timer.TimerPublisher`  <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **UIKit**

  ```swift
  import Combine
  
  final class VM {
      private var bag = Set<AnyCancellable>()
  
      func start() {
          Timer.publish(every: 1.0, on: .main, in: .common)
              .autoconnect()
              .sink { _ in
                  // 每秒触发
              }
              .store(in: &bag)
      }
  
      func stop() {
          bag.removeAll()
      }
  }
  ```

* **SwiftUI**

  > **特点**：响应式、易组合、和 SwiftUI 天然契合。
  > **本质**：仍受 RunLoop/队列与前台状态影响，精度 ≈ `Timer`。

  ```swift
  struct ContentView: View {
      @State private var tick = 0
      private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
  
      var body: some View {
          Text("tick: \(tick)")
              .onReceive(timer) { _ in
                  tick += 1
              }
      }
  }
  ```

##### <span id="jobs-toc-heading-249" data-jobs-toc="v2">12.1.5、[**Swift**](https://developer.apple.com/swift/)  并发的<u>软定时器</u>（`Task.sleep` / `Clock`） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> **优点**：无 RunLoop 依赖；天然支持取消；写法直观。
> **注意**：这不是系统级“定时器事件源”，而是协程里“睡眠 + 循环”的模式。不要在里头做阻塞工作；需要 UI 更新就回主线程。

* 最通用写法（所有系统版本可用）

  ```swift
  final class Worker {
      private var task: Task<Void, Never>?
  
      func start() {
          task = Task {
              while !Task.isCancelled {
                  // 你的逻辑
                  try? await Task.sleep(nanoseconds: 1_000_000_000) // 1s
              }
          }
      }
  
      func stop() {
          task?.cancel()
          task = nil
      }
  }
  ```

* 使用 Clock（较新的、更语义化的 API；如果你的 Swift/OS 支持）

  ```swift
  import Foundation
  
  let clock = ContinuousClock()   // 不受系统时间调整影响的单调时钟
  
  task = Task {
      var next = clock.now
      while !Task.isCancelled {
          next += .seconds(1)
          // do work
          try? await clock.sleep(until: next)
      }
  }
  ```

#### <span id="jobs-toc-heading-250" data-jobs-toc="v2">12.2、精度、耗电与后台的硬约束 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **精度现实**：移动端不追求纳秒级。主线程卡顿、CPU 负载、系统省电合并都会让你**延后**。

* **省电策略**：

  - 设定 `tolerance`（Timer）或合理 `leeway`（GCD）。
  - 不要把周期设得过小（<16ms 这类除非做音视频/动画）。
  - 业务上合并任务（批处理）替代高频唤醒。

* **后台限制（iOS）**：应用进入后台，普通 Timer/GCD 事件大概率被系统挂起。需要真正后台执行，用**系统支持的后台能力**：

  - `BGTaskScheduler`（后台处理/刷新）、
  - 后台音频、VoIP、定位、蓝牙等**特定**后台模式、
  - Push/静默推送（APNs + Background Fetch）。**不要**试图用定时器“偷跑”后台——会被系统杀/限。

#### <span id="jobs-toc-heading-251" data-jobs-toc="v2">12.3、`RunLoop` 模式与线程模型 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **模式**：

  - `.default`：普通事件。
  - `.tracking`：滚动跟踪等交互阶段。
  - `.common`：一个“标签集合”，把定时器加入 `.common` ⇒ 在多个模式下都有效（如边滚边触发）。
  - UI 层通用建议：把定时器加入 `.common`。

* **线程**：

  - `Timer` 绑定创建它的线程的 RunLoop。子线程需要手动跑 RunLoop。
  - `DispatchSourceTimer` 绑定 `DispatchQueue`，不需要 RunLoop。

#### <span id="jobs-toc-heading-252" data-jobs-toc="v2">12.4、典型场景代码片段 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 倒计时（UI 安全、不卡顿）

  ```swift
  final class Countdown {
      private var remain: Int
      private var timer: DispatchSourceTimer?
  
      init(seconds: Int) { self.remain = seconds }
  
      func start(tick: @escaping (Int) -> Void, done: @escaping () -> Void) {
          let q = DispatchQueue(label: "countdown")
          let t = DispatchSource.makeTimerSource(queue: q)
          t.schedule(deadline: .now(), repeating: 1, leeway: .milliseconds(50))
          t.setEventHandler { [weak self] in
              guard let self else { return }
              if self.remain <= 0 {
                  t.cancel()
                  DispatchQueue.main.async { done() }
                  return
              }
              self.remain -= 1
              DispatchQueue.main.async { tick(self.remain) }
          }
          t.resume()
          timer = t
      }
  
      func stop() {
          timer?.cancel()
          timer = nil
      }
  }
  ```

* 防抖/节流（主线程）

  ```swift
  /// 防抖（debounce）：只在“停止触发后一段时间”执行
  final class Debouncer {
      private var workItem: DispatchWorkItem?
  
      func schedule(after delay: TimeInterval, _ block: @escaping () -> Void) {
          workItem?.cancel()
          let item = DispatchWorkItem(block: block)
          workItem = item
          DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: item)
      }
  }
  ```

  ```swift
  /// 节流（throttle）：固定窗口内最多执行一次
  final class Throttler {
      private var lastFire: DispatchTime = .now()
      private var scheduled = false
  
      func call(interval: TimeInterval, _ block: @escaping () -> Void) {
          let now = DispatchTime.now()
          let delta = now.uptimeNanoseconds - lastFire.uptimeNanoseconds
          if delta >= UInt64(interval * 1_000_000_000) {
              lastFire = now
              block()
          } else if !scheduled {
              scheduled = true
              let delay = Double(UInt64(interval * 1_000_000_000) - delta) / 1_000_000_000
              DispatchQueue.main.asyncAfter(deadline: .now() + delay) { [weak self] in
                  guard let self else { return }
                  self.lastFire = .now()
                  self.scheduled = false
                  block()
              }
          }
      }
  }
  ```

#### <span id="jobs-toc-heading-253" data-jobs-toc="v2">12.5、`SwiftUI`@定时器 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **Timer + onReceive**：简单列表/倒计时 UI 用这个够了
* **`Task` + `sleep`**：在 `task { }` 里写循环，支持取消，逻辑更直
* **TimelineView**（做时间驱动的视图刷新，如表盘/秒针）比生 Timer 更语义化
* **不要在 View 里直接持有 GCD timer**；把它放到 **ViewModel**/**ObservableObject** 管理

#### <span id="jobs-toc-heading-254" data-jobs-toc="v2">12.6、时间来源与校正 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **系统时间 🆚 单调时钟**：用户改系统时钟可能影响基于<u>**挂钟时间**</u>的调度
  - 对抗：使用单调时间（GCD/Clock），或基于相对时间推进
  
* **长任务漂移**：如果每轮处理时间接近周期，漂移不可避免；控制回调里工作量，必要时异步化

* **纠偏策略**：记录基准 `Date/Instant`，每次计算“应该的下一次”而非<u>**当前时间 + 固定周期**</u>

### <span id="jobs-toc-heading-255" data-jobs-toc="v2">13、**`JSONDecoder`** <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* <font color=red>**标准 JSON格式 里，JSON对象的 key 永远是字符串**</font>

* **` enum CodingKeys : String, CodingKey`** ➤ 这是一个用字符串做 key 的 **CodingKey** 集合

* `keyDecodingStrategy` 🆚 `CodingKeys`

  * `JSONDecoder().keyDecodingStrategy = .convertFromSnakeCase` 这个开关可以直接全局打开
  * 最好写 `CodingKeys`。`keyDecodingStrategy`不是万能的
  * 没写 `CodingKeys` 时：用 keyDecodingStrategy 的规则。
  * 写了 `CodingKeys`：以 `CodingKeys` 为准（你手动指定是什么就是什么）。

* 当需要让一个 `struct` 或 `class` 遵守 <font color=red>**`Codable`**</font>（即，<font color=red>**`Codable`**</font> =  `Encodable` + ` Decodable`）协议时，[**Swift**](https://developer.apple.com/swift/)  默认会做 **属性名 ⇆ JSON key** 的自动映射：

  ```swift
  /// JSONDecoder解析字段@用keyDecodingStrategy处理Json字段名和模型名不一致
  func JSONDecoder_keyDecodingStrategy(){
  
      let json = """
      {
        "user_id": 1,
        "user_name": "Jobs"
      }
      """.data(using: .utf8)!
  
      struct User: Codable {
          let userId: Int
          let userName: String
      }
  
      do {
          let user = try JSONDecoder()
              .bykeyDecodingStrategy(.convertFromSnakeCase) // 👈 关键
              .decode(User.self, from: json)
          print(user.userId, user.userName) // 1 Jobs true
      } catch {
          print("❌ 解析失败：\(error)")
      }
  }
  ```

* 但是有些情况

  - 你的属性名和 **JSON** 字段名 **不一样**

  - 你需要 **手动控制映射**

  - 你想 **忽略某些字段**

    ```swift
    /// JSONDecoder解析字段@用CodingKeys处理Json字段名和模型名不一致以及忽略字段（age）
    func JSONDecoder_CodingKeys(){
    
        let json = """
        {
          "user_id": 1,
          "user_name": "Jobs"
        }
        """.data(using: .utf8)!
    
        struct User: Codable {
            let userId: Int
            let userName: String
            let age: Int? = nil  // 👈 想忽略:在下面的 `enum CodingKeys: String, CodingKey` 里面不做映射,并且给予默认值（否则语法错误）
            /// 模型名 = 服务器字段名
            /// 如果属性不写在 `CodingKeys` 里，就不会被编解码
            /// 结论：最好写 CodingKeys。keyDecodingStrategy不是万能的
            enum CodingKeys: String, CodingKey {
                case userId   = "user_id"
                case userName = "user_name"
            }
        }
    
        do {
            let user = try JSONDecoder().decode(User.self, from: json)
            print(user.userId, user.userName) // 1 Jobs true
        } catch {
            print("❌ 解析失败：\(error)")
        }
    }
    ```

* 进阶：手动实现 `init(from:)`

  ```swift
  /// CodingKeys 也常配合手写解析
  struct Person: Codable {
      var greeting: String
      var name: String
  
      enum CodingKeys: String, CodingKey {
          case greeting
          case name
      }
  
      init(from decoder: Decoder) throws {
          let container = try decoder.container(keyedBy: CodingKeys.self)
          greeting = try container.decode(String.self, forKey: .greeting)
          name = try container.decode(String.self, forKey: .name)
      }
  }
  ```

### <span id="jobs-toc-heading-256" data-jobs-toc="v2">14、<font id=Subscript color=red>`Subscript`</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* `subscript` = 带参数的**计算属性**，用 `[]` 语法访问。用来让自定义的类型，也能像数组 / 字典那样 `obj[...]` 取值、改值。

* 经典案例

  * 安全取`Array`

    ```swift
    extension Array {
        /// 安全读：越界返回 nil，不 crash
        subscript(safe index: Int) -> Element? {
            indices.contains(index) ? self[index] : nil
        }
    }
    ```

  * 安全取`Dictionary`.`Value`

    ```swift
    extension Dictionary {
        /// 语义化安全读：其实就是 self[key]
        subscript(safe key: Key) -> Value? {
            self[key]      // 这里会调用标准库原来的 subscript(key:)
        }
    }
    ```

  * 安全取字符`String`.`Character`

    ```swift
    public extension String {
        /// 安全取字符
        subscript(_ index: Int) -> Character? {
            guard index >= 0 && index < count else { return nil }
            let i = self.index(startIndex, offsetBy: index)
            return self[i]
        }
    }
    ```

  * 安全取`UITableViewCell`

    ```swift
    extension UITableView {
        /// 校验 IndexPath 是否在当前 tableView 的有效范围内
        private func isValid(indexPath: IndexPath) -> Bool {
            let section = indexPath.section
            let row = indexPath.row
    
            guard section >= 0, row >= 0 else { return false }
            guard section < numberOfSections else { return false }
            guard row < numberOfRows(inSection: section) else { return false }
            return true
        }
        /// 通过 IndexPath 安全获取 cell：越界 / 不存在 返回 nil
        subscript(safe indexPath: IndexPath) -> UITableViewCell? {
            guard isValid(indexPath: indexPath) else { return nil }
            return cellForRow(at: indexPath)
        }
        /// 通过 section / row 安全获取 cell：越界 / 不存在 返回 nil
        subscript(section s: Int, row r: Int) -> UITableViewCell? {
            let indexPath = IndexPath(row: r, section: s)
            return self[safe: indexPath]
        }
    }
    ```

  * 安全取`UICollectionViewCell`

    ```swift
    extension UICollectionView {
        /// 校验 IndexPath 是否在当前 collectionView 的有效范围内
        private func isValid(indexPath: IndexPath) -> Bool {
            let section = indexPath.section
            let item = indexPath.item
    
            guard section >= 0, item >= 0 else { return false }
            guard section < numberOfSections else { return false }
            guard item < numberOfItems(inSection: section) else { return false }
            return true
        }
        /// 通过 IndexPath 安全获取 cell：越界 / 不存在 返回 nil
        subscript(safe indexPath: IndexPath) -> UICollectionViewCell? {
            guard isValid(indexPath: indexPath) else { return nil }
            return cellForItem(at: indexPath)
        }
        /// 通过 section / item 安全获取 cell：越界 / 不存在 返回 nil
        subscript(section section: Int, item item: Int) -> UICollectionViewCell? {
            let indexPath = IndexPath(item: item, section: section)
            return self[safe: indexPath]
        }
    }
    ```

### <span id="jobs-toc-heading-257" data-jobs-toc="v2">15、<font color=red>**`inout`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> - <font color=red>**`inout`**</font> 用来 **把参数当作引用传递**（类似 **C++** 的引用 / 指针，或者 **Objc** 的 `&` 参数）
> - 默认情况下，[**Swift**](https://developer.apple.com/swift/) 的函数参数是 **值传递**，函数里修改不会影响外部
> - 用 <font color=red>**`inout`**</font> 修饰后，函数里修改的就是外部变量本身

#### <span id="jobs-toc-heading-258" data-jobs-toc="v2">15.1、基本用法 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 为什么要写 `&`
> - [**Swift**](https://developer.apple.com/swift/) 很强调安全性，不允许你<u>无意中</u>把一个值传进去就被函数改掉。
> - `&` 是一个 **显式标记**，告诉编译器和读代码的人：⚠️ 这个函数会修改传进去的值。

```swift
func addTen(to number: inout Int) {
    number += 10
}

var value = 5
addTen(to: &value)   // 传参时要加 & 符号
print(value)         // 15
```

#### <span id="jobs-toc-heading-259" data-jobs-toc="v2">15.2、[**参数传递的比较**](#普通参数传递🆚inout参数传递) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-260" data-jobs-toc="v2">15.3、<font color=red>**`inout`**</font>的限制 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 只能传变量，不能传常量 / 字面量

  ```swift
  var a = 10
  addTen(to: &a)   // ✅ OK
  
  addTen(to: &5)   // ❌ 报错：不能直接传字面量
  ```

* **不能默认值**（比如 `inout Int = 0` 这种写法不行）

* **不能和可变参数 `...` 一起用**

#### <span id="jobs-toc-heading-261" data-jobs-toc="v2">15.4、使用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 交换两个变量

  ```swift
  func mySwap<T>(_ a: inout T, _ b: inout T) {
      let tmp = a
      a = b
      b = tmp
  }
  
  var x = 1, y = 2
  mySwap(&x, &y)
  print(x, y) // 2 1
  ```

* 原地修改集合

  ```swift
  func doubleAll(_ numbers: inout [Int]) {
      for i in numbers.indices {
          numbers[i] *= 2
      }
  }
  
  var list = [1, 2, 3]
  doubleAll(&list)
  print(list)  // [2, 4, 6]
  
  ```

#### <span id="jobs-toc-heading-262" data-jobs-toc="v2">15.5、底层理解 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> `inout` 本质上是 **Copy-In Copy-Out**：

- 调用时，把变量的地址传进函数。
- 函数内部操作的是临时引用。
- 函数返回时，把修改同步回原变量。

所以它比真正的<u>**指针**</u>安全一些，但语义上等价于<u>**引用传递**</u>

### <span id="jobs-toc-heading-263" data-jobs-toc="v2">16、[**Swift**](https://developer.apple.com/swift/) 数值类型 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-264" data-jobs-toc="v2">16.1、整数类型（内建） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 来源：**[Swift](https://developer.apple.com/swift/) 标准库 (Swift Standard Library)** 

* 有符号整数 (signed)
  * `Int`：默认整数类型（和平台位宽一致，32 位系统上就是 32 位，64 位系统上就是 64 位）
  * `Int8`：8 位，范围 -128 ~ 127
  * `Int16`：16 位，范围 -32,768 ~ 32,767
  * `Int32`：32 位，范围 -2,147,483,648 ~ 2,147,483,647
  * `Int64`：64 位，范围 -9,223,372,036,854,775,808 ~ 9,223,372,036,854,775,807
* 无符号整数 (unsigned)
  * `UInt`：**和平台位宽一致**
  * `UInt8`：0 ~ 255
  * `UInt16`：0 ~ 65,535
  * `UInt32`：0 ~ 4,294,967,295
  * `UInt64`：0 ~ 18,446,744,073,709,551,615

#### <span id="jobs-toc-heading-265" data-jobs-toc="v2">16.2、浮点数类型（内建） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 来源：[**Swift**](https://developer.apple.com/swift/) **标准库 (Swift Standard Library)** 
>
> [**Swift**](https://developer.apple.com/swift/) 遵循 **IEEE 754** 标准

* `Float`：32 位浮点数（约 6 位十进制精度）
* `Double`：64 位浮点数（约 15 位十进制精度）
* `Float16`：16 位半精度浮点数（精度低，常用于图形/机器学习优化）
* `Float80`：80 位扩展精度浮点数（仅在某些平台可用，比如 **macOS** 的 `x86_64`；**Apple Silicon** 上已经没有）

#### <span id="jobs-toc-heading-266" data-jobs-toc="v2">16.3、其他数值相关类型 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* `Decimal`（来自 **`Foundation`**）：高精度十进制浮点数，常用于金融/货币计算，避免 `Double` 的精度误差。
* `NSNumber`（来自 **`Foundation`**，**Objc** 桥接）：可以包装 **Int**、**Float**、**Double**、**Bool** 等。
* `CGFloat`（来自 **CoreGraphics**）：<font color=red>**在 32 位平台是 `Float`，在 64 位平台是 `Double`，常用于 UI 框架。**</font>

#### <span id="jobs-toc-heading-267" data-jobs-toc="v2">16.4、特殊类型 / 标记 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* `Bool`：严格来说不是数值类型，但只有 `true` / `false`，底层存储为 1 bit/1 byte。
* `Character`、`UnicodeScalar` 虽然能转成数值（`asciiValue` / `value`），但不算数值类型。
* `SIMD` 向量类型（`SIMD2<Float>`、`SIMD4<Double>` 等）：Apple 针对并行计算/Metal 提供的数值向量。

### <span id="jobs-toc-heading-268" data-jobs-toc="v2">17、<font id=swift关键字用作变量名>[**Swift**](https://developer.apple.com/swift/)关键字用作变量名</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 将[**Swift**](https://developer.apple.com/swift/)关键字用反引号包起来

```swift
let `class` = "Jobs"
print(`class`)   // 输出 "Jobs"
```

### <span id="jobs-toc-heading-269" data-jobs-toc="v2">18、[**Swift**](https://developer.apple.com/swift/)方法的重载 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 在 [**Swift**](https://developer.apple.com/swift/) 里，只要 **方法签名（方法名 + 参数标签 + 参数类型）不同**，就可以视为不同的方法，不会冲突。

```swift
func resizableImage(edge: UIEdgeInsets = UIEdgeInsets(top: 10.h,
                                                      left: 20.w,
                                                      bottom: 10.h,
                                                      right: 20.w)) -> UIImage {
    return self.resizableImage(
        withCapInsets: edge,
        resizingMode: .stretch
    )
}
```

### <span id="jobs-toc-heading-270" data-jobs-toc="v2">19、[**Swift**](https://developer.apple.com/swift/).<font color=red>**extension**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> **能做的事**：
>
> * 添加 **计算属性**（不能加存储属性）
> * 添加 **方法**（实例方法、静态方法）
> * 添加 **下标**
> * 添加 **嵌套类型**
> * 添加 **协议适配**
>
> **能做的事**：
>
> * 不能加存储属性
> * 不能 <font color=red>**@override**</font>

#### <span id="jobs-toc-heading-271" data-jobs-toc="v2">19.1、[**Swift**](https://developer.apple.com/swift/).<font color=red>**extension**</font>的基本使用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> [**Swift**](https://developer.apple.com/swift/) 里面 <font color=red>**extension**</font> 可以加在任何类型上，不局限于类（<font color=red>**class**</font>），也可以是 <font color=red>**struct**</font>、<font color=red>**enum**</font>、甚至 <font color=red>**protocol**</font>

* **class**

  ```swift
  class Dog {
      var name: String
      init(name: String) { self.name = name }
  }
  
  extension Dog {
      func bark() { print("\(name) is barking!") }
  }
  
  let d = Dog(name: "Buddy")
  d.bark()  // Buddy is barking!
  ```

* **struct**

  ```swift
  struct Point {
      var x: Double
      var y: Double
  }
  
  extension Point {
      var distance: Double {
          sqrt(x * x + y * y)
      }
  }
  
  let p = Point(x: 3, y: 4)
  print(p.distance)  // 5.0
  
  ```

* **enum**

  ```swift
  enum Direction {
      case north, south, east, west
  }
  
  extension Direction {
      var description: String {
          switch self {
          case .north: return "⬆️"
          case .south: return "⬇️"
          case .east:  return "➡️"
          case .west:  return "⬅️"
          }
      }
  }
  
  print(Direction.north.description)  // ⬆️
  ```

* **protocol**

  ```swift
  protocol Flyable {
      func fly()
  }
  
  // 提供默认实现（伪继承）
  extension Flyable {
      func fly() {
          print("Default flying...")
      }
  }
  
  struct Bird: Flyable {}
  Bird().fly()  // Default flying...
  ```

#### <span id="jobs-toc-heading-272" data-jobs-toc="v2">19.2、[**Swift**](https://developer.apple.com/swift/).<font color=red>**extension**</font>的限制使用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> ```swift
> extension <类型> where <条件> {
>     // 只有满足条件时才生效的方法 / 属性
> }
> ```

* 扩展只对 `String?` 生效，`Int?` 就不能用

  ```swift
  extension Optional where Wrapped == String {
      var isEmptyOrNil: Bool {
          return self?.isEmpty ?? true
      }
  }
  
  let a: String? = nil
  print(a.isEmptyOrNil)  // true
  
  let b: String? = ""
  print(b.isEmptyOrNil)  // true
  ```

### <span id="jobs-toc-heading-273" data-jobs-toc="v2">20、返回类对象 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **Objc**写法

  ```objective-c
  UITableViewCell.class
  ```

* [**Swift**](https://developer.apple.com/swift/)写法

  ```swift
  UITableViewCell.self
  ```

### <span id="jobs-toc-heading-274" data-jobs-toc="v2">21、[**Swift**](https://developer.apple.com/swift/).**Actor**（高阶用法） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> ➤ `class` 是多线程「共享内存，自己小心加锁」
>  ➤ `actor` 是「默认不共享内存，[**Swift**](https://developer.apple.com/swift/)  编译器帮你保证不会同时访问」

* **Actor** 是什么？

  * **Actor = 一种引用类型（像 class 一样），但默认是线程安全的。**（[**Swift**](https://developer.apple.com/swift/) 5.5 引入）

  * 它和 `class` 一样是**引用类型**，有 `init`，可以继承协议，甚至也能继承 `NSObject`

  * **内部状态隔离**

    - `actor` 的存储属性不能被外部直接并发访问，访问时必须通过 `await`。
    - 编译器会强制你写 `await`，防止误用。

  * **非隔离方法 (`nonisolated`)**

    > 如果方法内部没有访问受保护的状态，可以标记为 `nonisolated`，这样外部调用时就不需要 `await`：

    ```swift
    actor Logger {
        nonisolated func version() -> String {
            "1.0"
        }
    }
    print(Logger().version())  // 不需要 await
    ```

  * 但它的关键特性是：
    - **内部状态是受保护的**，只能在同一个「执行上下文」里访问，避免多线程数据竞争
    - **通过异步消息传递来隔离并发访问**
    
  * <font color=red>**`@MainActor`**</font>

    > 特殊的 actor，保证代码在主线程执行

    ```swift
    @MainActor
    class ViewModel {
        func updateUI() {
            // 一定在主线程
        }
    }
    ```

* [**和类的区别**](#Actor🆚Class)

* 使用场景

  * **如果你写的 App 逻辑都在主线程（比如常规 UI 逻辑），可能一辈子用不到 `actor`**
  * 但如果你写 **网络请求层、数据库层、后台任务、并发算法**，`actor` 就能替代锁和队列，大幅降低线程安全的复杂度
  * 需要保证 **线程安全** 的全局共享对象（计数器、缓存、数据库 session）
  * 替代手动加锁的场景
  * **iOS.SwiftUI**里常用来保证 UI 更新一定在主线程
  
* 基本用法

  ```swift
  actor Counter {
      private var value = 0
      
      func increment() {
          value += 1
      }
      
      func getValue() -> Int {
          value
      }
  }
  ```

  ```swift
  let counter = Counter()
  
  // actor 的方法默认是隔离的，要用 await
  Task {
      await counter.increment()
      let v = await counter.getValue()
      print(v)
  }
  ```

### <span id="jobs-toc-heading-275" data-jobs-toc="v2">22、<font color=red>**@available**</font> 的使用示例 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-276" data-jobs-toc="v2">22.1、基本语法 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
@available(平台名称 版本号, introduced: 引入版本, deprecated: 弃用版本, obsoleted: 废弃版本, message: "提示信息")
```

| 平台名称 | 说明           |
| -------- | -------------- |
| iOS      | 适用于 iOS     |
| macOS    | 适用于 macOS   |
| tvOS     | 适用于 tvOS    |
| watchOS  | 适用于 watchOS |
| *        | 适用于所有平台 |

#### <span id="jobs-toc-heading-277" data-jobs-toc="v2">22.2、常见写法示例 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 指定可用平台和版本

  ```swift
  @available(iOS 15.0, *)
  func useModernAPI() {
      print("仅在 iOS 15.0+ 可用")
  }
  ```

* 多平台版本分别声明

  ```swift
  @available(iOS 15.0, macOS 12.0, *)
  func crossPlatformFeature() {
      print("多平台版本要求")
  }
  ```

* 弃用（**`Deprecated`**）和废弃（**`Obsoleted`**）

  * 编译器会警告：“已弃用，请改用 newAPI()”。

    ```swift
    @available(iOS, deprecated: 16.0, message: "请改用 newAPI()")
    func oldAPI() {
        print("旧方法")
    }
    ```

  * `obsoleted` 会导致 **编译错误**（无法再使用）。

    ```swift
    @available(iOS, obsoleted: 18.0, message: "此方法在 iOS 18 后不可用")
    func removedAPI() {}
    ```

* 同时指定 **`introduced`** / **`deprecated`** / **`obsoleted`**

  ```swift
  @available(iOS, introduced: 13.0, deprecated: 17.0, obsoleted: 18.0, message: "请迁移到新版本接口")
  func lifecycleAPI() {
      print("生命周期管理API")
  }
  ```

* 仅标记弃用信息

  ```swift
  @available(*, deprecated, message: "不再推荐使用")
  func legacyFunc() {}
  ```

* 限定某平台不可用

  ```swift
  /// 在 macOS 环境下编译会直接报错。
  @available(macOS, unavailable)
  func iOSOnlyFeature() {
      print("此功能仅支持 iOS，不支持 macOS")
  }
  ```

* 结合 <font color=red>#available</font> 动态判断

  ```swift
  if #available(iOS 17.0, *) {
      useModernAPI()
  } else {
      useLegacyAPI()
  }
  ```

* 标记类或结构体

  ```swift
  @available(iOS 16.0, *)
  class ModernViewController: UIViewController {
      // ...
  }
  ```

### <span id="jobs-toc-heading-278" data-jobs-toc="v2">23、嵌套定义 **<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>**</span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-279" data-jobs-toc="v2">23.1、嵌套 <font color=red>class</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
class Outer {
    class Inner {
        func say() {
            print("👋 Inner class")
        }
    }
}

// 使用：
let inner = Outer.Inner()
inner.say()
```

#### <span id="jobs-toc-heading-280" data-jobs-toc="v2">23.2、嵌套 <font color=red>struct</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
struct Container {
    struct Item {
        let name: String
    }
}

// 使用：
let i = Container.Item(name: "🍎 Apple")
print(i.name)
```

#### <span id="jobs-toc-heading-281" data-jobs-toc="v2">23.3、嵌套 <font color=red>enum</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
class DownloadManager {
    enum Status {
        case idle
        case downloading
        case finished
    }
}

// 使用：
let s: DownloadManager.Status = .downloading
print("状态：\(s)")
```

#### <span id="jobs-toc-heading-282" data-jobs-toc="v2">23.4、嵌套 <font color=red>protocol</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
class Player {
    protocol Delegate {
        func didScore(points: Int)
    }
}
```

> ```swift
> class Coach: Player.Delegate {
>      func didScore(points: Int) {
>          print("👏 Scored \(points)")
>      }
> }
> ```

#### <span id="jobs-toc-heading-283" data-jobs-toc="v2">23.5、嵌套 <font color=red>actor</font>（[**Swift**](https://developer.apple.com/swift/) 5.5+）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
class DataCenter {
    actor Storage {
        private var data: [String: String] = [:]

        func save(key: String, value: String) {
            data[key] = value
        }
    }
}

// 使用：
let s = DataCenter.Storage()
Task {
    await s.save(key: "name", value: "Jobs")
}
```

#### <span id="jobs-toc-heading-284" data-jobs-toc="v2">23.6、嵌套 <font color=red>func</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
func outer() {
    func inner(_ text: String) {
        print("💬", text)
    }

    inner("Hello from inner function")
}

outer()
```

#### <span id="jobs-toc-heading-285" data-jobs-toc="v2">23.7、🚫不支持嵌套的（仅备注）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
func badExample() {
    // ❌ 以下会报错：
    // class Inner {}     // ❌ 不能定义类
    // struct S {}        // ❌ 不能定义结构体
    // enum E {}          // ❌ 不能定义枚举
}
```

### <span id="jobs-toc-heading-286" data-jobs-toc="v2">24、<font color=red>`typealias`</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* ```swift
  func example() {
      typealias IntHandler = (Int) -> Void
  
      func run(handler: IntHandler) {
          handler(42)
      }
  
      run { print("🎯 \($0)") }
  }
  
  example()
  ```

* ```swift
  struct Network {
      typealias Completion = (Bool) -> Void
  
      func request(done: Completion) {
          done(true)
      }
  }
  
  // 使用：
  Network().request { success in
      print("✅ 成功: \(success)")
  }
  ```

### <span id="jobs-toc-heading-287" data-jobs-toc="v2">25、编译器（方法过期）警告抑制 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
@available(iOS, introduced: 2.0, obsoleted: 13.0)
@available(*, deprecated, message: "Use UIWindowScene.keyWindow instead on iOS 13+")
public func legacyKeyWindowPreiOS13() -> UIWindow? {
    return UIApplication.shared.keyWindow ?? UIApplication.shared.windows.first
}
```

### <span id="jobs-toc-heading-288" data-jobs-toc="v2">26、按钮的配置项 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 在**Objc**里面，按钮的配置项`UIButtonConfiguration`是专门以类的形式出现的

  > ```objective-c
  > UIKIT_EXTERN API_AVAILABLE(ios(15.0), tvos(15.0)) API_UNAVAILABLE(watchos) NS_SWIFT_UI_ACTOR
  > @interface UIButtonConfiguration : NSObject <NSCopying, NSSecureCoding>
  > /// TODO
  > @end
  > ```

* 而在[**Swift**](https://developer.apple.com/swift/)里面，按钮的配置项`UIButton.Configuration`是以类的内部结构体的形式出现的

  > ```swift
  > @available(iOS 15.0, tvOS 15.0, *)
  > @available(watchOS, unavailable)
  > extension UIButton {
  >     public struct Configuration : Hashable {/*TODO*/}
  > }
  > ```

  ```swift
  UIButton(type: .system).byConfiguration { c in
      c = UIButton.Configuration.filled()
          .byTitle(title)
          .byImage(image)
          .byImagePadding(8)
          .byBaseForeground(.white)
          .byBaseBackground(.systemBlue)
          .byTitleAlignment(.center)
          .byContentInsets(.init(top: 8, leading: 12, bottom: 8, trailing: 12))
  }
  ```

### <span id="jobs-toc-heading-289" data-jobs-toc="v2">27、iOS模拟器剔除 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
#if targetEnvironment(simulator)
/// TODO
#else
/// TODO
#endif
```

### <span id="jobs-toc-heading-290" data-jobs-toc="v2">28、<font color=red>**guard** 🆚 **if**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 1️⃣ `guard` 后面需要的是**布尔条件**或**可选绑定**，而不是对象本身；
>
> 2️⃣ `guard ... else { ... }` 的 `else` 分支里**必须提前退出当前作用域**（`return/throw/continue/break`），不能在里头“赋个默认值然后继续”。

#### <span id="jobs-toc-heading-291" data-jobs-toc="v2">28.1、参入校验 + 早退出 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
func pay(_ amount: Decimal?) {
    guard let amount, amount > 0 else {
        showToast("金额非法")
        return
    }
    doPay(amount)
}
```

```objective-c
- (void)pay:(NSDecimalNumber *)amount {
    if (!amount || [amount compare:@0] != NSOrderedDescending) {
        [self showToast:@"金额非法"];
        return;
    }
    [self doPay:amount];
}
```

#### <span id="jobs-toc-heading-292" data-jobs-toc="v2">28.2、Optional 绑定 🆚 判空取值 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
guard let user = user else { return }
print(user.name)
```

```objective-c
if (!user) return;
NSLog(@"%@", user.name);
```

#### <span id="jobs-toc-heading-293" data-jobs-toc="v2">28.3、多条件拍平（减少嵌套）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
func submit(token: String?, payload: Data?) {
    guard let token, !token.isEmpty else { return }
    guard let payload, !payload.isEmpty else { return }
    send(token: token, payload: payload)
}
```

```objective-c
- (void)submitWithToken:(NSString *)token payload:(NSData *)payload {
    if (!token.length) return;
    if (!payload.length) return;
    [self sendWithToken:token payload:payload];
}
```

#### <span id="jobs-toc-heading-294" data-jobs-toc="v2">28.4、循环中过滤（continue/break）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
for item in items {
    guard item.isValid else { continue }
    process(item)
}
```

```objective-c
for (Item *item in items) {
    if (!item.isValid) { continue; }
    [self process:item];
}
```

#### <span id="jobs-toc-heading-295" data-jobs-toc="v2">28.5、有则用传入、无则默认 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
let request = withdraw ?? JXWalletWithdrawRequest()
```

```objective-c
JXWalletWithdrawRequest *request = withdraw ?: [JXWalletWithdrawRequest new]; // GNU 扩展
// 或标准三目：withdraw ? withdraw : [JXWalletWithdrawRequest new];
```

#### <span id="jobs-toc-heading-296" data-jobs-toc="v2">28.6、抛错/失败即退出 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
func load(path: String?) throws -> Data {
    guard let path, !path.isEmpty else { throw LoadError.missingPath }
    return try Data(contentsOf: URL(fileURLWithPath: path))
}
```

```objective-c
- (NSData *)load:(NSString *)path error:(NSError **)error {
    if (!path.length) {
        if (error) *error = [NSError errorWithDomain:@"Load" code:1 userInfo:nil];
        return nil;
    }
    return [NSData dataWithContentsOfFile:path];
}
```

#### <span id="jobs-toc-heading-297" data-jobs-toc="v2">28.7、 初始化流程中的“守卫” <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
init?(config: Config?) {
    guard let c = config, c.isValid else { return nil }
    self.config = c
}
```

```objective-c
- (instancetype)initWithConfig:(Config *)config {
    if (self = [super init]) {
        if (!config || !config.isValid) return nil;
        _config = config;
    }
    return self;
}
```

#### <span id="jobs-toc-heading-298" data-jobs-toc="v2">28.8、清理/收尾（<font color=red>**`defer`**</font> 对比） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
func work() {
    open()
    defer { close() }              // 无论中间 guard 提前 return 与否都会执行
    guard ready else { return }
    run()
}
```

```objective-c
- (void)work {
    [self open];
    @try {
        if (!self.ready) return;
        [self run];
    }
    @finally {
        [self close];
    }
}
```

### <span id="jobs-toc-heading-299" data-jobs-toc="v2">29、<font color=red>**`as`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-300" data-jobs-toc="v2">29.1、<font color=red>**`as`**</font> ➤ 编译期**上转型/桥接/字面量定型** <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **上转型**（子 → 父/协议）：总是安全、无需运行时检查。

  ```swift
  let btn: UIButton = UIButton()
  let view: UIView = btn as UIView        // 子类到父类
  let p: UIAppearance = btn as UIAppearance // 遵循的协议
  ```

* **桥接到 ObjC/Foundation 类型**：

  ```swift
  let s: String = "hi"
  let ns: NSString = s as NSString        // Swift ↔︎ ObjC 桥接
  ```

* **把字面量/泛型值定型**：

  ```swift
  let x = 1 as Double                     // 指定字面量类型
  let any: Any = btn as Any
  ```

#### <span id="jobs-toc-heading-301" data-jobs-toc="v2">29.2、<font color=red>**`as?`**</font> ➤ **可选向下转型**，失败返回 `nil` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
let v: UIView = UIButton()
let b1 = v as? UIButton                 // Optional<UIButton>
let b2 = v as? UILabel                  // nil
if let button = b1 { button.setTitle("OK", for: .normal) }
```

#### <span id="jobs-toc-heading-302" data-jobs-toc="v2">29.3、<font color=red>**`as!`**</font> ➤ **强制向下转型**，失败崩溃 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 只有在你**百分百**确定类型时才用；否则用 <font color=red>**`as?`**</font>：

```swift
let v: UIView = UIButton()
let b = v as! UIButton                  // 若不是 UIButton 会崩溃
```

### <span id="jobs-toc-heading-303" data-jobs-toc="v2">30、<font color=red>**`defer`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> <font color=red>**`defer`**</font> = **作用域退出时必执行的收尾代码（栈式执行）**  
> 类似 `finally`，但更严格、与作用域强绑定

#### <span id="jobs-toc-heading-304" data-jobs-toc="v2">30.1、核心语义（必须掌握） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **触发时机**：离开“当前作用域”时执行

  * 函数 / `init` / `deinit`
  * `do` 块
  * 循环体

* **无论路径都会执行**：

  * 正常结束 ✅  
  * `return` ✅  
  * `throw` ✅  
  * `break / continue` ✅  

* **执行顺序（重点）**：

  > **后注册 → 先执行（LIFO，栈）**

```swift
defer { print("A") }
defer { print("B") }
defer { print("C") }

// 输出：C → B → A
```

#### <span id="jobs-toc-heading-305" data-jobs-toc="v2">30.2、作用域绑定（非常关键） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> <font color=red>**`defer`**</font> 绑定的是“最近的作用域”，不是整个函数

```swift
func f() {
    defer { print("A") }       // 退出 f 时执行

    do {
        defer { print("B") }   // 退出 do 时执行（更早）
        return
    }
}
```

```swift
// 输出：B → A（内层先退出）
```

#### <span id="jobs-toc-heading-306" data-jobs-toc="v2">30.3、变量捕获（容易误解） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> <font color=red>**`defer`**</font> 中变量是“执行时取值”，不是注册时

```swift
var x = 1

defer { print(x) }

x = 2
// 输出：2
```

✅ 如果需要“快照”

```swift
let snapshot = x
defer { print(snapshot) }
```

#### <span id="jobs-toc-heading-307" data-jobs-toc="v2">30.4、async 场景（现代 Swift 必会） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
func work() async {
    let t = Task { await poll() }

    defer { t.cancel() }

    await use()
}
```

👉 常见用途：

* 任务取消
* 资源释放
* loading / HUD 收尾

⚠️ 限制：

* <font color=red>**`defer`**</font> 本身不能 `async / throws`
* 但可以写：

```swift
defer {
    try? something()
}
```

#### <span id="jobs-toc-heading-308" data-jobs-toc="v2">30.5、不会执行的情况 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

以下情况 <font color=red>**`defer`**</font> **不会执行**：

* `fatalError()`
* `preconditionFailure()`
* `abort()`
* 进程被杀

```swift
func crash() {
    defer { print("❌ 不会执行") }
    fatalError("boom")
}
```

#### <span id="jobs-toc-heading-309" data-jobs-toc="v2">30.6、⚠️ 最大坑：作用域错位（异步 / 逃逸闭包） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> <font color=red>**`defer`**</font> 只跟“当前作用域”绑定，不会等待异步

❌ 错误示例

```swift
func fetch() {
    let conn = Connection()

    defer { conn.close() }            // 函数结束就执行

    URLSession.shared.dataTask(with: url) { _,_,_ in
        use(conn)                     // ❌ conn 可能已关闭
    }.resume()
}
```

👉 问题本质：

> `defer` 跟函数走，不跟异步任务走

✅ 正确做法

✔️ 绑定到 async 作用域

```swift
func fetchBetter() async throws -> Data {
    let conn = Connection()
    defer { conn.close() }

    return try await conn.request()
}
```

✔️ 或绑定到闭包内部

```swift
URLSession.shared.dataTask(with: url) { _,_,_ in
    let conn = Connection()
    defer { conn.close() }

    // ...
}.resume()
```

#### <span id="jobs-toc-heading-310" data-jobs-toc="v2">30.7、锁 & 并发（经典误用） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

❌ 错误：锁提前释放

```swift
lock.lock()
defer { lock.unlock() }

DispatchQueue.global().async {
    work() // ❌ 已经 unlock
}
```

✅ 正确方式

✔️ 非逃逸闭包

```swift
lock.lock()
defer { lock.unlock() }

block()
```

✔️ 锁放进闭包

```swift
DispatchQueue.global().async {
    lock.lock()
    defer { lock.unlock() }

    work()
}
```

✔️ 更推荐（现代写法）

* 串行队列
* actor（彻底避免锁）

#### <span id="jobs-toc-heading-311" data-jobs-toc="v2">30.8、性能注意（热路径） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> <font color=red>**`defer`**</font> 很轻，但不是 0 成本

❌ 高频循环中滥用

```swift
for x in xs {
    defer { ... } // 每次都会注册
}
```

✅ 优化方式

```swift
for x in xs {
    do {
        acquire()
        defer { release() }
        work(x)
    }
}
```

#### <span id="jobs-toc-heading-312" data-jobs-toc="v2">30.9、使用建议（工程实践） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

优先使用在：

* **资源释放**：文件 / 连接 / 句柄

* **状态恢复**：loading / UI 状态

* **对称操作**：lock / unlock

#### <span id="jobs-toc-heading-313" data-jobs-toc="v2">30.10、一句话总结 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> <font color=red>**`defer`**</font> = **作用域级 finally + 栈式收尾机制**

### <span id="jobs-toc-heading-314" data-jobs-toc="v2">31、**`UIAlertController`** <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* `UIAlertController`内置输入框

  ```swift
  @available(iOS 8.0, *)
  @MainActor open class UIAlertController : UIViewController {
      public convenience init(title: String?, message: String?, preferredStyle: UIAlertController.Style)
      open func addAction(_ action: UIAlertAction)
      open var actions: [UIAlertAction] { get }
      @available(iOS 9.0, *)
      open var preferredAction: UIAlertAction?
      open func addTextField(configurationHandler: ((UITextField) -> Void)? = nil) // ✅
      open var textFields: [UITextField]? { get } // ✅
      open var title: String?
      open var message: String?
      open var preferredStyle: UIAlertController.Style { get }
      @available(iOS 16.0, *)
      open var severity: UIAlertControllerSeverity
  }
  ```

### <span id="jobs-toc-heading-315" data-jobs-toc="v2">32、**`NSProxy`** <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* [**Swift**](https://developer.apple.com/swift/) 里没有原生的 `NSProxy`，也不能用纯 [**Swift**](https://developer.apple.com/swift/) 去继承/实现 `NSProxy`

### <span id="jobs-toc-heading-316" data-jobs-toc="v2">33、**Foundation**.<font color=red>**`Decimal`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> **十进制高精度** 的数值类型，用来避免 `Double/Float` 的二进制浮点误差，**非常适合金额/财务**等需要精确小数的场景。

#### <span id="jobs-toc-heading-317" data-jobs-toc="v2">33.1、为啥不用 `Double`？<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* `Double/Float` 是二进制浮点，像 0.1、0.2 在二进制里是无限小数，会有误差：

  ```swift
  print(0.1 + 0.2 == 0.3) // false
  ```

* `Decimal` 用十进制存小数，**不损精度**，能达到预期：

  ```swift
  import Foundation
  
  let a = Decimal(string: "0.1")!
  let b = Decimal(string: "0.2")!
  print(a + b == Decimal(string: "0.3")!) // true
  ```

#### <span id="jobs-toc-heading-318" data-jobs-toc="v2">33.2、与 `NSDecimalNumber` 的关系 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* `NSDecimalNumber` 是 `Decimal` 的 `Objc` 包装类，功能相近；在需要 `NSNumber`/`ObjC` 互操作时会用到。
* 在纯 [**Swift**](https://developer.apple.com/swift/) 里，优先用 `Decimal` + 运算符重载，简洁。

#### <span id="jobs-toc-heading-319" data-jobs-toc="v2">33.3、<font color=red>**实战建议**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 金额/汇率、发票税：**用 `Decimal`**，别用 `Double`
* 与后端交互：**用字符串传小数**（如 `"123.45"`），[**Swift**](https://developer.apple.com/swift/) 端 `Decimal(string:)` 解析，零损失

### <span id="jobs-toc-heading-320" data-jobs-toc="v2">34、[**Swift**](https://developer.apple.com/swift/) 随机 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* <font color=red>[**Swift**](https://developer.apple.com/swift/) 随机协议</font>

  > 1️⃣ [**Swift**](https://developer.apple.com/swift/) 的随机体系是基于 `RandomNumberGenerator` 协议
  >
  > 2️⃣ [**Swift**](https://developer.apple.com/swift/) 标准库默认`SystemRandomNumberGenerator`。系统级 CSPRNG（加密强度足够，**对大多数场景足够安全**，一般不可复现）

  * ```swift
    /// Swift/Misc$SYSTEM_DIRRandomNumberGenerator
    @frozen public struct SystemRandomNumberGenerator : RandomNumberGenerator, Sendable {
        @inlinable public init()
        @inlinable public mutating func next() -> UInt64
        @inlinable public mutating func next<T>() -> T where T : FixedWidthInteger, T : UnsignedInteger
        @inlinable public mutating func next<T>(upperBound: T) -> T where T : FixedWidthInteger, T : UnsignedInteger
    }
    ```

  * 概率随机布尔

    * **返回值**：`true` 或 `false`，概率各 **50%**

      ```swift
      Bool.random()
      ```

    * 带自定义概率的随机布尔

      ```swift
      extension Bool {
          static func random(probability p: Double) -> Bool {
              precondition(0...1 ~= p)
              return Double.random(in: 0...1) < p
          }
      }
      
      Bool.random(probability: 0.2)  // 约 20% 为 true
      ```

    * 指定随机源

      ```swift
      var rng = SystemRandomNumberGenerator()
      let v = Bool.random(using: &rng)
      ```

* <font color=red>[**Swift**](https://developer.apple.com/swift/) 随机源</font>

  * C 层/系统函数

    * ```c
      arc4random() / arc4random_buf() / arc4random_uniform(_:)
      ```

  * <font id=GameplayKit>**`GameplayKit`**</font>（适合游戏/仿真，非安全）

    * `GKLinearCongruentialRandomSource(seed:)`（轻量、快、可复现）
    * `GKMersenneTwisterRandomSource(seed:)`（质量更好、可复现）
    * `GKARC4RandomSource(seed:)`（已不推荐做安全用途）

    ```swift
    import GameplayKit
    
    struct GKAdapter: RandomNumberGenerator {
        private let src: GKRandom
        init(_ src: GKRandom) { self.src = src }
        mutating func next() -> UInt64 {
            // 组合两个 32-bit 来凑 64-bit
            let hi = UInt64(bitPattern: Int64(src.nextInt()))
            let lo = UInt64(bitPattern: Int64(src.nextInt()))
            return (hi << 32) ^ lo
        }
    }
    
    // 用法
    var gk = GKAdapter(GKMersenneTwisterRandomSource(seed: 12345))
    let v = Int.random(in: 0..<1000, using: &gk)
    ```

  * **`CryptoKit`**

    * 如果是**严格的密码学用途**，优先用 **`CryptoKit`**
    * 如果是**严格的密码学用途**，优先用 **`CryptoKit`**
    * 但 **`CryptoKit`** 本身不是通用 RNG

  * `Security` 框架（底层 CSPRNG）：`SecRandomCopyBytes`系统 CSPRNG，拿原始字节

    ```swift
    import Security
    // MARK: - 安全随机字节（密码学/密钥材料）
    /// 每次调用都向系统的 CSPRNG（加密安全随机数发生器）要 8 个字节，拼成一个 UInt64 返回
    /// 这比伪随机（LCG、梅森旋转）更难预测，适合密钥、nonce、token、盐等安全场景
    struct SecureRNG: RandomNumberGenerator {
        mutating func next() -> UInt64 {
            var x: UInt64 = 0
            let ok = withUnsafeMutableBytes(of: &x) {
                SecRandomCopyBytes(kSecRandomDefault, $0.count, $0.baseAddress!)
            } == errSecSuccess
            precondition(ok, "SecRandomCopyBytes failed")
            return x
        }
    }
    // MARK: - 用法
    var sec = SecureRNG()
    /// 用这个安全 RNG 生成一个 64 位的随机整数 token。范围是整个 UInt64 可表示的区间。
    /// 生成登录/重置链接的一次性 token
    /// 随机盐值（password hashing）
    /// 协议里的nonce/IV（注意很多密码库有专门 API，更推荐直接用它们）
    /// 任何需要不可预测随机性的地方
    let token = UInt64.random(in: .min... .max, using: &sec)
    ```

### <span id="jobs-toc-heading-321" data-jobs-toc="v2">35、Task <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 函数本身就只在主线程用（推荐）

  ```swift
  @MainActor
  func toastBy(_ string: String) {
      JobsToast.show(
          text: string,
          config: JobsToast.Config()
              .byBackgroundColor(.systemGreen.withAlphaComponent(0.9))
              .byCornerRadius(12)
      )
  }
  ```

* 允许任意线程调用这个方法

  ```swift
  func toastBy(_ string: String) {
      Task { @MainActor in
          JobsToast.show(
              text: string,
              config: JobsToast.Config()
                  .byBackgroundColor(.systemGreen.withAlphaComponent(0.9))
                  .byCornerRadius(12)
          )
      }
  }
  ```

### <span id="jobs-toc-heading-322" data-jobs-toc="v2">36、溢出运算符 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 通俗释义（加减乘法同源）

  ```swift
  let x: UInt8 = 0
  let y = x - 1   // ❌ 运行时直接崩溃：整数溢出
  ```

  ```swift
  let x: UInt8 = 0
  let y = x &- 1  // ✅ y == 255
  // UInt8 是 0...255，0 再减 1 就绕回最大值 255
  ```

* `&+`  溢出加法 / `&-`  溢出减法 / `&*`  溢出乘法 <font color=red>**没有溢出除法**</font>。[**Swift**](https://developer.apple.com/swift/) 很早期（1.x）的时候是有 `&/`、`&%` 的，后来在 [**Swift**](https://developer.apple.com/swift/) 1.2 / Xcode 6.3 被干掉了。官方理由大致是：

  - 它们和 `&+` / `&-` / `&*` 不一样，**不能提供统一的“二进制补码包裹（two’s complement wrapping）语义**；
  - 除法有两个“特殊情况”：
    - 除 0；
    - 有符号整数里的 `Int.min / -1`（数学上可表示，但结果超出类型范围）；
  - 这些特殊 case 需要单独处理，放在一个“看起来跟别的溢出运算符一样”的 `&/`、`&%` 里反而误导，于是干脆从语言里删掉，让你**自己写显式判断**。[Stack Overflow+2Swift Forums+2](https://stackoverflow.com/questions/30378591/overflow-division-operator-not-recognized?utm_source=chatgpt.com)

* 溢出运算符必须连写

  ```swift
  a &- b   // 溢出减法
  a & -b   // 先对 b 取负号 -b，再做按位与 &
  ```

### <span id="jobs-toc-heading-323" data-jobs-toc="v2">37、<font color=red>**`mutating`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 告诉编译器：这个方法会修改「值类型」本身（self），所以请按可变引用来处理

  ```swift
  struct Counter {
      var value = 0
      // 不加 mutating：❌ 编译不过。报错：Cannot assign to property: 'self' is immutable
      mutating func increment() {
          value += 1
      }
  }
  ```

  * `struct` / `enum` 是 **值类型**
  * 方法里默认把 `self` 当成 **不可变的值** 来看待
  * 所以，如果你在方法里想改 `self` 或者 `self` 的属性，必须先声明这个方法是 **mutating**，编译器才会把 `self` 当作 `inout` 来处理

* 只会出现在 **值类型** 上。在 `class` 上完全不会用 <font color=red>**`mutating`**</font>，因为引用类型的方法可以随便改 `self` 的属性，不需要额外标记

  * `struct`
  * `enum`
  * 以及它们在 **protocol** 里的方法声明

## <span id="jobs-toc-heading-324" data-jobs-toc="v2">五、<font color=red>**F**</font><font color=green>**A**</font><font color=blue>**Q**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-325" data-jobs-toc="v2">1、[**Swift**](https://developer.apple.com/swift/) 纯类 🆚 `NSObject` 子类 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-326" data-jobs-toc="v2">2、[**Swift**](https://developer.apple.com/swift/) `属性观察器` 🆚 **Objc** `KVO` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 特性     | [**Swift**](https://developer.apple.com/swift/) 属性观察器 | **ObjC** KVO               |
| -------- | ---------------------------------------------------------- | -------------------------- |
| 监听范围 | 自身属性                                                   | 其他对象属性               |
| 实现方式 | 编译器注入                                                 | Runtime 动态子类           |
| 简洁度   | 简单（`willSet` / `didSet`）                               | 繁琐（add/removeObserver） |
| 使用场景 | 内部逻辑、状态更新                                         | 跨对象监听、数据绑定       |
| 可替代性 | 不能完全替代 KVO                                           | 比观察器更强大，但更复杂   |

* [**Swift**](https://developer.apple.com/swift/) `属性观察器`：`willSet` / `didSet` → **轻量级、自用**的属性变化钩子。

  > **作用范围**：只能用于 **本类属性**。
  >
  > **触发时机**：属性被直接赋值时触发。
  >
  > **感知能力**：只能感知“我自己的属性变化”。
  >
  > **实现机制**：编译器在 setter 后面自动插入逻辑。
  >
  > **限制**：不能用在计算属性上（因为计算属性你可以直接在 `set` 写逻辑）。

  ```swift
  class Person {
      var age: Int = 0 {
          willSet {
              print("即将设置 age = \(newValue)")
          }
          didSet {
              print("age 从 \(oldValue) 改为 \(age)")
          }
      }
  }
  ```

* **Objc** `KVO` ：**通用、跨对象**的观察机制。

  > **作用范围**：可以观察 **其他对象的属性**。
  >
  > **触发时机**：不仅直接赋值会触发，KVC（`setValue:forKey:`）、有时 even Core Data 这种底层都能 hook。
  >
  > **感知能力**：跨对象，只要对象支持 KVO，就能监听。
  >
  > **实现机制**：运行时动态派生子类 + 方法替换（isa-swizzling）。
  >
  > **限制**：
  >
  > - API 比较繁琐。
  > - 线程安全和崩溃风险需要自己处理。

  ```objective-c
  [self.person addObserver:self
                forKeyPath:@"age"
                   options:NSKeyValueObservingOptionNew | NSKeyValueObservingOptionOld
                   context:nil];
  
  - (void)observeValueForKeyPath:(NSString *)keyPath
                        ofObject:(id)object
                          change:(NSDictionary<NSKeyValueChangeKey,id> *)change
                         context:(void *)context {
      NSLog(@"age 变化: %@", change);
  }
  ```

### <span id="jobs-toc-heading-327" data-jobs-toc="v2">3、[**Swift**](https://developer.apple.com/swift/) 中 `struct` 和 `class` 的主要区别 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 值类型 🆚 引用类型

  > <font color=red>`struct` 是 **值类型**</font>：赋值/传参时会复制一份。
  >
  > <font color=red>`class` 是 **引用类型**</font>：赋值/传参时只是引用同一个对象。

  ```swift
  struct S { var x = 0 }
  class C { var x = 0 }
  
  var s1 = S()
  var s2 = s1
  s2.x = 10
  print(s1.x)  // 0   （互不影响）
  
  var c1 = C()
  var c2 = c1
  c2.x = 10
  print(c1.x)  // 10  （指向同一个对象）
  ```
  
* 继承

  > `struct` ❌ 不支持继承
  >
  > `class` ✅ 可以继承

* **ARC** 管理

  > `struct`：因为是值类型，不需要 **ARC** 管理，生命周期简单
  >
  > `class`：由 **ARC** 管理，可能有 **循环引用** 问题，需要 `weak` / `unowned` 

* 可变性

  > `struct`：在 `let` 常量下是完全不可变的（包括属性）
  >
  > `class`：在 `let` 常量下对象本身不可变，但属性仍然可改

  ```swift
  struct S {
      var x = 0
  }
  let s = S()
  // s.x = 10  ❌ 不允许
  
  class C {
      var x = 0
  }
  let c = C()
  c.x = 10  ✅ 可以改属性
  ```

* 类型特性

  > `struct`：自动有 **逐一成员初始化器（memberwise init）**。
  >
  > `class`：没有，需要自己写 `init`

  ```swift
  struct User { var name: String; var age: Int }
  let u = User(name: "Jobs", age: 18)  ✅
  ```

* 语义

  * `struct` 更偏向 **数据模型（封装数据 + 小逻辑）**
  * `class` 更偏向 **对象、身份、继承、多态**

#### <span id="jobs-toc-heading-328" data-jobs-toc="v2">🔹 <font color=blue>**为什么[Swift](https://developer.apple.com/swift/) 推荐：多用 `struct`，少用 `class`？**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **安全性更高（值语义避免共享副作用）**
  * 值类型在传递时复制，避免了对象在多处被修改带来的 bug
  * 更容易推断代码行为

* **没有循环引用问题**
  * <font color=red>**`struct` 不依赖 ARC，不会因为互相持有导致内存泄漏**</font>

* **性能更优（很多情况下）**
  * 小的 `struct` 会被编译器优化为栈上分配，访问速度快
  * 避免了 class 的 堆 分配和 ARC 引用计数开销

* **语义更清晰**
  * `struct` 强调值的不可变性，适合建模“数据”
  * `class` 强调身份和共享，适合建模“对象”

* **和 [Swift](https://developer.apple.com/swift/)  标准库一致**
  * [**Swift**](https://developer.apple.com/swift/) 里大量核心类型都是 `struct`：`String`, `Array`, `Dictionary`, `Set`
  * Apple 官方风格就是：能用值语义的地方优先用 `struct`

#### <span id="jobs-toc-heading-329" data-jobs-toc="v2">📌 <font color=blue>**什么时候一定要用 `class`?**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 需要 **继承**
* 需要 **引用语义**（比如 UI 控件，多处共享状态）
* 需要和 **ObjC 桥接**（**ObjC** 里只有类）

### <span id="jobs-toc-heading-330" data-jobs-toc="v2">4、[**Swift**](https://developer.apple.com/swift/) 可以像**ObjC**那样访问内存吗？<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> **可以，但受更多限制**，因为 [**Swift**](https://developer.apple.com/swift/)  默认是安全的
>
> 如果确实需要（比如性能优化、与 **C**/**ObjC** 库交互），可以用 **`UnsafePointer` 系列**。

#### <span id="jobs-toc-heading-331" data-jobs-toc="v2">4.1、[**Swift**](https://developer.apple.com/swift/) 内存访问方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* Unsafe 指针系列

  > `UnsafePointer<T>`（相当于 `const T *`）
  >
  > `UnsafeMutablePointer<T>`（相当于 `T *`）
  >
  > `UnsafeRawPointer` / `UnsafeMutableRawPointer`（无类型指针，类似 `void *`）
  >
  > `OpaquePointer`（只保存地址，不可直接解引用）

  ```swift
  var num = 42
  
  // 获取指针
  let ptr = withUnsafePointer(to: &num) { $0 }
  print(ptr.pointee)  // 42
  
  // 修改值
  withUnsafeMutablePointer(to: &num) { p in
      p.pointee = 100
  }
  print(num)  // 100
  ```

* 原始内存操作（`malloc`/`free`）

  ```swift
  let raw = UnsafeMutableRawPointer.allocate(byteCount: 4, alignment: 4)
  raw.storeBytes(of: 1234, as: Int32.self)
  
  let value = raw.load(as: Int32.self)
  print(value) // 1234
  
  raw.deallocate()
  ```

* 和 **C/Objc** 互操作

  > [**Swift**](https://developer.apple.com/swift/)  的 Unsafe 指针和 **C** 指针可以无缝桥接

  ```swift
  let arr: [Int32] = [1, 2, 3]
  /// **ObjC** 方法里需要 int * 参数，Swift 会自动映射成 UnsafePointer<Int32>
  arr.withUnsafeBufferPointer { buffer in
      c_function(buffer.baseAddress, Int32(buffer.count))
  }
  ```

### <span id="jobs-toc-heading-332" data-jobs-toc="v2">5、`print` 🆚 `debugPrint` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> ```swift
> let array = ["A", "B", "C"]
> 
> print(array)       // [A, B, C]     ← 用户友好
> debugPrint(array)  // ["A", "B", "C"] ← 包含引号，真实表达
> ```
>
> ```swift
> let str = "Hello\nWorld"
> print(str)       // Hello
>                  // World   ← 直接换行
> debugPrint(str)  // "Hello\nWorld" ← 原始字符转义
> ```

* `print`（业务日志、用户可见的日志 ）

  * **面向用户的输出**
  * 输出时调用对象的 **`CustomStringConvertible`** 协议中的 `description`。
  * 如果对象没实现 `description`，则会用默认的简短描述。
  * **适合<u>给人看</u>的日志**。

  ```swift
  struct User: CustomStringConvertible {
      let name: String
      var description: String {
          return "👤 用户名: \(name)"
      }
  }
  
  let u = User(name: "Jobs")
  
  print(u)
  // 输出：👤 用户名: Jobs
  ```

* `debugPrint`（调试 / 排查问题、需要看到对象细节）

  * **面向开发者/调试的输出**
  * 输出时调用对象的 **`CustomDebugStringConvertible`** 协议中的 `debugDescription`。
  * 如果对象没实现 `debugDescription`，会 fallback 到 `description`，再不行就输出类型信息和内存地址。
  * **适合<u>调试场景</u>**，比如要看对象的内部细节，而不是用户友好的描述。

  ```swift
  struct User: CustomStringConvertible, CustomDebugStringConvertible {
      let name: String
      var description: String {
          return "👤 用户名: \(name)"
      }
      var debugDescription: String {
          return "User(name: \(name))"
      }
  }
  
  let u = User(name: "Jobs")
  
  print(u)       // 👤 用户名: Jobs
  debugPrint(u)  // User(name: Jobs)
  ```

### <span id="jobs-toc-heading-333" data-jobs-toc="v2">6、[**Swift**](https://developer.apple.com/swift/) 纯类 🆚 **`NSObject`** 子类 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> **不继承 `NSObject`**：用于 **纯 [Swift](https://developer.apple.com/swift/)  逻辑/模型**，轻量、性能好、安全
>
> **继承 `NSObject`**：用于 **UI 层 / 和 Objc 互操作**，需要 **KVC/KVO/Selector** 或使用 **Foundation/UIKit API** 时必须用

* [**Swift**](https://developer.apple.com/swift/) 纯类（不继承 `NSObject`）

  > 1️⃣ **值语义只靠 Swift**，不依赖 ObjC Runtime
  >
  > 2️⃣ 不能直接用 **KVC / KVO**
  >
  > 3️⃣ 不能直接用 **Selector** 调用
  >
  > 4️⃣ 不能直接存放在需要 `AnyObject & NSObjectProtocol` 的 API 中（如 `NSDictionary`）
  >
  > 5️⃣ `isEqual`, `hash`, `description` 这些都没有 `NSObject` 默认实现，需要自己写
  >
  > 6️⃣ 纯 [**Swift**](https://developer.apple.com/swift/)  类型，**性能更好**，不需要动态派发（除非你标记 `dynamic` 或 `@objc`）
  >
  > 7️⃣ **数据层/逻辑层** → 用 **纯 Swift 类** 或 `struct`

  ```swift
  class Person {
      var name: String
      init(name: String) { self.name = name }
  }
  ```

* 继承自 `NSObject`

  > 1️⃣ 自动获得 **`NSObject` 基础功能**
  >
  > 2️⃣ 可以使用 **KVC/KVO**
  >
  > 3️⃣ 可以使用 **Selector / perform**
  >
  > 4️⃣ 与 **Objc API 无缝互通**（`UIKit/AppKit` 里绝大多数 API 要求 `NSObject`）
  >
  > 5️⃣ 需要 ARC 管理，有一定性能开销
  >
  > 6️⃣ **跟 UIKit/AppKit 打交道的层** → 必须继承 `NSObject`

  ```swift 
  class Person: NSObject {
      @objc var name: String
      init(name: String) { self.name = name }
  }
  ```

### <span id="jobs-toc-heading-334" data-jobs-toc="v2">7、<font id=普通参数传递🆚inout参数传递>**普通参数传递** 🆚 <font color=red>**`inout`**</font> **参数传递**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 普通参数传递（值传递）

  ```swift
  func addTen(_ number: Int) {
      var num = number
      num += 10
  }
  
  var value = 5
  addTen(value)
  print(value)   // 5
  ```

  ```mermaid
  flowchart TD
      A["value = 5 (外部变量)"]
      B["number = 5 (函数参数副本)"]
  
      A -- "复制" --> B
      B -- "修改后=15" --> B
      A -. "不受影响" .-> A
  ```

* <font color=red>**`inout`**</font> 参数传递（引用传递）

  ```	swift
  func addTen(_ number: inout Int) {
      number += 10
  }
  
  var value = 5
  addTen(&value)
  print(value)   // 15
  ```

  ```mermaid
  flowchart TD
      A["value = 5 (外部变量)"]
      B["number 引用 -> value"]
  
      A <--> B
      B -- "修改=15" --> A
  ```

### <span id="jobs-toc-heading-335" data-jobs-toc="v2">8、`throw`/`do`/`try`/`catch`/`finally` 为什么在**Objc**里面几乎不用，而[**Swift**](https://developer.apple.com/swift/)里面却被大量使用？<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 特性               | Objc                                 | Swift                                       |
| ------------------ | ------------------------------------ | ------------------------------------------- |
| 异常 (`try/catch`) | 有，但性能差，ARC 下危险，官方不推荐 | 有，零成本设计，推荐用于“可预期错误”        |
| 推荐方式           | `NSError **` 输出参数                | `throws` + `try`，或 `Result<T,Error>`      |
| 编译器检查         | ❌ 没有                               | ✅ 调用点必须显式 `try`                      |
| 典型场景           | 系统 API 报错：传 `NSError**`        | 文件 IO / JSON 解析 / 网络请求 等可恢复错误 |
| 异常语义           | Fatal bug，不建议捕获                | 业务逻辑错误，必须处理                      |

* **Objc**

  * Apple 官方文档明确说

    * ➤ **Exceptions 用来表示程序员错误（编程 bug），不推荐用来做错误处理**

    * 比如数组越界、访问野指针，都是 fatal bug，应该直接 crash，而不是 recover

    * 正常的错误返回，Apple 推广 **NSError** 模式

      ```objective-c
      - (BOOL)writeToFile:(NSString *)path error:(NSError **)error;
      ```

  * **运行时模型原因**

    * **Objc** 的异常处理开销大（基于 setjmp/longjmp），性能差
    * ARC 下异常还可能导致内存泄漏（对象没来得及 release）
    * 所以苹果官方在 ARC 文档里直接写：**不要用 @try/@catch 捕捉一般错误**

* [**Swift**](https://developer.apple.com/swift/)

  * 安全性 & 显式性

    * [**Swift**](https://developer.apple.com/swift/) 不希望错误通过魔法方式“悄悄发生”，而是要你在调用点显式写 `try`。

    * 这样一眼就能看出这个函数可能失败

      ```swift
      func readFile(_ path: String) throws -> String
      let content = try readFile("foo.txt")
      ```

  * 性能：[**Swift**](https://developer.apple.com/swift/) 的 `throw` **不走 ObjC 的 setjmp/longjmp**，实现方式更接近 **C++**  的零成本异常模型

    * 不抛错时几乎没有开销；
    * 只有真的抛出时才走开销路径。

  * 和类型系统结合

    * [**Swift**](https://developer.apple.com/swift/) 的 `throws` 是函数签名的一部分，编译器会强制你处理。
    * **Objc** 的 **`NSError`** 靠文档和约定，没人强制。

  * 可选多种风格

    * 你可以用 `try/try? / try!` 根据需要选择安全级别。
    * 也可以把 `throws` 转换成 `Result<T, Error>`，和 `async/await`、`Combine`、[**Swift**](https://developer.apple.com/swift/) **Concurrency** 配合非常好。

### <span id="jobs-toc-heading-336" data-jobs-toc="v2">9、<font id=API🆚ABI>**API 🆚 ABI**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **API** = 代码层的接口（函数名、参数、返回值）

  > <font color=red>**A**</font>pplication <font color=red>**P**</font>rogramming <font color=red>**I**</font>nterface

* **ABI** = 编译之后，二进制层的接口（函数在内存里的布局、调用约定、结构体的内存排布）

  > <font color=red>**A**</font>pplication <font color=red>**B**</font>inary <font color=red>**I**</font>nterface

### <span id="jobs-toc-heading-337" data-jobs-toc="v2">10、[**Swift**](https://developer.apple.com/swift/) 中`NSObject` 🆚 `NSObjectProtocol` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 主要起到 **桥接Objc和相关约束** 的作用，保证了相等比较、哈希、描述、动态调用等基础能力

#### <span id="jobs-toc-heading-338" data-jobs-toc="v2">10.1、相关定义与继承关系 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
@available(iOS 2.0, *)
open class NSObject : NSObjectProtocol {
    deinit
    open class func load()
    open class func initialize()
    public init()
  
    @available(*, deprecated, message: "Objective-C garbage collection is no longer supported")
    open func finalize()

    open func copy() -> Any
    open func mutableCopy() -> Any
    open class func instancesRespond(to aSelector: Selector!) -> Bool
    open class func conforms(to protocol: Protocol) -> Bool
    open func method(for aSelector: Selector!) -> IMP!
    open class func instanceMethod(for aSelector: Selector!) -> IMP!
    open func doesNotRecognizeSelector(_ aSelector: Selector!)
  
    @available(iOS 2.0, *)
    open func forwardingTarget(for aSelector: Selector!) -> Any?

    open class func isSubclass(of aClass: AnyClass) -> Bool

    @available(iOS 2.0, *)
    open class func resolveClassMethod(_ sel: Selector!) -> Bool

    @available(iOS 2.0, *)
    open class func resolveInstanceMethod(_ sel: Selector!) -> Bool

    open class func hash() -> Int
    open class func superclass() -> AnyClass?
    open class func description() -> String
    open class func debugDescription() -> String
}
```

#### <span id="jobs-toc-heading-339" data-jobs-toc="v2">10.2、`NSObjectProtocol` 是 **Objc 世界所有对象的最小公共接口** <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 生命周期相关

  * **`deinit`**：析构函数，对象销毁前调用。[**Swift**](https://developer.apple.com/swift/) 自动调用，不需要你手动写 `dealloc`。
  * **`init()`**：构造函数，创建实例时调用。 
  * **`finalize()`**（已废弃）：以前是给 **Objc 垃圾回收（GC）** 用的，现在 ARC 不支持了，所以废弃。

* 类加载 & 初始化

  * **`load()`**：**类第一次被加载进运行时时调用**（比 `initialize` 还早）。几乎不用在 [**Swift**](https://developer.apple.com/swift/) 里写，但在 OC 里可以用来做<u>类级别的 hook</u>
  * **`initialize()`**：**类第一次接收消息时调用**，只会调用一次。常用于旧时代的类初始化逻辑（[**Swift**](https://developer.apple.com/swift/) 里一般用 `static let` 来替代）

* 拷贝相关

  * **`copy()`**：返回一个不可变拷贝（浅拷贝/深拷贝取决于类实现）（遵守 `NSCopying` 协议的类会实现这个）
  * **`mutableCopy()`**：返回一个可变拷贝（遵守 `NSMutableCopying` 协议的类会实现这个）

* 消息转发 & 动态方法解析

  这些是 **Objc 动态派发机制**的核心：

  - **`instancesRespond(to:)`**：判断类的实例是否能响应某个 `Selector`

    ```swift
    UIButton.instancesRespond(to: #selector(UIButton.setTitle(_:for:)))
    ```

  - **`conforms(to:)`**：判断类是否遵守某个协议。

  - **`method(for:)`**：获取实例方法的函数指针（`IMP`），可以直接调用实现函数（底层调用）。

  - **`instanceMethod(for:)`**：类方法，获取实例方法的实现。

  - **`doesNotRecognizeSelector(_:)`**：当对象收到一个 **未实现的 Selector** 时会调用 → 默认直接 crash。可以 override 做拦截（但一般用于调试）。

  - **`forwardingTarget(for:)`**：消息转发：如果对象不能响应某个方法，可以转发给其他对象。

  - **`resolveClassMethod(_:)` / `resolveInstanceMethod(_:)`**：动态方法解析：运行时尝试给类/实例动态添加方法。常用于 **runtime 动态注入方法**。

* 运行时类型 & 继承

  **`isSubclass(of:)`**： 判断一个类是否是另一个类的子类

  ```swift
  UIView.isSubclass(of: UIResponder.self) // true
  ```

  **`superclass()`**：获取父类

* 标识 & 描述

  * **`hash()`**：返回对象的哈希值，用于集合（`Set`、`Dictionary` 的 key）
     ➤ 默认基于内存地址，可以 <font color=red>**`@override`**</font>
  * **`description()`**:返回对象的字符串描述，常用于 `print()`
     ➤ 默认返回 `<ClassName: memoryAddress>`
  * **`debugDescription()`**:调试时的描述，比 `description` 更详细
     ➤ Xcode 调试器里 `po 对象` 打印出来的就是这个

### <span id="jobs-toc-heading-340" data-jobs-toc="v2">11、<font id=ABI不兼容>什么是ABI不兼容？</font><a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

假设你用 [**Swift**](https://developer.apple.com/swift/) 5 编译了一个动态库：

```swift
public struct Point {
    var x: Int
    var y: Int
}
```

在 [**Swift**](https://developer.apple.com/swift/) 5 里，`Point` 的 ABI 规定：

- 内存布局：先 `x`，再 `y`，每个都是 8 字节 → 共 16 字节
- 调用时，参数怎么压栈，返回值怎么放寄存器

如果 [**Swift**](https://developer.apple.com/swift/) 6 突然决定改布局，比如：

```swift
struct Point {
    var y: Int
    var x: Int
}
```

那旧版本编译的 App 在运行时就会挂掉，因为它们以为 `Point` 的第一个字段是 `x`，结果新版本却把 `y` 放在了前面。

这就是 **ABI 不兼容**。

### <span id="jobs-toc-heading-341" data-jobs-toc="v2">12、📃文件 `*.xcuserstate` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> `*.xcworkspace`是由`pod install`生成

* 完整路径：`*.xcworkspace`/`xcuserdata`/`mac.xcuserdatad`/<font color=red>`UserInterfaceState.xcuserstate`</font> 

* 记录 **Xcode 界面状态**：比如工程窗口大小、面板布局、文件展开/折叠状态、光标位置、断点信息等。

* 属于 **用户本地个性化配置**，不同开发者的 `*.xcuserstate` 文件内容一般不同。

* 不影响代码逻辑和工程编译，只是为了下次打开工程时恢复你上次的编辑环境。

* 加入`.gitignore`进行忽略

  ```
  *.xcuserstate
  ```

* 删除`.git`里面已经存在的`*.xcuserstate`（需要提交）

  ```shell
  git rm --cached -r *.xcuserstate
  ```

### <span id="jobs-toc-heading-342" data-jobs-toc="v2">13、**OC**.`NSString` 🆚 [**Swift**](https://developer.apple.com/swift/).`String` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> [**Swift**](https://developer.apple.com/swift/) 的 `String` 和 **OC** 的 `NSString` 是 **桥接类型**
>
> 编译器会在大多数场景下自动桥接，但不会做<u>隐式双向完全转换</u>

#### <span id="jobs-toc-heading-343" data-jobs-toc="v2">13.1、**OC**.`NSString` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* `NSString` 是一个 **类**（继承自 `NSObject`）
* 属于 **引用类型**（指针语义）
* `@"abc"` 这样的字符串字面量其实是一个 `NSString` 对象
* 不可变，修改会新建对象
* 有 `NSMutableString`，可变字符串
* 存储是 UTF-16 为主

#### <span id="jobs-toc-heading-344" data-jobs-toc="v2">13.2、[**Swift**](https://developer.apple.com/swift/).`String` <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* `String` 是一个 **结构体**（`struct`）
* 属于 **值类型**（拷贝语义，但编译器做了写时拷贝优化）
* 底层是 `String` + `Substring`，实现更现代，支持 `Unicode Scalar`、`Extended Grapheme Cluster`
* 是值类型，但 [**Swift**](https://developer.apple.com/swift/) 优化了 [<font color=red>**C**</font>opy-<font color=red>**O**</font>n-<font color=red>**W**</font>rite](#COW)
* 底层存储是 UTF-8 优先，更现代，支持 Unicode 复杂字符
* 比 `NSString` 更高效，尤其在处理多语言/**emoji**

#### <span id="jobs-toc-heading-345" data-jobs-toc="v2">13.3、互转方法 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* ```swift
  let ns: NSString = "Hello ObjC"
  let swiftStr: String = ns as String   // 显式转换
  ```

* ```swift
  let swiftStr: String = "Hello Swift"
  let ns: NSString = swiftStr as NSString   // 显式转换
  ```

### <span id="jobs-toc-heading-346" data-jobs-toc="v2">14、`A()`可能是： <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **函数** → 直接执行

  ```swift
  func A() -> String {
      return "xxx"
  }
  ```

* **Class/Struct/Actor** → 实例化（调用 init）

  > <font color=red>**Enum**</font> 和 <font color=red>**Protocol**</font> **不能直接（）**

  * **Class**

    ```swift
    class A {
        init() {
            print("A init")
        }
    }
    ```

  * **Struct**

    ```
    struct A {
        var name: String = "default"
    }
    ```

  * **Actor** ([**Swift**](https://developer.apple.com/swift/) 并发里的类型)

    ```
    actor A {
        init() {
            print("actor created")
        }
    }
    ```

* **闭包变量** → 调用闭包

  ```swift
  let A: () -> String = {
      return "xxx"
  }
  ```

* **枚举 case** → 工厂方法

  ```swift
  enum MyEnum {
      case A(Int)
  }
  ```

### <span id="jobs-toc-heading-347" data-jobs-toc="v2">15、<font id=Actor🆚Class>[**Swift**](https://developer.apple.com/swift/).**Actor** 🆚 [**Swift**](https://developer.apple.com/swift/).**Class**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 特性     | class            | actor                        |
| -------- | ---------------- | ---------------------------- |
| 类型     | 引用类型         | 引用类型                     |
| 内存共享 | 多线程可同时访问 | 受保护，只能单线程访问       |
| 并发安全 | 手动加锁         | 编译器/运行时自动保证        |
| 调用方法 | 直接调用         | `await` 调用（异步安全边界） |

### <span id="jobs-toc-heading-348" data-jobs-toc="v2">16、[**Objc**.`id`](#ID) 🆚 [**Swift**](https://developer.apple.com/swift/).[**`AnyObject`**](#AnyObject) 🆚 [**Swift**](https://developer.apple.com/swift/).[**`Any`**](#Any) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* <font id=ID>**Objc**.`id`</font>

  > ```objective-c
  > id obj = @"Hello";   // NSString
  > obj = @123;          // NSNumber
  > obj = [UIView new];  // UIView
  > ```

  * * **含义**：
      `id` 表示「某个 **Objc对象实例**」，不要求声明具体类型

    * **特性**：

      - 动态绑定（运行时决定真正类型）
      - 编译器不做严格检查，调用方法时，是否能执行取决于运行时
      - 只能存放 **Objc 对象**（继承自 `NSObject` 的类），**不能存放值类型**（比如 `int`、`struct`）
      - 在 [**Swift**](https://developer.apple.com/swift/) 混编时会自动桥接成 `AnyObject`

    * **风险**：

       ```objective-c
       [obj length];  // 如果 obj 是 NSString ✅
                      // 如果 obj 是 UIView ❌ -> crash: unrecognized selector 
       ```

* <font id=AnyObject>**[Swift](https://developer.apple.com/swift/).`AnyObject`**</font>

  > ➤ 可以理解为：**`AnyObject ≈ Swift 里的安全版 id`**
  >
  > ```swift
  > var obj: AnyObject = "Hello" as NSString
  > obj = NSNumber(value: 123)
  > obj = UIView()
  > ```

  * **含义**：
      `AnyObject` 表示「任意类对象」，它是 [**Swift**](https://developer.apple.com/swift/) 世界里对标 `id` 的关键字。

  * **特性**：

    - 只能表示 **class 类型**，不能存放 **struct**/**enum** 等值类型。

    - 属于静态类型系统的一部分，支持 `is`、`as?` 等安全检查：

       ```swift
       if let str = obj as? NSString {
           print(str.length)
       }
       ```

    - 遵循 **更安全的类型检查**，不会像 `id` 那样任你乱调方法直接崩。

* <font id=Any>**[Swift](https://developer.apple.com/swift/).`Any`**</font>

  > ```swift
  > var x: Any = "Hello"   // String
  > x = 123                // Int
  > x = UIView()           // UIView
  > ```

  * **含义**：
     `Any` 表示「任何类型」，比 `AnyObject` 和 `id` 都更广。
  
  * **特性**：
  
    - 可以存 **类对象**、**值类型**、**enum**、**struct**、甚至函数。
  
    - [**Swift**](https://developer.apple.com/swift/) 把所有类型都能装进去，但取出来时必须手动转换：
  
      ```
      let a: Any = 42
      if let num = a as? Int {
          print(num + 1)  // ✅ 43
      }
      ```
  
    - 常用于 **混合数据容器**（比如 `[String: Any]` 的 **JSON** 字典）。

### <span id="jobs-toc-heading-349" data-jobs-toc="v2">17、连续打包（不修改代码）产物Hash不一样 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 场景                                   | 是否可能 hash 相同 | 说明                    |
| -------------------------------------- | ------------------ | ----------------------- |
| iOS Xcode 两次 Archive                 | ❌ 几乎不可能       | codesign 含时间戳       |
| Android 两次 Gradle 构建               | ❌ 默认不同         | zip entry、签名时间不同 |
| Flutter build apk/ipa                  | ❌ 默认不同         | 打包嵌入时间/随机 key   |
| 全部使用 reproducible 构建（冻结时钟） | ✅ 理论可行         | 需极端控制              |

### <span id="jobs-toc-heading-350" data-jobs-toc="v2">18、桥接视图 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> UIKit 框架在 [**Swift**](https://developer.apple.com/swift/) 和**Objc** 混合演进中的<u>语言映射机制</u>问题

#### <span id="jobs-toc-heading-351" data-jobs-toc="v2">18.1、文件路径 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> `arm64.swiftinterface`
> `arm64e.swiftinterface`
> `x86_64.swiftinterface`

```url
Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk$SYSTEM_DIR/Library/Frameworks/UIKit.framework/Modules/UIKit.swiftmodule/
```

#### <span id="jobs-toc-heading-352" data-jobs-toc="v2">18.2、介绍 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 是由 **Clang importer 自动生成的桥接视图**，并不是Apple真正写的；
* 并不是每个类都生成对应 `.swift` 源码；在某些 API 上你点进去时，Xcode 会直接跳转到 `.h`
* 当 [**Swift**](https://developer.apple.com/swift/) 接口文件不存在时，Xcode 会自动跳到原始的 **Objc** `*.h` 文件。

### <span id="jobs-toc-heading-353" data-jobs-toc="v2">19、**`UIButton`**的配置冲突问题 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 现象           | 原因                                                       | 解决方案                                              |
| -------------- | ---------------------------------------------------------- | ----------------------------------------------------- |
| 按钮文字消失   | 同时 setTitle ➕ 使用  **`UIButtonConfiguration`**.title    | 改为只用其中一种                                      |
| 标题颜色不生效 | **`UIButtonConfiguration`** 管理颜色，setTitleColor 被忽略 | 用 `configurationUpdateHandler` 设置                  |
| 字体失效       | titleLabel?.font 无效                                      | 需改为 `configuration.titleTextAttributesTransformer` |
| 按钮尺寸变大   | **`UIButtonConfiguration`** 自带 contentInsets             | 手动调整 `configuration.contentInsets`                |

* 在 iOS 15+ 引入  **`UIButtonConfiguration`** 体系后，一旦某个按钮启用了它（例如设置了 `button.configuration = .filled()`），UIKit 内部的绘制和状态管理机制就会**切换到新的渲染管线**。而老式写法（直接操作 `setTitle(_:for:)`、`setTitleColor(_:for:)`、`setImage(_:for:)`、`titleLabel?.font` 等）会出现异常或失效现象
*  **`UIButtonConfiguration`**一旦启用，就接管了传统的外观管理
* 如果封装链式逻辑没有区分新旧体系，那么只要有一个按钮启用了 **`UIButtonConfiguration`**，旧逻辑就会异常

### <span id="jobs-toc-heading-354" data-jobs-toc="v2">20、[**Swift**](https://developer.apple.com/swift/).<font color=red>**`class`**</font> 🆚 [**Swift**](https://developer.apple.com/swift/) .<font color=red>**`enum`**</font> 🆚 [**Swift**](https://developer.apple.com/swift/) .<font color=red>**`struct`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 🧩 <font color=red>**`enum`**</font> —— 状态 / 常量命名空间
>
> 📦 <font color=red>**`struct`**</font> —— 数据封装 / 值安全
>
> 🧠 <font color=red>**`class`**</font> —— 生命周期 / 继承 / 动态绑定

#### <span id="jobs-toc-heading-355" data-jobs-toc="v2">20.1、核心语义差异（值类型 🆚 引用类型）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 特性         | <font color=red>**`enum`**</font> | <font color=red>**`struct`**</font> | <font color=red>**`class`**</font> |
| ------------ | --------------------------------- | ----------------------------------- | ---------------------------------- |
| **类型语义** | 值类型                            | 值类型                              | 引用类型                           |
| **内存语义** | 拷贝（copy）                      | 拷贝（copy）                        | 引用（reference）                  |
| **赋值行为** | 复制一份                          | 复制一份                            | 指针指向同一实例                   |
| **线程安全** | ✅ 较安全（独立值）                | ✅ 较安全                            | ⚠️ 不安全（共享引用）               |

#### <span id="jobs-toc-heading-356" data-jobs-toc="v2">20.2、语言特性对比表 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 特性                        | <font color=red>**`enum`**</font> | <font color=red>**`struct`**</font>                 | <font color=red>**`class`**</font> |
| --------------------------- | --------------------------------- | --------------------------------------------------- | ---------------------------------- |
| 是否支持继承                | ❌                                 | ❌                                                   | ✅                                  |
| 是否支持协议                | ✅                                 | ✅                                                   | ✅                                  |
| 可定义方法                  | ✅                                 | ✅                                                   | ✅                                  |
| 可定义属性                  | ✅（需关联值）                     | ✅                                                   | ✅                                  |
| 是否支持存储属性            | ✅（仅在关联值中）                 | ✅                                                   | ✅                                  |
| 可定义初始化方法            | ✅                                 | ✅                                                   | ✅                                  |
| 自定义 `init()`             | ✅                                 | ✅                                                   | ✅                                  |
| `mutating` 方法             | ✅（改变自身 case 时）             | ✅                                                   | ❌（直接改）                        |
| `deinit` 析构函数           | ❌（值类型出作用域直接销毁）       | ❌（值类型出作用域直接销毁）                         | ✅                                  |
| ARC 管理                    | ❌                                 | ❌                                                   | ✅                                  |
| 可用作常量空间              | ✅（默认不可实例化）               | ✅（需 <font color=red>**`private`**</font> `init`） | ⚠️ 可，但过重                       |
| Equatable/Hashable 自动合成 | ✅                                 | ✅                                                   | ⚠️ 需自写                           |
| 可被模式匹配（switch）      | ✅                                 | ⚠️ 限制                                              | ❌                                  |
| 是否支持泛型                | ✅                                 | ✅                                                   | ✅                                  |
| 是否支持扩展（extension）   | ✅                                 | ✅                                                   | ✅                                  |

#### <span id="jobs-toc-heading-357" data-jobs-toc="v2">20.3、生命周期与内存模型 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 方面       | 值类型（<font color=red>**`enum`**</font>/<font color=red>**`struct`**</font>） | 引用类型（<font color=red>**`class`**</font>） |
| ---------- | ------------------------------------------------------------ | ---------------------------------------------- |
| 生命周期   | 自动回收（栈）                                               | **ARC** 引用计数（堆）                         |
| 所在内存   | 栈上                                                         | 堆上                                           |
| 拷贝代价   | 低（小对象内联）                                             | 低（拷指针）                                   |
| 跨线程共享 | 安全（值隔离）                                               | 危险（需同步）                                 |

#### <span id="jobs-toc-heading-358" data-jobs-toc="v2">20.4、使用场景建议 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 场景                       | 推荐类型                              | 原因                                           |
| -------------------------- | ------------------------------------- | ---------------------------------------------- |
| 只定义常量、命名空间       | ✅ <font color=red>**`enum`**</font>   | 默认不能实例化，安全                           |
| 简单数据模型（DTO、State） | ✅ <font color=red>**`struct`**</font> | 值语义，线程安全                               |
| 数据共享、生命周期管理     | ✅ <font color=red>**`class`**</font>  | 引用语义，可持久化                             |
| UI 控制器、视图、响应链    | ✅ <font color=red>**`class`**</font>  | 必须继承 **UIKit** / **AppKit**                |
| 枚举状态机、分支判断       | ✅ <font color=red>**`enum`**</font>   | 模式匹配最优雅                                 |
| 工具函数、静态常量组       | ✅ <font color=red>**`enum`**</font>   | 无需 `init()`                                  |
| 数据容器（含方法）         | ✅ <font color=red>**`struct`**</font> | 逻辑+数据封装                                  |
| 对象图复杂、有继承         | ✅ <font color=red>**`class`**</font>  | 需多态、引用共享                               |
| 生命周期需要 `deinit`      | ✅ <font color=red>**`class`**</font>  | 仅 <font color=red>**`class`**</font> 支持析构 |

#### <span id="jobs-toc-heading-359" data-jobs-toc="v2">20.5、实战设计建议 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 工具常量类

  > <font color=red>**`enum` 默认禁止实例化，比 `class` 更安全**</font>

  ```swift
  enum JobsColors {
      static let main = UIColor(named: "MainColor")!
  }
  ```

* 纯数据模型

  > 值语义，传递安全，不会意外修改。

  ```swift
  struct User {
      let id: Int
      var name: String
  }
  ```

* 控制器类、服务类

  > 引用语义，便于全局共享。

  ```swift
  class UserManager {
      var currentUser: User?
      func login() {}
  }
  ```

*  枚举状态机

  > 模式匹配极简优雅。

  ```swift
  enum NetworkState {
      case idle
      case loading
      case success(Data)
      case failure(Error)
  }
  ```

#### <span id="jobs-toc-heading-360" data-jobs-toc="v2">20.6、从工程维度总结 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 维度                             | 推荐选择                                                 |
| -------------------------------- | -------------------------------------------------------- |
| **轻量级数据模型**               | <font color=red>**`struct`**</font>                      |
| **状态机 / 分支逻辑**            | <font color=red>**`enum`**</font>                        |
| **带生命周期 / 继承 / 动态行为** | <font color=red>**`class`**</font>                       |
| **工具库 / 常量定义**            | <font color=red>**`enum`**</font>（**禁止实例化**）      |
| **可变容器但希望拷贝隔离**       | <font color=red>**`struct`**</font> + `mutating`         |
| **全局单例或引用共享**           | <font color=red>**`class`**</font> + `static let shared` |

### <span id="jobs-toc-heading-361" data-jobs-toc="v2">21、**`class`** 🆚 <font color=red>**`static`**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* `class` 无法修饰存储属性，而 <font color=red>**`static`**</font> 可以

* `static` 修饰的类型方法或类型属性，**不能被子类重写 <font color=red>`override`</font>**

  * ```swift
    class Parent {
        class func run() {
            print("Parent run")
        }
    }
    
    class Child: Parent {
        override class func run() {
            print("Child run")
        }
    }
    ```

  * ```swift
    class Parent {
        static func run() {
            print("Parent run")
        }
    }
    
    class Child: Parent {
        // ❌ 报错，不能 override static method
        // override static func run() {
        //     print("Child run")
        // }
    }
    ```

### <span id="jobs-toc-heading-362" data-jobs-toc="v2">22、重写 / 覆写 🆚 重载 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 一个是**继承行为**，一个是**函数签名行为**

* **重写 / 覆写**（<font color=red>**`override`**</font>）：子类把父类的方法**替换实现**
  * 子类对父类方法“重新实现”
  * 方法签名必须一样
  * 需要 <font color=red>**`override`**</font>
  * 运行时决定调用哪个（动态派发）
* **重载**（<font color=red>**`overload`**</font>）：同一个作用域里，<font size=5>**名字一样，参数不一样**</font>（[**Flutter**](https://flutter.dev/)里面没有重载）
  * 方法名相同 
  * 参数不同（类型 / 个数 / label）
  * 编译期决定调用哪个（静态派发）

### <span id="jobs-toc-heading-363" data-jobs-toc="v2">21、**`DispatchQueue.main.async`** 🆚 [<font color=red>**`@MainActor`**</font>](#@MainActor) <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

#### <span id="jobs-toc-heading-364" data-jobs-toc="v2">21.1、核心对比 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **`DispatchQueue.main.async`**
  
  * 本质：**GCD** 把闭包**异步入队**到主队列@[**回调主线程**](#回调主线程)
  * 作用：保证**稍后**在主线程执行（通常是**当前调用返回之后**，多半是下一轮 runloop；<font color=red>**不是立刻**</font>）
  * 用途：从后台切回 UI 线程；**刻意“下一帧再做”**；把重活拆出去避免阻塞当前调用
  * 语义：**时序**（when），不提供编译器隔离检查
  
*  [<font color=red>**`@MainActor`**</font>](#@MainActor) 

  > ```swift
  > /// 这个函数必须在主线程运行
  > /// 主线程隔离的声明
  > @MainActor
  > func updateUI() {
  >     // UI 更新
  > }
  > ```

  * 本质：[**Swift**](https://developer.apple.com/swift/).**Concurrency** 的**Actor 隔离**，把函数/属性/类型绑定到“主 Actor”（= 主线程执行器）
  * 作用：编译器/运行时**强制**在主线程上访问；从非主 Actor 调用会**hop**到主 Actor（需要 `await` 或异步调度）
  * 用途：声明“这玩意儿必须在主线程用”（UI 类型/方法，状态容器等）
  * 语义：**归属**（where/which executor），不承诺“下一帧”，可能**立刻**在主线程执行
  
* | 点                                                     | `@MainActor`                                          | `DispatchQueue.main.async` |
  | ------------------------------------------------------ | ----------------------------------------------------- | -------------------------- |
  | 是否静态检查                                           | ✅ 有，编译期就拦                                      | ❌ 完全靠你自觉             |
  | 是否表达数据隔离                                       | ✅ 是 actor 隔离域的一部分                             | ❌ 只是队列调度             |
  | 是否和 <font color=red>**async/await**</font> 深度整合 | ✅ 有，自动 hop、需要 <font color=red>**await**</font> | ❌ 只是闭包回调             |
  | 是否可以标记类型 / 属性                                | ✅ 可以（整类、属性、全局变量）                        | ❌ 不行                     |

#### <span id="jobs-toc-heading-365" data-jobs-toc="v2">21.2、组合关系 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 在主线程里调用 <font color=red>**@MainActor**</font>的**同步**函数：**立即**运行（没有“下一帧”一说）
* 在主线程里 **`DispatchQueue.main.async`**：**排队**到当前调用返回之后再跑（通常下一轮 runloop）
* 想既保证**在主线程**，又想**下一帧再做**：**用 `DispatchQueue.main.async`（或 `Task { @MainActor in … }`）**，两者都会**异步排队 + 主线程**

#### <span id="jobs-toc-heading-366" data-jobs-toc="v2">21.3、典型写法对照 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-367" data-jobs-toc="v2">22、普通字符串（大量转义）🆚 原始字符串（一眼看懂）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 单行

  ```swift
  // 普通单行
  let a = "line1\nline2"        // 有换行
  let b = "He said: \"Hi\""     // 引号要转义
  
  // 原始单行
  let r1 = #"C:\Users\name\Desktop"#
  let r2 = #"{"user":"\u5f20\u4e09","ok":true}"#  // \u 不会被还原
  ```

* 多行

  ```swift
  // 普通多行
  let c = """
  {
    "k": "v"
  }
  """
  
  // 原始多行
  let r3 = #"""
  {
    "regex": "\\d+",
    "path": "C:\\Users\\name"
  }
  """#
  ```

* 原始字符串里的插值（注意 #）

  ```swift
  let r4 = #"user id: \#(id)"#   // 输出 "user id: 42"
  ```

* // 当内容里出现 `"#`，就多加 #

  ```swift
  let tricky = ##"包含 "# 号 与 \#(插值) 的原文"##
  let ok     = ##"真的插值：\##(id)"##  // 两个 #，插值也用两 # 匹配
  ```

### <span id="jobs-toc-heading-368" data-jobs-toc="v2">23、⛑️ <font id=避免循环引用>`[weak self]` 🆚 `[unowned self]`</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> **避免循环引用（强持有）**：在 [**Swift**](https://developer.apple.com/swift/)  里，<font color=red>**闭包（block）默认会强引用 `self`**</font>。如果闭包被 `self` 持有，就会形成循环引用
>
> `weak`、`unowned` 都能解决 循环引用，`unowned` 要比 `weak` 性能 稍高
>
> - 在生命周期中可能会 变成 `nil` 的使用 `weak`
> - 初始化赋值以后再也不会变成 `nil` 使用 `unowned`

| 写法             | 特点                                                         |
| ---------------- | ------------------------------------------------------------ |
| `[weak self]`    | 安全，不会崩溃；需要解包；推荐常用                           |
| `[unowned self]` | 更简洁，但不安全；适用于生命周期有保证的情况<br>`unowned` 不需要可选解包，比 `weak` 快一点（一般忽略不计） |

```mermaid
flowchart TD
  A["是否在闭包中捕获 self"] -->|否| Z["不用处理"]
  A -->|是| B{"闭包与 self 的生命周期关系"}

  B -->|可能更长| C["用 weak self安全，不会崩溃"]
  B -->|不更长| D["用 unowned self需确保存在"]

  C --> E{"闭包内是否频繁使用 self"}
  D --> E

  E -->|需要| F["guard let self = self else return强引用后再用"]
  E -->|不需要| G["self?.method()可选链调用"]

  C --> H["场景: 网络请求 / GCD / 计时器"]
  D --> I["场景: 初始化闭包 / UIView.animate"]
```

* `self` 弱引用

  ➤[**弱引用的等价写法**](#弱引用的等价写法)

  ```swift
  /// [weak self]：在闭包中捕获 self 的弱引用，不会增加引用计数。
  /// guard let `self` = self else { return }：解包 self，如果对象已释放则直接退出闭包。
  /// 闭包内部再用 self，就是解包之后的强引用了，避免了 retain cycle。
  someAsyncOperation { [weak self] in
      guard let `self` = self else { return }// 固定写法（推荐）语义清晰
      self.doSomething()// 或者 self?.doSomething()
  }
  ```

* `self` 无主引用（有时 `self` 的生命周期保证比闭包长，可以用 `[unowned self]`）

  > ❌ 不要滥用 `[unowned self]`，一旦生命周期判断错了，会 **直接崩溃**。

  ```swift
  /// unowned 不会增加引用计数，也不需要解包。
  /// 但如果 self 已经释放，再调用就会 野指针崩溃。
  someAsyncOperation { [unowned self] in
      self.doSomething()
  }
  ```

### <span id="jobs-toc-heading-369" data-jobs-toc="v2">24、为什么在[**Masonry**](https://github.com/SnapKit/Masonry)/[**SnapKit**](https://github.com/SnapKit/SnapKit)里面可以不用**weak**化的`self`❓<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 因为 [**Masonry**](https://github.com/SnapKit/Masonry)/[**SnapKit**](https://github.com/SnapKit/SnapKit) 的约束闭包是**同步执行、不会被保存（非逃逸闭包）**的

  > `mas_makeConstraints:` 的实现本质上就是：创建一个 `MASConstraintMaker`，**立刻**调用你传进来的 **block**，然后安装约束，整个过程当场结束，不会把 **block** 存到任何被 `self` 持有的地方，自然也就**不会形成 self ↔︎ block 的循环引用**。

* 只有当**闭包会被保存/逃逸**时才需要 `weak self`，例如：

  - 把 **block** 存成 `self.someBlock = ^{ ... self ... };`（典型循环引用）
  - 传给会把 **block** 保存在属性里的对象，而这个对象又被 `self` 强持有

### <span id="jobs-toc-heading-370" data-jobs-toc="v2">25、**Objc**.字典 🆚 [**Swift**](https://developer.apple.com/swift/).字典 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **Objc**.字典`NSDictionary<id<NSCopying>, id> *dict;`

  * Key：对象类型、实现了 `NSCopying` 协议、**最好是不可变对象** & 哈希稳定（唯一）、不可为<font color=red>**nil**</font>。
    * ➤ 可以直接做OC.**NSDictionary**.Key的：`NSString *`、`NSNumber *`、`NSDate *`、自己实现了`NSCopying`的类
  * Value：可以是任意对象（原始类型要装箱成 `NSNumber` / `NSValue`）；不能是基本数据类型、不可为<font color=red>**nil**</font>（要用 `NSNull`）

* [**Swift**](https://developer.apple.com/swift/).字典（字典和数组都是用[]进行包裹）

  * Key：必须是 `Hashable`（即，必须能比较相等：`Equatable` ➕ 必须能提供哈希值：`func hash(into:)`）、**最好是不可变对象** & 哈希稳定（唯一）

    * ➤ 可以直接做[**Swift**](https://developer.apple.com/swift/).**Dictionary**.Key的：`String`/`Int` / `Double` / `Bool`/`UUID`/`enum`（不带关联值的自动 Hashable；带关联值需让它遵守亦可以）/自定义的结构体/枚举/类，需遵守 `Hashable`

    * Key 可以是 Optional

      ```swift
      var dict: [String?: String] = [
          nil: "空 key",
          "a": "值 A"
      ]
      
      let value = dict[nil] // "空 key"
      ```

  * Value：没有约束，任意类型都行（<font color=red>但字典里的 Value 类型必须统一</font>）
  
    ```swift
    // 全是 Int
    var d1: [String: Int] = [
        "sd": 1,
        "fg": 2
    ]
    // 全是 String
    var d2: [String: String] = [
        "sd": "1",
        "fg": "2"
    ]
    // 类似 OC 的 id
    var d3: [String: Any] = [
        "sd": 1,         // Int
        "fg": "2",       // String
        "arr": [1, 2, 3] // [Int]
    ]
    // 用的时候自己解：
    if let n = d3["sd"] as? Int { ... }
    if let s = d3["fg"] as? String { ... }
    ```

### <span id="jobs-toc-heading-371" data-jobs-toc="v2">26、数组是引用类型还是值类型❓<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

*  语言视角：**Array** 是 **struct**，属于值类型

  ```swift
  var a = [1, 2, 3]
  var b = a     // 这里从语义上讲是「复制了一份」
  
  b.append(4)
  
  print(a)  // [1, 2, 3]
  print(b)  // [1, 2, 3, 4]
  ```

* 实现视角：底层确实有“对象”，但对其隐藏了

  * 虽然语义是值类型，但为了性能，[**Swift**](https://developer.apple.com/swift/) **不会每次赋值就真的立刻拷贝整块内存**，而是：数组本体 (`Array<T>`) 是一个 `struct`，里面持有一个指向堆上（一个 **引用类型的存储对象**） 的引用

    ```swift
    var a = [1, 2, 3]
    var b = a     // 此时 a 和 b 共享同一个底层 buffer（RC = 2）
    b.append(4)   // 发现 buffer 被多方共享 ⇒ 触发 Copy-on-Write ⇒ 为 b 拷贝一份新 buffer
    ```

### <span id="jobs-toc-heading-372" data-jobs-toc="v2">27、<font color=red id=COW>**C**</font>opy-<font color=red>**O**</font>n-<font color=red>**W**</font>rite（**第一次写入且有共享时**：才真的复制）<a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> * **定义**：当你复制一个值类型的时候，[**Swift**](https://developer.apple.com/swift/) 不会立即复制它的底层存储，而是让两个变量共享同一块内存
> * <font color=red>**COW**</font> 本质：struct + 内部 class（引用存储）
> * **触发拷贝的时机**：一旦其中一个变量尝试 **写入（修改）** 数据，[**Swift**](https://developer.apple.com/swift/) 才会真正复制一份新的内存，以保证<u>值语义</u>的正确性
> * 为什么这样设计？
>   * **性能优化**：避免不必要的深拷贝，提升效率
>   * **值语义安全**：对外表现上 `Array` 仍然是<u>值类型</u>，互不影响
>   * **内存友好**：只有在真的需要修改时，才额外分配内存
> * 内存管理细节（**COW**的运行机制）
>   * [**Swift**](https://developer.apple.com/swift/) 底层用一个 **引用计数的 buffer** 来存放元素
>   * 每次赋值，引用计数 +1；
>   * 当有人写入时，发现引用计数 > 1，就触发拷贝 → 新 buffer

* 没有修改 → 不会拷贝

  ```swift
  var a = [1, 2, 3]
  var b = a   // 这里只是增加引用计数，共享存储
  print(a === b) // Swift 不允许直接 === 比较数组，但内部确实指向同一块存储
  ```

* 修改时 → 才会拷贝

  ```swift
  var a = [1, 2, 3]
  var b = a   // 共享存储
  b.append(4) // 🚨 此刻触发 copy-on-write，b 拷贝一份新的存储
  print(a)    // [1, 2, 3]
  print(b)    // [1, 2, 3, 4]
  ```

* 概念图

  * **COW**概念图（共享→写入→分裂）

    ```mermaid
    graph LR
        subgraph "赋值后（尚未写入）"
            A["var a"]
            B["var b"]
            Buf1["Buffer #1: [1,2,3]"]
            A --> Buf1
            B --> Buf1
            note1["引用计数 = 2"]
            Buf1 --- note1
        end
    
        subgraph "b 发生写入（append 4）"
            A2["var a"]
            B2["var b"]
            Buf1b["Buffer #1: [1,2,3]"]
            Buf2["Buffer #2: [1,2,3,4]"]
            A2 --> Buf1b
            B2 --> Buf2
            note2["写时拷贝触发 → b 获得新缓冲"]
            Buf2 --- note2
        end
    
        A -.-> A2
        B -.-> B2
    ```
  
  * 时间线（谁什么时候共享/拷贝）
  
    ```mermaid
    sequenceDiagram
        participant Dev as 你（代码）
        participant A as 变量 a
        participant B as 变量 b
        participant Buf1 as Buffer #1([1,2,3])
        participant Buf2 as Buffer #2
    
        Dev->>A: var a = [1,2,3]
        A->>Buf1: 绑定存储（RC=1）
    
        Dev->>B: var b = a
        B->>Buf1: 共享存储（RC=2）\n（尚未拷贝）
    
        Dev->>B: b.append(4)
        Note over B,Buf1: 发现 RC>1 -> 触发 COW
        B-->>Buf2: 复制 Buffer（新建）\n写入 4 -> [1,2,3,4]
    
        A-->>Buf1: 仍指向旧缓冲\n值保持 [1,2,3]
        B-->>Buf2: 指向新缓冲\n值为 [1,2,3,4]
    ```
  
  * 状态流转（决策视角）
  
    ```mermaid
    flowchart TD
        S["复制赋值: b = a"] --> C{"是否写入?"}
        C -- 否 --> Share["共享同一缓冲<br/>(无拷贝, RC+=1)"]
        C -- 是 --> RC{"引用计数 > 1 ?"}
        RC -- 否 --> InPlace["独占缓冲<br/>原地修改"]
        RC -- 是 --> Copy["分配新缓冲<br/>拷贝后写入"]
    ```

* [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 为主混编一部分 [**Swift**](https://www.swift.org/)，以及 [**Swift**](https://www.swift.org/) 为主混编一部分 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html)，包体会变大吗❓

  > **只要新增实现实际被链接、资源实际被复制，通常都会产生包体增量；但两种方向的增量往往不对称：[Objective-C](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 主工程首次引入 [Swift](https://www.swift.org/) 通常更明显，[Swift](https://www.swift.org/) 主工程加入少量 [Objective-C](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 通常较小。**

  | 项目结构 | 常见包体变化 |
  | --- | --- |
  | [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 为主，首次加入 [**Swift**](https://www.swift.org/) | 通常更明显，可能存在一次性的 [**Swift**](https://www.swift.org/) 基础成本 |
  | [**Swift**](https://www.swift.org/) 为主，加入部分 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) | 通常较小，主要增加 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 代码、元数据和资源 |
  | 已经是 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) + [**Swift**](https://www.swift.org/) 混编 | 继续加入任一语言时，主要取决于新增代码、依赖和资源 |

  * **[Objective-C](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 为主，首次加入 [Swift](https://www.swift.org/)**

    * 除 [**Swift**](https://www.swift.org/) 业务代码外，还会增加 [**Swift**](https://www.swift.org/) 类型、协议、泛型、反射，以及与 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 互操作所需的元数据。
    * [**Swift**](https://www.swift.org/) 5 的 ABI 稳定运行时从 iOS 12.2 开始作为系统组件提供。最低系统版本早于 iOS 12.2 时，面向旧系统的变体可能需要携带 [**Swift**](https://www.swift.org/) 运行库；运行在较新系统的 App Store 变体可通过 App Thinning 获得更小体积。
    * 即使最低系统版本高于 iOS 12.2，Xcode 仍可能根据使用到的 [**Swift**](https://www.swift.org/) 特性、兼容库和嵌入产物决定需要随 App 携带的内容。`ALWAYS_EMBED_SWIFT_STANDARD_LIBRARIES` 用于控制包装类 Target 是否始终嵌入 [**Swift**](https://www.swift.org/) 标准库，不应仅为解决包体问题盲目开启。
    * 因此，加入第一个 [**Swift**](https://www.swift.org/) 文件可能比继续加入第十个 [**Swift**](https://www.swift.org/) 文件更显著；但当前多数项目的最低系统版本已经高于 iOS 12.2，“首次加入 [**Swift**](https://www.swift.org/) 就固定增加数 MB”不能再作为通用结论。
    * 参考：[**Swift ABI 稳定性说明**](https://www.swift.org/blog/abi-stability-and-apple/)、[**Swift 5 Release Notes for Xcode 10.2**](https://developer.apple.com/documentation/xcode-release-notes/swift-5-release-notes-for-xcode-10_2)、[**Xcode Build Settings Reference**](https://developer.apple.com/documentation/xcode/build-settings-reference)。

  * **[Swift](https://www.swift.org/) 为主，加入部分 [Objective-C](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html)**

    * [**Swift**](https://www.swift.org/) 相关运行时与元数据成本已经存在，新增内容通常是 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 编译后的机器码、类、方法、Selector、Category 等元数据，以及依赖携带的资源。
    * [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) Runtime、Foundation 和 UIKit 由系统提供，不会因为加入几个 `.m` 文件再给 App 打包一套 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 运行环境。
    * 所以在代码规模、依赖和资源相近时，[**Swift**](https://www.swift.org/) 主工程加入少量 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 的额外成本，通常小于纯 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 工程首次加入 [**Swift**](https://www.swift.org/)。

  * **真正决定包体增量的常见因素**

    * [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 静态库为加载 Category 常配置 `-ObjC`，可能让链接器保留更多目标文件；`-all_load`、`-force_load` 的影响通常更明显。
    * [**Swift**](https://www.swift.org/) 大量使用复杂泛型或跨模块特化时，编译器可能为不同类型生成多份机器码。
    * 动态 Framework 会附带自身 Mach-O、签名和语言元数据；为了少量能力引入大型 SDK，往往比语言混编本身更占空间。
    * 图片、Bundle、字体、音视频等资源，以及同一依赖被重复打包，常常比 [**Swift**](https://www.swift.org/) / [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 代码本身更大。
    * Debug 包含更多符号和未优化代码，不能用来判断正式包体。

  * **正确比较方式**

    ```text
    相同 Xcode、部署版本、架构和依赖
    → 分别生成 Release Archive
    → Distribute App 并生成 App Thinning Size Report
    → 比较同一设备变体的下载大小与安装大小
    ```

    `.xcarchive`、导出的 `.ipa`、App Store 下载大小和安装后大小不是同一个指标。Xcode 报告适合本地对比，上传后的 App Store Connect 设备变体数据最接近用户实际结果。参考：[**Reducing your app’s size**](https://developer.apple.com/documentation/xcode/reducing-your-app-s-size)、[**App Store Connect 构建大小说明**](https://developer.apple.com/help/app-store-connect/manage-builds/view-builds-and-metadata/)。

  * **结论速记**

    ```text
    纯 Objective-C → 首次加入 Swift：
    可能支付一次 Swift 基础成本，增量相对明显。
    
    纯 Swift → 加入 Objective-C：
    通常只增加 Objective-C 代码、元数据和资源，增量相对较小。
    
    已经混编 → 继续增加任一语言：
    主要看新增代码、链接方式、第三方依赖和资源，不再有明显的首次混编成本。
    ```

    不需要仅为了包体刻意拒绝少量 [**Swift**](https://www.swift.org/) / [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 混编；优先检查大型 SDK、重复 Framework、资源文件、链接器加载参数、[**Swift**](https://www.swift.org/) 泛型特化和 Release 优化。

## <span id="jobs-toc-heading-373" data-jobs-toc="v2">六、📎 附件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### 1、<span id="关闭页面@实现逻辑">关闭页面@实现逻辑</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
/// 因为呈现页面除了push就是present，但是push是需要有导航控制器作支撑的。
/// 那么就先判断是否存在导航控制器push呈现的，没有就是present呈现的
@discardableResult
func closeByResult(_ result: Any?, animated: Bool = true) -> Self {
    if let r = result { sendResult(r) }
    if let nav = navigationController { nav.popViewController(animated: animated) }
    else { dismiss(animated: animated) }
    return self
}
```

### <span id="jobs-toc-heading-375" data-jobs-toc="v2">2、<font id=全局比例尺@实现逻辑>全局比例尺@实现逻辑</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
import UIKit

// MARK: - 核心比例器
public enum JXScale {
    private static var designW: CGFloat = 375
    private static var designH: CGFloat = 812
    private static var useSafeArea: Bool = false
    
    public static func setup(designWidth: CGFloat, designHeight: CGFloat, useSafeArea: Bool = false) {
        self.designW = designWidth
        self.designH = designHeight
        self.useSafeArea = useSafeArea
    }
    
    private static var screenSize: CGSize {
        guard let window = UIApplication.shared.windows.first(where: { $0.isKeyWindow }) else {
            return UIScreen.main.bounds.size
        }
        if useSafeArea {
            let insets = window.safeAreaInsets
            return CGSize(
                width: max(0, window.bounds.width - (insets.left + insets.right)),
                height: max(0, window.bounds.height - (insets.top + insets.bottom))
            )
        } else {
            return window.bounds.size
        }
    }
    
    public static var x: CGFloat { screenSize.width / designW }
    public static var y: CGFloat { screenSize.height / designH }
}

// MARK: - 扩展 Int / CGFloat
public extension BinaryInteger {
    var w: CGFloat { CGFloat(self) * JXScale.x }
    var h: CGFloat { CGFloat(self) * JXScale.y }
    var fz: CGFloat { CGFloat(self) * JXScale.x }   // 字体缩放，默认跟随 X
}

public extension BinaryFloatingPoint {
    var w: CGFloat { CGFloat(self) * JXScale.x }
    var h: CGFloat { CGFloat(self) * JXScale.y }
    var fz: CGFloat { CGFloat(self) * JXScale.x }
}
```

### <span id="jobs-toc-heading-376" data-jobs-toc="v2">3、<font id=获取屏幕尺寸@实现逻辑>获取屏幕尺寸@实现逻辑</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
// MARK: - 屏幕宽高（兼容设备横竖屏）
import JobsGetWindow
import JobsSwiftBaseDefines

public enum Screen {
    /// 业务布局使用当前视图尺寸，天然跟随旋转和多窗口。
    public static func size(in view: UIView) -> CGSize {
        return view.bounds.size
    }
    /// 兼容无视图参数的旧调用；尚无 Scene 时等待后续布局。
    public static var size: CGSize {
        return UIApplication.jobsKeyWindow()?.bounds.size ?? JobsDisplay.bounds().size
    }
    public static var width: CGFloat {
        return size.width
    }
    public static var height: CGFloat {
        return size.height
    }
}
```

### <span id="jobs-toc-heading-377" data-jobs-toc="v2">4、<font id=给UILabel里的文字加下划线并且可以指定下划线的颜色@实现逻辑>给 `UILabel` 里的文字加下划线并且可以指定下划线的颜色@实现逻辑</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
extension UILabel {
    func underline(color: UIColor) {
        if let textString = self.text {
            let attributedString = NSMutableAttributedString(string: textString)
            attributedString.addAttribute(NSAttributedString.Key.underlineStyle,
                                          value: NSUnderlineStyle.single.rawValue,
                                          range: NSRange(location: 0, length: attributedString.length))
            attributedString.addAttribute(NSAttributedString.Key.underlineColor,
                                          value: color,
                                          range: NSRange(location: 0, length: attributedString.length))
            self.attributedText = attributedString
        }
    }
}
```

### <span id="jobs-toc-heading-378" data-jobs-toc="v2">5、<font size=5>`UIScrollView`</font> 的减速函数 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 苹果虽然没把 <font size=5>`UIScrollView`</font> 的内部源码开出来，但 [**WWDC**]() + 反推基本已经确定：**本质就是一个按 <font size=5>`decelerationRate`</font> 做指数衰减的速度函数**。

* 设：

  - 初始速度：`v₀`（单位：pt/s，滚动结束时 `withVelocity:` 传进来的那个）
  - `d = decelerationRate.rawValue`（`.normal ≈ 0.998`，`.fast ≈ 0.99`）[Apple Developer+1](https://developer.apple.com/documentation/uikit/uiscrollview/decelerationrate-swift.property?utm_source=chatgpt.com)
  - 时间 `t` 单位：秒

* 速度随时间：<font size=5>`UIScrollView`</font> 的约定是：「**每毫秒**把速度乘以一次 `d`」

* 所以：

  - 毫秒记为 `k = 1000·t`

  - 第 `k` 毫秒的速度：`v(k) = v₀ · dᵏ`

  - 换成以秒为自变量的连续形式：

    ![image-20251128142449778](./assets/image-20251128142449778.png)
    
  - 位移（相对初始位置）：
  
    > 注意：`0 < d < 1`，因此 `ln d < 0`，式子整体是正的（往前滚）
    
    ![image-20251128142502649](./assets/image-20251128142502649.png)
    
  - 最终停止时的总位移（t → ∞）：
  
    ![image-20251128142546842](./assets/image-20251128142546842.png)
  
  - WWDC 的投射函数里给的是一个**近似**（为了少算一次 log）：
  
    > 当 `d` 很接近 1（0.99 / 0.998 这种）时，这个近似和上面精确公式非常接近
  
    ![image-20251128142608360](./assets/image-20251128142608360.png)

### <span id="jobs-toc-heading-379" data-jobs-toc="v2">6、<font color=red id=内置的HTML代码>**内置的HTML代码**</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
static let demoHTML = """
<!doctype html>
<html>
<head>
  <meta charset="utf-8">
  <title>BaseWebView Usage Demo</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <style>
    html,body { margin:0; padding:0; font-family:-apple-system,Helvetica; }
    header { position:sticky; top:0; background:#111; color:#fff; padding:12px 16px; font-weight:600; }
    main { padding:16px; }
    button { padding:10px 14px; margin:6px 6px 6px 0; border-radius:8px; border:1px solid #ccc; background:#fafafa; }
    pre { background:#f6f8fa; padding:10px; border-radius:6px; white-space:pre-wrap; word-break:break-word; max-height:40vh; overflow:auto; }
    .row { display:flex; gap:8px; flex-wrap:wrap; }
    a { color:#0a84ff; }
  </style>
</head>
<body>
  <header>BaseWebView · JS ↔︎ Native</header>
  <main>
    <div class="row">
      <button id="btnPing">JS→Native ping()</button>
      <button id="btnAlert">JS→Native openAlert()</button>
      <button id="btnDisableSel">禁用选择 ON</button>
      <button id="btnEnableSel">禁用选择 OFF</button>
    </div>

    <p>外链/下载：</p>
    <div class="row">
      <a href="mailto:test@example.com">mailto</a>
      <a href="https://example.com" target="_blank">_blank 打开 example.com</a>
      <a href="data:text/plain,hello" download="hello.txt">下载 data: 文本</a>
    </div>

    <p>日志：</p>
    <pre id="log"></pre>
  </main>

  <script>
    const logEl = document.getElementById('log');
    function log(){ const line=[...arguments].map(a=>typeof a==='string'?a:JSON.stringify(a)).join(' ');
      console.log(line); logEl.textContent=(line+"\\n"+logEl.textContent).slice(0, 10000); }

    document.addEventListener('nativeReady', e => log('[event] nativeReady:', e.detail));

    document.getElementById('btnPing').addEventListener('click', async () => {
      const res = await Native.call('ping', { msg:'hello from JS', rnd: Math.random() });
      log('[reply] ping =>', res);
    });

    document.getElementById('btnAlert').addEventListener('click', async () => {
      const res = await Native.call('openAlert', { message:'JS 请求原生 Alert' });
      log('[reply] openAlert =>', res);
    });

    document.getElementById('btnDisableSel').addEventListener('click', async () => {
      const res = await Native.call('toggleSelection', { disabled:true });
      log('[reply] toggleSelection =>', res);
    });
    document.getElementById('btnEnableSel').addEventListener('click', async () => {
      const res = await Native.call('toggleSelection', { disabled:false });
      log('[reply] toggleSelection =>', res);
    });
  </script>
</body>
</html>
"""
```

## <span id="jobs-toc-heading-380" data-jobs-toc="v2">七、自建 Pod 稳定性与编译门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

当前宿主最低系统为 iOS 15.6，与已集成 LiveChat 的要求一致；独立 Pod 的最低系统仍以各自 Podspec 和独立消费验证为准。生产 source glob 排除测试、示例和临时文件，实际使用 UserDefaults、文件时间或系统运行时间的模块随独立资源 bundle 交付隐私原因清单。

### <span id="jobs-toc-heading-381" data-jobs-toc="v2">稳定性接口与迁移 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

76 个自建 Pod 在各自 podspec 中声明 `test_spec 'Stability'`，依赖配置用 `:testspecs => ['Stability']` 接入独立 XCTest target。本地 OCR 核心构建完成后，`JobsRustOCR` 随依赖安装生成第 77 个测试 target。生产源码继续排除 `Tests`。测试使用 iOS 15.6 / Debug，生产 Pod 沿用原有最低版本。构建工具 `JobsAppIconRibbon` 继续使用生成器验证，主工程宿主测试继续从 App Scheme 执行。 [依赖配置](./Podfile.deps) · [独立执行入口](./Scripts/ScriptsByPods/jobs_swift_pods_tests.rb/README.md)

| 能力 | 当前合同与调用调整 |
| --- | --- |
| 网络 | query 与 JSON / form body 独立编码；请求每次执行有身份；取消撤销退避任务；下载通过状态和内容校验后才替换目标文件。 |
| Crypto | 默认格式验证完整性。旧 `0x02` CBC 仅由显式 legacy 入口迁移，默认解密拒绝；已有存量需按 JobsCryptoKit README 处理。 |
| BRPicker | `awaitResult()` 为 `async throws`，调用使用 `try await`；Task / 面板取消进入一次性终态；需要 nil 时用 `awaitResultOrNil()`。 |
| WebView | 配置在首文档前重建；文档加载后修改通过 `lastConfigurationError` 报告；默认桥接只允许本地 file 文档的主 frame，远程完整 origin必须显式加入 `bridgeAllowedOrigins`。 |
| 本地化 | 同一对象不同属性使用不同 `slot`，相同 slot 替换而不是累积；`unbind(target, slot:)` 精确解除。 |
| Sendable | `AnySendableBox` 仅接收 Sendable 值；JobsText 不再声明任意属性字典可安全跨 actor，跨边界用 `asString` 或业务不可变快照。 |
| PNPlayer | 主线程隔离；`byAttach` 同步实际 MTKView 配置；Metal 错误及视频错误走公开回调，宿主 Demo 展示失败。 |
| SwiftTools | 默认 Core + Flutter 保持宿主兼容；`JobsSwiftTools/Core` 不包含 FlutterBridge，不硬引 Flutter engine / registrant。 |

### <span id="jobs-toc-heading-382" data-jobs-toc="v2">编译与回归入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在仓库根目录运行：

```shell
JOBS_POD_INSTALL_PURE=1 pod install --no-repo-update
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --batch-pods
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --host-only --configuration Release
```

全量验证器默认先逐个编译自建 Pod；每个 Pod 必须存在对应的集成 scheme，全部单元成功才构建 workspace 主 App。`--batch-pods` 使用系统 `plutil` 读取已安装的 Pods 工程，以 Ruby 标准库动态核对根 Pod 名称、target UUID / 类型及构建配置，在日志目录生成临时 workspace / Scheme，全部根 target 及依赖一次构建。`results.json` 保存批次、成员与图标生成器结果，批量成员共享批次日志，独立耗时为空。`--pods JobsNetworking --skip-host` 可用于定向修复，也可组合批量参数，但子集不能替代最终全量验收；构建验证器的隔离回归入口为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds_test.rb`。DerivedData 位于临时目录，避开主工程成功打包阶段会重新整理的 `build/`。

核心数值、任务、Worker、Patch、加密回归与 UIKit / WebView / Picker 的 XCTest 位于 [Scripts/Tests/JobsPodsUpgrade](<./Scripts/Tests/JobsPodsUpgrade/>)（从工程根目录定位）。Timer fixture 仅验证上层状态机，实际 Timer 仍由 iOS 模块编译与宿主 XCTest 检查。单元编译、App 编译、模拟器测试与真机行为分别记录，不互相代替。

升级与编译的历史证据见项目相关报告目录《JobsByPods升级与编译验收报告.md》。当前自建模块的空壳排查与清理范围见[双端空壳排查报告](./.项目相关报告/OC新工程与Swift空壳排查报告.md)；历史验收数量不代表当前模块数量。

## 八、<span id="project-statistics">项目统计与接手指南</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

各表注明取数日期，依赖用途根据工程声明和源码引用整理。

### 8.1、<span id="statistics-toolchain">SDK、工具链与锁文件</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- **语言**　主应用的[工程配置](./JobsSwiftBaseConfigDemo.xcodeproj/project.pbxproj)使用 <u>[**Swift**](https://www.swift.org/)</u> 5.0 语言模式。[本地示例包](./JobsBySwiftPackageManager/JobsSPMDemoPackage/Package.swift)声明 `swift-tools-version: 6.0`，编译器版本随构建工具变化。
- **部署目标**　应用、测试与小组件 target 的 Debug 和 Release 均指定 iOS 15.6，覆盖工程默认的 26.2。页首徽标读取 [Podfile](./Podfile) 中的应用部署目标。
- **构建工具**　[模拟器工作流](./.github/workflows/build_simulator_app.yml)默认选择 [**Xcode**](https://developer.apple.com/xcode/) 27.1，并检查 Xcode、真机 SDK 和模拟器 SDK 是否都达到 27.1。
- **依赖管理**　[Podfile.lock](./Podfile.lock) 已入库，记录生成时使用的 [**CocoaPods**](https://cocoapods.org/) 1.17.0。根工程没有通过 Bundler 固定该命令的版本。
- **本地包**　主应用使用 `JobsSPMDemoPackage`。独立的 [MacroDemo](./JobsBySwiftPackageManager/JobsSPMDemoPackage/MacroDemo/Package.swift) 将 `swift-syntax` 固定为 603.0.2，版本约束仅作用于该示例。
- **内嵌引擎**　[**Flutter**](https://flutter.dev/) 模块通过 Pod helper 按条件接入，依赖版本见 [pubspec.lock](./my_flutter/pubspec.lock)。`Unity/xcode_effectTest/` 用于 [**Unity**](https://unity.com/) 真机桥接。

### 8.2、<span id="statistics-pages">页面、子页面与路由</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

计数时间：**2026-10-27**；单位选用 **ViewController 类型声明**，范围限定当前工作区（含已落盘未提交文件）的 `JobsSwiftBaseConfigDemo/业务逻辑/控制器/**/*.swift`，递归追踪 `BaseVC` / `UIViewController` 子类，每个不同类名算一个页面组件。这里是源码页面存量，包含条件编译与尚未从入口逐项验收的组件，不承诺所有页面均可在同一构建中到达。

| 端 | 页面数（含子页面） | 子页面数 | 路由条目数 | 口径与交叉核对 |
| --- | ---: | ---: | ---: | --- |
| iOS UIKit | 191 | 55 | 133 | 页面排除 3 个中间基类；主入口集合为 RootListVC / RootListSettingsVC / JobsMeCenterVC 加根列表 133 个去重目标，共 136 个，余下 55 个归子页面存量 |
| 内嵌 Flutter / Unity | 不另加 | 不另加 | 包含在对应原生入口中 | `FlutterDemoVC` / `UnityDemoVC` 各已计一个容器页；不把第三方或生成工程的内部界面加进 UIKit 页面数 |

`JobsNetworkingDemoBaseVC`、`JobsNetworkingMethodDemoVC`、`MosaicBaseDemoVC` 作为复用基类排除；导航 / Tab / 侧滑容器及启动目录中的 `JobsDeviceBlockedVC` 在统计目录外，亦排除。半屏、浮层、提示控件不另增页面；目录内真实 `BaseVC` 子类即使以模态或半屏方式展示，仍按一个类型计入，不能重复计数。子页面数字只表达“未列在主入口集合”，并非已完成运行时可达性审计。

路由统计记录当时根功能列表 `("标题", Xxx.self)` 的去重控制器目标。133 是历史静态并集，包含仅真机的 `UnityDemoVC` 与仅 Debug 的 `JobsDebugPanelDemoVC`。首页展开「数据库」后，原生组直达 Core Data，第三方组直达 FMDB、Realm、WCDB 和 ObjectBox。

只读复核页面与根路由：

```shell
python3 - <<'PY_PAGES'
from pathlib import Path
import re, subprocess
root = 'JobsSwiftBaseConfigDemo/业务逻辑/控制器/'
classes = {}
for name in subprocess.check_output(['git','ls-files','--cached','--others','--exclude-standard','-z']).decode().split('\0'):
    if name.startswith(root) and name.endswith('.swift'):
        for match in re.finditer(r'\bclass\s+(\w+)(?:<[^>]*>)?\s*:\s*([^\{\n]+)', Path(name).read_text()):
            classes[match[1]] = match[2].strip().split(',')[0].strip()
known = {'UIViewController', 'BaseVC'}
while True:
    added = {name for name, base in classes.items() if base in known} - known
    if not added:
        break
    known |= added
pages = known - {'UIViewController','BaseVC','JobsNetworkingDemoBaseVC',
                 'JobsNetworkingMethodDemoVC','MosaicBaseDemoVC'}
registry = Path(root + 'Demo@功能列表根目录/Demo@功能列表根目录.swift').read_text()
routes = set(re.findall(r'\(\s*"[^"\n]*"\s*,\s*([\w]+)\.self\s*\)', registry))
primary = routes | {'RootListVC','RootListSettingsVC','JobsMeCenterVC'}
print('pages', len(pages), 'secondary', len(pages - primary), 'root_routes', len(routes))
print('unresolved_routes', sorted(routes - pages))
PY_PAGES
```

### 8.3、<span id="statistics-backend">本地数据与服务端联调</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[网络示例](./JobsByPods/JobsNetworking@Pods/)提供本地模拟请求和远端调用。离线可先体验本地数据库与列表交互。需要双向通信时，在同一局域网内启动[联调终端](./Scripts/tools/【MacOS】websocket_chat.command/README.md)，再从「功能实验室」连接。 本仓不包含独立部署的业务后端。

### 8.4、<span id="statistics-flows">模块依赖与核心流程</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```mermaid
flowchart LR
    A["启动入口/AppDelegate.swift 与 SceneDelegate.swift"] --> Gate["JobsDeviceLaunchGate 宿主启动策略"]
    Gate --> Detector["JobsSwiftDeviceGuard 检测报告"]
    A --> B["RootListSettingsVC.swift / RootListPreferences"]
    B --> C["Demo@功能列表根目录.swift / RootListVC"]
    C --> D["主业务流程/VC/SubVC 中的 Demo"]
    D --> E["JobsByPods：JobsByUIKit / JobsSwiftDSL"]
    D --> F["JobsNetworking / JobsSwiftTimer 等自有模块"]
    F --> G["公共 CocoaPods：Alamofire / YTKNetwork 等"]
    D --> H["FlutterDemoVC / UnityDemoVC 桥接边界"]
    G --> X[["外部 HTTP 服务 / WebSocket 服务"]]
    D --> Y["本地数据库 / 文件 / UserDefaults"]
    Z["JobsBySwiftPackageManager/JobsSPMDemoPackage/Package.swift"] --> D
```

```mermaid
flowchart TD
    Start["AppDelegate 同步只读检测并冻结启动判定"] --> A["SceneDelegate.swift scene willConnect"]
    A --> Gate{"冻结判定是否拦截?"}
    Gate -->|是| Blocked["独立原生拦截根页面 跳过业务与开屏"]
    Gate -->|否| B["配置场景与启动展示"]
    B --> C["RootListPreferences.makeAppRootViewController"]
    C --> D{"保存的根容器设置"}
    D -->|列表或侧滑| E["RootListVC / JobsSideDrawerVC"]
    D -->|Tab| F["Demo / 消息 / 我的"]
    F --> E
    E --> G["根列表分组 / 搜索 / 置顶"]
    G --> H["选择 DemoItem.vcType"]
    H --> I["创建目标 UIViewController 并导航展示"]
    I --> J["自有 Pod 与平台能力 / 外部服务"]
    J --> K["成功结果或该 Demo 的本地 / 错误处理"]
```

流程优先参考已有 `.codegraph/` 查询，并逐项回到入口与根列表源码核对。CodeGraph 包含供应商符号，图中的自有 / 公共依赖边界以真实目录与 `Podfile.deps` 为准；请求失败回退按各 Demo 核实，不能从框架设计推导全部 Demo 都已统一实现。

### 8.5、<span id="statistics-features">功能实现与证据</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

以下“未核实”表示未完成该项实现 / 配置 / 运行的端到端核查，不表示系统 API 或依赖包本身没有能力。核对日期：**2026-10-19**。

| 类目 | 是否涉及 | 实现方式与证据 / 边界 |
| --- | --- | --- |
| 网络与安全 | 已有封装与 Demo | `JobsByPods/JobsNetworking@Pods` 和 `JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Pods集成@网络请求适用示例/Demo@JobsNetworking共用网络接口/`；YTKNetwork、Alamofire、Moya 演示分开存在。JobsCryptoKit 与 KeychainAccess 提供加密 / Keychain 能力，不等于所有接口已加密、统一 OAuth / JWT / Session 或全部证书绑定；各业务配置需单独核验 |
| 持久化 / 数据库 / 缓存 | 已有示例 | 数据库目录包含 Core Data、FMDB、Realm、WCDB 和 ObjectBox。FMDB 动态框架绑定系统 SQLite，WCDB 继续静态使用自身的 SQLCipher。FMDB 用户数据沿用 `fmdb_demo.sqlite`，Realm 用户数据保存在 `realm_demo.realm`，ObjectBox 示例保存在 `Application Support/objectbox-demo/`。生产数据库迁移与持久化容量未验收 |
| 蓝牙 / 录音 / 相机相册 / 推送 | 已有原生演示 | `Demo@JobsBluetooth`、JobsAudioRecorder、本地录制到相册、PhotoAlbumDemoVC、LocalNotificationDemoVC；推送注册在 AppDelegate，远端推送生产链未由源码统计验收 |
| 扫码 / 生物识别 / 定位 / NFC / 分享支付 | 部分涉及，按组件确认 | QRCodeDemoVC、JobsOpen 与系统能力封装可定位；扫码生成 / 识别、权限、真机硬件和支付渠道不能互相替代。NFC、生物识别、支付生产接入状态待核实 |
| 国际化 / 主题 / 崩溃 / 日志 | 已有组件 | Jobsl10n、RootListPreferences、CrashLogDemoVC、CocoaLumberjack / JobsSwiftDebugTools；本地日志与 CrashLog 不等于已接入远端崩溃平台或生产链路追踪 |
| 热更新 / CI / 多环境 | 已有实验或工具 | JobsSwiftPatch、JobsDebugPanel 与 `.github/workflows/build_simulator_app.yml`；Patch Demo 的实验能力不能等同于商店可用远程热更新。Debug 环境入口不进入 Release；具体测试结果须对应提交 |
| API 回退 / 空态 | 有独立演示与控件 | JobsNetworking 本地模拟 Demo、JobsEmptyView 和各列表刷新组件；是否对每个动态列表 / 请求统一覆盖仍需逐 Demo 验收 |
| 后端 | 不适用 | 没有本仓维护的服务端幂等、限流、分布式锁、事务、灰度或对账部署 |
| 隐私 / 脱敏 | 配置与权限入口存在，完整性待验 | `JobsSwiftBaseConfigDemo` 下 Info.plist / 权限申请代码；未在文档统计中完成全部隐私清单、日志脱敏与商业发布许可审计 |

### 8.6、<span id="statistics-code-share">业务代码占比与复核命令</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

统计时间：**2026-10-19（Asia/Shanghai）**。统计单位为物理文本行：`read_text().splitlines()`，包含空行与注释，末尾没有换行的非空尾行仍计一行；不是去注释后的有效代码行。分母只含业务、测试、配置与脚本三类。第三方和生成物只展示排除规模，未扫描的未跟踪依赖缓存不填入排除规模。

| 类别 | 文件数 | 物理行数 | 分母内占比 |
| --- | ---: | ---: | ---: |
| 业务代码（含自有基础模块 / 平台胶水） | 938 | 148,265 | 59.87% |
| 测试代码与回归脚本 | 39 | 34,603 | 13.97% |
| 配置与脚本 | 196 | 64,792 | 26.16% |
| 已跟踪第三方源码 / 配置（排除） | 1,495 | 175,717 | 不入分母 |
| 已跟踪生成 / 缓存 / 构建文本（排除） | 1,959 | 1,687,427 | 不入分母 |

```mermaid
pie showData
    title 自维护文本物理行占比（2026-10-19）
    "业务代码" : 148265
    "测试代码" : 34603
    "配置与脚本" : 64792
```

只读复核时在仓库根运行下列脚本。它只读取 `git ls-files` 返回的文件；路径排除先于测试分类，资源与文档不计入代码，供应商测试不会混进自有测试。`Data.3rd` / `UI.3rd` 下的自维护使用示例属于业务，实际第三方实现按供应商路径与文件头排除。

```shell
python3 - <<'PY_STATS'
from pathlib import Path
from collections import defaultdict
import re, subprocess
source = {'.swift','.m','.mm','.h','.c','.cpp','.cc','.hpp','.dart','.kt','.java'}
config = {'.command','.sh','.rb','.podspec','.py','.bat','.ps1','.yml','.yaml',
          '.json','.xml','.plist','.pbxproj','.xcconfig','.gradle','.kts',
          '.properties','.cmake','.entitlements','.mjs','.toml',
          '.xcworkspacedata','.xcscheme'}
names = {'Podfile','Podfile.deps','Gemfile','CMakeLists.txt','gradlew','.fvmrc'}
excluded = {'.git','.dart_tool','build','DerivedData','.build','.ios','.macos',
            '.fvm','.codegraph','Unity','Flutter','ephemeral','gen','l10n','Generated','generated'}
totals = defaultdict(lambda: [0, 0])
for name in subprocess.check_output(['git','ls-files','-z']).decode().split('\0'):
    if not name:
        continue
    path = Path(name)
    parts, ext = path.parts, path.suffix.lower()
    if ext not in source | config and path.name not in names:
        continue
    if any(x in {'Pods','node_modules'} or x.startswith(('ManualBy','PodsManual')) for x in parts):
        category = 'thirdparty'
    elif any(x in excluded for x in parts) or re.search(
        r'(?:\.generated\.swift|\.g\.dart|\.freezed\.dart|\.gr\.dart|GeneratedPluginRegistrant\.\w+|'
        r'generated_plugin_registrant\.\w+|generated_plugins\.cmake)$', name):
        category = 'generated'
    elif any(x.lower() in {'assets','assets.xcassets','resource','resources','res'}
             or x.endswith('.xcassets') for x in parts) or any(x.endswith('.md') for x in parts):
        continue
    else:
        try:
            text = path.read_text()
        except (UnicodeError, OSError):
            continue
        author = re.search(r'Created by ([^\n]+?) on ', text[:2000])
        if author and not re.search(r'\b[Jj]obs\b|J0bs', author[1]):
            category = 'thirdparty'
        elif any(re.search(r'(?i)(?:^test$|^tests$|tests$|^integration_test$)', x)
                 for x in parts) or 'Scripts/Tests/' in name:
            category = 'tests'
        else:
            category = 'business' if ext in source else 'config'
    try:
        lines = len(path.read_text().splitlines())
    except (UnicodeError, OSError):
        continue
    totals[category][0] += 1
    totals[category][1] += lines
for category, (files, lines) in sorted(totals.items()):
    print(category, files, lines)
PY_STATS
```

### 8.7、<span id="statistics-dependencies">直接依赖清单与风险</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

站内信的默认左滑和长按动作由两个独立本地 Pod 提供。普通表格可单独调用，进阶列表作为宿主时可分别配置表格和集合 Cell。[进阶列表](JobsByPods/JobsAdvancedMessageList@Pods/README.md) · [左滑](JobsByPods/JobsListCellSwipeActions@Pods/README.md) · [长按](JobsByPods/JobsListCellContextMenu@Pods/README.md)

统计时间：**2026-11-02**。根 `Podfile.deps` 单行字面声明的 `pod` 语句共 **119 条**，将同一 Pod 的 subspec 合并为根名后为 **117 个直接 Pod**：65 个自有 path、2 个本地供应商镜像、49 个公共 Specs Pod、1 个公共 Git Pod。安装后当前 `Podfile.lock` 的 `DEPENDENCIES` 共 121 条、119 个根名称；其口径还包含 Flutter helper 和动态声明，不能与仅统计单行字面声明的数量混同。所有声明所在函数均被主 target 调用；Debug 专用依赖仍算直接声明，注明配置边界。版本取 `Podfile.lock`，许可证优先取本地 podspec 声明，其余取已安装 Pods acknowledgement 的正文识别，不能视为完整许可证审计。版本与来源的进一步交叉核对入口为 `DEPENDENCIES`、`EXTERNAL SOURCES`、`CHECKOUT OPTIONS`。

此总数不包含 Flutter helper 自动展开的平台插件 / 引擎依赖；它们虽然出现在 CocoaPods 锁文件的 DEPENDENCIES 中，来源是 `my_flutter/pubspec.yaml` 与生成 helper，不属于手写 Podfile 的 117 个根声明。主 App 另有 1 个直接本地 SPM 包 `JobsSPMDemoPackage`（`JobsBySwiftPackageManager/JobsSPMDemoPackage`，版本为本仓源码、许可证未发现独立声明待核实、产品 JobsSPMDemoKit 已在 project.pbxproj 引用）；独立 MacroDemo 另直接引用父包和公共 `https://github.com/swiftlang/swift-syntax.git` 精确 `603.0.2`，Package.resolved 已入库，许可证待核实，该独立工具依赖不加进主 App Pod 总数。

表中“本仓供应商镜像”不属于 Jobs 原创源码；“本仓自维护 path”不代表存在独立可访问的私有 Git 仓库。`import` 命中仅证明静态引用；未命中者可能被聚合模块或底层依赖使用，需要结合 podspec 与运行路径审计，不能据此自动删除。

| 依赖名 | 锁定版本 / 声明 | 来源 | 地址 / 本地位置 | 许可证 | 关系 | 用途模块 | 使用证据 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| SDWebImage | 5.21.5 | 公库 CocoaPods | [来源](https://github.com/SDWebImage/SDWebImage) | MIT | 直接 | SDWebImage 模块（引用位置见右栏） | import `SDWebImage`（`JobsByPods/JobsBy3rdTools@Pods/SDWebImage/SDWebImage.swift`） |
| SDWebImageWebPCoder | 0.15.0 | 公库 CocoaPods | [来源](https://github.com/SDWebImage/SDWebImageWebPCoder) | MIT | 直接 | SDWebImageWebPCoder 模块（引用位置见右栏） | 已声明；未命中显式 import，传递使用待核实 |
| MJRefresh | 3.7.9 | 公库 CocoaPods | [来源](https://github.com/CoderMJLee/MJRefresh) | MIT | 直接 | MJRefresh 模块（引用位置见右栏） | import `MJRefresh`（`JobsByPods/JobsBy3rdTools@Pods/MJRefresh/MJRefreshAutoNormalFooter.swift`） |
| HTMLReader | 2.2.1 | 公库 CocoaPods | [来源](https://github.com/nolanw/HTMLReader) | Public Domain（本地 LICENSE） | 直接 | HTMLReader 模块（引用位置见右栏） | 已声明；未命中显式 import，传递使用待核实 |
| GKPhotoBrowser | 3.2.8 | 公库 CocoaPods | [来源](https://github.com/QuintGao/GKPhotoBrowser) | MIT | 直接 | 图片浏览器（仿微信、今日头条） | import `GKPhotoBrowser`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Pods集成@其他外源框架使用示例/Demo@TextureSwiftSupport朋友圈ByGKPhotoBrowser/Demo@TextureSwiftSupport朋友圈ByGKPhotoBrowser.swift`） |
| GKNavigationBarSwift | 1.7.3 | 公库 CocoaPods | [来源](https://github.com/QuintGao/GKNavigationBarSwift) | MIT | 直接 | GKNavigationBarSwift 模块（引用位置见右栏） | import `GKNavigationBarSwift`（`JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIView/UIView+GKNavigationBarSwift.swift`） |
| YTKNetwork | 3.0.6 | 公库 CocoaPods | [来源](https://github.com/kanyun-inc/YTKNetwork) | MIT | 直接 | 猿题库出品的网络请求框架@Objc | import `YTKNetwork`（`JobsByPods/JobsSwiftBlock@Pods/JobsSwift3rdPodsBlock.swift`） |
| WCDB | 2.1.16 | 公库 CocoaPods | [来源](https://github.com/Tencent/wcdb) | Apache-2.0 | 直接 | 独立数据库示例，静态使用 SQLCipher | import `WCDB`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@WCDB/DemoDB.swift`） |
| FMDB/standard | 2.7.12 | 公库 CocoaPods | [来源](https://github.com/ccgus/fmdb) | MIT | 直接 | 用户增删改查，动态链接系统 SQLite | import `FMDB`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@FMDB/ManDB.swift`） |
| Realm | 20.0.6 | 公库 CocoaPods | [来源](https://github.com/realm/realm-swift) | Apache-2.0 | 直接 | 用户增删改查，使用独立 Realm 文件 | import `Realm`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@Realm/JobsRealmUserStore.swift`） |
| ObjectBox | 5.3.0 | 公库 CocoaPods | [来源](https://github.com/objectbox/objectbox-swift) | Apache-2.0 | 直接 | 本地对象数据库，提供实体持久化及查询 | import `ObjectBox`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@ObjectBox/Human.swift`） |
| Then | 3.0.0 | 公库 CocoaPods | [来源](https://github.com/devxoul/Then) | MIT | 直接 | Then 模块（引用位置见右栏） | import `Then`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@其他/Demo@跑马灯轮播图.swift`） |
| SVGKit | 3.0.0 | 公库 CocoaPods | [来源](https://github.com/SVGKit/SVGKit) | MIT | 直接 | iOS原生没有解码SVG格式图片的能力，SVG可以不需要N倍图 | import `SVGKit`（`JobsByPods/JobsByUIKit@Pods/iOS.SDK/String/String+SVG.swift`） |
| CocoaLumberjack/Swift | 3.9.0 | 公库 CocoaPods | [来源](https://github.com/CocoaLumberjack/CocoaLumberjack) | BSD（条款版本待核实） | 直接 | 日志框架 | 已声明；未命中显式 import，传递使用待核实 |
| KeychainAccess | 4.2.2 | 公库 CocoaPods | [来源](https://github.com/kishikawakatsumi/KeychainAccess) | MIT | 直接 | 钥匙串友好API | 已声明；未命中显式 import，传递使用待核实 |
| FingerprintJS | 1.6.0 | 公库 CocoaPods | [来源](https://github.com/fingerprintjs/fingerprintjs) | MIT | 直接 | 浏览器指纹识别库：通过收集浏览器和设备的一些特征（浏览器类型、操作系统、屏幕分辨率、字体、Canvas/音频特征等），生成一个唯一的标识符（fingerprint/visitorId）。这个标识符可以在没有 cookie 或本地存储的情况下识别同一个访客/设备。 | 已声明；未命中显式 import，传递使用待核实 |
| RxSwift | 6.9.0 | 公库 CocoaPods | [来源](https://github.com/ReactiveX/RxSwift) | MIT | 直接 | 核心 | import `RxSwift`（`JobsByPods/JobsByUIKit@Pods/iOS.SDK/NSObject/NSObject+Rx.swift`） |
| RxCocoa | 6.9.0 | 公库 CocoaPods | [来源](https://github.com/ReactiveX/RxSwift) | MIT | 直接 | UI 绑定扩展 | import `RxCocoa`（`JobsByPods/JobsByUIKit@Pods/iOS.SDK/Others@SDK/UIAlertController.swift`） |
| RxRelay | 6.9.0 | 公库 CocoaPods | [来源](https://cocoapods.org/pods/RxRelay) | MIT | 直接 | 替代 Variable | 已声明；未命中显式 import，传递使用待核实 |
| RxDataSources | 5.0.0 | 公库 CocoaPods | [来源](https://github.com/RxSwiftCommunity/RxDataSources) | MIT | 直接 | RxDataSources 模块（引用位置见右栏） | import `RxDataSources`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@补充资料与示例/Demo@RxDataSources/VC/Demo@RxDataSources.swift`） |
| NSObject+Rx | 未解析 | 公库 CocoaPods | [来源](https://github.com/RxSwiftCommunity/NSObject-Rx) | MIT | 直接 | NSObject+Rx 模块（引用位置见右栏） | 已声明；未命中显式 import，传递使用待核实 |
| PromiseKit | 8.2.0 | 公库 CocoaPods | [来源](https://github.com/mxcl/PromiseKit) | MIT | 直接 | PromiseKit 模块（引用位置见右栏） | import `PromiseKit`（`JobsByPods/JobsNetworking@Pods/Adapters/PromiseKit/JobsAgent+PromiseKit.swift`） |
| Cache | 7.4.0 | 公共 Git | [源码](https://github.com/hyperoslo/Cache.git) | MIT | 直接 | ,:tag => '2.3.4' # pod没更新只能指向源码 | 已声明；未命中显式 import，传递使用待核实 |
| DeviceKit | 5.7.0 | 公库 CocoaPods | [来源](https://github.com/devicekit/DeviceKit) | MIT | 直接 | 设备信息/设备系列/模拟器设备识别/电池状态/低功耗模式状态/当前是否为引导式访问会话/调整屏幕亮度/可用磁盘空间 | 已声明；未命中显式 import，传递使用待核实 |
| Alamofire | 5.11.0 | 公库 CocoaPods | [来源](https://github.com/Alamofire/Alamofire) | MIT | 直接 | Alamofire 模块（引用位置见右栏） | import `Alamofire`（`JobsByPods/JobsNetworking@Pods/Agent/HTTPClient.swift`） |
| SwiftMessages | 10.0.2 | 公库 CocoaPods | [来源](https://github.com/SwiftKickMobile/SwiftMessages) | MIT | 直接 | 非常灵活的 UIKit 和 SwiftUI 视图和视图控制器展示库 | import `SwiftMessages`（`JobsByPods/JobsNavBar@Pods/JobsNavBarByUIKit.swift`） |
| SwiftProtobuf | 1.33.3 | 公库 CocoaPods | [来源](https://github.com/apple/swift-protobuf) | Apache-2.0 | 直接 | 多端统一协议（iOS + Android + 后端一个 .proto）。数据量比较大、性能敏感（IM、实时流、离线缓存等）。 | 已声明；未命中显式 import，传递使用待核实 |
| ScreenProtectorKit | 1.4.5 | 公库 CocoaPods | [来源](https://github.com/prongbang/ScreenProtectorKit) | MIT | 直接 | 防止屏幕截图并保护后台应用程序快照 | 已声明；未命中显式 import，传递使用待核实 |
| Moya | 15.0.0 | 公库 CocoaPods | [来源](https://github.com/Moya/Moya) | MIT | 直接 | Moya 模块（引用位置见右栏） | import `Moya`（`JobsByPods/JobsSwiftBlock@Pods/JobsSwift3rdPodsBlock.swift`） |
| Kingfisher | 8.6.2 | 公库 CocoaPods | [来源](https://github.com/onevcat/Kingfisher) | MIT | 直接 | Swift 平台上的 SDWebImage 平替 | import `Kingfisher`（`JobsByPods/JobsBy3rdTools@Pods/Kingfisher/Kingfisher.swift`） |
| ReactiveSwift | 7.2.1 | 公库 CocoaPods | [来源](https://github.com/ReactiveCocoa/ReactiveSwift) | MIT | 直接 | 新版本支持 arm64 模拟器 | 已声明；未命中显式 import，传递使用待核实 |
| lottie-ios | 4.6.0 | 公库 CocoaPods | [来源](https://github.com/airbnb/lottie-ios) | Apache-2.0 | 直接 | lottie 动画 | import `Lottie`（`JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIView/UIView+Lottie.swift`） |
| SnapKit | 5.0.1 | 公库 CocoaPods | [来源](https://github.com/SnapKit/SnapKit) | MIT | 直接 | Swift 平台上的 Masonry 平替（arm64 模拟器 OK） | import `SnapKit`（`JobsByPods/BRPickerViewSwift@Pods/UI/BRPickerPanel.swift`） |
| JXSegmentedView | 1.4.1 | 公库 CocoaPods | [来源](https://github.com/pujiaxin33/JXSegmentedView) | MIT | 直接 | 子控制器切换 | import `JXSegmentedView`（`JobsByPods/JobsBy3rdTools@Pods/JXSegmentedView/JXSegmentedDataSource/JXSegmentedBaseDataSource.swift`） |
| JXBanner | 0.3.6 | 公库 CocoaPods | [来源](https://github.com/Coder-TanJX/JXBanner) | MIT | 直接 | 轮播图 | 已声明；未命中显式 import，传递使用待核实 |
| KakaJSON | 1.1.2 | 公库 CocoaPods | [来源](https://github.com/kakaopensource/KakaJSON) | MIT | 直接 | KakaJSON 模块（引用位置见右栏） | 已声明；未命中显式 import，传递使用待核实 |
| ESPullToRefresh | 2.9.3 | 公库 CocoaPods | [来源](https://github.com/eggswift/pull-to-refresh) | MIT | 直接 | Swift 平台 MJRefresh 平替 | import `ESPullToRefresh`（`JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIScrollView/UIScrollView+ESPullToRefresh.swift`） |
| BMPlayer | 1.3.2 | 公库 CocoaPods | [来源](https://github.com/BrikerMan/BMPlayer) | MIT | 直接 | 播放器（参照 ZFPlayer） | import `BMPlayer`（`JobsByPods/JobsBy3rdTools@Pods/JobsLiveFloatPlayer.swift`） |
| LiveChat | 2.0.26 | 公库 CocoaPods | [来源](https://github.com/livechat/chat-window-ios) | MIT | 直接 | 第三方的聊天工具 | import `LiveChat`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@其他/Demo@LiveChat.swift`） |
| LunarSwift | 1.1.8 | 公库 CocoaPods | [来源](https://github.com/6tail/lunar-swift) | MIT | 直接 | 无第三方依赖的日历工具 | import `LunarSwift`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@其他/Demo@Lunar.swift`） |
| CoreXLSX | 0.14.1 | 公库 CocoaPods | [来源](https://github.com/3973770/SwiftXLSX) | Apache-2.0 | 直接 | Excel | import `CoreXLSX`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Pods集成@其他外源框架使用示例/Demo@XLSX/Demo@XLSX.swift`） |
| KRPresentationKit | 0.13.0 | 公库 CocoaPods | [来源](https://github.com/funct7/KRPresentationKit) | MIT | 直接 | 自定义弹层/模态展示 ➤ UIViewController@UIKit转场 | 已声明；未命中显式 import，传递使用待核实 |
| SwiftEntryKit | 2.0.0 | 公库 CocoaPods | [来源](https://github.com/huri000/SwiftEntryKit) | MIT | 直接 | 自定义弹层/模态展示 ➤ UIView@悬浮层配置entry | import `SwiftEntryKit`（`JobsByPods/JobsBy3rdTools@Pods/EKAttributes/EKAttributes.swift`） |
| KRTimingFunction | 1.0.0 | 公库 CocoaPods | [来源](https://github.com/funct7/KRTimingFunction) | MIT | 直接 | 把经典的 jQuery easing（缓动/时间函数） 迁移到 Swift 里，给出一堆现成的“动画曲线函数”，用来在任意时间点算出动画属性的插值 | 已声明；未命中显式 import，传递使用待核实 |
| FSPopoverView | 3.1.6 | 公库 CocoaPods | [来源](https://github.com/lifution/FSPopoverView) | MIT | 直接 | 下拉三角小菜单 | import `FSPopoverView`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@其他/Demo@FSPopoverView.swift`） |
| AMPopTip | 4.12.0 | 公库 CocoaPods | [来源](https://github.com/andreamazz/AMPopTip) | MIT | 直接 | 动画弹出框@轻松自定义：弹出弹出方向以及指向其原点的箭头、颜色、边框半径和字体 | 已声明；未命中显式 import，传递使用待核实 |
| SkeletonView | 1.30.4 | 公库 CocoaPods | [来源](https://github.com/Juanpe/SkeletonView) | MIT | 直接 | 骨架屏/闪动占位 | import `SkeletonView`（`JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIView/UIView+SkeletonView.swift`） |
| swift-collections | 1.1.1 | 公库 CocoaPods | [来源](https://github.com/apple/swift-collections) | Apache-2.0 | 直接 | 有序字典 | import `Collections`（`JobsSwiftBaseConfigDemo/启动入口/AppDelegate.swift`） |
| IQKeyboardManagerSwift | 8.0.1 | 公库 CocoaPods | [来源](https://github.com/hackiftekhar/IQKeyboardManager) | MIT | 直接 | IQKeyboardManagerSwift 模块（引用位置见右栏） | import `IQKeyboardManagerSwift`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@其他/Demo@键盘.swift`） |
| HaishinKit | 2.0.9 | 公库 CocoaPods | [来源](https://github.com/HaishinKit/HaishinKit.swift) | BSD（条款版本待核实） | 直接 | 音视频采集编码 | import `HaishinKit`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@直播项目相关/Demo@HaishinKit/HaishinKit@本地录制到系统相册.swift`） |
| Texture/Core | 3.2.0 | 本仓供应商镜像 | `./JobsByPods/ManualBySwiftPods@Pods/Texture` | Apache 2（podspec 声明） | 直接 | 本地化 Texture 主体，沿用 JobsOCBaseConfigDemo 的 Manual Pod | import `AsyncDisplayKit`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Pods集成@其他外源框架使用示例/Demo@Texture/Demo@ASDisplayNode.swift`） |
| TextureSwiftSupport | 3.19.0 | 本仓供应商镜像 | `./JobsByPods/ManualBySwiftPods@Pods/TextureSwiftSupport` | MIT | 直接 | 本地化 Swift 扩展层，统一锁到本仓库管理 | import `TextureSwiftSupport`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Pods集成@其他外源框架使用示例/Demo@TextureSwiftSupport朋友圈ByGKPhotoBrowser/Demo@TextureSwiftSupport朋友圈ByGKPhotoBrowser.swift`） |
| Plan | 0.2.1 | 公库 CocoaPods | [来源](https://github.com/KyoheiG3/Plan) | MIT | 直接 | 用于改善 iOS 应用架构清晰度的框架 | 已声明；未命中显式 import，传递使用待核实 |
| JobsDebugPanel | 1.0.0 | 本仓自维护 path | `./JobsByPods/JobsDebugPanel@Pods` | MIT（podspec 声明） | 直接 | Debug-only floating menu and environment switching for Jobs apps. | import `JobsDebugPanel`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@JobsDebugPanel/JobsDebugPanelDemoVC/JobsDebugPanelDemoVC.swift`） |
| LookinServer | 1.2.8 | 公库 CocoaPods | [来源](https://lookin.work/get/) | GPL-3.0（podspec） / MIT（LICENSE / 安装 ack），存在冲突 | 直接 | LookinServer 模块（引用位置见右栏） | 仅 Debug 声明；最终 Release 链接产物待核 |
| JobsAppIconRibbon | 1.0.0 | 本仓自维护 path | `./JobsByPods/JobsAppIconRibbon@Pods` | MIT（podspec 声明） | 直接 | Build-time AppIcon environment ribbon generator. | 已声明；未命中显式 import，传递使用待核实 |
| JobsSwiftWorker | 0.1.0 | 本仓自维护 path | `./JobsByPods/JobsSwiftWorker@Pods` | MIT（podspec 声明） | 直接 | Jobs 系列的 Worker / Observable / GetX-like watcher 层，基于 JobsSwiftTaskCenter 与 JobsSwiftTimer | import `JobsSwiftWorker`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@JobsSwiftTimer系列衍生产品/Demo@节流防抖/JobsWorkerDemoVC.swift`） |
| JobsSwiftDebugTools | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsSwiftDebugTools@Pods` | MIT（podspec 声明） | 直接 | Swift中，对UIKit进行的拓展（持续更新中） | import `JobsSwiftDebugTools`（`JobsByPods/JobsInheritance@Pods/UIViewController/BaseVC.swift`） |
| JobsNetworking/Async / JobsNetworking/AF5 | 1.0.1 | 本仓自维护 path | `./JobsByPods/JobsNetworking@Pods` | MIT（podspec 声明） | 直接 | A domain-oriented networking layer built on Alamofire with iOS12 Core, iOS13+ Async, and compatibility subspecs. | import `JobsNetworking`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@JobsDebugPanel/JobsDebugPanelDemoVC/JobsDebugPanelDemoVC.swift`） |
| JobsSwiftDSL | 0.1.0 | 本仓自维护 path | `./JobsByPods/JobsSwiftDSL@Pods` | MIT（podspec 声明） | 直接 | Swift DSL wrappers for Jobs local Pods. | import `JobsSwiftDSL`（`JobsByPods/BRPickerViewSwift@Pods/Animation/BRPanelAnimation.swift`） |
| BRPickerViewSwift | 0.0.1 | 本仓自维护 path | `./JobsByPods/BRPickerViewSwift@Pods` | MIT（podspec 声明） | 直接 | Swift中，对UIKit进行的拓展（持续更新中） | import `BRPickerViewSwift`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@其他/Demo@BRPickerViewSwift.swift`） |
| JobsBy3rdTools | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsBy3rdTools@Pods` | MIT（podspec 声明） | 直接 | Swift中的一些手搓工具（持续更新） | import `JobsBy3rdTools`（`JobsByPods/JobsSwiftAppTools@Pods/JobsSwiftAppTools.swift`） |
| JobsByPhotosUI | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsByPhotosUI@Pods` | MIT（podspec 声明） | 直接 | Swift中，对PhotosUI进行的拓展（持续更新中） | import `JobsByPhotosUI`（`JobsByPods/JobsSwiftTools@Pods/MediaPickerService.swift`） |
| JobsByUIKit | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsByUIKit@Pods` | MIT（podspec 声明） | 直接 | Swift中，对UIKit进行的拓展（持续更新中） | import `JobsByUIKit`（`JobsByPods/JobsAppDoor@Pods/Core/JobsAppDoorStyle1/JobsAppDoorVC.swift`） |
| JobsByWebKit | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsByWebKit@Pods` | MIT（podspec 声明） | 直接 | Swift中，对UIKit进行的拓展（持续更新中） | import `JobsByWebKit`（`JobsByPods/JobsInheritance@Pods/UIViewController/BaseWebVC.swift`） |
| JobsSwiftMarkdown | 1.0.0 | 本仓自维护 path | `./JobsByPods/JobsSwiftMarkdown@Pods` | MIT（podspec 声明） | 直接 | Full local Markdown rendering for Jobs Swift projects. | import `JobsSwiftMarkdown`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@富文本／普通文本处理/Demo@JobsSwiftMarkdown/JobsMarkdownDocumentsDemoVC.swift`） |
| JobsByPDFKit | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsByPDFKit@Pods` | MIT（podspec 声明） | 直接 | Swift中，对UIKit进行的拓展（持续更新中） | import `JobsByPDFKit`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@其他/Demo@PDF.swift`） |
| JobsByQuartzCore | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsByQuartzCore@Pods` | MIT（podspec 声明） | 直接 | Swift中，对PhotosUI进行的拓展（持续更新中） | import `JobsByQuartzCore`（`JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIButton/UIButton+字体颜色渐变.swift`） |
| JobsInheritance | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsInheritance@Pods` | MIT（podspec 声明） | 直接 | Swift中的一些手搓工具（持续更新） | import `JobsInheritance`（`JobsByPods/JobsAppDoor@Pods/Core/登录注册模块公共件/Controller/JobsAppDoorBaseVC/JobsAppDoorBaseVC.swift`） |
| JobsSwiftOpen | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsSwiftOpen@Pods` | MIT（podspec 声明） | 直接 | Jobs Swift URL opening component. | import `JobsSwiftOpen`（`JobsByPods/JobsSwiftSplash@Pods/Core/JobsSplashConfiguration.swift`） |
| JobsSwiftSplash | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsSwiftSplash@Pods` | MIT（podspec 声明） | 直接 | Jobs Swift splash screen component. | import `JobsSwiftSplash`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift`） |
| JobsSwiftWebSocket | 1.0.0 | 本仓自维护 path | `./JobsByPods/JobsSwiftWebSocket@Pods` | MIT（podspec 声明） | 直接 | Lightweight WebSocket lifecycle client for Jobs Swift projects. | import `JobsSwiftWebSocket`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Pods集成@网络请求适用示例/Demo@WebSocket/JobsWebSocketDemoVC/JobsWebSocketDemoVC.swift`） |
| JobsAppDoor | 1.0.0 | 本仓自维护 path | `./JobsByPods/JobsAppDoor@Pods` | MIT（podspec 声明） | 直接 | Jobs Swift authentication templates with two motion styles. | import `JobsAppDoor`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@一些常见功能模块页面/Demo@注册登陆（JobsAppDoor）/Demo@注册登陆（JobsAppDoor）.swift`） |
| JobsFuseAnimation | 0.2.0 | 本仓自维护 path | `./JobsByPods/JobsFuseAnimation@Pods` | MIT（podspec 声明） | 直接 | Reusable UIView animations and pluggable refresh renderers for Swift. | import `JobsFuseAnimation`（`JobsByPods/JobsAudioRecorder@Pods/Core/JobsAudioRecordButton.swift`） |
| Jobsl10n | 0.1.14 | 本仓自维护 path | `./JobsByPods/Jobsl10n@Pods` | MIT（podspec 声明） | 直接 | Swift@多语言国际化 | import `Jobsl10n`（`JobsByPods/JobsByUIKit@Pods/iOS.SDK/Bundle/Bundle+language.swift`） |
| JobsSwiftTimer | 0.1.0 | 本仓自维护 path | `./JobsByPods/JobsSwiftTimer@Pods` | MIT（podspec 声明） | 直接 | TODO | import `JobsSwiftTimer`（`JobsByPods/JobsAudioRecorder@Pods/Core/JobsAudioRecordButton.swift`） |
| JobsImageRotation | 1.0.0 | 本仓自维护 path | `./JobsByPods/JobsImageRotation@Pods` | MIT（podspec 声明） | 直接 | Timer-driven view rotation and minimal animated clock icons for Jobs projects. | import `JobsImageRotation`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@JobsSwiftTimer系列衍生产品/Demo@JobsImageRotation/JobsImageRotationDemoVC.swift`） |
| JobsAudioRecorder | 0.1.0 | 本仓自维护 path | `./JobsByPods/JobsAudioRecorder@Pods` | MIT（podspec 声明） | 直接 | Decoupled audio recording and local audio management. | import `JobsAudioRecorder`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@系统能力与硬件通信/Demo@JobsAudioRecorder/JobsAudioRecorderDemoVC.swift`） |
| JobsSwiftTimerMgr | 0.1.0 | 本仓自维护 path | `./JobsByPods/JobsSwiftTimerMgr@Pods` | MIT（podspec 声明） | 直接 | Jobs timer manager for multiple JobsSwiftTimer instances. | import `JobsSwiftTimerMgr`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift`） |
| JobsSwiftPatch | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsSwiftPatch@Pods` | MIT（podspec 声明） | 直接 | Swift runtime payload patch engine for Jobs projects. | import `JobsSwiftPatch`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift`） |
| JobsSwiftTaskCenter | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsSwiftTaskCenter@Pods` | MIT（podspec 声明） | 直接 | Swift中，对JobsSwiftTimer进行的拓展（计划任务） | import `JobsSwiftTaskCenter`（`JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Workers.swift`） |
| JobsProgressBar | 0.1.14 | 本仓自维护 path | `./JobsByPods/JobsProgressBar@Pods` | MIT（podspec 声明） | 直接 | Swift@基础工具集 | import `JobsProgressBar`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@JobsSwiftTimer系列衍生产品/Demo@倒计时倒计时Layer/Demo@系统进度条+倒计时JobsTimer+进度（方向）模式/JobsSysProgressDemoVC.swift`） |
| JobsViewPush | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsViewPush@Pods` | MIT（podspec 声明） | 直接 | 支持 UIView 从上下左右推入并原路交互退出。 | import `JobsViewPush`（`JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIViewController/UIViewController+自定义进入方向.swift`） |
| JobsSwiftLinkageMenuView | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsSwiftLinkageMenuView@Pods` | MIT（podspec 声明） | 直接 | Swift linkage menu view component for Jobs projects. | import `JobsSwiftLinkageMenuView`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@补充资料与示例/Demo@首页联动切换子页面/JobsSwiftLinkageMenuViewDemoVC.swift`） |
| JobsSwiftComment | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsSwiftComment@Pods` | MIT（podspec 声明） | 直接 | Swift comment list component for Jobs projects. | import `JobsSwiftComment`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用UI@Sys/Demo@JobsSwiftComment/JobsSwiftCommentDemoVC.swift`） |
| JobsSwiftSearcher | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsSwiftSearcher@Pods` | MIT（podspec 声明） | 直接 | Swift search component for Jobs projects. | import `JobsSwiftSearcher`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用UI@Sys/Demo@JobsSwiftSearcher/JobsSwiftSearcherDemoVC.swift`） |
| JobsSwiftCountryCodeCtrl | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsSwiftCountryCodeCtrl@Pods` | MIT（podspec 声明） | 直接 | Swift country code selector controller for Jobs projects. | import `JobsSwiftCountryCodeCtrl`（`JobsByPods/JobsAppDoor@Pods/Core/登录注册模块公共件/Controller/JobsAppDoorBaseVC/JobsAppDoorBaseVC.swift`） |
| JobsSwiftCalendar | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsSwiftCalendar@Pods` | MIT（podspec 声明） | 直接 | Standalone Swift calendar view for Jobs projects. | import `JobsSwiftCalendar`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift`） |
| JobsSwiftDeviceGuard | 1.0.0 | 本仓自维护 path | `./JobsByPods/JobsSwiftDeviceGuard@Pods` | MIT（podspec 声明） | 直接 | 设备越狱风险检测与启动门禁；后续业务拦截按需接入 | import `JobsSwiftDeviceGuard`（`JobsDeviceGuardDemoVC.swift`）；2026-10-27 已解析 |
| JobsSwiftExcel | 1.0.0 | 本仓自维护 path | `./JobsByPods/JobsSwiftExcel@Pods` | MIT（podspec 声明） | 直接 | 通用表格支持冻结表头、前 N 条数据行及前 N 列。 | import `JobsSwiftExcel`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@JobsSwiftExcel/JobsSwiftExcelDemoCell.swift`） |
| JobsWalletCard | 1.0.0 | 本仓自维护 path | `./JobsByPods/JobsWalletCard@Pods` | MIT（podspec 声明） | 直接 | Reusable wallet card stack with individual and all-card expansion modes. | import `JobsWalletCard`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@炫技特效/Demo@钱包卡片效果/Demo@钱包卡片效果.swift`） |
| JobsNavBar | 0.1.14 | 本仓自维护 path | `./JobsByPods/JobsNavBar@Pods` | MIT（podspec 声明） | 直接 | TODO | import `JobsNavBar`（`JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIView/UIView+JobsNavBar.swift`） |
| JobsToast | 0.1.14 | 本仓自维护 path | `./JobsByPods/JobsToast@Pods` | MIT（podspec 声明） | 直接 | Swift@基础工具集 | import `JobsToast`（`JobsByPods/JobsInheritance@Pods/UIViewController/JobsTabBarCtrl.swift`） |
| JobsTextTools | 0.1.14 | 本仓自维护 path | `./JobsByPods/JobsTextTools@Pods` | MIT（podspec 声明） | 直接 | Swift@多语言国际化 | import `JobsTextTools`（`JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIButton/UIButton+倒计时.swift`） |
| JobsImageTools | 0.1.14 | 本仓自维护 path | `./JobsByPods/JobsImageTools@Pods` | MIT（podspec 声明） | 直接 | TODO | import `JobsImageTools`（`JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIImageView/UIImageView+自研骨架屏呼吸占位效果Shimmer.swift`） |
| JobsIconfont | 1.0.0 | 本仓自维护 path | `./JobsByPods/JobsIconfont@Pods` | MIT（podspec 声明） | 直接 | A typed iOS facade for iconfont image, icon-font and text-font assets. | import `JobsIconfont`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@阿里巴巴矢量图标库/Demo@JobsIconfont/JobsIconfontCacheDemoVC.swift`） |
| JobsScale | 0.1.14 | 本仓自维护 path | `./JobsByPods/JobsScale@Pods` | MIT（podspec 声明） | 直接 | Swift@全局比例尺 | import `JobsScale`（`JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIViewController/UIViewController+GKNavigationBarSwift.swift`） |
| JobsGetWindow | 0.1.14 | 本仓自维护 path | `./JobsByPods/JobsGetWindow@Pods` | MIT（podspec 声明） | 直接 | 获取系统关键变量 ➤ Window | import `JobsGetWindow`（`JobsByPods/JobsScale@Pods/JobsScale.swift`） |
| JobsSwiftRefresher/Lottie / JobsSwiftRefresher/SDWebImage | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsSwiftRefresher@Pods` | MIT（podspec 声明） | 直接 | Swift中，对UIKit进行的拓展（持续更新中） | import `JobsSwiftRefresher`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift`） |
| JobsSwiftTools | 0.1.1 | 本仓自维护 path | `./JobsByPods/JobsSwiftTools@Pods` | MIT（podspec 声明） | 直接 | Swift中关于Foundation的拓展 | import `JobsSwiftTools`（`JobsByPods/JobsLocalNotification@Pods/JobsMakeLocalNotification.swift`） |
| JobsCountdownButton | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsCountdownButton@Pods` | MIT（podspec 声明） | 直接 | Swift中，对UIKit进行的拓展（持续更新中） | import `JobsCountdownButton`（`JobsByPods/JobsAppDoor@Pods/Core/登录注册模块公共件/View/JobsAppDoorInputView/JobsAppDoorInputView.swift`） |
| JobsMarqueeView | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsMarqueeView@Pods` | MIT（podspec 声明） | 直接 | Swift中，对UIKit进行的拓展（持续更新中） | import `JobsMarqueeView`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@其他/Demo@跑马灯轮播图.swift`） |
| JobsSwiftUILabelScrolling | 1.0.0 | 本仓自维护 path | `./JobsByPods/JobsSwiftUILabelScrolling@Pods` | MIT（podspec 声明） | 直接 | Four fixed-size text display strategies for UILabel. | import `JobsSwiftUILabelScrolling`（`JobsByPods/JobsSwiftExcel@Pods/Core/JobsSwiftExcelCell/JobsSwiftExcelCell.swift`） |
| JobsEmptyView | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsEmptyView@Pods` | MIT（podspec 声明） | 直接 | Swift中，对UIKit进行的拓展（持续更新中） | import `JobsEmptyView`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Pods集成@网络请求适用示例/Demo@JobsNetworking本地模拟数据/VCs/JobsNetworkingDemoVC.swift`） |
| JobsGestureUnlock | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsGestureUnlock@Pods` | MIT（podspec 声明） | 直接 | Swift中，对UIKit进行的拓展（持续更新中） | import `JobsGestureUnlock`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@炫技特效/Demo@九宫格手势解锁/Demo@九宫格手势解锁.swift`） |
| JobsCryptoKit | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsCryptoKit@Pods` | MIT（podspec 声明） | 直接 | Swift中，对UIKit进行的拓展（持续更新中） | 已声明；未命中显式 import，传递使用待核实 |
| JobsLocalNotification | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsLocalNotification@Pods` | MIT（podspec 声明） | 直接 | Swift中，对UIKit进行的拓展（持续更新中） | import `JobsLocalNotification`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@本地通知/LocalNotificationDemoVC.swift`） |
| JobsScreenCapture | 1.0.0 | 本仓自维护 path | `./JobsByPods/JobsScreenCapture@Pods` | MIT（podspec 声明） | 直接 | Screenshot capture, observation, saving, and sensitive-content protection for Jobs projects. | import `JobsScreenCapture`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift`） |
| JobsSwiftNumberStepper | 1.0.0 | 本仓自维护 path | `./JobsByPods/JobsSwiftNumberStepper@Pods` | MIT（podspec 声明） | 直接 | Reusable bounded integer stepper input for Jobs Swift projects. | import `JobsSwiftNumberStepper`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@JobsSwiftGraphicCaptcha/JobsSwiftGraphicCaptchaDemoVC.swift`） |
| JobsSwiftGraphicCaptcha | 1.0.0 | 本仓自维护 path | `./JobsByPods/JobsSwiftGraphicCaptcha@Pods` | MIT（podspec 声明） | 直接 | Swift graphic captcha generator and view for Jobs projects. | import `JobsSwiftGraphicCaptcha`（`JobsByPods/JobsAppDoor@Pods/Core/登录注册模块公共件/Controller/JobsAppDoorBaseVC/JobsAppDoorBaseVC.swift`） |
| JobsSwiftAppTools | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsSwiftAppTools@Pods` | MIT（podspec 声明） | 直接 | Swift中，对UIKit进行的拓展（持续更新中） | import `JobsSwiftAppTools`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift`） |
| JobsLuckyEnvelopeRain | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsLuckyEnvelopeRain@Pods` | MIT（podspec 声明） | 直接 | Swift中的一些手搓工具（持续更新） | import `JobsLuckyEnvelopeRain`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@JobsSwiftTimer系列衍生产品/Demo@红包雨/Demo@红包雨.swift`） |
| JobsSwiftStandardLibrary | 0.0.1 | 本仓自维护 path | `./JobsByPods/JobsSwiftStandardLibrary@Pods` | MIT（podspec 声明） | 直接 | Swift中的一些手搓工具（持续更新） | import `JobsSwiftStandardLibrary`（`JobsByPods/JobsBy3rdTools@Pods/JobsInstrumentPanelView.swift`） |
| JobsCallKit | 1.0.0 | 本仓自维护 path | [本地组件](./JobsByPods/JobsCallKit@Pods/README.md) | MIT | 直接 | 来电上报、通话操作和 VoIP 令牌管理。 | [JobsCallKitDemoVC](<./JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@系统能力与硬件通信/Demo@JobsCallKit/JobsCallKitDemoVC.swift>) |
| JobsBluetooth | 1.0.0 | 本仓自维护 path | `./JobsByPods/JobsBluetooth@Pods` | MIT（podspec 声明） | 直接 | 面向多设备、多协议并支持 DSL 的通用 BLE 基础设施。 | import `JobsBluetooth`（`JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@系统能力与硬件通信/Demo@JobsBluetooth/JobsBluetoothDemoVC.swift`） |
| JobsSwiftFoundation | 0.1.1 | 本仓自维护 path | `./JobsByPods/JobsSwiftFoundation@Pods` | MIT（podspec 声明） | 直接 | Swift中关于Foundation的拓展 | import `JobsSwiftFoundation`（`JobsByPods/JobsInheritance@Pods/UIViewController/BaseWebVC.swift`） |
| JobsSwiftMetalKit | 0.1.0 | 本仓自维护 path | `./JobsByPods/MetalKit@Pods` | MIT（podspec 声明） | 直接 | Swift中关于MetalKit的拓展 | import `JobsSwiftMetalKit`（`JobsByPods/JobsBy3rdTools@Pods/PNPlayer/MetalRenderer.swift`） |
| JobsSwiftBlock | 0.1.0 | 本仓自维护 path | `./JobsByPods/JobsSwiftBlock@Pods` | MIT（podspec 声明） | 直接 | Swift@基础工具集 | import `JobsSwiftBlock`（`JobsByPods/JobsByUIKit@Pods/iOS.SDK/DateFormatter/DateFormatter+预置.swift`） |
| JobsSwiftBaseDefines | 0.1.6 | 本仓自维护 path | `./JobsByPods/JobsSwiftBaseDefines@Pods` | MIT（podspec 声明） | 直接 | 一些全局的基础定义 | import `JobsSwiftBaseDefines`（`JobsByPods/JobsAppDoor@Pods/Core/JobsAppDoorStyle1/JobsAppDoorVC.swift`） |
| JobsSwiftBaseTools | 0.1.14 | 本仓自维护 path | `./JobsByPods/JobsSwiftBaseTools@Pods` | MIT（podspec 声明） | 直接 | Swift@基础工具集 | import `JobsSwiftBaseTools`（`JobsByPods/JobsBy3rdTools@Pods/HUDHelper.swift`） |

项目的公共 Pod 默认只声明依赖名称。WCDB 的最低版本为 `2.1.16`，该版本修复 Xcode 26.4 编译问题。安装时用 `Podfile.lock` 复现已解析版本。Cache 使用上游 Git 源，可复现的 checkout 也以锁文件为准。path Pod 修改不会被版本号或锁文件完整冻结；Texture / TextureSwiftSupport 是供应商边界，不按自有源码修改。HTMLReader 按本地 LICENSE 的 Public Domain 声明记录，BSD 精确条款、其余许可证的文件与传递组件仍需发布前复核。依赖上游维护状态、归档状态与安全公告没有逐项联网核验，均待核实；没有证据时不宣称全依赖安全或无传染性许可。

**LookinServer 1.2.8 许可证冲突：** 本机 trunk 精确版本 podspec 与[官方同 tag podspec](https://raw.githubusercontent.com/QMUI/LookinServer/1.2.8/LookinServer.podspec) 写 `GPL-3.0`，但[官方同 tag LICENSE](https://raw.githubusercontent.com/QMUI/LookinServer/1.2.8/LICENSE) 和本地安装 acknowledgement 写 MIT（核对日期 2026-10-19）。两者不一致，不能只选择 MIT 报告为已明确许可；发布前须向上游澄清并核验最终打包内容。Podfile.deps 限定 Debug 只是配置证据，最终 Release 是否链接 / 打包该组件仍待产物核验，不能用 Debug 标记替代许可结论。

### 8.8、<span id="statistics-run">运行、构建、测试与常见问题</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

从仓库根准备可用 Xcode、对应 iOS SDK / Simulator 与 CocoaPods，保留已提交锁文件后安装依赖。安装会联网、写 Pods / workspace / 锁文件，并触发现有 post_integrate 任务；这属于实际运行步骤，文档统计没有执行。

```shell
pod --version
pod install
open ./JobsSwiftBaseConfigDemo.xcworkspace
xcodebuild \
  -workspace ./JobsSwiftBaseConfigDemo.xcworkspace \
  -scheme JobsSwiftBaseConfigDemo \
  -configuration Debug \
  -sdk iphonesimulator \
  -destination 'generic/platform=iOS Simulator' \
  -derivedDataPath ./DerivedData \
  CODE_SIGNING_ALLOWED=NO \
  build
```

测试时先用 `xcrun simctl list devices available` 选择与当前 SDK 兼容的可用模拟器，然后执行：

```shell
xcodebuild \
  -workspace ./JobsSwiftBaseConfigDemo.xcworkspace \
  -scheme JobsSwiftBaseConfigDemo \
  -configuration Debug \
  -destination 'platform=iOS Simulator,id=<已选择设备的 UDID>' \
  -derivedDataPath ./DerivedData \
  CODE_SIGNING_ALLOWED=NO \
  test
```

共享 Scheme / CI 已有 hosted UIKit / Timer 与独立组件回归入口，具体见 `.github/workflows/build_simulator_app.yml` 和各 Pod README；历史绿灯不代表当前工作区重新验收。当前 Git 跟踪列表与磁盘测试目录可能不同，规模表只取已跟踪文件。

| 环境 / 问题 | 配置位置与处理 |
| --- | --- |
| dev / test / prod | Debug 的 `启动入口/AppDelegate+JobsDebugPanel.swift` 及 JobsNetworking 调试环境负责切换；各 Demo 的远端地址仍需单独核对，Release 不应包含调试 Pod。未定义统一生产发布地址矩阵 |
| pod 下载失败 | 先看 ScriptsByPods 的网络适配与 Specs 选源说明；已有代理仅在本次安装进程验证继承。不要为网络问题删除 Podfile.lock、Pods 或改第三方源码 |
| Swift 编译模式 / SPM 不匹配 | App 为 Swift 5 模式，本地包 manifest 要求 Swift tools 6；使用工作流声明的 Xcode 27.1 或更新版本，并核验实际 SDK 不低于 27.1 |
| Simulator 看不到 Unity | 真机条件才加载 Unity；模拟器跳过是当前设计。Flutter helper 缺失时 Podfile 会跳过对应集成，原生 App 可用性与跨端 Demo 可用性分开验收 |
| 构建产物目录 | 主 App Build Phase 会调用 `Scripts/ScriptsByDevTools/save_device_ipa_after_build.command/`；输出目录是可丢弃产物，操作前阅读其 README，不把文档或源码放进输出目录 |
| 数据库示例链接 | Podfile 对 FMDB 单独生成动态框架并链接系统 SQLite，WCDB 保持原静态 SQLCipher。更新依赖后以同一 App 的独立读写及框架符号绑定复核 |
| 离线演示 | 本地 UI / 模拟数据 Demo 可供演示；公共 HTTP、WebSocket、LiveChat 等需对应外部服务，失败行为以各 Demo 为准 |

目录职责：`JobsSwiftBaseConfigDemo/` 管宿主业务与启动，`JobsByPods/` 管自有组件，`JobsByPods/ManualBySwiftPods@Pods/` 为只读供应商边界，`JobsBySwiftPackageManager/` 为本地包示例，`JobsSwiftWidgetExtension/` 为 Widget，`my_flutter/` 与 `Unity/` 为跨端桥接工程，`Scripts/ScriptsByPods/` / `Scripts/ScriptsByDevTools/` 管安装与开发工具，`SwiftDoc.md/` 和原文主体保留学习资料。

设备安全检查的构建步骤和运行结果见[启动接入说明](./JobsSwiftBaseConfigDemo/启动入口/JobsDeviceLaunchGate/README.md#validation)。

## 九、<span id="github-actions">持续集成 [**GitHub Actions**](https://docs.github.com/actions)</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[Build Simulator App 工作流](./.github/workflows/build_simulator_app.yml) · [运行记录与下载](https://github.com/JobsKits/JobsSwiftBaseConfigDemo/actions/workflows/build_simulator_app.yml) · [构建环境与测试细节](#swift-build-details)

推送到 `main`、向 `main` 发起拉取请求或在工作流页面手动运行均会启动构建。没有路径限制。同一引用的新运行会取消尚未结束的旧运行，单次任务上限 240 分钟。

| 阶段 | 检查内容 | 出错时先看 |
| --- | --- | --- |
| 准备运行环境 | `xcode-27` 运行器检查 Xcode、iOS 和 Simulator SDK 均至少为 27.1，准备 Flutter 模块，启动同代 iPhone 模拟器并运行 WebKit 探针 | 工具链版本、可用运行时、探针加载日志 |
| 编译组件 | 验证 JobsSwiftBlock 回调与双架构编译，用 Rust 1.95.0 构建 OCR，安装 CocoaPods 依赖，执行核心与网络回归，批量编译自建 Pod | 出错模块的编译命令、依赖安装日志和批次记录 |
| 运行测试 | 逐个执行 Pod 的 Stability 测试。主工程用 `build-for-testing` 构建 Debug 应用和测试包，在同一台模拟器上用 `test-without-building` 验证 UIKit 与计时器 | 对应组件的测试报告、宿主日志和 `.xcresult` |
| 提取应用 | 检查主应用标识与可执行文件，排除测试宿主，压缩并替换同一引用的旧制品 | 打包步骤打印的路径和 Bundle ID |

在运行记录里选中目标提交，打开 **Artifacts**。`Swift-Pod-Stability-…` 保存已收集的组件测试记录，失败或取消时另尝试上传 `Simulator-Build-Diagnostics-…`，二者均保留 7 天。成功的 `main` 构建提供 `JobsSwiftBaseConfigDemo-Latest-Simulator.app-main`，最长保留 14 天。解压后在 Apple Silicon 的 iOS 模拟器运行。该工作流不负责真机签名、IPA 分发或 App Store 发布。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
