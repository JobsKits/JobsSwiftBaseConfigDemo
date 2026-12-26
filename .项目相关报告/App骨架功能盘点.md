# Swift App骨架功能盘点

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、资产矩阵](#matrix)
  - [1.1、构建依赖与缓存管理](#build-tools)
- [二、已知缺口与比对口径](#gaps)
- [三、验证边界与复测清单](#verification)
- [四、Core Data 专项接入资产](#coredata-assets)
- [五、报告目录](#reports)
- [六、世界时钟追加需求（2026-11-16）](#world-clock-assets)
- [当前时区卡片与制式标题合同（2026-11-16）](#jobs-toc-heading-9)
- [首页返回、侧栏与开屏浮控增量](#home-return-sidebar-20261116)
- [Rust OCR 独立 Demo 接线（2026-11-16）](#jobs-toc-heading-11)
- [七、中英混排核心与源码状态](#mixed-script-source-20261117)
- [应用间跳转、功能实验室图标与 Widget 命名](#app-jump-20261123)
- [八、搜索关键词高亮](#search-highlight)
- [2026-11-24 原生 Demo 修复与数据库目录](#native-demo-fixes-20261124)
- [WebSocket 双向通信](#websocket-lan)
- [Core Text、ARKit 与四项交互 Demo](#six-demo-interactions-20261124)
- [2026-11-25 下拉列表、JX 与导航 Demo](#native-jx-navigation-20261125)
- [2026-11-26 搜索历史与首页抽屉](#ios-search-drawer-20261126)
- [2026-11-26 首页圆圈编号与数据库直达](#database-home-20261126)
- [2026-11-26 Demo 首页菜单与 UIKit 外观修复](#demo-menu-theme-20261126)
- [九、下拉头像历史](#pull-avatar-history-20261126)
- [十、语音消息播放](#voice-playback-20261127)
- [十一、联系人字母索引](#contact-index-20261128)
- [十二、认证门](#app-door-20261128)
- [十三、Swift ➤ Flutter](#embedded-flutter-20261129)
- [消息、按钮、刷新及头像实机巡检补充](#hands-on-20261129-followup)
- [十四、本地 Pod 稳定性回归](#pod-stability-20261129)
- [JobsAsyncUIKit Demo](#jobsasyncuikit-assets)
- [本地 SwiftPM 资源与 Flutter 构建资产](#swiftpm-resource-lookup)
- [离线消息恢复与确认去重](#jobs-mobile-db)
- [系统来电与 VoIP 推送](#jobs-call-kit)
- [JobsRemoteKits 离线授权练习](#jobs-remote-kits)
- [Swift 官网与交互体验](#swift-site-lab)

</details>
<!-- jobs-toc:end -->

---

自维护 Swift 源码按系统、第三方及 Jobs 模块紧凑分组。组内模块名从短到长，非系统导入在对齐的行尾标注中文用途。此轮整理 872 个文件，保留各导入的属性与条件编译分支，所有改动文件通过 Swift 语法解析。 整理前启动的模拟器工作区构建停在现有 CocoaPods 工程中 `JobsSwiftDSL` 的三个旧 YTKNetwork 源码路径，未进入 App 编译。

时钟的当前时区卡片采用背景、主文字和次文字三个主题角色。首页悬浮时钟使用固定深蓝底色，保持白字对比。主题切换沿用现有设置，页面只取语义色。 UIKit 工程的调色入口为宿主的 `JobsThemeResources.json`，首页菜单底色和搜索操作文字也通过同一入口配置。

2026-12-12 已使用 iOS 27.2 模拟器运行生产色板。九个角色在两种外观下的 18 个 RGB 均与预期一致。载入缺少这些角色的旧主题包时，18 个回退色均可见。跟随系统时从浅色切换至深色也已验证。首页折叠卡、选中的 Tab 与设置实色分隔线统一从主题包取色。首页系统动态色及较低系统版本的回退集中在同目录 `RootListPreferences+Colors.swift`，沿用原属性访问。本轮验收覆盖独立主题组件，完整 App 页面尚待端到端验证。

## 🔥 <span id="前言">前言</span>

> 当前总行数：298（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

**集合字面量**　[主工程](../JobsSwiftBaseConfigDemo/)和[自有组件](../JobsByPods/README.md)的多元素 `Set`、`Array` 逐项对齐，嵌套项按各自层级排版。首页路由、交互、默认值、存储和生命周期未变。Swift 解析、格式复查与隔离的 arm64 模拟器 Debug 构建通过。未复测界面和真机。

<span id="component-sites"></span>**[组件官网](../JobsByPods/README.md)**　79 个本地站点。从各包 `官网/index.html` 离线打开，默认跟随系统，主题保存在浏览器本地。三维标志离屏暂停，无 WebGL 时静态显示。README 与清单提供接入、存储、图表和评分依据，AGENTS.md 约定同轮更新。已验桌面浏览器离线加载、图表与窄屏布局。线上发布、真机交互和宿主运行另验。 [生成器](../Scripts/组件官网.mjs/README.md)提供只读核对。

核查日期：2026-11-15，抽屉设置路由更新于 2026-11-30。范围为 App 的启动、开屏、根容器、首页目录、导航、菜单、搜索、侧栏、设置、悬浮控件和全局生命周期。**不统计 Demo 子页面内的业务功能**；菜单目的页只核对是否真正路由进入。实际验证范围见第三节，实体交互尚待验收。

## 一、<span id="matrix">资产矩阵</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**iPhone Duo 首页复核（2026-12-22，SKEL-07／14／16／17／20）**。iOS 27.3 模拟器展开横屏复现旋转计时停在中间、浮钟遮住左侧导航。原实现只在创建时取窗口尺寸、首次定位时避开导航。现在 `RootListVC.layoutSuspendActions` 以当前安全区重排底部按钮，默认侧边距 15 pt、底边距 20 pt。`layoutSuspendTimeButton` 将导航边界转换到首页坐标系，默认距导航底边 8 pt。手动拖动后保留全屏吸边，位置仅存于本页内存，计时与显隐偏好沿用下表。首页列表、取消搜索后重新挂载的列表、搜索页与 `RootListSettingsVC` 都使用安全区约束。

折叠屏测试按运行时能力检查铰链。基础布局和截图始终执行，无铰链时只核对当前窗口，有铰链但缺少角度读写方法则失败。已在本地核对 XCTest 正常导入与隐藏 `hinge` 声明两种编译条件。下列实屏结果属于 12 月 22 日版本。

Xcode 27.3 Debug 构建通过。[布局测试](../JobsSwiftBaseConfigDemoTests/RootFloatingClockLayoutTests.swift) 7 项和[界面测试](../JobsSwiftBaseConfigDemoUITests/RootWorldClockUITests.swift) 的 `testHomeControlsFollowWindow` 通过。用同一窗口的列表和菜单核对按钮位置，在模拟器上依次切换 0°、90°、180°。另从正常入口实测展开、闭合、半折、旋转、再展开，逐图核对导航、浮钟和左右按钮。菜单搜索中闭合、取消恢复、计时启停、浮钟进入世界时钟和返回、打开左侧菜单均通过。浮钟仍悬在滚动内容上，默认位置可能挡住首行左端，可拖动。真机及左右分屏待验。

| 编号 | 入口／资产 | 当前行为 | 默认／边界 | 持久化／状态键 | 状态 | 实际源码证据 |
| --- | --- | --- | --- | --- | --- | --- |
| SKEL-01 | 启动风险门禁 | App启动先设备风险判断；阻断时不初始化业务，Scene展示拦截页 | 按设备决策；实体风险效果待验 | `JobsDeviceLaunchGate` | 已核查接线 | [AppDelegate.swift](<../JobsSwiftBaseConfigDemo/启动入口/AppDelegate.swift>) 第 81 行（`evaluateAtLaunch`） |
| SKEL-02 | Scene／独立Window | 正常启动、恢复activity、巡检路由分别建根；每Scene持Window并转发Flutter生命周期 | 正常使用设置决定根入口；恢复分支跳过普通开屏 | `UISceneSession.persistentIdentifier / NSUserActivity` | 已核查接线 | [SceneDelegate.swift](<../JobsSwiftBaseConfigDemo/启动入口/SceneDelegate.swift>) 第 51 行（`willConnectTo`） |
| SKEL-03 | 根入口／TabBar | 直接Demo列表与TabBar可切；TabBar包含Demo、消息、我的三个导航容器 | 默认直接列表；设置返回后重建根 | `RootList.usesTabBarEntry` | 已实现 | [RootListSettingsVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/RootListSettingsVC.swift>) 第 142 行（`makeAppRootViewController`） |
| SKEL-04 | 开屏显示／退出 | 根容器上展示，倒计时5秒并可跳过；点／摇可打开配置链接；结束应移除开屏层 | 默认启用；本地图片／GIF／远程图片／本地视频／远程视频 | `JobsSwiftSplash.isEnabledForNextLaunch / com.jobs.splash.contentTypeForNextLaunch` | 宿主已接线；Presenter终态与离线缓存实体待验 | [SceneDelegate.swift](<../JobsSwiftBaseConfigDemo/启动入口/SceneDelegate.swift>) 第 112 行（`byCountdownSeconds(5)`） |
| SKEL-05 | 导航返回与目录连续性 | Root进入独立子页；返回可回顶部刷新或保持列表 | 默认回顶部并刷新 | `RootList.returnToTopAndRefresh` | 已实现 | [Demo@功能列表根目录.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>)（`performDemoListAppearanceUpdate`） |
| SKEL-06 | 右上唯一菜单 | 32×32 ellipsis.circle／fill；圆角8的独立阴影卡片，宽度最小112按翻译测量、48行高、上下8内边距，无行分隔线；三项原动作保留 | 默认收起；真实button转换到内容view坐标锚定，safeArea内右对齐钳制；布局／语言／主题更新重定位，外点及离开首页收起 | `内存` | 最终隔离arm64构建及11.374秒实体菜单短链通过；3项菜单在触发按钮下方且不越屏，圆角／表面层次／阴影已实看；其它语言／主题菜单待验 | [Demo@功能列表根目录.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>)（`functionMenuSurface / layoutFunctionMenuIfVisible`） |
| SKEL-07 | 搜索独占与取消恢复 | 菜单进入；隐藏导航／3浮控／Bug，禁侧缘手势；取消恢复滚动位置／展开组／显示状态；键盘收起不退出 | 首页无常驻搜索；空查询是历史落地页 | `com.BSports.JobsSwiftDemoSearchHistoryUserDefaultsKey` | 已实现 | [Demo@功能列表根目录.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>)（`setSearchEnabled`） |
| SKEL-08 | 搜索匹配、关键词高亮与空态 | 匹配标题／组名／VC 类型，非空结果组展开。组名、行标题及实际显示的副标题按匹配区间逐处高亮，白天黄底白字，黑夜灰底白字。结果随查询和有效主题重绘，搜索空态与首页隔离 | 默认空查询，无高亮；清空、取消和复用后按当前查询渲染，组计数沿用原颜色 | `历史 key 见 07；查询和高亮仅在内存` | 源码已实现；当前验证见[搜索关键词高亮](#search-highlight) | [搜索过滤](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>)、[组与行渲染](<../JobsSwiftBaseConfigDemo/业务逻辑/Commons/View/RootFoldTableCell.swift>) |
| SKEL-09 | 侧栏入口与路由 | 左上及左缘打开JobsMeCenterVC；用户信息／崩溃日志／最近使用／设置／关于 | 用户信息／崩溃日志／最近使用进入页面，设置关闭抽屉后沿主导航栈推入 `RootListSettingsVC`，关于显示 Toast | `侧栏选择无新存储` | 源码已接入。Xcode 27.2 Debug 构建与 iOS 27.2 模拟器实触通过，点按抽屉设置后验证设置首行 | [JobsMeCenterVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@一些常见功能模块页面/临时项目页面/个人中心占位/JobsMeCenterVC.swift>)（`didSelectRowAt`） |
| SKEL-10 | 侧栏跟随／固定 | 配置following会连带主导航内容右移，fixed保持内容；设置切模式 | 默认following，根入口presentedRatio 0.5；首页无全宽比例选择器 | `RootList.sideDrawerContentMode` | 两模式接入；全宽选择缺失 | [RootListSettingsVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/RootListSettingsVC.swift>) 第 194 行（`presentedRatio: 0.5`） |
| SKEL-11 | 组展开／收缩 | 每组点按展开收起，菜单批量切；默认只展开第一组；搜索展开匹配组 | 展开集合内存，非跨启动记忆 | `expandedGroups（内存）` | 已实现 | [Demo@功能列表根目录.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>)（`setAllDemoGroupsExpanded`） |
| SKEL-12 | 组拖放与记忆 | 组拖放后改顺序，同步展开集合；其他组固定最后；终点持久化恢复 | 有记忆，无“不记忆／重启还原”显式设置 | `com.BSports.JobsSwiftDemoListSectionOrderUserDefaultsKey` | 持久排序实现；记忆开关缺失 | [Demo@功能列表根目录.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>)（`saveDemoSectionOrder`） |
| SKEL-13 | 功能项置顶／取消 | 顶部独立section，移出原组；取消回原组并展开；pin后滚到顶部 | 默认无置顶；稳定类名key | `com.BSports.JobsSwiftPinnedDemoUserDefaultsKey` | 已实现 | [Demo@功能列表根目录.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>)（`pinDemoItem`） |
| SKEL-14 | 时间浮控 | `#1565C0`深蓝白字（白字对比约5.746）、圆角10；本地化标题＋等宽 `HH:mm:ss`，基准18pt粗体随系统字号；按实际字体测量，两侧各16／上下各10；可用安全区限制宽度，窄屏／大字换行增高，不缩字；全屏可拖、nearestEdge；短按进入世界时钟，原地长按 0.45 秒后松手直接隐藏，移动达到 8 pt 则拖动吸边。取消或拖回起点均不隐藏 | 默认显示；设置可恢复；秒值更新不改变宽度或拖后坐标；语言／字号／安全区变化重新测量并保留原吸附边、钳制到可用区域 | `com.jobs.demoList.showsSuspendTimeButton；坐标内存` | 手势语法检查及生产手势函数的 12 个模拟场景通过，iOS 27.0 模拟器实测关闭、设置恢复、拖动及跳转，详见 SKEL-CLOCK-01。历史记录包括 11项真实iOS字体／首布局／时区／12h回归与最终隔离arm64整包通过；首次UI导航遮挡失败后已修，中下部／导航区长按拖动及短tap push已实测通过；世界详情现代入口已修，46.677秒完整物理链通过；最后深蓝纯色版小构建与11.374秒初始钟／菜单截图短链通过；真实RGB #1565C0＋白字，对比5.746；实际多语／大字画面待验 | [RootListVC](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>) 的 `suspendBtn`／`layoutSuspendTimeButton`；[测量与边界](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/RootFloatingClockLayout.swift>) |
| SKEL-15 | 时间计时与显隐 | 首页24h每秒刷新；隐藏／离开首页暂停Timer，恢复显示resume；长按隐藏无确认框，沿用「设置 → 悬浮时间」开关，关闭后重启保持隐藏 | 不影响其它悬浮按钮 | `com.jobs.demoList.showsSuspendTimeButton` | 已实现 | [Demo@功能列表根目录.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>)（`refreshSuspendTimeButtonVisibility`） |
| SKEL-16 | 左下“按” | 紫50×50；短按声音＋切列表首尾；长按0.8秒触发1.2秒环进度及1.18缩放；结束／取消停止、吞冒出的短按 | 默认显示，可拖／吸边；按钮文字字体10 | `suspendFuseLongPressConsumed（内存）` | 已实现 | [Demo@功能列表根目录.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>)（`private lazy var suspendFuseBtn`） |
| SKEL-17 | 右下旋转计时 | 橙50×50、22粗体秒数；每秒加1，点按同时启停旋转与计时＋触觉，长按Toast | 默认显示并运行；不跨启动保存秒数 | `RootListVC.suspendSpinBtn.timer（TimerID）` | 已实现 | [Demo@功能列表根目录.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>)（`private lazy var suspendSpinBtn`） |
| SKEL-18 | Bug调试入口 | 独立overlay；56×56 Bug背景图，可拖；长按0.8秒隐藏，摇动恢复；再次点返回之前页面；搜索临时抑制 | Debug初始隐藏，摇动后显示；隐藏保留位置 | `显示与位置内存；选中环境见19` | 已核查组件；实体摇动待验 | [JobsDebugPanel.swift](<../JobsByPods/JobsDebugPanel@Pods/Core/JobsDebugPanel/JobsDebugPanel.swift>) 第 327 行（`floatingEntryHidden`） |
| SKEL-19 | 调试环境与网络 | 注册local／httpbin／postman；选择回写JobsNetworking调试baseURL；查看当前环境等动作 | Debug默认首个有效local，优先恢复已存URL；Release不启动 | `JobsDebugPanel.Debug.SelectedEnvironmentURL` | 已实现；服务连通未验 | [AppDelegate+JobsDebugPanel.swift](<../JobsSwiftBaseConfigDemo/启动入口/AppDelegate+JobsDebugPanel.swift>) 第 19 行（`byEnvironments`） |
| SKEL-20 | 首页右上角菜单 → 设置 | 设置页导航栏保留标题和返回，右侧留空；正文提供开屏、返回行为、时间显隐、主题、侧栏模式、启动入口、销毁提示；开屏内容／语言／文字策略分区展开 | 按各Preferences；入口切换返回后生效；开屏下次启动生效 | `RootList.*；其它key见对应行` | 2026-11-24 UIKit 公共导航与 App Swift 类型检查及 iPhoneOS 27.2 arm64 增量链接通过，实触待验 | [RootListSettingsVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/RootListSettingsVC.swift>)（`GeneralSettingItem`）、[UIViewController+GKNavigationBarSwift.swift](<../JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIViewController/UIViewController+GKNavigationBarSwift.swift>)（`jobsIsStandaloneDemoPage`） |
| SKEL-21 | 主题／语言 | 设置主题行显示当前模式，点按一次直接应用、保存并刷新为下一项。跟随系统 → 白天 → 黑夜 → 跟随系统；不展示弹层。演示页快捷菜单仍提供三项。语言简繁藏英日法西德俄韩Tagalog | 新安装默认跟随系统；旧自定义主题原样恢复，设置行第一次点按进入白天；Scene连接、trait变化和回前台更新system有效色；不强制Window外观；长菜单可视区压缩到safeArea内并滚动完整内容 | `LanguageManager／JobsTheme.selectionKind＋JobsTheme.currentMode；旧JobsTheme.currentStyle迁移保留` | 2026-11-24 类型检查与 iOS 27.2 模拟器隔离循环、主题通知及跨进程恢复通过，完整页面实触待验；既有三态持久化6项隔离XCTest及11词库检查于2026-11-17通过 | [RootListSettingsVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/RootListSettingsVC.swift>)（`handleGeneralItem`）、[JobsTheme.swift](<../JobsByPods/JobsSwiftBaseDefines@Pods/JobsTheme.swift>)、[SceneDelegate.swift](<../JobsSwiftBaseConfigDemo/启动入口/SceneDelegate.swift>) |
| SKEL-22 | 文字表现策略 | 一般／省略号／缩小字体／连续跑马灯／往返，设置回写并刷新 | 未配置默认continuous | `com.jobs.demoList.cellTextDisplayStrategy` | 已实现 | [RootListSettingsVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/RootListSettingsVC.swift>) 第 128 行（`cellTextDisplayStrategyKey`） |
| SKEL-23 | 刷新／空态／手势 | Window挂载后安装上下刷新；空列表提供空态；侧缘仅首页可开；搜索抑制其手势 | 本地目录，无服务端分页承诺；空结果由Searcher处理 | `刷新内存` | 已核查接线；取消竞态／无障碍待验 | [Demo@功能列表根目录.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>)（`installTableRefreshControlsIfNeeded`） |
| SKEL-24 | 前后台／离屏计时 | Root销毁stop并移除Timer；Scene记录前后台；首页viewWillDisappear只显式pause进度图标Timer | 时间／旋转Timer后台及离屏策略需结合公共Timer实测 | `TimerID，无新偏好` | 部分核查，不能宣称已全停 | [Demo@功能列表根目录.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>)（`override func viewWillDisappear`） |
| SKEL-25 | 全局通知／日志／Flutter | App启用崩溃监控、主题资源、本地通知、语言、日志、Debug工具；Flutter条件导入创建引擎与桥 | 风险门禁放行后初始化；权限和服务单独验收 | `进程资源／本地通知与崩溃状态` | 宿主接线已核，实体未验 | [AppDelegate.swift](<../JobsSwiftBaseConfigDemo/启动入口/AppDelegate.swift>) 第 250 行（`func SA()`） |
| SKEL-26 | 最近使用 | 侧栏真实独立列表；普通组／置顶／搜索与最近列表打开真实Demo时记录；去重前插最多30个稳定类标识，按当前注册表过滤已移除项，重启恢复 | 默认空；重载动作与JobsEmptyAuto完整空态，返回列表保留视图与当前位置；全局主题／十语和原tl响应，目的页标题按当前语言解析 | `com.BSports.JobsSwiftRecentDemoUserDefaultsKey` | 存储隔离7项、11套文案解析与隔离副本arm64完整构建通过；实触待验 | [RootRecentDemoStore.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/RootRecentDemoStore.swift>)、[RootRecentDemosVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/RootRecentDemosVC.swift>) |
| SKEL-27 | 仓库根目录 `.项目相关报告/` | 直接从磁盘查阅，[**Xcode**](https://developer.apple.com/xcode/) 工程导航不显示报告目录 | 不关联任何 target，不参与编译、资源复制或打包 | 仅存磁盘，无 App 偏好或运行时生命周期 | 工程配置已解析，已在打开的工作区确认根导航无报告项 | [project.pbxproj](<../JobsSwiftBaseConfigDemo.xcodeproj/project.pbxproj>) |

### 1.1、<span id="build-tools">构建依赖与缓存管理</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**2026-12-15 · [内嵌 Flutter 编译](../Scripts/ScriptsByPods/【MacOS】拉取Flutter侧三方资源.sh/README.md#xcode-offline)**　主 App 在 Flutter Build 前检查包索引。缺失或为空时按锁文件离线重建，已有可读的非空索引时跳过。仅影响构建缓存，App 入口、运行时行为及用户数据不变。已在原工作区临时移走索引验证自动恢复，iPhoneOS arm64 Debug 构建与签名通过。未安装到设备。

**2026-12-15 · [Xcode 依赖管理](../Scripts/ScriptsByPods/README.md)**　`Pod Install` 和 `Pod Update` 默认回车执行基础模式，精确输入大写 `YES` 进入完整模式。选用官方 CDN 时，[Specs 适配器](<../Scripts/ScriptsByPods/【MacOS】🌐CocoaPods源自动选择.command/jobs_cocoapods_source.rb/jobs_cocoapods_source.rb>)在 HTTP/2 帧或流错误后，将同一 URL 的原生重试切到 HTTP/1.1。标记仅存于当前进程，不改变私有源和重试次数。工程定位、伪终端模式选择和请求回退已隔离验证，未执行完整依赖安装或更新。

**2026-12-17 · [Pod 源码下载](<../Scripts/ScriptsByPods/【MacOS】🌐CocoaPods网络适配.command/README.md>)**　安装和更新采用同一份网络适配。原链路下载 Cache 发生网络错误时，默认只对该 Git 请求尝试一条通过原仓库 HEAD 核验的备用链路，退出即撤回。锁定提交仍由 CocoaPods 检出。临时工程在首轮模拟空响应后真实下载 Cache 7.4.0，生成锁文件中的提交与本工程一致。未更新主工程依赖。

**[Flutter stable 更新](../Scripts/ScriptsByPods/【MacOS】配置Flutter环境.sh/README.md)**　完整模式进入配置脚本后，已有 stable 的更新提示默认回车升级，成功后设为 FVM 全局版本。非空输入、EOF 或非交互运行保留已有 SDK 和绑定。FVM 的版本目录与来源标记分列读取，健康缓存跳过安装和选路。已只读核验本机 Flutter 3.50.3、Dart 3.14.3、插件注册文件与 iOS 引擎，升级及绑定仅用替身验证。

**[Unity 构建缓存](../Scripts/ScriptsByPods/【MacOS】清理Unity缓存.sh/README.md)**　完整模式下，[Podfile](../Podfile) 在 `pre_install` 询问是否清理编译中间目录，脚本另行列出可重建的 `Library` 缓存。各自回车清理，非空输入、EOF、无终端、总确认跳过或路径含符号链接时不清理。选择不持久化。已隔离验证安装、更新及返回重选，未运行真实构建。

**[Homebrew 清理](../Scripts/ScriptsByPods/【MacOS】清理Unity缓存.sh/README.md)**　完整模式进入 Unity 缓存脚本后，检测到 Homebrew 才单独询问。直接回车执行一次 `brew cleanup`，非空输入、EOF 或无终端均跳过。选择仅本次有效，与 Unity 缓存确认相互独立。已用命令替身验证，未清理本机缓存。

## 二、<span id="gaps">已知缺口与比对口径</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- 侧栏“最近使用”进入实际记录列表，关于保留 Toast。侧栏设置和首页右上设置共用 `RootListSettingsVC`，从侧栏进入时先关闭抽屉。
- 组排序记忆已实现，但未找到“不记忆”开关。根Drawer默认半宽，可配置比例不等于首页已提供全宽选择。
- 首页时间浮控必须全屏拖动，沿用最近边吸附；不得改成限制在头部的拖动范围。
- 2026-11-17三态主题源码与6项隔离回归通过。2026-11-24 设置页进入后右上角留空，主题行直接循环；实屏计划覆盖无弹层、三次点按回到原模式、重启恢复、系统外观热切换和返回后的首页菜单。所有十语与后台Timer行为仍需各自验证。
- 本批实际模块检查：当前15份`JobsSwiftBaseDefines`生产源已用iPhoneOS27.2 SDK重发模块，当前163份`JobsByUIKit`生产源（含三选菜单与滚动边界）消费该新模块后成功重发；当前完整Settings／Scene源再配实际宿主缓存模块、头映射与工程MainActor设置通过类型检查，没有接口桩。这里没有App链接、签名或整包运行，完整验收仍以新提交CI工件和实屏为准。隔离主题6项XCTest在专用iOS27.2模拟器执行，包含旧style迁移、system/style:system/system:dark字面主题冷恢复与JSON往返、首个三态版本迁移、system冷热持久化、手动模式、通知与弱绑定生命周期，以及旧setStyle在回调重入时的返回合同。证据保存在OCR仓`work/Validation/SwiftUIKitThemeMode`；首轮自动释放池夹具失败记录保留，第二轮5项全过，第三轮兼容边界与最终第四轮6项均全过（最终`ThemeMode-4.xcresult`、`compatibility-module-summary-2.log`）。
- 与OC同一SKEL编号表达同类骨架资产；开屏倒计时、TabBar个数、时间按钮尺寸及侧栏占位情况属于实际实现差异，不能据此推导两套OC需求。

## 三、<span id="verification">验证边界与复测清单</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

2026-11-24 设置页交互回归。使用当前工程的真实 iPhoneOS 27.2 构建参数和缓存依赖，完整 App Swift 源码及 `JobsByUIKit` 分别通过类型检查。独立重编本次修改的设置和导航源文件，以其他缓存对象增量重链接 arm64 Debug dylib 与 App 启动二进制，链接映射确认两份更新后的对象均已进入 Debug dylib。原构建记录中的 Metal 工具链搜索路径已失效，链接仍通过。iPhone 17 Pro／iOS 27.2 模拟器中，用生产主题中心及从设置事件提取的循环分支验证三态顺序、当前配色、变更通知、旧同名自定义主题及新进程恢复。整包资源组装、签名、安装及设置页右上角和表格点按的实屏确认待验。

2026-11-21 路径迁移回归。Xcode 解析的 Debug／Release 模拟器与真机构建设置均指向迁移后的 Entitlements。隔离副本的 Debug arm64 模拟器完整构建通过，产物包含四个备用图标、Core Data 模型、Storyboard 与字体。链接命令已核对迁移后的旧系统库成员关系。真机签名与运行待验。

当前已完成源码核查、四个改动Swift文件语法解析、最近使用独立存储7项断言，以及11套主工程本地化文件的`plutil -lint`。主App完整构建和模拟器实触状态如下，未全跑设备巡检。

- 原workspace的arm64构建被既有嵌入模块`my_flutter`阻断：依赖元数据由Flutter 3.41.6生成，但其`stable`路径已指向Flutter 3.50.0／Dart 3.14.0。原目录离线`pub get --enforce-lockfile`拒绝7项SDK传递依赖差异，原`pubspec.yaml`、`pubspec.lock`及4个生成元数据／环境文件的前后SHA-256均一致。
- 隔离验证副本的arm64完整构建已`BUILD SUCCEEDED`（exit0），正常执行Flutter、ObjectBox Sourcery、主App Swift编译与链接、Markdown打包、图标及嵌入阶段。工程／workspace复制到验证目录，Pods仍引用原工程；为支持Sourcery遍历，App原生源码采用495文件真实快照，复制时逐文件hash一致。最近使用约束闭包的两处显式`self`修正已进入成功产物；本轮4个责任源码在副本与原目录的hash一致。并发用户工作产生的Core Data两文件差异保持原状，本次构建不作为其当前专项版本验收。
- 原嵌入模块未改；仅验证副本离线解析SDK传递依赖，差异为clock `1.1.2→1.1.3`、新增listen `1.0.1`、matcher `0.12.19→0.12.20`、meta `1.17.0→1.19.0`、stack_trace `1.12.1→1.12.2`、test_api `0.7.10→0.7.14`、vector_math `2.2.0→2.4.4`。构建使用`ARCHS=arm64 ONLY_ACTIVE_ARCH=YES INDEX_ENABLE_DATA_STORE=NO COMPILER_INDEX_STORE_ENABLE=NO`，AppIconRibbon输出指向副本。原6个元数据文件的最终hash仍与快照一致，未改原Pods或手改生成环境。系统盘曾耗尽、验证目录symlink曾导致Sourcery无输入，均已在隔离验证中解除；原workspace的SDK依赖元数据问题仍需其维护流程处理。
- 当前构建命令、依赖差异、hash与日志位置保存在本次验证产物的`swift-uikit-validation-evidence.txt`，4个责任源码hash见`swift-uikit-source-snapshot-hashes.txt`。成功产物已在iPhone 18 Pro／iOS 27.2模拟器安装并正常进入主首页，截图可见左右导航按钮；自动化AX树未暴露其自定义按钮，尝试菜单时再次返回`noWindowsAvailable`，未取得菜单展开画面。菜单层次／点击／边界／最近入口、列表返回与重启恢复仍待实触，不能由首页启动、构建或存储单测替代。
- 文档普通Git差异检查当前受本机Node动态库缺失影响，目录过滤器无法执行；原生源码差异检查与本轮所改文档段落的原文空白检查单独执行，未因此修改Node、Homebrew或过滤器配置。
- 菜单表面明色`#E8EFEB`、暗色`#232C28`；外壳黑色柔影透明度0.18／0.42、偏移`(0, 4)`、半径8，0.5pt白色边线透明度0.6／0.1。文字沿用全局主文字角色；长翻译按16pt字体实际测量拓宽，按钮下4pt，safeArea内另留8pt边距。以上为源码参数，主题／横竖屏／长翻译及触点表现尚待模拟器实测。

文档迁移的巡检边界：Swift原有 `Coverage/routes.json`／`Flows.json` 仍冻结旧 `未尽事宜.md` 文档路径与ID；这些是生成输入，本次未手改或重生成，后续应通过相同Markdown打包规则更新文档路由，再执行计划验证。根Xcode工程中的文件引用已指向 `.项目相关报告/未尽事宜.md`，报告与普通Markdown入链也已修正。后续逐项验证开屏移除和返回、搜索取消恢复、侧栏跟随与固定及手势取消、组拖动重启恢复、置顶归属、浮控长按／拖动／隐藏恢复、Bug摇动、多Scene、后台计时、空态和大字体。所有涉及系统权限、媒体下载、通知与外部服务的结果单列，不能由代码接线替代。

- 2026-11-15 菜单视觉与锚定需求：用户确认以 [**Flutter**](https://flutter.dev/) 首页菜单为参考，将三原生首页菜单整理为紧凑圆角卡片、柔和投影与可辨识的表面层次；保留唯一圆圈省略号触发、搜索／批量展开收缩／设置三项动作及外点关闭。菜单必须将真实按钮坐标转换到承载浮层后定位，核对右侧对齐、按钮下方间距、安全区与屏幕边界；明暗主题、长翻译及布局变化下避免偏位或裁切。本项为用户已确认合同；当前源码参数与实际验证边界已在上文回填，主App构建和模拟器表现继续据实更新。

## 四、<span id="coredata-assets">Core Data 专项接入资产</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

2026-11-16 用户明确要求现有模型“接入、使用”，本节仅为本轮新增的 [**Core Data**](https://developer.apple.com/documentation/coredata) 专项资产，不将其它 Demo 子页纳入原骨架盘点范围。原空模型已补为实际 `User` 实体并接入页面；下表记录当前源码，不以源码存在替代运行验收。

| 编号 | 入口／资产 | 当前行为与默认值 | 持久化／生命周期／差异 | 代码位置 | 验证状态 |
| --- | --- | --- | --- | --- | --- |
| CD-01 | 首页、搜索与最近使用 | 「首页 → 数据库 → 原生数据库 → Core Data本地数据库示例」直达 `JobsCoreDataDemoVC`；沿用首页共同注册表 | 搜索／最近使用复用同一控制器；稳定路由 `JobsCoreDataDemoVC` | [首页注册](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>)、[页面](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@CoreData/JobsCoreDataDemoVC.swift>) | 最终同源隔离App安装／启动／重启成功；原workspace仍因既有Flutter冲突失败；普通入口点击未验 |
| CD-02 | `.xcdatamodeld` 模型 | `User(name: String, age: Int32)`；手动 `NSManagedObject`，不新增生成源码 | 原无实体模型已由此替代；姓名与年龄在写前验证 | [模型](<../JobsSwiftBaseConfigDemo/其他/Resources/CoreData/JobsSwiftBaseConfigDemo.xcdatamodeld/JobsSwiftBaseConfigDemo.xcdatamodel/contents>) | momd在最终隔离包，实际App自行创建Users.sqlite，模型已加载；原workspace未通过 |
| CD-03 | 实际数据库 | 默认空库、不自动插入示例；用户新增表单姓名为空、年龄默认18 | 沙盒 `Application Support/JobsSwiftBaseConfigDemo/Users.sqlite`，非缓存目录；按姓名、年龄升序查询 | [存储适配层](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@CoreData/JobsCoreDataUserStore.swift>) 的 `init / fetchUsers` | 同源SQLite／跨进程／跨容器测试通过；实际App建库、同源程序seed、重启成功，Probe数量1；业务页显示读回未验 |
| CD-04 | 增删改查与失败处理 | 添加、点行编辑、左滑删除；清空须确认。姓名去两端空白后不能为空，年龄须为0～150整数 | 每次修改事务立即 `save`，失败 `rollback`；页面呈现错误，不清库掩盖加载错误 | [页面](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@CoreData/JobsCoreDataDemoVC.swift>) 的 `showEditor / performMutation`、[存储层](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@CoreData/JobsCoreDataUserStore.swift>) 的 `validatedInput / mutate` | 实际Store的CRUD／输入拒绝／持久化回归通过；iOS按钮CRUD、清空取消／确认未验，不由存储测试替代 |
| CD-05 | 加载与生命周期 | 进入页面创建存储，出现时读回，重载可重试初次加载失败 | `performAndWait`约束上下文队列；离页前操作已保存，不给 App 启动和退后台新增数据库副作用 | 同上 `reloadUsers / viewDidAppear / fetchUsers / mutate` | 最终Store刷新补测及隔离构建通过，VC按钮仅注册一次；实际App重启及Probe数量1已验，前后台／离页UI未验 |
| CD-06 | 空态、语言与主题 | `JobsEmptyAuto`完整空态含数据库图标、说明和重载；失败态含错误及重试；沿用全局语言、主题通知 | 不增加页内语言／外观开关；本页专门演示本地数据库，不请求业务API，不用假数据或网络图片 | [页面](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@CoreData/JobsCoreDataDemoVC.swift>) 的 `makeEmptyButton / refreshAppearance` | App已启动；swift-readback.png仅见系统通知弹窗、未展示完整业务页，不计页面读回通过；完整按钮／十语三主题未验 |
| CD-07 | 本地图标与主词库 | `CoreDataDatabaseIcon`矢量模板图标；11份现有语言资源各增24键，共同32键完整 | 仅追加缺失键；旧字节前缀与全部旧字典值保留；`%@`占位符一致 | [图标](<../JobsSwiftBaseConfigDemo/其他/Resources/xcassets/Assets.xcassets/CoreDataDatabaseIcon.imageset/Contents.json>)、主工程各语言 `Localizable.strings` | 最终App11份完整词典与当前源解析字典逐项一致，momd在包；隔离native490/490文件与真源SHA256一致（忽略.DS_Store）；图标UI待验 |

数据库图标于2026-11-16复用上一轮已取得的 [**iconfont**「迈鼎icon」集合](https://www.iconfont.cn/collections/detail?cid=51731)中 `charts_数据库_data`（ID `43964161`，作者 `G_G曉楠`）；取得时为原创、免费素材，使用依据见[平台法律声明第三节第4条](https://terms.alicdn.com/legal-agreement/terms/product/20220705100131999/20220705100131999.html)，不推断为开源许可证。从同一原始SVG重新导出44×44pt矢量PDF，仅调整逻辑页尺寸以适配UIKit按钮，不改变图形路径；原图与最终版同尺寸渲染已实看无差异、无裁切。保留矢量与模板渲染，随本工程既有Assets目录打包。

2026-11-16本轮验证：原workspace到主target后因既有内嵌Flutter依赖metadata与SDK冲突，在`kernel_snapshot_program`失败，原日志`coredata-native/swift-workspace-build.log`保留。复用此前已离线准备的Flutter隔离入口，将最新native源码／模型／资源作为同源物理快照参与整包构建，最终`swift-isolated-final-build.log`对应进程exit0；原项目Flutter锁文件与generated未修改，原workspace仍未构建通过。最后再次更新隔离副本的两份生产Swift文件：Store SHA-256为`ba091b8094368c697bd472e67041e745fd94d941ea32a97becf513c44c38fe14`（仅新增四条`///`分支注释，与已验3342版本去除注释后的代码逐字一致），VC为`7154ca8bdbc9e72d727acaa6bbddd3aa26a939a839717ef2667a31ba57cb414f`；分别包含跨容器查询刷新及按钮事件仅注册一次的修正。

同源Store的真实SQLite CRUD、输入拒绝、持久化／跨进程读回测试通过；再次使用另一容器修改同库字段后，原实例重新fetch能读到新值的补测也通过。最终同源隔离App已安装、启动并自行创建Application Support/JobsSwiftBaseConfigDemo/Users.sqlite；先停止App，再用最终生产Store与包内momd向该独立库写入Jobs Swift CoreData runtime／42，swift-runtime-probe.log写入后查询为数量1，随后重启成功。种子来自同源程序，未实际点击App新增按钮；swift-readback.png仅展示系统通知弹窗、未展示完整业务页，页面读回显示仍未验，不作为通过图。最终隔离native与真实主工程490/490文件SHA256一致（忽略.DS_Store），App内11份完整词典与当前源解析字典逐项一致，momd在包。实际菜单／按钮CRUD、清空取消／确认及十语三主题遍历仍未验，界面操作受Mac锁定影响。

## 五、<span id="reports">报告目录</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

本目录归集根层报告与待办文档；根README仍为仓库入口，SwiftDoc与源码旁README保持原位，原报告正文仅迁移并修正相对链接。

## 六、<span id="world-clock-assets">世界时钟追加需求（2026-11-16）</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

| 编号 | 入口／行为 | 默认／生命周期与边界 | 状态 |
| --- | --- | --- | --- |
| SKEL-CLOCK-01 | 首页标题为“功能实验室”，保留项目来源副标题；短按时间浮控进入世界时钟，导航标题按页面中线居中，返回按钮与右侧控件对称留白 | 长按松手直接关闭，设置可重开，独立测试键仅用于覆盖路由。不计入 Demo 条目或最近使用 | 2026-12-13 已更新 `RootWorldClockVC`、`RootListSettingsVC` 与 `RootWorldClockUITests`，临时副本构建通过。iPhone 18 Pro 模拟器（iOS 27.0）独立测试目标运行两个 UI 用例共 66.731 秒，0 失败。实测原地长按无弹窗关闭、设置恢复、拖动后短按跳转、标题与页面中线误差不超过 2 pt、返回保留位置、12／24 小时切换及冷启动恢复。未实测关闭状态跨重启及真机。临时构建跳过 PIF 和附加脚本，沿用原工程的 AFNetworking 目录，并在构建参数中排除被当作源码的 `Package.swift`。未改工作区的依赖和构建配置。此前首页标题／来源副标题已实看；首布局／层级修正版最终隔离构建通过；全首页中下部／导航区拖动及短tap实际通过；标题、Back保浮钟位置、12↔24离屏回看和冷启恢复均已实测通过 |
| SKEL-CLOCK-02 | 当前本地时区独立圆角强调卡片置顶、大号时间；世界按当前有效UTC偏移每组1个知名代表，巴黎／纽约优先，保留与本地相同偏移的世界代表 | 系统IANA数据库包含30／45分钟偏移；Foundation knownIDs未列但可解析的 `Etc/GMT+12` 补贝克岛无人常住区，世界范围UTC−12…+14；城市按当前语言，行含IANA、UTC偏移、当地日期星期和HH:mm:ss；DST由系统计算 | 源码已实现；冬夏有效偏移／巴黎纽约／半及45分钟／本地独立4项回归通过；隔离arm64构建通过；实体world首测发现legacy副标题API导致IANA／日期／秒值未显示，已改现代secondaryText入口，单行修复后构建与46.677秒完整物理链通过，城市／IANA／日期星期／秒值已实看 |
| SKEL-CLOCK-03 | 页面可见且App active时每秒以同一绝对Date重算全部时区偏移、代表分组与时间；退出／后台停止，时区／日期事件也刷新；外地DST变化不依赖本地时区通知 | 复用JobsSwiftTimerMgr；无服务端数据和持久历史；全局十语与白天／黑夜／系统主题 | 源码已实现；生命周期实看待验 |
| SKEL-CLOCK-04 | 原生UISwitch左标题随当前值显示“24小时制／12小时制”，默认关为24h；开为12h并明确大写AM／PM，立即更新全部本地／世界行，保持滚动位置 | 独立键 `com.jobs.worldClock.uses12HourFormat`，退出重进／重启恢复；只影响世界页，首页仍24h | 源码已实现；十语午夜12AM／中午12PM及同formatter往返切换2项回归通过；开关到1已实触；world详情渲染修后12↔24／离屏回看／Back保位／冷启均已实测通过 |

本次世界页源码为 [RootWorldClockVC](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/RootWorldClockVC.swift>)、[有效偏移目录](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/WorldClockCatalog.swift>) 和 [12h格式／偏好](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/WorldClockDisplayFormat.swift>)。前版10项真实iOS字体／Foundation XCTest通过；首次UI回归发现浮钟初始中心被导航栏挡住，长按位移断言为0。已修为仅首次真实布局在导航下定位、浮钟位于导航之上，仍允许整个可见首页自由拖动；未改成内容区限制。新增第11项首布局／全屏边界回归已通过，修正版普通App最终构建通过，最终46.677秒完整物理链与11.374秒深蓝／菜单短链通过，原失败记录保留，末轮物理UI已通过；模型／语法结果与实际交互证据分别记录。Foundation已知ID列表实证不列 `Etc/GMT+12`，但可解析这一固定IANA时区；与优先canonical候选合并后，冬夏探针均为38组，系统版本变化可改变分组，未硬编码夏令时。城市用系统ICU exemplar-city按语言本地化；藏文城市名可能由系统回退英文，界面词条仍有完整藏文。新页次文字／日期／时区详情与自适应组头使用72%主文字；按标准light白底与dark卡片背景合成对比约9.23／9.30，dark页底组头约10.54，实际三主题画面仍待验，首页来源副标题不改。原嵌入Flutter模块6份pubspec／锁／生成metadata哈希未改，最终App只在既有artifact副本构建；原workspace旧SDK／锁不匹配边界继续保留。

2026-11-16环境中断说明：首共享设备 `3C312E15-FE8E-46E0-96DD-7EB3C9E4B10E` 及其它设备一度从device set消失，用户明确确认“模拟器我已经清理了，你需要重新建立”；该段记为用户清理环境中断，不算App或工具故障。按新授权仅重建唯一共享 `JobsWorldClockFinal2`（`609B5874-7F24-443E-9247-89E346EBA284`、iPhone18Pro／iOS27.2），各工程串行使用。本工程在Final2的首物理链已通过中下部／导航区长按移动、导航区短tap进入、正确世界标题与原生开关到1；随后真实截图确认legacy副标题入口未展示IANA／日期／秒值，已改当前现代 `bySecondaryText` 单行调用并重建，完整格式／返回／冷启在修正版46.677秒物理链中0失败通过。原失败及环境中断记录均保留。

最终限定验收：11项真实iOS XCTest零失败；完整世界时钟实体链1项、46.677秒零失败（中下部及导航区长按／不误push、导航区短tap、世界标题、12↔24全部行与离屏回看、Back保浮钟落点、再次进入与冷启偏好）；最后首页纯色／右上菜单实体链1项、11.374秒零失败。合计13项非零通过，两个UI结果独立保留；最终纯色版相对完整链仅首页背景色一处变化，有源码反向hash证明，未重跑无关gesture。首页初始钟、深蓝裁图、菜单展开及world完整IANA／日期星期／AMPM截图已导出；初始钟像素确认(21,101,192)和(255,255,255)，对比5.746，world次字／组头主笔画(71,71,71)对白底约9.29。UI限定iPhone18Pro／iOS27.2、当前简中浅色；大字和十语格式由真实字体／formatter小测覆盖，不扩写为十语三主题画面或真机穷举。后台停表为源码门禁与复用计时器边界，本批未做独立后台观测。console导出接口返回No console log available，不据此宣称运行时约束日志全无。共享Final2按用户要求保留，未关停／删除。


## <span id="jobs-toc-heading-9" data-jobs-toc="v2">当前时区卡片与制式标题合同（2026-11-16）</span><!-- jobs-toc:heading-end -->

用户明确要求原生世界页向Flutter学习：开关下方独立圆角当前时区卡片，以适配白天／黑夜的柔和强调底色、清晰主副文字和大号当前时间形成层级；卡内保留城市／IANA／UTC偏移、日期及星期，支持大字换行。全球列表仍在卡片之后。开关左侧标题反映已持久化的实际制式：ON为12小时制，OFF为24小时制，即时切换且十语完整。仅表现层增量，不改变偏好键、AM／PM、时区模型、生命周期、Demo注册或最近记录。

盘点：三个UIKit工程原为普通首分组行；SwiftUI虽为insetGrouped首分组，但没有独立强调底色与大号当前时间。实施前状态为待补齐；现四端生产源码已改，Swift语法通过，35份原生词典与SwiftUI十语言制式词条有效；实际UIKit字体／生产formatter小测1项0失败（160组合）通过。卡片主／副字浅色与深色四对对比均≥4.5。字体测量不代替实际AutoLayout接线；本工程当前合并普通arm64模拟器构建通过，23.557秒真实当前时区卡片用例1项0失败：独立卡片完整IANA／UTC／星期、大号时间、24／12小时标题即时变换与AM／PM、秒值推进不改卡片frame，已捕获两态并实看12h图；测试结束恢复原格式。当前实际画面限iPhone18Pro／iOS27.2简中浅色，其它语言／深色／极端字号仍待验。


## <span id="home-return-sidebar-20261116">首页返回、侧栏与开屏浮控增量</span>

2026-11-16用户新需求，先登记后实现：设置增加真实开关“返回首页时收缩分组”，默认开；只从具体Demo返回主首页时自动收缩，关闭后保留离开时展开与滚动位置，手动单组／批量收缩仍可用。选择持久保存，不能被既有“返回回顶部并刷新”间接覆盖；设置、搜索、最近列表和世界时钟返回不冒充具体Demo返回。首页分组展开与浮钟坐标仍属视图内存，不泛称所有状态均跨启动保存。

用户报告左上侧栏点击无反应，并补充Swift疑似异常、OC正常：优先核查Swift实际按钮事件、宿主查找与呈现链路，OC只回归既有路径；没有既有侧栏的工程不额外创造侧栏入口。用户还报告浮钟盖住开屏：实际开屏呈现期间隐藏且不接收触摸，真正结束且首页可交互后恢复；重播／根切换／多Scene以当前owner的生命周期为准，不使用固定延迟。

收口复核补充：三UIKit时间Timer原先使用全局固定注册ID，两个首页实例会共用同一个Timer，按ID暂停可能影响另一Scene。现仅时间Timer改为每首页实例唯一ID：两OC懒注册`ViewController_1.suspendTimeBtn.<实例地址>`，Swift为`RootListVC.suspendBtn.<UUID>`；恢复／暂停／销毁使用自己的ID，旋转Timer与手势不扩围。原单Scene首页／开屏真实用例证据保留。另以生产源码逐字提取的两个ID及实际JobsTimerMgr／JobsSwiftTimerMgr后端验证暂停、恢复与移除隔离，独立XCTest两项／零失败；OC新旧Manager源码哈希相同。收口ID增量先受并行RustOCR集成阻断，旧失败日志保留；OCRowner修复guarded调用方及旧target membership后，两OC final6普通arm64增量均构建通过，独立冻结App及逐文件哈希，在A3以冻结包完成最终开屏短验：新10.225秒／旧7.214秒，两项／零失败；两端倒计时画面均无浮钟，skip后恢复可命中，四张截图已实看。该包未集成OCR Apple SDK，不代表OCR识别已验。Swift隔离副本已同步guarded OCR类与适配，唯一ID普通增量构建通过，在新共享设备A3（JobsDemoSharedFinal3）真实开屏短验1项／零失败（13.072秒），倒计时画面无浮钟、skip后恢复可命中且截图实看通过。各阶段包和证据明确对应，实际多Scene窗口组合仍待验。

起始缺口：新返回收缩开关尚未提供；UIKit原有返回刷新可能重建展开集合；SwiftUI当前只有一个未提供收缩交互的“系统 UI Demo”分组、没有侧栏，也没有独立开屏。新增开关须在SwiftUI补齐该既有组的手动展开／收缩语义；不新增侧栏或开屏。三个UIKit工程的侧栏按钮及开屏期间浮控命中需要本轮复测。当前源码已接入新开关及具体Demo返回门禁：OC新旧键com.BSports.JobsOCDemoListCollapseOnDemoReturn、Swift键RootList.collapseOnDemoReturn、SwiftUI键JobsSwiftUIBaseConfigDemo.collapseOnDemoReturn，均NSUserDefaults／UserDefaults，缺值默认开。三个UIKit的开屏以当前宿主树呈现前抑制、真实finish移除后的下一主队列恢复，首页不可交互时仍隐藏并暂停；不缩小原全屏拖动范围。Swift左菜单改factory显式注入真实drawer owner，避免可选祖先查找静默无动作。HOME-04：两OC/SUI首页按Swift卡片圆角14／H10V8留白、组17/13与内行17/12、基准行56及多行标题测高对齐，保留目录稳定ID和交互。当前源码、构建与限定真实UI验证均已完成，范围见下表；完整矩阵继续单列待验。


| 资产 | 当前行为／存储 | 本轮验证与边界 |
| --- | --- | --- |
| HOME-01 返回收缩开关 | 设置的原生UISwitch／Toggle；缺值默认开，只在本首页实际推入具体Demo后返回时处理；关闭优先保留离开前展开和滚动，普通设置／世界页及最近列表返回不当作Demo。新键UserDefaults落盘；展开集合与浮钟位置仍内存 | 四端实际开关ON／OFF、普通设置返回、具体Demo返回、冷启动新键恢复通过；当前只简中浅色，不冒称所有历史设置都已重新冷启验证 |
| HOME-02 左上侧栏 | Swift由根工厂把实际JobsSideDrawerVC弱引用注入首页，点按不再只依赖可选祖先查找；两OC未改正常侧栏实现；SwiftUI本无侧栏，不新增 | 三UIKit实际按钮点击、首页平移及收回通过并留图；用户信息／最近／设置等其它侧栏目的页不借本次入口测试冒称全验 |
| HOME-03 开屏浮钟 | 当前开屏宿主树中逐个抑制首页时间控件；skip／倒计时实际finish移除后下一主队列恢复，首页未可交互仍隐藏并暂停；多Scene只作用于该owner，不以秒数硬延迟，不限制既有全屏拖动 | 三UIKit实际开屏倒计时画面中控件AX不存在、结束后真实恢复且可点击通过；SwiftUI无开屏。实际多Scene／重播／根切换组合未穷举，源码按同一宿主树门禁处理 |
| HOME-04 首页目录视觉 | 两OC/SUI参照Swift：圆角14、卡片左右10／上下8；组17/13、内行17/12、基准行56，动态字号／自然增高与明暗语义色；两OC标题支持多行，代理高度和点按命中阈值同步；稳定Demo ID、拖排／置顶／最近入口不变 | OC收缩页与SwiftUI展开页实际简中浅色实看；SUI副文字改显式Color.primary的72%以消除控件层级继承变浅，最后纯色包另跑1真实用例；完整语言／主题／设备矩阵待验 |

当前代码入口：[Demo@功能列表根目录.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>)、[RootListSettingsVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/RootListSettingsVC.swift>)、[SceneDelegate.swift](<../JobsSwiftBaseConfigDemo/启动入口/SceneDelegate.swift>)。

新增开关实际保存位置已逐App只读核验：App沙盒`Library/Preferences/<bundleID>.plist`核验时对应新键为true，未读取／展示其它偏好；CLI证据在本机任务产物`native-home-settings/preferences-on-disk.json`。UI通过的是正常主应用，没有`--jobs-coverage-route`或新测试探针；仅语言／旧开屏／旧入口／旧浮钟显隐使用临时launch arguments，新增收缩键没有用启动参数覆盖，冷启动读取的是实际落盘值。已恢复测试前该新开关选择；测试没有清空用户排序或最近记录。 这些四App落盘与冷启证据采自原609设备；随后用户授权的其它任务清理了整个设备集，原设备及其沙盒已不存在，历史证据继续保留。Root按原授权重建的A3为全新沙盒，本轮三UIKit最终开屏短验未改新增收缩键，也未用旧数据冒称新设备已保存；四App在A3的当前值均不由旧证据推断。 A3首次启动的Swift及两OC都在系统通知授权框选择了“不允许”（Runner记录Swift8.45秒、新OC6.62秒、旧OC3.71秒）；该测试选择仅属于新设备的通知许可，不能称所有偏好未变。未为恢复未询问状态而卸载或重置App。两OC短验后已恢复现装最终Flutter首页并截图确认，设备明确交还Root。

本工程bundle为`com.jobs.JobsSwiftBaseConfigDemo.JobsSwiftBaseConfigDemo`，新增键`RootList.collapseOnDemoReturn`。首页完整链45.385秒／1test／0失败；开屏8.947秒／1test／0失败；责任源码一致的隔离副本普通构建通过，原嵌入Flutter SDK／锁不匹配边界仍保留。

失败历史保留：外部Runner首轮误选离屏侧栏同名“设置”，改已有稳定菜单panel／cellID后真实补轮通过；早期Swift开屏夹具查询不存在控件的isHittable会自动等待，恰好跨过5秒开屏结束，已改为skip存在同帧检查clock.exists。末轮五用例批次共5项／0失败（105.043秒）。最后SUI颜色新增短case首Runner编译错误导致一次0tests，明确排除；修正坐标类型、确认非零后11.001秒通过。生产未因夹具修改而放宽门禁或修改开屏时长。



## <span id="jobs-toc-heading-11" data-jobs-toc="v2">Rust OCR 独立 Demo 接线（2026-11-16）</span><!-- jobs-toc:heading-end -->

入口为“系统能力与硬件通信 → Rust OCR 离线识别”，页面位于 `JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@系统能力与硬件通信/Demo@RustOCR/JobsRustOCRDemoVC.swift`，核心本地 Pod 归 `JobsByPods/JobsRustOCR@Pods`。内置真实样例／选照片、识别／取消、结果与空态重试均已接线；图片和结果仅页面内存，离开取消并忽略过期回调，十语与宿主三主题同步。缺模块明确错误，不冒充识别成功。规范 SDK 已完整装配且纯 pod install 成功；原 workspace Debug arm64 模拟器构建通过。专用 iPhone 17 Pro／iOS 27.2 真实样例已识别 35 行、1326 字符，约 711 ms，JSON 和实看页面截图已保存；截图有宿主既有首启通知弹窗，不冒称无遮挡全交互。真机与完整十语三主题矩阵仍待验。详细入口、行为、默认、生命周期和验证状态见[OCR 接入盘点](./RustOCR接入盘点.md)。

## 七、<span id="mixed-script-source-20261117">中英混排核心与源码状态</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

当前[随仓源码](<../JobsByPods/JobsRustOCR@Pods/Source/JobsOCR>)已同步本机验收通过的中英混排路由，包含 `pipeline.rs`、`runtime.rs`、`lib.rs`、`routing.rs`、独立 E2E 测试和 `MixedScript` 夹具。核心常规测试 30 项、显式 E2E 1 项覆盖 8 张真实夹具（其中 4 张精确逐行控制）通过；范围与证据见[共享核心回归记录](<../../../JobsProds/JobsOCR/.项目相关报告/混排回归/README.md>)。

本状态确认核心本机回归及随仓源码一致；本宿主尚未使用此次新核心重编、运行，原有 35 行样本／界面／Workflow 记录仍限原批次。使用新核心前先运行[SDK 本地构建入口](<../JobsByPods/JobsRustOCR@Pods/Scripts/BuildRustOCR.command>)，源码输入哈希变化会使旧库缓存失效；保留本地构建方式，不分发自建 `.a`。显式 E2E 需指定本机 ORT 与随 SDK 的模型目录。


## <span id="app-jump-20261123">应用间跳转、功能实验室图标与 Widget 命名</span>

核对日期 2026-11-23。

| 资产 | 入口与行为 | 默认值、持久化与生命周期 |
| --- | --- | --- |
| 应用间跳转 | 功能实验室 → 系统能力与硬件通信 → 应用间跳转，显示 OC、SwiftUI、Flutter。系统无法打开时在原页面提示。 [Demo 源码](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@系统能力与硬件通信/Demo@应用间跳转/JobsAppJumpDemoVC/JobsAppJumpDemoVC.swift>) | 三行默认可点。进入页面沿用 Demo 的目录及最近使用机制。目标打开操作由 iOS 执行，无额外持久化。模拟器已实际打开 OC、SwiftUI、Flutter，也被 OC 新旧、Flutter 及 SwiftUI 唤起。 |
| App URL Scheme | `jobsswiftdemo://launch` 由系统唤起 Swift/UIKit。 [Info.plist](../JobsSwiftBaseConfigDemo/Info.plist) | 冷启动沿用宿主正常入口。应用已运行时，保留导航现场。 |
| 功能实验室图标 | 目录首页标题前显示 App 图标，沿用现有预览资源。 [首页源码](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>) | 图标随首页导航显示，无独立持久化。根据实际主图标配置或备用图标预览加载，已查看模拟器首页。 |
| Widget 命名 | 源码目录、target、内嵌扩展产物及共享存储类型分别改为 `JobsSwiftWidgetExtension`、`JobsSwiftWidgetShared` 与 `JobsSwiftWidgetSharedStore`。 [扩展](../JobsSwiftWidgetExtension/) [共享代码](../JobsSwiftWidgetShared/) | 既有 Bundle ID、App Group、Widget kind 与偏好键继续用于已安装小组件。扩展独立 arm64 模拟器构建通过，已确认宿主包中嵌入重命名后的扩展，原 Widget Bundle ID 保持。 |


宿主在隔离副本完成 arm64 模拟器构建。验证副本补入本机 Pods 工程缺少的 ZIPFoundation 和 Kingfisher 编译引用，原仓的 Pods 工程保持原状。小组件重命名已另以原仓 target 独立构建核验。真机运行待验。

## 八、<span id="search-highlight">搜索关键词高亮</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

2026-11-24 核查。三处搜索沿用各自的筛选、路由及存储规则。[共同富文本实现](<../JobsSwiftBaseConfigDemo/业务逻辑/Commons/View/SearchResultHighlight.swift>)按现有本地化、不区分大小写的匹配方式标记每处命中。白天底色为 `#927000`，黑夜底色为 `#616161`，文字均为白色。空查询及未命中区间使用原样式。

| 搜索入口 | 高亮字段 | 默认、持久化与生命周期 | 源码 |
| --- | --- | --- | --- |
| 首页菜单 → 搜索 | 组名、Demo 标题、首页 Cell 已展示的真实副标题。控制器类型仍可检索 | 默认空查询，沿用首页搜索历史。筛选保留首页分组序号，匹配数量随查询变化。查询或主题变化时重绘，取消后恢复首页 | [RootFoldTableCell.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/Commons/View/RootFoldTableCell.swift>) |
| JobsSwiftSearcher 示例 | 结果标题、已本地化的摘要 | 默认空查询；沿用账号隔离和仅内存的历史选项；当前结果随查询、语言和有效主题更新 | [JobsSwiftSearcherDemoVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用UI@Sys/Demo@JobsSwiftSearcher/JobsSwiftSearcherDemoVC.swift>) |
| Markdown 文档浏览器 | 文档标题、工程相对路径 | 默认展示全部文档；查询仅存在页面状态；清空恢复全部，主题变化重绘当前结果 | [JobsMarkdownDocumentsDemoVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@富文本／普通文本处理/Demo@JobsSwiftMarkdown/JobsMarkdownDocumentsDemoVC.swift>) |

五个修改或新增 Swift 文件的语法解析通过。真实 iOS 27.2 模拟器用生产高亮源码和主题实现核验了 `UILabel`、`UIListContentView` 的明暗配色，截图像素对应两套底色。组件断言覆盖重复中文命中、emoji 邻接、英文大小写、组合附标、清空和无匹配。现有工作区构建遇到 CocoaPods 的 ZIPFoundation／Kingfisher 源文件引用缺失，整包构建和三处真实入口的 UI 验收待完成。

## <span id="native-demo-fixes-20261124">2026-11-24 原生 Demo 修复与数据库目录</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 入口 | 源码行为与状态 | 源码 |
| --- | --- | --- |
| 公共导航 | 普通 Demo 右上角进入同一个菜单，白天／黑夜／跟随系统用图标和短标题，设置页继续在正文切换。普通导航标题采用统一字号，默认返回项按当前 App 语言刷新。沿用主题和语言偏好。 | [UIViewController+GKNavigationBarSwift.swift](<../JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIViewController/UIViewController+GKNavigationBarSwift.swift>) |
| 首页搜索与抽屉 | 搜索空态有图标。抽屉打开后顶部显示 App 图标和 Documents 创建时间，按设备时区格式化为 `yyyy.MM.dd HH:mm:ss`，菜单图标统一使用系统蓝。Documents 创建时间可随恢复和迁移变化。抽屉原手势及持久设置继续生效。 | [JobsSwiftSearcherView.swift](<../JobsByPods/JobsSwiftSearcher@Pods/Core/JobsSwiftSearcherView/JobsSwiftSearcherView.swift>) · [JobsMeCenterVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@一些常见功能模块页面/临时项目页面/个人中心占位/JobsMeCenterVC.swift>) |
| Excel 演示 | 冻结区域和滚动区域始终相邻，启用冻结后关闭非冻结区的边界回弹。首张示例可同时冻结表头、首条数据行和首列，在限定高度内纵向查看后续行。未指定冻结行的调用继续沿用已有布局。iPhone 13 已实测纵拖时下一行发生位移，表头及冻结行固定并保持相邻。保留普通表格的回弹配置信息。 | [JobsSwiftExcelView.swift](<../JobsByPods/JobsSwiftExcel@Pods/Core/JobsSwiftExcelView/JobsSwiftExcelView.swift>) |
| 用户与设备信息 | 分隔线跟随 App 生效主题，复制后复用 1.5 秒自动消失的提示。读取设备信息和写入剪贴板的路径沿用现有封装。 侧栏进入后在采集表头前增加 12 pt 顶部间距。数据行无披露箭头。iPhone 13 模拟器已从实际侧栏入口核对顶部留白。 | [JobsSwiftUserInfoVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@一些常见功能模块页面/临时项目页面/个人中心占位/JobsSwiftUserInfoVC.swift>) |
| 图片与字符串 | 页面导航主标题为「图片 <==> 字符串」，副标题为「加盐」。系统导航标题使用同一主标题。iOS 27.2 模拟器从首页搜索并进入后已核对两行。六项编码列表行高至少 72 点。详情两按钮均使用功能副标题，选图走系统照片选择器，显示有限长度的预览并保留完整编码供解码。本页状态随页面生命周期释放。 | [JobsOCParitySaltedImageDemoVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Label/Demo@双端功能对齐/JobsOCParitySaltedImageDemoVC/JobsOCParitySaltedImageDemoVC.swift>) |
| 数据库目录 | 功能实验室 → 数据库。列表有 FMDB、Realm、Core Data 和 WCDB 四个独立入口。FMDB、Realm 支持新增、查询、修改、删除及回到页面后重新读取，样例记录保存在各自本地文件。FMDB 使用系统 SQLite 的独立动态框架，WCDB 继续使用其原连接与存储。Core Data 沿用原模型和同页说明。FMDB 的 Mach-O 导入绑定系统 SQLite，宿主内 WCDB 保有独立 SQLCipher。iPhone 13／iOS 27.2 已验同一 App 内分别写入和查询 FMDB、WCDB，以及 FMDB 和 Realm 的修改、重启回读与删除。 | [JobsCoreDataDemoVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@CoreData/JobsCoreDataDemoVC.swift>) · [Demo@FMDB.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@FMDB/Demo@FMDB.swift>) · [ManDB.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@FMDB/ManDB.swift>) · [JobsRealmUserStore.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@Realm/JobsRealmUserStore.swift>) |
| 手势解锁 | 从功能实验室进入，设置／重置与验证保留原分段控件。生效主题即时更新滑块、轨道和两种文字，手势与验证数据沿用原存储。 iPhone 13 模拟器已验两个分段和亮暗往返切换的色彩对比及选中状态。 | [手势解锁 Demo](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@炫技特效/Demo@九宫格手势解锁/Demo@九宫格手势解锁.swift>) |
| Unity | 从功能实验室进入。宿主 Debug 和 Release 使用同一个桥接头，并导入 Realm 模型声明。iOS 设备构建继续接入 Unity 类型和 Mach-O Header，编译阶段构建并嵌入 UnityFramework 和 Data。模拟器沿用无 Unity 运行时的提示。窗口显示、隐藏、卸载及临时状态由 UnityManager 管理。2026-11-25，Xcode 27.2 的 Debug 设备构建和 arm64 模拟器构建均通过。设备产物已核验 Unity Framework、Data 和 App 签名。模拟器 SDK 已核对可导入 Realm 的宿主声明。Release 已核对实际桥接头路径，真机运行待验。 | [宿主桥接头](<../JobsSwiftBaseConfigDemo/JobsSwiftBaseConfigDemo-Bridging-Header.h>) · [UnityManager.swift](<../JobsByPods/JobsSwiftTools@Pods/UnityManager.swift>) |
| 首页区组编号 | 按当前可见区组计算。置顶组存在时排在首位，搜索结果独立从 1 开始。拖动落定后刷新号码，持久排序仍使用原组标识。 数量保持单行并紧跟组标题。标题和状态副标题可随卡片可用宽度及系统字号换行，由卡片内的约束计算完整行高，并保留副标题与组头底边的间距。 iPhone 13 模拟器已验实际卡片边界、第 1、4、6、11 组的常规与最大辅助字号、明暗主题及第 4 组展开收起。 | [RootFoldTableCell.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/Commons/View/RootFoldTableCell.swift>) · [Demo@功能列表根目录.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>) |
| 字符串压缩与解压 | 两个可横滑标签分别承载可纵向滚动的操作页，每页包含输入、输出和开始按钮。使用带 `JobsZlib1:` 标记的 DEFLATE 与 Base64，仍可读取旧归档。页面离开后释放临时输入输出。跨语言互解、旧格式和无效输入验证通过。 | [JobsOCParityStringCompressionDemoVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Label/Demo@双端功能对齐/JobsOCParityStringCompressionDemoVC/JobsOCParityStringCompressionDemoVC.swift>) |
| YTKNetwork | 九种 HTTP 方法各有独立页面和请求构造方法。接力把实际回显或状态传给下一步，并发启动两项独立请求，显示分段结果。请求期间复用 Jobs 等待指示器，离页取消。 CONNECT 使用本次请求专属的回环监听端口，实际建立到 httpbin.org:443 的隧道。隧道内用系统 TLS 校验并访问公共回显，分别展示 CONNECT 和 HTTPS 响应状态。请求完成、超时或离页时关闭监听和连接。 | [Demo@YTKNetwork.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@YTKNetwork/Demo@YTKNetwork.swift>) · [DemoConnectURLProtocol.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@YTKNetwork/DemoConnectURLProtocol.swift>) |
| 设备安全入口 | 首页入口盾牌按 18 pt 渲染为模板图，继续使用原设备检测入口与策略。 | [RootFoldTableCell.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/Commons/View/RootFoldTableCell.swift>) |
| 仪表盘 | 拖动滑块时，既有表盘的指针、圆弧和数字即时同步。仪表盘、轻量提示和系统弹框只展示原生操作反馈。 | [Demo@仪表盘.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@炫技特效/Demo@仪表盘/Demo@仪表盘.swift>) |
| 键盘输入与手写板 | 键盘处理与输入框的占位随 App 主题与语言即时更新。手写板随主题更新画纸、边框和已有笔迹，已有保存生命周期继续生效。 | [Demo@键盘.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@其他/Demo@键盘.swift>) · [Demo@输入框.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@其他/Demo@输入框.swift>) · [JobsHandwritingCanvasView.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用UI@Sys/Demo@手写板/JobsHandwritingCanvasView.swift>) |
| 骨架屏加载 | 进入自动加载，重载和离开页面时取消待执行任务。尚未完成的加载在重新出现时恢复。 | [Demo@骨架屏视图.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Pods集成@其他外源框架使用示例/Demo@骨架屏视图/Demo@骨架屏视图.swift>) |
| 长按点赞冒泡 | 短按切换点赞，长按开始冒泡。松手、取消及离页从同一停止入口清理。可选 runner 在未启动或重复停止时安全跳过，源码已核对。 | [UIView+JobsFuseBubbleAnimation.swift](<../JobsByPods/JobsFuseAnimation@Pods/Core/UIView+JobsFuseBubbleAnimation/UIView+JobsFuseBubbleAnimation.swift>) |
| Rust OCR | 开始识别后才启用取消，闲置、完成和取消后置灰。沿用本机识别、原取消及离页清理路径。 | [JobsRustOCRDemoVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@系统能力与硬件通信/Demo@RustOCR/JobsRustOCRDemoVC.swift>) |

数据库说明区分 SQLite 单写事务与 WAL 下读写并行、InnoDB 按索引记录加锁、WCDB 连接池中的复用和读写并行。[SQLite 隔离](https://sqlite.org/isolation.html) · [InnoDB 锁](https://dev.mysql.com/doc/refman/8.4/en/innodb-locking.html) · [WCDB](https://github.com/Tencent/wcdb)

Swift UIKit 隔离副本 Debug arm64 模拟器构建通过，含导航、抽屉、设备信息、图片、数据库目录、Excel、OCR 与字符串双 Tab。Core Data 生产存储覆盖新增、重开、查询、更新、删除及清空。字符串格式兼容性检查 15 项通过。 iPhone 13／iOS 27.2 模拟器从猿题库列表进入 CONNECT，接力的两步和并发的两项都实际取得 CONNECT 200、HTTPS 200 和期望回显。[httpbin](https://httpbin.org/)

重启后使用最新源码的隔离副本完成 Swift UIKit 最终 Debug arm64 模拟器构建。确认包内有编译后的 Core Data 模型与原有 Widget、Flutter 资源，YTK 源码与工作区逐字一致。iOS 27.2 模拟器实测 HTTP 方法列表共有九项、进入 GET 页实际执行两步接力、第二步携带参数并返回 HTTP 200。

## <span id="websocket-lan">WebSocket 双向通信</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 资产 | 当前行为 | 源码 |
| --- | --- | --- |
| 入口与默认值 | 在「功能实验室」搜索「WebSocket 双向通信」。初始为未连接，固定只读地址 `ws://192.168.1.15:8765`，消息初始内容为 `Hello WebSocket`。 | [JobsWebSocketDemoVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Pods集成@网络请求适用示例/Demo@WebSocket/JobsWebSocketDemoVC/JobsWebSocketDemoVC.swift>) |
| 按钮与生命周期 | 可用动作分别使用蓝、红、绿，禁用态、页面、输入框、状态和日志随 App 有效主题刷新。空闲、失败或断开时可连接，握手、重连等待和已连接时可断开。已连接且消息非空白时可发送，发送结果和收到的文本分别写入日志。消息和日志只保存在页面实例，主动断开取消重连，离页关闭活动连接。 | [JobsSwiftWebSocketClient.swift](<../JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift>) |
| 局域网联调 | UIKit 宿主通过 `URLSessionWebSocketTask` 连接。App 声明本地网络权限和 ATS 本地网络例外。 | [Info.plist](../JobsSwiftBaseConfigDemo/Info.plist) |
| WebSocket 终端工具 | 本工程可独立启动。启动器体检 Dart，缺失时经确认安装官方独立 SDK。前台监听，默认使用 `8765`。macOS 上，新实例接管同一端口上归属可核实的本工具旧实例，其他占用会报告冲突。关闭运行终端或按 `Ctrl+C` 结束服务。消息只用于当前会话。 | [本工程联调工具](../Scripts/tools/【MacOS】websocket_chat.command/README.md) |

此前版本已完成 arm64 iOS Simulator 类型检查与独立 UIKit 验证宿主链接。终端工具此前已在 Mac 的回环和 Wi‑Fi IPv4 地址上核验中文文本双向传输及断开重连。2026-11-25，Swift UIKit Demo 已更新固定地址、有效主题配色和发送状态。实际 Swift WebSocket 客户端与本工程 Dart 终端已通过 Mac 回环握手和中文文本双向收发，发送结果已确认。当前版本的实体 iPhone 页面及同一 Wi‑Fi 双向收发待验。

同源终端工具的 macOS 验证覆盖复制改名后启动、复用现有 Dart 和 Wi‑Fi IPv4 中文双向收发。本轮实测已核实旧实例接管原端口、并发启动只保留一个监听、体检与取消保留旧实例、同名无关监听保留，以及关闭伪终端、信号和父进程异常退出时向活跃客户端发送关闭帧并释放端口。

## <span id="six-demo-interactions-20261124">Core Text、ARKit 与四项交互 Demo</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 首页 Demo 入口 | 当前行为、默认值与生命周期 | 源码 |
| --- | --- | --- |
| Core Text 排版实验 | 初始展示段落，窄栏和基线辅助线默认关闭。切换段落或行内图片，实时重排并切换 CTFrame、CTLine、CTRun 和 CTRunDelegate 的说明。选项随页面实例重置。 | [CoreTextLearningDemoVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@CoreText/CoreTextLearningDemoVC.swift>) |
| ARKit 空间实验室 | 首次为未启动状态，按会话与模型状态启用操作。按钮及状态面板在白天和黑夜下为常态、选中、禁用分别着色，主题切换即时生效。 | [JobsARKitDemoVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@系统能力与硬件通信/Demo@ARKit/JobsARKitDemoVC.swift>) |
| 微应用 / Native-JS Bridge | App 加载内置业务包，页内自述包含运行步骤、接入文件和 `jobsLab` 的 `action/payload` 与 `receiveNative` 回包。可试读宿主信息、提交草稿、权限拒绝和错误参数，成功草稿写进宿主固定沙箱。 | [JobsMicroApplicationDemoVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@微应用与容器技术学习/Demo@微应用学习/JobsMicroApplicationDemoVC/JobsMicroApplicationDemoVC.swift>) |
| 多账户 / 会话隔离 | 默认 A，点读显示操作次数和当前值。+1／−1 仅修改当前账户。原生计数缺省为 0 并按账户持久化，Web localStorage 按账户临时隔离，重新打开页面时创建新会话。 | [JobsMultiSessionDemoVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@微应用与容器技术学习/Demo@微应用学习/JobsMultiSessionDemoVC/JobsMultiSessionDemoVC.swift>) |
| 朋友圈图文与预览 | 首条顶部间距减半，缩小赞与评论控件，回复继承背景，示例作者使用本地头像。评论面板从底部弹出，无导航标题和返回按钮，点遮罩关闭。互动属于当前演示数据。UIKit 与 Texture 入口共用的媒体网格使用透明底，单视频周围、图片间隙和未填满的格位都透出帖子卡片底色。 | [Demo@UIKIit朋友圈ByGKPhotoBrowser.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Pods集成@其他外源框架使用示例/Demo@UIKIit朋友圈ByGKPhotoBrowser/Demo@UIKIit朋友圈ByGKPhotoBrowser.swift>) · [Texture 入口](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Pods集成@其他外源框架使用示例/Demo@TextureSwiftSupport朋友圈ByGKPhotoBrowser/Demo@TextureSwiftSupport朋友圈ByGKPhotoBrowser.swift>) |
| 编辑个人资料 | 前两处间距减半。头像直接进入系统相册，确认后将方向校正的图片保存在当前安装的 Application Support。生日通过 BRPickerViewSwift 年月日滚轮确认并保存，取消保留已有值。 | [LGOEditProfileDemoVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@一些常见功能模块页面/临时项目页面/编辑个人资料/VC/LGOEditProfileDemoVC.swift>) |

Swift UIKit 在隔离的现有 Flutter 构建副本中完成 Debug arm64 模拟器构建。iOS 27.2 模拟器已实点 Core Text 示例、窄栏和基线，切换 ARKit 明暗并保留所选模型，验证 Bridge 自述及宿主响应、A/B 加减与连续读取、UIKit 和 Texture 两种朋友圈蒙板连续两次开关，以及头像和生日修改后的重启读回。 ARKit 真机摄像头和空间追踪待验。Bridge 和多账户本次新增文案含简体中文、繁体中文和英文，其余语言沿用简体中文回退。

2026-12-05 从首页搜索打开「朋友圈 (Texture)」。在 iPhone 17 Pro／iOS 27.2 模拟器分别实测白天和黑夜，首条单视频右侧与未填满的多图末行显示所在卡片底色。 [界面测试](../JobsSwiftBaseConfigDemoUITests/JobsAsyncUIKitUITests.swift)


## <span id="native-jx-navigation-20261125">2026-11-25 下拉列表、JX 与导航 Demo</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 入口 | 行为、默认与生命周期 | 验证 | 源码 |
| --- | --- | --- | --- |
| 消息 → 一般站内信消息／进阶系统消息页面 | 普通站内信保留原列表和详情，启用长按删除／置顶与左滑垃圾桶。进阶页以大模态打开，Demo 固定使用 TableView 且隐藏布局切换。宿主可分别配置原生表格及集合 Cell。普通、进阶复用左滑与长按两个独立 Pod，用开关控制。左滑默认删除仅图标，编辑可多选，删除先确认。置顶、选中及删除按当前页面会话管理。 | Swift UIKit 工作区测试构建和消息入口截图核对通过，共用 Pod 在 iOS 27.2 模拟器运行 8 项用例。完整 App 手势 XCUITest 因模拟器缺失 testmanagerd 套接字未能启动。 | [消息 Demo](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@一些常见功能模块页面/临时项目页面/经典的消息页面/MessageListDemoVC.swift>) · [列表 Pod](../JobsByPods/JobsAdvancedMessageList@Pods/README.md) |
| 首页联动 | 两条入口保留，第二项只显示标题。JXSegmentedView 保留原页签与默认选中。JobsSwiftLinkageMenuView 保留菜单固定／内容固定／比例三种布局和点击回调。两页按有效主题调整文字和背景层级，长内容可以换行，组件内容区支持纵向滚动。 | iPhone 13／iOS 27.2 已打开两页及入口，核对明暗共六个画面。最终源码通过 SDK 类型检查，入口自动点击受模拟器测试运行器阻断。 | [联动入口](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@一些常见功能模块页面/Demo@首页联动/VC/HomeLinkageDemoListVC.swift>) · [联动组件](../JobsByPods/JobsSwiftLinkageMenuView@Pods/JobsSwiftLinkageMenuView.swift) |
| JX 首页目录 | 首页独立 JXSegmentedView 组，直接打开对应的首页联动 Demo「返现」。沿用首页展开、编号及排序保存。 | arm64 模拟器整包通过。iPhone 13 已从首页展开该组并打开返现 Demo。 | [Demo@功能列表根目录.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>) · [Demo@首页联动.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@一些常见功能模块页面/Demo@首页联动/VC/Demo@首页联动.swift>) |

## <span id="ios-search-drawer-20261126">2026-11-26 搜索历史与首页抽屉</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

2026-12-04 首页搜索区的「取消」增加圆角底色，沿用当前语言和明暗主题。

| 条目 | 行为、默认与持久化 | 验证 | 源码 |
| --- | --- | --- | --- |
| 首页 Demo 行图标 | 首页、置顶和搜索结果统一使用固定宽度的前置图标列。标题前缀 Emoji 显示原彩色字形，普通标题使用语义图标，时钟动画留在图标列内。系统进度条和自定义进度条分别固定显示仪表盘和柱状图，三格充电动效在主标题行独立显示。可见时沿用每 0.45 秒一格的循环，启用减弱动态效果时显示三格。文字使用独立区域和现有偏好，离屏时暂停滚动。 | iOS 27.2 模拟器宿主测试核对图案、三格边界、1→2→3→1 阶段和长主标题滚动时动效位置。首页搜索的连续六帧截图验证两个 Demo 实际出现一格、二格及三格，首格横向位置固定。普通行图标对齐用例同时通过。 | [固定布局](<../JobsSwiftBaseConfigDemo/业务逻辑/Commons/View/RootFoldDemoItemCell.swift>) · [行内容与滚动生命周期](<../JobsSwiftBaseConfigDemo/业务逻辑/Commons/View/RootFoldTableCell.swift>) · [宿主测试](../JobsSwiftBaseConfigDemoTests/RootFoldDemoItemCellTests.swift) |
| 搜索历史删除与清空确认 | 行尾为红色垃圾桶图标，读屏名称包含动作和关键词，通用点击范围 44pt。删除只移除当前记录，点关键词提交搜索。「清空」先询问，左「清空」执行，右「取消」保留。沿用原滑动删除、空历史占位及 `com.BSports.JobsSwiftDemoSearchHistoryUserDefaultsKey`。 | iPhone 17 Pro／iOS 27.2 XCUITest 通过。验证图标可访问、确认按钮左右位置、取消保留、确认进入空态及重新打开后仍为空。 | [JobsSwiftSearcherView.swift](<../JobsByPods/JobsSwiftSearcher@Pods/Core/JobsSwiftSearcherView/JobsSwiftSearcherView.swift>) · [首页](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>) |
| 侧边抽屉 → 崩溃日志 | 连续列表先显示三条内置测试数据，再按次显示真实日志。两组均可点行查看详情及复制，启用仅图标的左滑删除，保持长按关闭。每组删空即隐藏。两组为空时隐藏编辑和删除工具栏，只显示一处「暂无数据」。删除 ID 按安装持久化。导航菜单「清空」会删除原始日志，并隐藏内置数据。 | iOS 27.2 直接打开并截图核对三条样本、真实归档分组和工具栏。共享列表通过空组及空栏的 Pod 测试。完整 App 删除 XCUITest 受同一测试运行器问题阻断。实机异常采集待验。 | [列表接线](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@补充资料与示例/读取真机崩溃日志/Demo@CrashLogVC.swift>) · [记录存储](../JobsByPods/JobsSwiftTools@Pods/CrashLogCenter.swift) |
| DRAWER-1126 首页抽屉开启范围 | 仅在功能实验室首页可见且可交互时允许边缘滑动打开。进入子页、弹出模态页、独占搜索或切到其他 Tab 时停用抽屉的开启手势。子页沿用该页可用的导航返回手势，已打开的抽屉可通过遮罩或反向拖动关闭。 `RootList.sideDrawerContentMode` 保存抽屉模式，缺省使用内容跟随。抽屉显隐属于当前首页容器。 | 使用 iPhone 13／iOS 27.2 通过首页左缘开抽屉、蒙层关闭、真实 PWA Demo 左缘返回以及回到首页后再开。 | [RootListSettingsVC.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/RootListSettingsVC.swift>) · [JobsSideDrawer.swift](<../JobsByPods/JobsViewPush@Pods/Core/JobsSideDrawer/JobsSideDrawer.swift>) |

同批仪表盘、约束动画、环境监听、PDF、外链、长按菜单及计时 Demo 见 [四端逐项复核](<../../.项目相关报告/原生 iOS Demo 需求复核.md#native-demo-interaction-20261126>)。

## <span id="database-home-20261126">2026-11-26 首页圆圈编号与数据库直达</span>

| 条目 | 当前入口、行为与状态 | 验证 | 源码 |
| --- | --- | --- | --- |
| 首页编号 | 区组标题左侧用 22 pt 蓝色圆圈显示同色数字，按当前可见顺序计算。置顶、折叠、搜索及拖动沿用同一编号位置，顺序沿用既有本机偏好。字号变化时标题仍可换行。 | iOS 27.2 模拟器截图核对圆圈数字及长标题换行；本轮拖动与最大辅助字号待实测。 | [RootFoldTableCell.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/Commons/View/RootFoldTableCell.swift>) |
| 数据库分组 | 首页展开「数据库」直达五个示例。原生组为 Core Data，第三方组依次为 FMDB、Realm、WCDB、ObjectBox。搜索可按组名或示例名查找，置顶和最近使用沿用各控制器标识。 | 2026-11-26 模拟器核对当时两个组和四项顺序，点按第四项直达 WCDB。ObjectBox 入口及持久化验收见下行。 | [首页注册](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>) |
| FMDB／Realm 计数 | 共享页面的记录数量来自当前读取的记录数组，主题和语言通知随页面生命周期注册、释放。查询、修改、删除和本地存储路径沿用原实现。 | 两页均从导航主题菜单实际切到黑夜，白天和黑夜的计数标签已截图核对。 | [FMDB 与 Realm 共用页面](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@FMDB/Demo@FMDB.swift>) |
| WCDB | 导航主标题 WCDB、副标题腾讯微信二开：SQLite+SQLCipher；内容区用 App 当前语言。点击数据库路径复制完整路径，并显示当前语言的复制成功提示。上排左侧「插入一行」、右侧「查询最近20条数据」，两键等宽。下排「清空数据库」左右对齐上排外边缘。按键背景和文字使用 App 当前主题。打印台采用主题背景及主文字，无边框。进入时等待操作，插入成功立即展示该行数据库 ID、时间和文本。查询最近 20 条时按写入顺序展示，可清空；继续使用沙盒 `Documents/demo_wcdb.sqlite`。 | iOS 27.2 已测中英文标题、按钮标签、上排等宽和下排对边、立即插入回显及导航菜单切换明暗后保留原回显。查看明暗截图并核对背景和文字。点击路径的中英文复制提示已实测，剪贴板逐字比对为数据库完整路径。11 个语言文件通过语法检查。真机待验。 | [WCDB 页面](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@WCDB/Demo@WCDB.swift>) · [DemoDB.swift](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@WCDB/DemoDB.swift>) |
| <span id="objectbox-demo-20261127">ObjectBox</span> | 2026-11-27 将现有 CRUD Demo 从外源 Pods 示例移至「数据库 → 第三方数据库 → ObjectBox」。初次进入读取数据库，默认姓名、年龄均空白且不预置记录。点行载入、修改或删除，查询按数据库 ID 降序展示，清空输入也取消选中。记录行按内容计算高度，第二行完整显示数据库 ID。Store 首次打开本页时创建并随进程复用，记录即时保存于 App 沙盒 `Application Support/objectbox-demo/`。 | arm64 模拟器构建通过。iPhone 13／iOS 27.2 实测数据库卡片直达、首页搜索唯一结果、增删改查、关闭 App 后重启读回及数据库 ID 第二行显示。MacOS 同源实体链接 ObjectBox 5.3.0 已验跨进程持久化。真机待验。 | [页面](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@ObjectBox/ObjectBoxDemoVC.swift>) · [存储](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@ObjectBox/ObjectBoxManager.swift>) |

## <span id="demo-menu-theme-20261126">2026-11-26 Demo 首页菜单与 UIKit 外观修复</span>

| 条目 | 当前行为 | 验证 |
| --- | --- | --- |
| 首页菜单 | 右上角展开搜索、整组展开或收缩、设置。图标在文字前。按压样式覆盖整行，末行与卡片底部相接。菜单打开状态仅保存在当前页面。 | 实测三个入口跳转或切换，截图确认两种主题的图标和末行高亮贴底。 |
| 设置 | 首行与导航栏的基准间距由 35 pt 减至 17.5 pt。设置组内采用相同主题色、相同宽度的分割线。主题行继续直接轮换，选择保持全局持久化。 | 模拟器前后测得 35 pt 与 17.5 pt。实点「白天」切至「黑夜」，截图确认分割线一致。 |
| 导航与主题 | 公共二级 GK 导航返回、主题按钮使用主题前景，并隐藏系统叠加的共享背景。UIKit 窗口在手动模式下继承 App 生效外观，系统模式释放覆盖并订阅 Scene 外观变化。图标库导航标题为「阿里巴巴矢量图标库」，列表与文字配对主题色。 | 在系统为黑夜时实切 App 白天、黑夜及跟随系统；应用在前台随系统由黑夜切至白天。截图确认图标库标题、导航按钮及内容背景。 |
| 数据库 | FMDB、Realm、Core Data 的添加、查询操作各显示主题渐变背景图和对应图标。空态提示提高白天对比。沿用各数据库路径与原操作。 | 三个数据库 Demo 的明暗按钮、空态和查询交互通过模拟器检查。FMDB 空态提示截图的文字与背景对比度为 21∶1。 |
| 数字标签与 Label | 数字动效默认演示 2.5 秒。停止冻结当前值并显示「继续」，继续向原结束值推进。Label 表现列表的区组标题取 App 生效主题色。 | 实点启动、停止及继续，并断言停止时数值冻结、继续后到达 0。两组标题的截图对比度为白天 19.31∶1、黑夜 21∶1。 |
| 下拉菜单与直播留言 | 右上弹出示例从可见导航右侧控件锚定。直播评论编辑框高 38 pt，发送按钮至少 72 × 44 pt，保留横排单行文案。 | 实测从右边缘弹出并关闭。实测评论编辑框和按钮尺寸，发送多行留言后出现在列表。 |
| Swift 内容区主题 | 修正 BMPlayer 菜单和列表、钱包卡片、马赛克菜单及编辑界面的固定或系统错配底色，补齐 Alamofire、Moya 中性状态按钮的主题色。视频和图像预览沿用媒体本身的显示语义。 | 模拟器四项用例通过，覆盖播放器菜单明暗切换和加载列表、钱包卡片、整图马赛克主题和粗细控件、局部马赛克。Alamofire、Moya 按钮通过源码与构建检查。 |

源码见 [首页注册及菜单](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>)、[设置页](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/RootListSettingsVC.swift>)、[Scene 主题绑定](<../JobsSwiftBaseConfigDemo/启动入口/SceneDelegate.swift>)、[GK 导航](<../JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIViewController/UIViewController+GKNavigationBarSwift.swift>)、[图标库](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@阿里巴巴矢量图标库/Demo@JobsIconfont/JobsIconfontDemoListVC.swift>)与[数据库按钮图稿](<../JobsSwiftBaseConfigDemo/业务逻辑/Commons/View/JobsDatabaseActionArtwork/JobsDatabaseActionArtwork.swift>)。

## 九、<span id="pull-avatar-history-20261126">下拉头像历史</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

2026-11-28 增量：组件限制下拉高度。完整数据源含视频时关闭自动翻页，当前页的视频仍可播放，纯图片轮播遵从宿主的自动翻页开关。一次展开完成触发触觉及由 Demo 注入的短促声；收起、离页、退后台停止媒体。Demo 状态仅存当页。以真实 iOS 27.2 Simulator SDK 重发组件模块，Demo 类型检查通过。当前版本的动作、音效与灵敏度仍待模拟器和实体设备实触。

| 入口 | 行为、默认值与生命周期 | 源码 | 验证 |
| --- | --- | --- | --- |
| 功能实验室 → JobsSwiftTimer系列衍生产品 → 下拉头像为轮播图 | 导航栏下默认只显示当前头像。点头像打开全宽深色来源面板。相机拍摄照片，相册可选照片或视频。下拉展开，横滑翻页，长按删除，上拖收起。轮播数据留在页面内存，离开停止播放。含视频时停自动翻页，视频由 BMPlayer 播放，缓冲时中央旋转，右上角喇叭默认关闭。 | [Demo](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@JobsSwiftTimer系列衍生产品/Demo@下拉头像历史/JobsAvatarHistoryDemoVC/JobsAvatarHistoryDemoVC.swift>) · [头像 Pod](../JobsByPods/JobsAvatarHistory@Pods/README.md) · [来源面板 Pod](../JobsByPods/JobsPhotoSourceSheet@Pods/README.md) | 此前 iPhone 17 Pro／iOS 27.2 构建及界面回归通过，覆盖弹层和取消、下拉展开、翻到含音轨视频、静音往返、长按删除、短拉回弹和上拉收起。真机拍照与听感待验。 |

整套工程的设备构建验收要求 `JobsSwiftBaseConfigDemo` Scheme 在设备 SDK 上完整编译、链接和装配 Debug arm64 App。构建验收使用新的 DerivedData，可通过 `JOBS_SKIP_BUILD_IPA=YES` 保留现有 IPA。模拟器手势、设备 SDK 构建和真机运行分别记录。[打包构建阶段](<../Scripts/ScriptsByDevTools/save_device_ipa_after_build.command/README.md>)

2026-11-27 新版 Demo 区分当前头像与历史项。历史项无圆角，包含静态图片、静音视频和帧动画。上滑收起采用可见项并在内存中更新当前头像，程序收起只还原布局。媒体在离页、切页、后台和减少动态效果设置时停止。新版通过 iPhone 17 模拟器实际 App 的下拉、横滑、长按删除和程序收起 XCUITest。[媒体视图](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@JobsSwiftTimer系列衍生产品/Demo@下拉头像历史/JobsAvatarDemoMediaView/JobsAvatarDemoMediaView.swift>)

2026-11-27 使用 Xcode 27.2 执行工作区的 Debug `iphoneos` arm64 构建，关闭签名的编译检查和使用本机描述文件的签名构建均通过。已核对 App、Widget 扩展和 UnityFramework 的 arm64 架构、Unity Data、两份嵌入描述文件及 App 的递归严格签名。验收跳过 IPA 快照，现有 `build/模拟器.ipa` 的 SHA-256 一致。实体设备运行待验。

2026-11-27 收起动效沿展开的头像尺寸路径反向变化。上拖不足返回展开态，完整收起后才将拖动起点的可见项设为当前头像。iPhone 17 模拟器扩充原 UI 回归，实测短上拖仍保留轮播，长上拖收起，重新展开可确认所选项已成为当前头像。减少动态效果与真机触感尚待核验。

当前视频页使用可复用的 `JobsAvatarHistoryVideoView`。样片首次分块复制显示以已写字节计算的进度，完成后播放内置的 H.264／AAC。默认静音，有音轨的当前页右上角显示喇叭。切页、收起、离开及进入后台都会取消尚未完成的操作或停止播放。同一 Demo 页保留已完成的临时副本，销毁时清理。公开组件和完整 Demo 通过类型检查及隔离工作区的 Simulator arm64 构建，包内音轨已核对。iPhone 17e／iOS 27.2 的头像 XCUITest 通过，验证下拉、横滑、喇叭默认关闭、开关切换、删除和收起。实体设备听感待验。[播放器](../JobsByPods/JobsAvatarHistory@Pods/README.md)

## 十、<span id="voice-playback-20261127">语音消息播放</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 入口 | 行为、默认值与生命周期 | 源码 | 验证 |
| --- | --- | --- | --- |
| 功能实验室 → 语音消息播放 | 内容区从 GKNavigationBar 底部开始。点击示例音频，在导航下显示播放条。默认 1×，可暂停恢复，倍速按 2×、3×、5× 顺次切换，可随时关闭。本地合成样例，离页停止并清理临时文件。系统音频中断和后台停止。 | [UIKit Demo](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@系统能力与硬件通信/Demo@语音消息播放/JobsVoicePlaybackDemoVC/JobsVoicePlaybackDemoVC.swift>)、[JobsVoicePlayback 本地 Pod](../JobsByPods/JobsVoicePlayback@Pods/README.md) | 本轮 iOS 27.2 直接启动画面确认首条波形完整位于 GK 导航之下。此前 Xcode 27.2 签名工作区 `Debug-iphoneos` arm64 构建成功。iOS 27.2 同工作区两项模拟器回归通过，分别覆盖头像链路及语音条播放、暂停／恢复、切至 2×／3×／5×、关闭。 |

2026-11-27 播放进度按约 80 毫秒更新，播完发布终态。控制按钮和秒级文案只在对应值发生变化时更新。最新版工作区重新通过 iOS 27.2 模拟器的播放、暂停／恢复、倍速、关闭 UI 回归。

语音播放异步取得音频会话。会话类别、启用与停用在专用后台串行队列执行，播放与宿主录音通过各自操作 ID 管理所有权。离页会取消等待中的播放并释放当次会话，迟到结果不会覆盖当前播放。iOS 27.2 模拟器通过后台停用版本的播放、暂停／恢复、倍速和关闭流程。关闭时的后台优先级诊断归并至音频系统默认服务优先级，具体运行时诊断以 JobsIM 回归记录为准。

本轮新增可拖动、支持辅助功能的真实振幅波形，直接切换 1×、2×、3×、5×，暂停拖动保持暂停。Demo 支持麦克风授权、录音、试听及录音行左滑删除，临时音频退出时清理。iOS 27.2 模拟器 2 项 UI 回归通过，覆盖倍速回到 1×、保持暂停的拖动定位、打开麦克风、新录音播放与左滑删除，Xcode 运行时诊断无 `AVAudioSession Hang Risk`。[本地 Pod](../JobsByPods/JobsVoicePlayback@Pods/README.md)

共享播放器的文件读取、硬件启动、图控制、进度取样及销毁全部由音频串行队列持有。iOS 27 起用异步会话启停，iOS 15 和 16 等早期系统在后台走兼容路径。宿主继续用原有播放和录音入口接收状态。本轮 iOS 27.2 模拟器实际通过播放／拖动／倍速与录音／回放／左滑删除用例。[播放实现](../JobsByPods/JobsVoicePlayback@Pods/Core/JobsVoicePlayback/JobsVoicePlayback.swift)

## 十一、<span id="contact-index-20261128">联系人字母索引</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

当前分组的字形按系统字号放大 15%。切换分组时旧字形恢复原尺寸，底色和索引触摸范围保持原尺寸。2026-11-28 已核对现有 Demo 指向本工程的共享 Pod 源码。

功能实验室「实用UI@Sys → 联系人字母索引」可从列表或搜索进入。页面默认展示本地示例联系人，支持拼音及字母分组，按住或滑动右侧索引时高亮字母、弹出带尖头的气泡并定位列表，松手收起气泡。采用系统明暗配色，索引位置只保留在当前页面，无数据持久化。Demo 由 UIKit 显示，共享组件接受宿主提供的名字。[Demo](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用UI@Sys/Demo@联系人字母索引/JobsContactIndexDemoVC.swift>) · [本地 Pod](../JobsByPods/JobsContactIndex@Pods/README.md)

2026-11-29 实机巡检修正已接入源码。列表从 GK 导航栏底边开始，A–Z 和 # 索引在可用高度内紧凑居中。联系人圆形头像使用名字的首个完整字符，包含字母、汉字、数字和组合 Emoji。点头像或同行显示姓名 Tips，业务接入点为 `contactSelectionHandler`。示例数据、选中态与提示随页面释放。

iPhone 17 Pro／iOS 27.2 从实际 Demo 验证 A 点按、联系人头像点击提示、拖动至 Q 并收起浮标、# 分组的数字与组合 Emoji 条目。首页搜索独立回归验证「编辑个人资料」维持第 14 组、行内图标与标题以及隐藏实现类型。

2026-11-28 已通过独立 `JobsContactIndex` Pod 和完整 `.xcworkspace` 的 `Debug-iphonesimulator` 构建。在 iPhone 17 Pro／iOS 27.2 模拟器安装完整 App，通过现有巡检路由启动 `JobsContactIndexDemoVC`。单项 XCUITest 通过，覆盖从 A 拖至 Q 触发列表定位、松手隐藏气泡、保留 Q 高亮，以及点按末尾 # 定位并保留高亮。实体设备的触觉反馈待验。

SwiftPM 下，索引视图经 `JobsAvatarInitials` 的模块映射调用原有头像规则。CocoaPods 继续使用 Framework 形式的 Swift 生成头。已用真实 Xcode 生成的模块映射和 arm64 iOS 模拟器参数通过 Clang 源码检查。 [索引视图](../JobsByPods/JobsContactIndex@Pods/Core/JobsContactIndexView/JobsContactIndexView.m)

## 十二、<span id="app-door-20261128">认证门</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

功能实验室的「JobsAppDoor｜双风格认证」提供两种动效样式，都以登录作为默认模式，并复用登录、注册和忘记密码卡片。输入框聚焦且有内容时可清除，密码眼切换可见性。用户名建议由 Demo 返回本地样例，点击填入并清除不同用户名原先的密码。注册校验及失败提示显示在表单内，验证码、国家区号与宿主提交回调沿用原接口。密码不会由卡片持久化。离页清理未完的提交操作。[本地 Pod](../JobsByPods/JobsAppDoor@Pods/) · [Demo](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@一些常见功能模块页面/Demo@注册登陆（JobsAppDoor）/Demo@注册登陆（JobsAppDoor）.swift>)

2026-11-28 已通过真实生产模块及 Demo 类型检查、完整 iOS Simulator arm64 工作区编译。iPhone 17 Pro／iOS 27.2 上执行实际 Demo 回归，覆盖用户名建议、密码显隐与内容保留、注册及找回密码的短信验证码入口，1 项通过。声效及触感待真机验收。

## 十三、<span id="embedded-flutter-20261129">Swift ➤ Flutter</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

功能实验室「Swift ➤ Flutter」点「显示」以全屏打开 Flutter 表单。FlutterBridge 负责启动引擎和注册插件，宿主和页面共用同一实例。每次打开发送本次请求标识和初始输入，Flutter 视图出现并建立导航后接收参数。回传完成会关闭 Flutter 并显示输入内容，打开失败显示提示，可重新点击。输入和会话标识只保留在这次打开期间。[入口](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@3rd集成@区分设备条件编译/Demo@Flutter/Demo@Flutter.swift>) · [FlutterBridge](../JobsByPods/JobsSwiftTools@Pods/FlutterBridge.swift) · [Flutter 页](../my_flutter/lib/main.dart)

iOS 27.2 模拟器使用同一 XCTest 复现旧包点「显示」未打开。旧包的 Dart VM 已启动，Flutter 引擎记录重复启动。修后 Debug 整包实测连续两次打开、收到 `hello from iOS`、回传和返回，一项通过。Dart 原有窗口和键盘尺寸回归一项通过。真机待验。[宿主回归](../JobsSwiftBaseConfigDemoUITests/JobsEmbeddedFlutterUITests.swift)

## <span id="hands-on-20261129-followup">消息、按钮、刷新及头像实机巡检补充</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 入口 | 行为和状态 | 源码及验证 |
| --- | --- | --- |
| UIButton 语法糖 | 导航主标题「UIButton」和副标题分别呈现。16 项按钮以圆圈数字编号，保持每个按钮示例独立。 | Swift UIKit iOS 27.2 检查通过。 [按钮 Demo](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@其他/Demo@按钮.swift>) |
| 按钮完全覆盖 Cell | 导航副标题说明两种 Cell。行高自动计算，内容垂直边距 7 pt。导航下的提示区缩为 16 pt，保留两个原入口及详情。 | iOS 27.2 通过副标题、首行间距和行高检查。 [入口](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用UI@Sys/Demo@按钮完全盖在Cell上/VC/JobsButtonCoverCellDemoListVC.swift>) |
| JobsSwiftRefresher | 首页只保留一个入口。导航下先展示说明，动画 Section 默认折叠，末尾为独立横向卡片与竖向列表。选项建立四个同风格动画实例接到 Header／Footer／Left／Right，各边刷新状态独立。选择随页面释放。通用折叠 Section Pod 未找到，标题和展开容器由本 Demo 实现。 | iOS 27.2 验证显示顺序、默认折叠、切换和收起。 [Demo](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@实用工具集/Demo@JobsSwiftRefresher/Demo@JobsSwiftRefresher.swift>) · [刷新 Pod](../JobsByPods/JobsSwiftRefresher@Pods/) |
| Swift → Flutter | FlutterBridge 独立启动共享 Flutter 引擎。原生页面出现后等待 Dart Navigator 就绪再发送路由参数，回传关闭并复位，失败时显示提示。 | iOS 27.2 实装用例通过连续两次「显示」、参数接收、关闭回传和重进。 |
| 下拉头像为轮播图／通用空态 | 轮播的承载表停用通用空态。系统相册接收照片和视频，视频及时复制到页面临时目录，导入后打开该视频页，离开或删除时清理。通用空态按当前主题重算副标题文字色，主题切换后直接更新。 | iOS 27.2 通过真实 Photos 选择本地 MP4、展示轮播和声音切换，以及空态副标题明暗绑定测试。 [相册转存](../JobsByPods/JobsSwiftTools@Pods/MediaPickerService.swift) · [通用空态](<../JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIScrollView/UIScrollView+空态数据占位按钮.swift>) |
| 联系人字母索引 | 头像文本和稳定底色由本地 `JobsAvatarInitials` Pod 提供。联系人保留现有头像 API。Swift UIKit 的朋友圈和从同一联系人 Pod 集成的 JobsIM iOS 共用该逻辑。 | [联系人 Pod](../JobsByPods/JobsContactIndex@Pods/README.md) · [头像 Pod](../JobsByPods/JobsAvatarInitials@Pods/README.md) |

## 十四、<span id="pod-stability-20261129">本地 Pod 稳定性回归</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

消息列表、头像历史、照片来源、语音播放和联系人索引各自接入独立的 `Stability` XCTest target。覆盖消息去重、置顶与多选，头像轮播选中与删除，照片来源弹层的重复展示防护与按钮接线，语音波形、取消与播放栏状态，以及联系人分组、头像和索引导航。测试源码随各 Pod 存放，安装生成 target，由测试入口显式执行。[依赖声明](../Podfile.deps) · [测试入口](../Scripts/ScriptsByPods/jobs_swift_pods_tests.rb/README.md)

2026-11-29 核对 CocoaPods 生成的 69 个测试 target。新接入的 5 个 Pod 在 Xcode 27.2、iPhone 17e／iOS 27.2 模拟器上实际执行 19 项，零失败、零跳过。相册和相机的系统交互属于宿主 App 验证范围。

## <span id="jobsasyncuikit-assets">JobsAsyncUIKit Demo</span>

| 资产 | 当前实现 |
| --- | --- |
| 入口 | 「基础功能与导航容器 → 九宫格」打开两项列表，分别进入 UIKit 和 JobsAsyncUIKit 的网格。「Pods集成@其他外源框架使用示例 → JobsAsyncUIKit」提供「控件全配置」「朋友圈」。 |
| 控件全配置 | 目录分为容器与页面、文本与展示、输入与选择、列表组件、条栏与系统面板。进入时各组展开，点按整行组头可独立收起或展开当前组的 Cell。组头、Cell 与下方布局在同一帧更新，箭头和读屏状态同步反馈。折叠状态随目录页面保留，重新进入恢复全展开。前五项依次为 `UITableView`、`UIScrollView`、`UICollectionView`、`UINavigationController`、`UIViewController`。55 个条目均打开独立示例，包括异步文本、图片、图形和网络图片。各控件源文件按类名收在自己的目录，公共布局收在「共享」。目录和表格行按内容定高，标题及副标题允许换行，版本说明排在类型名下方。副标题沿用当前主题的文字色阶。[控件目录](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Pods集成@其他外源框架使用示例/Demo@JobsAsyncUIKit/控件全配置/JobsAsyncUIKitControlCatalogVC.swift>) |
| 全高滚动示例 | 表格、集合、滚动和刷新控件及主要容器示例铺至底部安全区，取消固定高度的嵌套滚动区。集合使用自适应等宽列，列距固定，卡片文字居中且随主题更换配色。集合控制器挂载其实际集合视图，打开即显示分组条目，点按显示选中反馈。 [示例布局](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Pods集成@其他外源框架使用示例/Demo@JobsAsyncUIKit/控件全配置/共享/JobsAsyncUIKitControlExampleVC.swift>) · [集合控制器](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Pods集成@其他外源框架使用示例/Demo@JobsAsyncUIKit/控件全配置/UICollectionViewController/JobsAsyncUIKitUICollectionViewControllerExample.swift>) |
| 控件配置与系统版本 | 初次进入显示示例初值，返回后重新打开会重置。各页在主线程操作原生控件，并通过异步渲染视图展示部分结果。目录标注日历、粘贴、空状态和背景扩展所需的系统版本。低版本打开对应页面显示系统要求。 |
| 主题 | 主页面、目录和样例控件跟随应用主题。列表内容配置、占位层和帖子异步位图在主题切换时重取前景与背景色。媒体浏览器保留黑底。 |
| 朋友圈 | 截断省略号后放蓝色「显示」，展开后可「收起」。纯媒体帖跳过正文布局。媒体行下的透明省略号左侧弹出细长的横排浮层，两项各有小图标且中间有短竖线。点外侧或滚动列表即收起，点另一条的省略号只展开该条。打开时请求将无障碍焦点移至操作区。零赞显示「点赞」，已赞显示「取消」和计数。发送评论沿用键盘编辑条，列表上下拉走 `JobsSwiftRefresher`。 |
| 九宫格 | `JobsMediaGrid` 与 `JobsAsyncMediaGrid` 各有独立示例。两版共用编辑手势与浏览入口。只读下长按进入浏览，编辑下长按有触感和轻晃，可换位或拖入带垃圾桶的删除区。拖删后剩余资料按顺序带动画补齐，添加格始终在末尾，九项已满时隐去。 |
| 媒体来源面板 | 两套九宫格、图文发帖草稿、头像轮播和个人资料接入同一全宽深色面板。拍摄一项带 📷 和能力副标题，相册置于其下，取消单列且覆盖底部安全区。点击取消或遮罩收起。选项只在面板完成退场后触发，权限和选取策略由调用者持有。草稿仍限最多九张图片或一段不超过 100 MB 的视频。 [来源面板](../JobsByPods/JobsPhotoSourceSheet@Pods/Core/JobsPhotoSourceSheet.swift) · [草稿入口](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Label/Demo@双端功能对齐/JobsOCParityPostDraftDemoVC/JobsOCParityPostDraftDemoVC.swift>) |
| 默认值与持久化 | 文案初始为收起，点赞初始计数来自样例。两个九宫格示例和朋友圈直接复用 App 开屏的随包视频 `welcome_video.mp4`，图片和动图也可离线使用。帖子互动和未发送草稿按帖子 ID 保存在当前页面，重新进入恢复样例。 [开屏视频资源入口](<../JobsSwiftBaseConfigDemo/启动入口/JobsAppSplashVideo/JobsAppSplashVideo.swift>) |
| 生命周期 | UIKit 层与 SnapKit 约束在主线程，正文排版、图片准备和视频海报生成在后台。复用或尺寸变化后废弃旧布局任务；播放器离开页面时暂停。 |
| 装配与测试 | `JobsAsyncUIKit`、`JobsAvatarInitials`、`JobsMediaGrid` 和 `JobsAsyncMediaGrid` 在 CocoaPods 中各自启用 `Stability`。宿主 Scheme 覆盖长短文、随包媒体和界面交互。 |

媒体来源面板在 iPhone 17 Pro／iOS 27.2 通过 4 项独立测试及 4 项宿主界面测试。两套九宫格、图文草稿和头像轮播从实际入口打开，验证面板宽度、拍摄和相册顺序、独立取消区及退场。独立测试核对副标题、底部安全区与防止重复展示。实际相机拍摄待真机验收。 [独立测试](../JobsByPods/JobsPhotoSourceSheet@Pods/Tests/JobsPhotoSourceSheetStabilityTests/JobsPhotoSourceSheetStabilityTests.swift) · [宿主界面测试](../JobsSwiftBaseConfigDemoUITests/JobsAsyncUIKitUITests.swift)

2026-12-05 在 iPhone 17 Pro／iOS 27.2 模拟器从首页入口通过三项控件目录 UI 回归。验证快速连点后组头位置、展开状态和独立分组，验证表格、滚动视图及集合的可用高度、等宽列和间距，实测集合可滚至第 20 项，集合控制器可选中条目并显示反馈。逐帧检查分组录屏，收放时 Cell 和组头同步更新，快速连点后标题位置保持稳定。 [界面测试](../JobsSwiftBaseConfigDemoUITests/JobsAsyncUIKitUITests.swift)

2026-12-04 在 iPhone 17 Pro／iOS 27.2 模拟器通过两项控件目录 UI 回归。独立收起前两组后，重新展开第一组可恢复该组 Cell，第二组保持收起。第一组前五个示例可正常打开并返回。 [界面测试](../JobsSwiftBaseConfigDemoUITests/JobsAsyncUIKitUITests.swift)

2026-12-03 在 Xcode 27.2、iPhone 17 Pro／iOS 27.2 完成 App 构建，原 App Scheme 的 11 项 XCTest 全部通过。2 项 UI 测试覆盖从首页搜索进入两页、渲染内容、朋友圈滚动及点赞。 [Demo 源码](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@Pods集成@其他外源框架使用示例/Demo@JobsAsyncUIKit/>) · [渲染模块](../JobsByPods/JobsAsyncUIKit@Pods/README.md) · [独立测试源码](../JobsByPods/JobsAsyncUIKit@Pods/Tests/) · [App 资源用例](../JobsSwiftBaseConfigDemoTests/JobsAsyncUIKitTests.swift)

2026-12-04 在 iOS 27.2 模拟器用实际 App 通过朋友圈 3 项宿主用例与 5 项界面回归。覆盖短长文排版、随包 JPEG、视频轨道和海报、行内展开与收起、点赞撤销、软键盘评论发送、视频预览返回，以及汉字、拉丁字母与 Emoji 头像。Swift 本地渲染 Pod 的 9 项独立 Stability 已通过，包含公开控件工厂合同。

2026-12-04，iOS 27.2 模拟器从真实首页搜索打开新目录，逐项验证前五个独立页面。XCUITest 覆盖表格选中、滚动到底部、网格选中、原生导航栈转场与关闭，以及普通控制器内容。所有 55 项均已核对目录与源码映射。

同日在 iPhone 17 Pro 模拟器复核 DSL 合并后的工程。工作区构建成功，`JobsAsyncUIKit` 独立 Stability 9 项、宿主 3 项、界面 6 项均通过。最终构建重新验证控件目录及前五个控制器，以及朋友圈滚动、点赞和头像首字。

九宫格更新在 iPhone 17 Pro／iOS 27.2 上完成构建与回归。`JobsMediaGrid` 和 `JobsAsyncMediaGrid` 的 Stability 共 5 项通过。宿主 3 项与 8 个不同的界面用例通过，覆盖两个独立九宫格入口、控件目录副标题、时分及零赞菜单、键盘评论、九点分页、默认静音和上下拖退出。最后一轮实测视频播完后横滑离开再返回，视频从头播放并再次到达片尾。相机实拍待真机验证。

本次入口迁移和界面调整在同型号模拟器完成工作区构建。深色模式累计通过 4 项宿主测试和 9 个不同的界面用例，浅色模式通过控件目录与朋友圈操作条 2 项复验。另通过首页搜索保持当前首页组号的回归。两种九宫格的 5 项独立 Stability 通过。实测覆盖新九宫格分组、资料长按浏览、透明省略号旁的横排点赞与评论、键盘评论、行内显示与收起，以及纯媒体帖头像和网格之间的间距。编辑震动的体感待真机验证。

2026-12-04 用 iOS 27.2 模拟器复现表格副标题纵向裁切，并在自动行高修复后重新打开首组五个控件。界面测试核验副标题完整行高并截图，列表选中、滚动、网格与嵌套导航均通过。白底副标题截图按 sRGB 字芯像素测得对比度约由 2.74:1 提高至 5.83:1。

开屏视频复用在 iPhone 17 Pro／iOS 27.2 模拟器构建并验证。App 内的 `welcome_video.mp4` 与源码资源逐字节一致。宿主用例确认首帖解析到开屏视频并能读取视频轨道。两版九宫格都实测打开视频预览，朋友圈实测分页、视频播放到片尾、切回重播和拖动退出。素材时长约 15 秒，仅含视频轨道。

在同型号模拟器用深色执行朋友圈 4 项界面回归，并在浅色复验浮层和滚动用例。两种外观都实测外点和上下滑收起、点赞后显示「取消 1」、浮层打开时点照片仍能阅览，以及滚动返回后作者和正文可见。深色另外验证键盘评论、行内显示与收起、汉字／字母／Emoji 头像。


## <span id="swiftpm-resource-lookup">本地 SwiftPM 资源与 Flutter 构建资产</span>

| 资产 | 查找方式与生命周期 | 验证 |
| --- | --- | --- |
| CocoaPods 宿主与测试目标 | [Podfile](../Podfile) 在解析时加载 [依赖分组](../Podfile.deps)。主 target 默认静态链接，加载一次 Flutter helper，保留旧版网络 Demo 依赖。测试 target 仅继承搜索路径。无新增运行时状态或持久化。 | 2026-12-17 隔离解析确认迁移前后目标与依赖一致，缺少 Flutter 配置时可跳过集成。未重新安装或构建。 |
| 认证门、调试面板、图标字体、国家区号选择器、Markdown、开屏文案 | SwiftPM 构建使用各自的模块资源包。CocoaPods 构建继续查找原资源包，国家区号资源仍保留宿主回退。资源随安装包提供，加载不新增用户偏好。 [认证门](<../JobsByPods/JobsAppDoor@Pods/Core/登录注册模块公共件/Resource/JobsAppDoorResource/JobsAppDoorResource.swift>) · [调试面板](../JobsByPods/JobsDebugPanel@Pods/Core/JobsDebugPanelResource/JobsDebugPanelResource.swift) · [字体](../JobsByPods/JobsIconfont@Pods/Core/JobsIconfont.swift) · [国家区号](../JobsByPods/JobsSwiftCountryCodeCtrl@Pods/JobsSwiftCountryCodeCtrl.swift) · [Markdown](../JobsByPods/JobsSwiftMarkdown@Pods/Support/Native/JobsMarkdownResourceLocator.swift) · [开屏文案](../JobsByPods/JobsSwiftSplash@Pods/Core/JobsSplashLocalization.swift) | 使用实际 Markdown 和开屏查找器的隔离 SwiftPM 程序已读取 HTML、配套脚本及字体，开屏文案简体、繁体和英文回退通过。其余四项已接入源码，需在 SwiftPM 宿主中验证。 |
| Swift ➤ Flutter | 需要 Flutter、App 二进制及项目生成的插件注册代码。通过本地准备脚本生成 SwiftPM 依赖，再刷新清单。缓存可重建。 [准备脚本](../Scripts/ScriptsByPods/jobs_podspec_to_spm.rb/jobs_spm_flutter.rb) · [桥接源码](../JobsByPods/JobsSwiftTools@Pods/FlutterBridge.swift) | 隔离目录按同一项目锁文件生成 Debug 和 Release XCFramework，锁文件逐字节一致。本地缓存采用 Debug，含 arm64／x86_64 模拟器切片。Flutter 3.50 的 Release 输出含 arm64 真机 AOT 和 Debug 模拟器回退切片。Release 的隔离宿主已成功链接并嵌入 App、Flutter 框架，SwiftPM 宿主的 Dart 回传和实体设备运行需单独验收。 |
| PNPlayer Metal 渲染 | SwiftPM 编译包内的 Metal 着色器，渲染器从模块资源包加载预编译库。CocoaPods 路径仍使用原 Framework 与宿主 Bundle。资源加载不新增持久化。 [渲染器](../JobsByPods/JobsBy3rdTools@Pods/PNPlayer/MetalRenderer.swift) · [着色器](<../JobsByPods/JobsBy3rdTools@Pods/PNPlayer/（此文件需要放进主工程里面进行编译）Shaders.metal>) | 原着色器的隔离构建通过，完整汇总宿主也携带 `JobsBy3rdTools` 模块包中的 `default.metallib`。播放器的实际视图渲染需宿主验收。 |
| [**Swift Package Manager**](https://www.swift.org/package-manager/) 宿主链接 | [**Xcode**](https://developer.apple.com/xcode) 本地包可从项目根目录引入 `JobsAllPods`。支持包管理器的自研库保留单独的产品入口。数据库 `JobsMobileDB` 仅通过本地 Pod 接入。 [生成清单](<./本地 Swift Package 生成清单.md>) | 含 76 个库产品的隔离汇总 App 已通过 arm64 模拟器编译和链接。入口引用异步渲染视图与姓名首字 API，链接产物含这两个符号及联系人索引类。Debug 动态库实际链接 Flutter 与 App 两个框架，App 内的 Dart kernel 与按锁构建的产物逐字节一致。 |

包含 76 个自研库产品的 `JobsAllPods` 在 Xcode 27.2 通过 arm64 iOS 模拟器完整包构建。验收副本通过相同版本的本地源码镜像解析 RxSwift 6.9.0 与 PromiseKit 8.2.0，工程保留原有精确版本远端地址。Flutter 使用与项目 Dart 锁文件一致的 Debug 二进制。独立图标工具由命令产品接入。

**2026-12-12 Demo 源码归档。** 首页 19 个分组有对应的源码目录说明。已迁移 100 项自维护示例或配套源码，导航注册、条目顺序、默认值、持久化键和页面生命周期沿用原实现。[Section 源码目录](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/README.md>)。

验证通过的检查包括 Xcode 工程文件解析、Section README 内的本地链接和文件路径。已核对 366 个归档源码 target 成员和桥接头路径，365 个移动后的 Swift 文件通过语法检查。 此次验证范围为迁移后的源码与工程引用。

## <span id="jobs-mobile-db">离线消息恢复与确认去重</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

2026-12-15，[**JobsMobileDB**](<../JobsByPods/JobsMobileDB@Pods/README.md>) 0.1.0-dev，由 [**CocoaPods**](https://cocoapods.org/) 根据[依赖声明](../Podfile.deps)安装[本地模块](<../JobsByPods/JobsMobileDB@Pods/JobsMobileDB.podspec>)。宿主只导入 `JobsMobileDBKit`，内置 [**SQLite**](https://www.sqlite.org/) 3.53.0。仅限明文样例。

| 资产 | 入口与行为 | 源码或证据 |
| --- | --- | --- |
| 入口与显示 | 首页 → 数据库 → 原生数据库 → [**JobsMobileDB**](<../JobsByPods/JobsMobileDB@Pods/README.md>)。原生控制器嵌入声明式列表，用分段选择器切换账号。沿用宿主语言、语义色和动态字号 | [注册](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>) · [页面](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@JobsMobileDB/JobsMobileDBDemoVC.swift>) · [十语资源](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@JobsMobileDB/JobsMobileDBDemo.json>) |
| 默认与持久化 | 进入时读取账号 A，首次为空。A、B 各自在应用私有目录 `Application Support/JobsMobileDBDemo` 持有独立文件。每页 50 条，按编号倒序。重置需确认，只清空当前账号的样例和待发队列 | [调用与释放](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@数据库/Demo@JobsMobileDB/JobsMobileDBDemoStore.swift>) |
| 线程与生命周期 | 独立执行器调用，页面退出时取消消费结果。操作期间冻结重复触发，释放每次响应缓冲区。每次写入后关库重开核对。应用终止后再进页面仍能读到待发 1 条 | [冷启动](./JobsMobileDB/cold.png) |
| 预期与实测 | 生成 1,000 条并离线发一条。重启后总数 1,001，待发 1，已发送 0。重复确认后待发 0、已发送 1，总数不变。回滚、翻页、切 B 为 0、切回 A 为 1,001、确认重置清零和返回均通过 | [双确认](./JobsMobileDB/ack.png) · [实测记录](./JobsMobileDB/实测记录.tsv) |
| 独立压测 | 同一设备在独立库生成 10,000 条、关库重开并核对，核心返回 62.17 ms。页面仍显示账号 A 的 1,001 条。耗时包含数据库操作和核对，不含界面绘制，单次样本不代表真机性能 | [压测结果](./JobsMobileDB/bench.png) |

表中保留首次接入的完整实测。2026-12-15 改用 [**CocoaPods**](https://cocoapods.org/) 后，[本地模块复验](./JobsMobileDB/CocoaPods.json)通过。锁定依赖安装和模拟器测试包构建成功，组件测试 2 项通过。宿主测试 49 项通过、2 项仅适用于阻断专用构建而跳过。以注册路由从冷启动直达页面，核对生成样例、离线发送、强退后恢复、手动重开和重复确认。最后总数为 1,001，待发 0，已发送 1。

此前在隔离副本中使用 [**Xcode**](https://developer.apple.com/xcode/) 27.2（27B52），调试构建，iPhone 17 模拟器，[**iOS**](https://developer.apple.com/ios/) 27.2（24B8117），arm64。使用临时 [**XCUITest**](https://developer.apple.com/documentation/xcuiautomation) 从首页点击，逐步记录界面与耗时。主应用和宿主单测包使用工作流的 `build-for-testing` 构建通过。按工作流运行 `test-without-building`，51 项中 49 项通过，2 项需要 `JOBS_DEVICE_GUARD_FORCE_BLOCK_TESTING` 专用阻断构建而按设计跳过，0 项失败。工作流文件已通过 [**actionlint**](https://github.com/rhysd/actionlint) 1.7.12。远端同一提交运行、真机、十种语言与全部主题的逐组合检查待验。

## <span id="jobs-call-kit">系统来电与 VoIP 推送</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

| 项目 | 范围 |
| --- | --- |
| 入口 | 首页「系统能力与硬件通信 → CallKit · PushKit」或调试路由 [JobsCallKitDemoVC](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@系统能力与硬件通信/Demo@JobsCallKit/JobsCallKitDemoVC.swift>)，使用 [JobsCallKit](../JobsByPods/JobsCallKit@Pods/README.md)。 |
| 操作 | 手动请求系统来电，可接听、静音或挂断。用相同的解码器模拟有效或过期 VoIP 载荷，过期样本只显示拒绝。本机演示无需证书，不拨号、不录音，最多 30 秒。真实推送默认关闭，缺少后台 VoIP 模式时提示签名与配置要求。 |
| 状态 | 令牌、通话和最近 256 条结束记录只驻内存。页面退出取消计时、停止注册、结束演示通话。事件绑定按页面释放，未修改宿主签名和推送权限。 |
| 差异与验证 | Xcode 27.3、iOS 27.3 独立模拟器测试 8 项通过。注入系统结果，覆盖重复、拒绝、迟到、异常载荷、接听、静音、挂断、超时与重置。11 语资源通过语法检查。Swift 基座 Debug 构建和 [Demo 界面测试](../JobsSwiftBaseConfigDemoUITests/JobsCallKitDemoUITests.swift)通过。[页面截图](./JobsCallKit/JobsCallKitDemoVC.png)来自独立模拟器。实点过期样本仅提示拒绝，注册按钮提示缺少配置。有效样本和本机来电均返回系统拒绝且可重试。系统接听界面、30 秒限时、签名真机、锁屏推送、令牌轮换与网络媒体均待验。 |

## <span id="jobs-remote-kits">JobsRemoteKits 离线授权练习</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 项目 | 资产与核对方式 |
| --- | --- |
| 入口 | [首页「系统能力与硬件通信」](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@功能列表根目录/Demo@功能列表根目录.swift>) → JobsRemoteKits → [练习页面](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@系统能力与硬件通信/Demo@JobsRemoteKits/JobsRemoteDemoVC.swift>)。复用 JobsSwiftDSL、JobsByUIKit 和 SnapKit。 |
| 默认与操作 | 初始未共享。开始后只看，点击画布应被拦截。申请后可拒绝或允许 30 秒，获准点击显示坐标。收回或过期后点击重新拦截。 |
| 数据与退出 | 仅用[本地页面](<../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@系统能力与硬件通信/Demo@JobsRemoteKits/JobsRemoteKitsDemo.html>)中的 [**WebAssembly**](https://webassembly.org/) 核心。状态不落库，停止或离开页面后清除练习画面。无需账号、网络、录屏、相机或麦克风权限。 |
| 差异 | 练习桌面在 [**WebKit**](https://developer.apple.com/documentation/webkit) 内执行。没有系统输入、跨设备传输或原生采集。页面内容为简体中文，支持明暗主题。 |
| 验证 | Xcode 27.3 隔离副本编译通过。iPhone 17 Pro 模拟器 iOS 27.3 用调试路由 `JobsRemoteDemoVC` 直达页面，自动点击通过未授权拦截、拒绝、允许、坐标反馈、收回再拦截和停止。30 秒自然到期待验。首页手点和真机待验。 |

## <span id="swift-site-lab">Swift 官网与交互体验</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

| 项目 | 本次官网验收 |
| --- | --- |
| 入口 | [JobsSwiftBaseConfigDemo 官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/)的页头、首屏和页脚将项目全名单行显示。从统计区下方直接操作[站内体验](https://jobskits.github.io/JobsSwiftBaseConfigDemo/#lab)，导航和资料与示例共处一页，或直达 [组件目录](https://jobskits.github.io/JobsSwiftBaseConfigDemo/#pods)、[依赖图](https://jobskits.github.io/JobsSwiftBaseConfigDemo/#graph)、[工作流](https://jobskits.github.io/JobsSwiftBaseConfigDemo/#workflow)。 |
| 计数 | Web 单页站点，10 个正文栏目。按控制器标识去重为 170 个浏览器体验路由，含 App 首页 19 组 149 个登记项和 21 个根、设置或下级页面。含有条件编译的跨端入口。弹层、重复打开和页面内部状态不单计。 |
| 交互 | [设备投影](../官网/Source/scene.js)、[体验入口](../官网/Source/lab.js)、[实屏清单](../官网/Data/screens.json)。可搜索、展开、返回、浏览最近记录和查看触控区。iPhone 17 Pro 模拟器采集 159 张图，首页与最近使用另用 DOM 重建。主目录中 138 个入口有实屏，11 个入口（含 CallKit）使用[离线重建](../官网/Source/offline.js)。 |
| [官网目录菜单](../官网/Source/lab.js) | 顶部手机完整呈现同一组示例。展开、搜索、设置、浮钟、二级页面和返回都在当前手机内操作，不更改站点地址或滚动位置。上下两处独立维护导航栈、目录、搜索与计时器。初始按官网截图全部折叠，原生普通启动默认展开首组。右上角「…」与列表共用变换层，任一组已打开时显示「全部收缩」。搜索保留原序号，匹配分组、标题、控制器和数据库分类，进入结果再返回保留关键词，取消恢复原分组和位置。网页未复刻原生搜索历史和置顶。 |
| [官网目录返回设置](../官网/Source/home.js) | [收缩开关](../官网/Source/simulate.js)和回顶部偏好均默认开启，保存在浏览器中。普通目录进入示例再返回时按偏好收缩，关闭收缩时保留分组和位置，关闭回顶部时保留可达偏移。设置和时钟返回不触发收缩。网页刷新使用本地目录。Chrome [鼠标与模拟触摸回归](../官网/Tools/home-gestures.mjs)已验证 19 组 149 个链接、旋转后操作、搜索往返及两项偏好。线上结果按提交核对，实体设备待验。 |
| [官网首页手势](../官网/Source/home.js) | 首屏和站内体验区共用 Three.js 屏幕坐标。点左上或从左缘右滑展开半屏抽屉，点遮罩或左滑关闭。默认跟随，可切换固定。用户和日志是本地示例，日期为浏览器首次体验时间。浮钟默认可见，轻点打开世界时钟，拖动后贴最近安全区边缘，静止长按 0.45 秒后松手隐藏。设置恢复。显隐和抽屉模式保存在浏览器，坐标只保留到刷新。 |
| 默认与生命周期 | 主题和语言默认跟随浏览器，支持三种主题选择及十种导航语言。工程说明、组件详情提供简中和英文，其他语言按中文或英文回退，原生示例保留实屏语言。浏览器本地保存偏好、最近 30 项与部分示例状态。体验区默认显示功能列表。滚动浏览资料时保留当前示例、筛选和文档状态。切换示例时销毁旧场景并清理计时器。 |
| 数据 | [依赖数据中心](../官网/Dependencies/graph.json)同时提供声明和锁定图。安装或更新成功后同步，缺锁、只读或失败时保留上次结果。自研评分、工程评价、测试声明和历史运行证据分栏展示。交互与设备服务为网页模拟，不能代替实际推送、推流、跨端引擎或真机验证。 |
| 本地验证 | Chrome 实测主题语言切换与刷新、页内导航和状态保持、组件和脚本检索、声明与锁定图切换、双流程、图表缩放及 360、768、1100、1440 宽度。[手势测试](../官网/Tools/home-gestures.mjs)覆盖鼠标及浏览器模拟触摸，未在实体手机验证。巡检逐页验证入口、可操作元素、返回和图片解码，逐个 UIKit 控件及真机行为未做等效验收。发布记录按同一提交查阅 [Pages 工作流](https://github.com/JobsKits/JobsSwiftBaseConfigDemo/actions/workflows/website-pages.yml)。 |


<a id="🔚" href="#前言">返回首页</a>

