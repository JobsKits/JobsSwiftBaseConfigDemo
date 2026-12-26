# `JobsSwiftSplash`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、功能说明](#jobs-toc-heading-2)
- [二、接入示例](#jobs-toc-heading-3)
- [三、内容配置](#jobs-toc-heading-4)
- [明暗主题契约](#jobs-toc-heading-5)
- [四、架构脉络与关键设计](#jobs-toc-heading-6)
  - [4.1、设计目的与职责划分](#jobs-toc-heading-7)
  - [4.2、运行脉络](#jobs-toc-heading-8)
  - [4.3、关键设计与边界](#jobs-toc-heading-9)
  - [4.4、阅读与重建顺序](#jobs-toc-heading-10)
- [五、运行合同与边界](#jobs-toc-heading-11)
- [六、生产交付与全量门禁](#jobs-toc-heading-12)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：120（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**可跳过的开屏页**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsSwiftSplash/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

用图片、动图或视频呈现可跳过的开屏页。

**适用环境**　`JobsSwiftSplash 0.0.1` · `iOS 12.0 及以上 · Swift 5.0`　[JobsSwiftSplash.podspec](./JobsSwiftSplash.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsInheritance](../JobsInheritance@Pods/官网/index.html)、[JobsByUIKit](../JobsByUIKit@Pods/官网/index.html)、[JobsSwiftBaseDefines](../JobsSwiftBaseDefines@Pods/官网/index.html)、[JobsCountdownButton](../JobsCountdownButton@Pods/官网/index.html)、[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)、[JobsSwiftOpen](../JobsSwiftOpen@Pods/官网/index.html)、[SnapKit](https://github.com/SnapKit/SnapKit)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsSwiftSplash', :path => 'JobsByPods/JobsSwiftSplash@Pods'
```

**调用示例**　宿主资源目录需包含 Splash 图片。homeViewController 为已展示的主页控制器，开屏结束时只执行一次后续导航。

```swift
import JobsSwiftSplash

let config = JobsSplashConfiguration(content: .localImage(name: "Splash")).byCountdownSeconds(5)
    .bySkipButtonVisible(true)
JobsSplashPresenter.show(over: homeViewController,
                         configuration: config)
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsSwiftSplash"]
  P --> A["JobsSplashConfiguration"]
  A --> B["倒计时或跳过"]
  P -.-> D["JobsInheritance · JobsByUIKit 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["本地图片"] --> B["JobsSplashConfiguration"] --> C["倒计时或跳过"] --> D["返回宿主页面"]
```

**数据库与版本**　启动偏好写入 UserDefaults，远程图片和视频保存在应用 Caches 下，可按需重新获取，不独立建业务库。

**工程评分 · 接入就绪度 90/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsSwiftSplash.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsSwiftSplash.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsByPods/JobsSwiftSplash@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。启动页倒计时支持关闭并会修正负数，链式设置跳过选项后仍返回原对象。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「倒计时或跳过 → 返回宿主页面」。** |
<!-- /component-guide -->

> `JobsSwiftSplash` 是 [**Swift**](https://www.swift.org/) 开屏组件，支持图片、GIF、视频、倒计时跳过和开屏交互行为。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、功能说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 内容支持本地静态图、本地 GIF、远程图片、本地视频和远程视频。
- 远程视频首次下载到 `Caches/JobsSwiftSplash`，后续直接读取本地缓存。
- 视频可播放性异步校验：iOS 16+ 使用 AVAsset 属性加载，旧系统保留原查询。页面先显示本地兜底，校验完成后才切换缓存视频；下载临时文件先复制到组件持有的位置，避免异步检查期间被系统移除。
- 远程视频采用预加载策略：缓存完整时才播放远程文件；未缓存时立即播放配置的本地视频兜底，并在倒计时按钮左侧显示“仅在 Wi-Fi 环境下下载视频”。预加载只允许非蜂窝网络，任务由缓存单例持有，开屏倒计时结束或用户手动移除覆盖层都不会取消；失败后退避重试并跨启动恢复待下载 URL，直到缓存成功。
- 跳过按钮默认显示在安全区右上角，也可以通过 `bySkipButtonFrame` 使用指定 Frame。
- 默认没有倒计时；配置倒计时后，时间结束与用户手动点击都会执行同一套跳过行为。
- 跳过文案默认跟随系统语言，也可以通过 `.code("zh-Hans")` 等语言码固定语言。
- 点击开屏和摇一摇默认通过 `JobsSwiftOpen` 在应用内打开百度，也可以分别替换成自定义闭包或关闭行为。
- 开屏覆盖展示期间会暂停宿主根视图已有的手势，开屏结束后按原状态恢复，避免侧滑抽屉等父级手势穿透触发。
- `JobsSplashPreferences.isEnabledForNextLaunch` 持久化记录下次启动是否展示开屏，首次使用默认为开启。
- `JobsSplashPreferences.contentTypeForNextLaunch` 持久化记录下次启动采用的内容类型，覆盖本地图片、本地 GIF、远程图片、本地视频和远程视频，首次使用默认为本地图片。
- 本 Pod 直接依赖 `JobsSwiftBaseDefines`，系统字体统一由 `JobsFont` 工厂提供。
- Wi-Fi 下载提示与倒计时按钮的位置关系使用 `SnapKit` 约束，Podspec 显式声明直接依赖。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、接入示例 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
import JobsSwiftSplash
import JobsSwiftOpen

let configuration = JobsSplashConfiguration(
    content: .localImage(name: "Splash")
)
.byCountdownSeconds(5)
.byLanguage(.system)
.bySkipButtonVisible(true)
.byTapAction(.open(JobsOpenConfiguration()))
.byShakeAction(.open(JobsOpenConfiguration().byMode(.externalBrowser)))
.bySkip { _ in
    print("进入首页")
}

JobsSplashPresenter.show(over: homeViewController, configuration: configuration)
```

`JobsSplashPresenter` 把开屏作为首页的子控制器覆盖展示，同时隔离宿主根视图已有手势。点击跳过或倒计时结束后，开屏会被移除，宿主手势按展示前状态恢复，原首页自然显露。

使用 `.localImage` 时，宿主可通过 `.byPreferredLocalImage` 提供已校验的缓存图；未提供时仍读取同一配置的包内图片。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、内容配置 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
.localImage(name: "Splash")
.localGIF(name: "SplashAnimation")
.localGIF(fileURL: localGIFFileURL)
.remoteImage(URL(string: "https://example.com/splash.jpg")!)
.localVideo(name: "SplashVideo", fileExtension: "mp4")
.remoteVideo(
    URL(string: "https://example.com/splash.mp4")!,
    fallbackName: "SplashVideo",
    fallbackFileExtension: "mp4"
)
```

业务设置页应使用 `JobsSplashContentType.allCases` 完整展示五种内容类型，并把用户选择写入 `JobsSplashPreferences.contentTypeForNextLaunch`；启动入口读取该设置后，再为所选类型提供实际资源名或 URL。Swift Demo 会复用“米老鼠 / 唐老鸭 / 迪斯尼”图片生成本地 GIF 文件，再通过 `.localGIF(fileURL:)` 展示，不依赖额外占位素材。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">明暗主题契约 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 页面、列表和弹框的普通承载面使用 `JobsCor.systemBackground` / `JobsCor.secondarySystemBackground`，正文、说明和占位文字使用 `JobsCor.label` / `JobsCor.secondaryLabel` / `JobsCor.placeholderText`，确保白天浅底深字、黑夜深底浅字。
- 品牌色、媒体画布、二维码、相机、视频、手写和马赛克内容保留业务色；颜色写入 `CGColor`、`CALayer` 或自绘上下文时，需要在主题 Trait 变化后重新解析和绘制。
- 验证时从 Demo 全局主题入口分别切换白天和黑夜，检查组件的背景、文字、禁用态、占位态与弹出层对比度。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">四、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">4.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

用 Configuration 描述开屏媒体和跳过、点击、摇动等动作，Presenter 负责挂载展示，VC 组织播放及退出，MediaCache 管理远程资源和视频预加载，Preferences 与 Localization 管理独立状态。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">4.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

配置开屏 → 选择本地资源或缓存 → 挂载展示并计时 → 响应跳过或动作 → 退出展示；预加载任务独立推进

下图用于说明主要关系；异常、退出与线程边界结合下一节阅读。

```mermaid
flowchart TD
    A["媒体与动作配置"] --> B["本地资源或已缓存媒体"]
    A --> C["远程视频预加载待办"]
    B --> D["开屏展示与倒计时"]
    D --> E["跳过、动作或结束"]
    E --> F["退出并清理展示"]
    C --> G["下载成功保存缓存"]
    C --> H["失败保留待办并重试"]
    H --> C
    G -.-> B
```

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">4.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 展示生命周期与媒体缓存生命周期分离，页面退出不应被理解成所有预加载任务都结束。
- 远程视频使用缓存及预加载策略，下载失败保留待办并退避重试；不能重建成每次进入都直接强制在线播放。
- 倒计时、手势动作和媒体结束可能同时到达，退出路径应保持一次性收尾与宿主状态恢复。
- resumePendingVideoPreloads 会读取持久待办并恢复尚未活动的下载；初始化也会恢复待办，两条路径均去重。
- GIF 帧时长、视频画面模式、跳过按钮布局与语言资源都有独立配置，不应只用一张静态图替代全部类型。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">4.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 Configuration 和 Presenter，再看 VC 的展示与关闭，最后追 MediaCache 的持久待办、缓存与重试。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [Core/JobsSplashConfiguration.swift](<./Core/JobsSplashConfiguration.swift>)
- [Core/JobsSplashGIFDecoder.swift](<./Core/JobsSplashGIFDecoder.swift>)
- [Core/JobsSplashLocalization.swift](<./Core/JobsSplashLocalization.swift>)
- [Core/JobsSplashMediaCache.swift](<./Core/JobsSplashMediaCache.swift>)
- [Core/JobsSplashPreferences.swift](<./Core/JobsSplashPreferences.swift>)

依赖与编译入口：[JobsSwiftSplash.podspec](<./JobsSwiftSplash.podspec>)。其中显式依赖声明包括 `JobsInheritance`、`JobsByUIKit`、`JobsSwiftBaseDefines`、`JobsCountdownButton`、`JobsSwiftDSL`、`JobsSwiftOpen`、`SnapKit`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">五、运行合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

远程图片可通过 `configuration.byFallbackImage(...)` 先显示随 App 打包的本地 Logo；请求失败继续保留该图。图片请求默认 15 秒，HTTP 非 2xx、空文件或不可解码文件返回失败，坏缓存会重新下载。GIF 默认最多取 120 帧、最长边 1024 像素、解码预算 64 MiB；过大动画抽帧，超出预算时停止增加帧。

`JobsSplashMediaCache.shared.configureCache(maxDiskBytes:maximumRetryDelay:onPreloadFailure:)` 默认磁盘预算 512 MiB、最大退避间隔 300 秒；缓存先写同目录临时文件，再替换成品并清理较旧资源。单个下载文件超过预算会失败。远程视频必须可播放；HTML 错误页不会作为成功视频缓存。

远程视频待办在失败后保留，通过 Wi-Fi 恢复和后续启动持续重试，直到下载成功。`resumePendingVideoPreloads()` 会读取并恢复持久待办，重复调用不会创建相同活动任务。`onPreloadFailure` 在主线程报告 URL、错误和下一次等待时间；它用于观测，不表示任务被放弃。开屏页面退出只取消页面图片请求和播放，绝不取消共享视频预加载。视频预加载成功用于后续展示，不把当前倒计时页面强行延长。


## <span id="jobs-toc-heading-12" data-jobs-toc="v2">六、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

隐私清单通过独立资源 bundle 交付。当前所需理由 API：`UserDefaults`（CA92.1）、`FileTimestamp`（C617.1）。理由对应本库实际用途；宿主仍需核对业务数据收集、App Group / 用户授权文件等实际使用场景，资源声明与最终 App 内 bundle 都应验收。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsSwiftSplash --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
