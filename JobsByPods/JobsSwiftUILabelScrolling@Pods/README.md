# <span id="前言">`JobsSwiftUILabelScrolling`</span>

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [定位](#jobs-toc-heading-2)
- [使用](#jobs-toc-heading-3)
- [明暗主题契约](#jobs-toc-heading-4)
- [Jobs DSL 调用约定](#jobs-toc-heading-5)
- [一、架构脉络与关键设计](#jobs-toc-heading-6)
  - [1.1、设计目的与职责划分](#jobs-toc-heading-7)
  - [1.2、运行脉络](#jobs-toc-heading-8)
  - [1.3、关键设计与边界](#jobs-toc-heading-9)
  - [1.4、阅读与重建顺序](#jobs-toc-heading-10)
- [二、运行合同与边界](#jobs-toc-heading-11)
- [三、生产交付与全量门禁](#jobs-toc-heading-12)

</details>
<!-- jobs-toc:end -->

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：92（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**长标题滚动显示**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsSwiftUILabelScrolling/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

在原生 UILabel 中处理固定宽度的长标题。

**适用环境**　`JobsSwiftUILabelScrolling 1.0.0` · `iOS 12.0 及以上 · Swift 5.0`　[JobsSwiftUILabelScrolling.podspec](./JobsSwiftUILabelScrolling.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)、[JobsSwiftTimer](../JobsSwiftTimer@Pods/官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsSwiftUILabelScrolling', :path => 'JobsByPods/JobsSwiftUILabelScrolling@Pods'
```

**调用示例**　直接调用 label.byTextDisplayMode，滚动模式传入 JobsLabelScrollConfiguration。单元格复用时重设内容与展示模式。

```swift
import UIKit
import JobsSwiftUILabelScrolling

label.byTextDisplayMode(.scrolling,
                        scrollConfiguration: .continuous(speed: 36))
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsSwiftUILabelScrolling"]
  P --> A["byTextDisplayMode"]
  A --> B["文字超宽时滚动"]
  P -.-> D["JobsSwiftDSL · JobsSwiftTimer"]
```

**关键流程图**

```mermaid
flowchart LR
  A["固定宽度标签"] --> B["byTextDisplayMode"] --> C["文字超宽时滚动"] --> D["复用时重置模式"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsSwiftUILabelScrolling.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsSwiftUILabelScrolling.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsSwiftUILabelScrolling@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。连续滚动和往返滚动分别保留各自的停顿设置，负速度与负延时归零。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「文字超宽时滚动 → 复用时重置模式」。** |
<!-- /component-guide -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Pod 名是 `JobsSwiftUILabelScrolling`，公开能力是原生 `UILabel` 的 `UILabel+Scrolling` 扩展，不要求业务继承自定义 Label。

内部 UILabel 配置统一使用 `JobsSwiftDSL`。文字阴影使用 UILabel 专用的 `byLabelShadowColor`、`byLabelShadowOffset`，不会误用 UIView DSL 的 CALayer 阴影语义。

`JobsLabelTextDisplayMode` 统一提供四种固定尺寸文字策略：

- `.scaleToFit`：单行，必要时缩小字号。
- `.singleLineTailTruncation`：单行，尾部省略。
- `.multiLineTailTruncation`：多行，最后一行尾部省略。
- `.scrolling`：单行溢出时使用 CoreText 完整滚动展示。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">使用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
import JobsSwiftUILabelScrolling

label.byTextDisplayMode(.singleLineTailTruncation)

label.byTextDisplayMode(
    .multiLineTailTruncation,
    maximumNumberOfLines: 3
)

label.byTextDisplayMode(
    .scrolling,
    scrollConfiguration: .continuous(speed: 36)
)
```

也可以直接控制滚动生命周期：

```swift
label
    .byTextScroll(.pingPong())
    .byStartTextScroll()

label.byPauseTextScroll()
label.byResumeTextScroll()
label.byReloadTextScroll()
label.byStopTextScroll()
```

滚动仅在单行内容真实溢出时运行；短文本、多行文本以及开启“减弱动态效果”的默认场景保持 UILabel 原生绘制。溢出判断使用 CoreText 排版推进宽度，防止字形裁切的光学画布扩展只参与绘制，不会把本可完整显示的短文案误判成溢出。CoreText 绘制前会按 UILabel 当前 `traitCollection` 解析动态前景色和阴影色，因此深浅色切换后与同层普通 UILabel 保持一致。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">明暗主题契约 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 页面、列表和弹框的普通承载面使用 `JobsCor.systemBackground` / `JobsCor.secondarySystemBackground`，正文、说明和占位文字使用 `JobsCor.label` / `JobsCor.secondaryLabel` / `JobsCor.placeholderText`，确保白天浅底深字、黑夜深底浅字。
- 品牌色、媒体画布、二维码、相机、视频、手写和马赛克内容保留业务色；颜色写入 `CGColor`、`CALayer` 或自绘上下文时，需要在主题 Trait 变化后重新解析和绘制。
- 验证时从 Demo 全局主题入口分别切换白天和黑夜，检查组件的背景、文字、禁用态、占位态与弹出层对比度。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">Jobs DSL 调用约定 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Pod 内 Jobs 自维护代码统一采用“一镜到底”：同一配置语义的主对象只作为链起点出现一次；子对象通过宿主级 `byXxx` 或配置闭包继续收口。缺少链式入口时，先在低层补齐返回 `Self` 的 DSL，再改调用端。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">1.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

给 UILabel 加上可控制的长文本显示策略。Controller 保存原文本状态、判断溢出并管理滚动，CoreText Layer 负责排版绘制，JobsSwiftTimer 提供位移更新，扩展提供调用入口。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">1.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

读取标签文本与宽度 → 判断是否需要滚动 → 建立 CoreText 绘制层 → 按时间更新位移 → 重载或停止并恢复原文

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">1.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 是否溢出使用 CoreText 的排版推进宽度，不能拿为防裁切而扩展的字形画布宽度判断。
- 连续循环与往返模式有不同停留和回转规则，速度以每秒位移点数表达。
- 富文本和普通文本需要保留来源，停止时恢复标签，不能丢失原始样式。
- 主题变化后重建前要解析动态颜色，CoreText 不会自动跟随 UILabel 更新颜色。
- 遵循减弱动态效果配置，短文本或不需滚动时保持静态并释放计时驱动。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">1.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 Mode/Configuration，再看 Controller 的 rebuild、tick 与文本恢复，最后看 CoreTextScrollLayer。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [Core/JobsLabelScrollConfiguration/JobsLabelScrollConfiguration.swift](<./Core/JobsLabelScrollConfiguration/JobsLabelScrollConfiguration.swift>)
- [Core/JobsLabelScrollController/JobsLabelScrollController.swift](<./Core/JobsLabelScrollController/JobsLabelScrollController.swift>)
- [Core/JobsCoreTextScrollLayer/JobsCoreTextScrollLayer.swift](<./Core/JobsCoreTextScrollLayer/JobsCoreTextScrollLayer.swift>)
- [Core/JobsLabelScrollMode/JobsLabelScrollMode.swift](<./Core/JobsLabelScrollMode/JobsLabelScrollMode.swift>)
- [Core/UILabel+Scrolling/UILabel+Scrolling.swift](<./Core/UILabel+Scrolling/UILabel+Scrolling.swift>)

依赖与编译入口：[JobsSwiftUILabelScrolling.podspec](<./JobsSwiftUILabelScrolling.podspec>)。其中显式依赖声明包括 `JobsSwiftDSL`、`JobsSwiftTimer`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">二、运行合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

滚动控制器与 CoreText 图层继续组合使用；修改文字、字体、bounds 和换行策略后刷新布局。页面结束时停止滚动，避免将实例视为全局常驻对象。运行时更新在主线程，VoiceOver 用户仍需可读的完整文本；宿主可按 Reduce Motion 选择不启动动画。


## <span id="jobs-toc-heading-12" data-jobs-toc="v2">三、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsSwiftUILabelScrolling --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
