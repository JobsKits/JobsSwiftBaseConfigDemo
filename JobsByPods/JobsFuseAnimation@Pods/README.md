# `JobsFuseAnimation`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [刷新动画插件协议](#jobs-toc-heading-2)
- [抖音风格双球刷新动画](#jobs-toc-heading-3)
- [分格充电动画](#jobs-toc-heading-4)
- [冒泡动画](#jobs-toc-heading-5)
- [v3 关键修复](#jobs-toc-heading-6)
- [用法](#jobs-toc-heading-7)
- [v4](#jobs-toc-heading-8)
- [Jobs DSL 调用约定](#jobs-toc-heading-9)
- [一、架构脉络与关键设计](#jobs-toc-heading-10)
  - [1.1、设计目的与职责划分](#jobs-toc-heading-11)
  - [1.2、运行脉络](#jobs-toc-heading-12)
  - [1.3、关键设计与边界](#jobs-toc-heading-13)
  - [1.4、阅读与重建顺序](#jobs-toc-heading-14)
- [二、运行合同与边界](#jobs-toc-heading-15)
- [三、生产交付与全量门禁](#jobs-toc-heading-16)

</details>
<!-- jobs-toc:end -->

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：147（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**按压与刷新动画**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsFuseAnimation/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

把按压进度和下拉刷新动画做成可替换的视图。

**适用环境**　`JobsFuseAnimation 0.2.0` · `iOS 12.0 及以上 · Swift 5.0`　[JobsFuseAnimation.podspec](./JobsFuseAnimation.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[SnapKit](https://github.com/SnapKit/SnapKit)、[JobsSwiftTimer](../JobsSwiftTimer@Pods/官网/index.html)、[JobsByUIKit](../JobsByUIKit@Pods/官网/index.html)、[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)、[JobsSwiftBaseDefines](../JobsSwiftBaseDefines@Pods/官网/index.html)、[lottie-ios](https://github.com/airbnb/lottie-ios)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsFuseAnimation', :path => 'JobsByPods/JobsFuseAnimation@Pods'
```

**调用示例**　仅在手势开始时将 isPressing 设为 true。结束、取消和识别失败时均传 false，清理目标 UIView 的动画。

```swift
import UIKit
import JobsFuseAnimation

if isPressing {
    targetView.byFusePressStart(scale: 1.12)
} else {
    targetView.byFusePressStop()
}
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsFuseAnimation"]
  P --> A["byFusePressStart"]
  A --> B["绘制外圈与缩放"]
  P -.-> D["SnapKit · JobsSwiftTimer 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["长按开始"] --> B["byFusePressStart"] --> C["绘制外圈与缩放"] --> D["byFusePressStop 复位"]
```

**数据库与版本**　GIF 刷新视图可读取本地文件，帧和动画进度由运行时管理，不独立建业务库。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsFuseAnimation.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsFuseAnimation.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsFuseAnimation@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 1 项，失败 0，跳过 0。气泡动画会将异常的发射间隔、位移、缩放和并发数量修正到允许范围。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「绘制外圈与缩放 → byFusePressStop 复位」。** |
<!-- /component-guide -->

# <span id="前言">JobsFuseAnimation</span>

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

本地 Pod：收口任意 `UIView` 的长按导火索、按压缩放、持续冒泡、分格充电和品牌刷新动画。业务层只提供手势、内容或动画配置。

组件内所有 Auto Layout 约束统一使用 `SnapKit`，不直接创建或激活系统 `NSLayoutConstraint`。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">刷新动画插件协议 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsRefreshAnimatorProtocol` 统一消费下拉进度和刷新阶段，动画框架不依赖具体刷新状态机。
- `JobsSystemRefreshView` 把系统菊花也纳入同一插件协议。
- `JobsImageRefreshView` 支持单图静态展示，多图使用 `JobsTimer` 定时轮播。
- `JobsGIFRefreshView` 支持资源名、文件路径和 `Data`。
- `JobsLottieRefreshView` 在下拉时同步 Lottie 进度，进入刷新后循环播放。
- `JobsTodayNewsRefreshView` 按真实录屏实现单条红色闭合轮廓的连续形变。
- `JobsDouyinRefreshView` 与今日头条插件遵循同一协议，可被刷新宿主原位替换。
- 今日头条单轮默认 `0.65s`：蝴蝶结 → 左尖三角 → 四边形 → 右尖三角 → 蝴蝶结。

```swift
let todayNews = JobsTodayNewsRefreshView(
    config: JobsTodayNewsRefreshConfig(cycleDuration: 0.65)
)

todayNews.refreshAnimatorApply(phase: .pulling, progress: 0.6)
todayNews.refreshAnimatorApply(phase: .refreshing, progress: 1)
```

其它渲染类型与品牌动画使用同一协议：

```swift
let singleImage = JobsImageRefreshView(image: UIImage(named: "菊花加载")!)
let imageSequence = JobsImageRefreshView(images: frames, frameInterval: 0.08)
let gif = JobsGIFRefreshView(gifNamed: "refresh.gif")
let lottie = JobsLottieRefreshView(animationNamed: "LottieLogo1")
let system = JobsSystemRefreshView()
```

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">抖音风格双球刷新动画 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsDouyinRefreshView` 使用红、绿双球交叉换位、上下错峰跳跃和尺度切换表达刷新状态。
- `JobsDouyinRefreshConfig` 可配置颜色、球径、水平行程、跳跃高度和单轮时长。
- `byStart()` / `byPause()` / `byResume()` / `byStop()` 提供完整生命周期入口，重复开始不会叠加动画。
- 视图离开 window、App 进入后台时自动暂停；开启“减少动态效果”时保持静态双球。

```swift
let refreshView = JobsDouyinRefreshView(
    config: JobsDouyinRefreshConfig(
        redColor: UIColor(hex: 0xFE2C55),
        greenColor: UIColor(hex: 0x25F4EE)
    )
)

refreshView.byStart()
refreshView.byPause()
refreshView.byResume()
refreshView.byStop()
```

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">分格充电动画 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 默认 3 格，已充格使用 `JobsCor.systemGreen`，未充格使用 `JobsCor.systemGray3`。
- 每次 Timer tick 只前进 1 格，满格后的下一次 tick 回到 0 格。
- `segmentCount` / `filledColor` / `emptyColor` / `interval` 等均可配置。
- `UITableViewCell.byChargingAnimationStart(...)` 只更新当前 cell 里的 `CALayer`，不调用 `reloadData` 或 `reloadRows`。
- cell 离开 window、应用进入后台或系统开启“减少动态效果”时，内部 Timer 会暂停。

```swift
let chargingConfig = JobsChargingAnimationConfig(
    segmentCount: 5,
    filledColor: JobsCor.systemGreen,
    emptyColor: JobsCor.systemGray3,
    interval: 0.45
)

cell.byChargingAnimationStart(chargingConfig)
cell.byChargingAnimationPause()
cell.byChargingAnimationResume()
cell.byChargingAnimationStop()
```

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">冒泡动画 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsFuseBubbleConfig` 管理发射间隔、上浮距离、水平漂移、缩放和并发上限。
- `byFuseBubbleStart` 只管动画，`bubbleProvider` 由外层提供任意 `UIView`。
- `byFuseBubbleStop` 停止继续发射，已发射的气泡会自然播放完并回收。
- `byFusePlaySound` 从 App 或内嵌资源 Bundle 查找音频，并缓存 `SystemSoundID` 供连续反馈复用。
- `byFusePlaySystemSound` 仅播放调用方已创建并负责管理的有效 `SystemSoundID`。
- 系统开启“减少动态效果”时，自动降级为短距离淡出。

```swift
sourceView.byFuseBubbleStart(in: hostView) {
    UIImageView(image: "hand.thumbsup.fill".sysImg)
}

sourceView.byFuseBubbleStop()
```

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">v3 关键修复 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 外圈 `CAShapeLayer` 画在按钮自身 `bounds` 内侧。
- 即使按钮设置了 `byMasksToBounds(true)`，导火索外圈也不会被裁剪。
- 默认线圈颜色改成白色，并增加浅色底圈，避免和紫色按钮背景混在一起看不见。
- 进度增长由 `JobsSwiftTimer` 驱动。
- `thresholdProgress` 可在外圈叠加白色门槛刻度，用于表达最短有效进度等业务边界。
- 视图和 `CALayer` 属性通过 `JobsSwiftDSL` 链式配置。
- 引火索路径通过 `JobsByUIKit.UIBezierPath.make(...)` 创建。
- UIKit 基础色通过 `JobsSwiftBaseDefines.JobsCor` 统一提供。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">用法 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
btn.byFusePressStart(
    ringConfig: JobsFuseOuterRingConfig(
        lineWidth: 4,
        strokeColor: JobsCor.white,
        trackColor: JobsCor.white.withAlphaComponent(0.22),
        growDuration: 1.2,
        repeatsWhileHolding: false,
        thresholdProgress: 0.25,
        thresholdColor: JobsCor.white
    ),
    scale: 1.18
)

btn.byFusePressStop()
btn.byFusePlaySound("Sound.wav")
```


## <span id="jobs-toc-heading-8" data-jobs-toc="v2">v4 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

松手时不再直接淡出，而是用 JobsSwiftTimer 驱动 `strokeEnd` 从当前进度倒退到 0，形成“退潮”效果。可通过 `retreatDuration` 控制回退时间，`fadeOutDuration` 仅作为回退完成后的短暂清理淡出。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">Jobs DSL 调用约定 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Pod 内 Jobs 自维护代码统一采用“一镜到底”：同一配置语义的主对象只作为链起点出现一次；子对象通过宿主级 `byXxx` 或配置闭包继续收口。缺少链式入口时，先在低层补齐返回 `Self` 的 DSL，再改调用端。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">1.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

将刷新动画和视图表现抽成可替换的动画组件：配置描述颜色、尺寸与节奏，具体视图实现系统、双球、图片、GIF、Lottie 等效果，协议接收外部刷新阶段和进度。

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">1.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

选择动画与配置 → 挂载表现视图 → 接收阶段和进度 → 播放或暂停 → 结束、替换并清理

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">1.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 刷新状态机由 Refresher 管理，本库只映射表现，不决定业务刷新是否完成。
- 重复开始不能叠加动画，暂停需保留可恢复状态，停止则恢复静态初始表现。
- 回退收尾与最后淡出是不同时间段；不能用一个淡出替代既有回退动作。
- Lottie、GIF 等资源型效果还依赖资源文件与对应运行库，几何图层效果则以路径和时间参数重建。

### <span id="jobs-toc-heading-14" data-jobs-toc="v2">1.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 JobsRefreshAnimatorProtocol，再选一个配置和对应视图追踪阶段映射，最后看 UIView 的气泡动画扩展。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsFuseAnimation.swift](<./JobsFuseAnimation.swift>)
- [Core/JobsRefreshAnimatorProtocol/JobsRefreshAnimatorProtocol.swift](<./Core/JobsRefreshAnimatorProtocol/JobsRefreshAnimatorProtocol.swift>)
- [Core/JobsDouyinRefreshConfig/JobsDouyinRefreshConfig.swift](<./Core/JobsDouyinRefreshConfig/JobsDouyinRefreshConfig.swift>)
- [Core/JobsDouyinRefreshView/JobsDouyinRefreshView.swift](<./Core/JobsDouyinRefreshView/JobsDouyinRefreshView.swift>)
- [Core/JobsFuseBubbleConfig/JobsFuseBubbleConfig.swift](<./Core/JobsFuseBubbleConfig/JobsFuseBubbleConfig.swift>)

依赖与编译入口：[JobsFuseAnimation.podspec](<./JobsFuseAnimation.podspec>)。其中显式依赖声明包括 `SnapKit`、`JobsSwiftTimer`、`JobsByUIKit`、`JobsSwiftDSL`、`JobsSwiftBaseDefines`、`lottie-ios`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-15" data-jobs-toc="v2">二、运行合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

气泡 runner 不强持有源视图或宿主；二者释放时定时器停止，runner 销毁也会 invalidate。interval 必须有限，最小按 16 毫秒处理，非法值使用 0.16 秒。页面可暂时离开窗口再回来，宿主应按所用动画 API 的 stop 入口结束长期任务；停止与短暂离屏不是同一生命周期。控件长按反馈继续保留原行为，手势取消和页面退出均需正常收尾。


## <span id="jobs-toc-heading-16" data-jobs-toc="v2">三、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsFuseAnimation --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
