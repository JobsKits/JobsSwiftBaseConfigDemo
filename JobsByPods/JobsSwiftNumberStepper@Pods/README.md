# `JobsSwiftNumberStepper`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [定位](#jobs-toc-heading-2)
- [目录](#jobs-toc-heading-3)
- [公开能力](#jobs-toc-heading-4)
- [依赖与边界](#jobs-toc-heading-5)
- [验证](#jobs-toc-heading-6)
- [一、架构脉络与关键设计](#jobs-toc-heading-7)
  - [1.1、设计目的与职责划分](#jobs-toc-heading-8)
  - [1.2、运行脉络](#jobs-toc-heading-9)
  - [1.3、关键设计与边界](#jobs-toc-heading-10)
  - [1.4、阅读与重建顺序](#jobs-toc-heading-11)
- [二、运行合同与边界](#jobs-toc-heading-12)
- [三、生产交付与全量门禁](#jobs-toc-heading-13)

</details>
<!-- jobs-toc:end -->

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：84（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**整数步进控件**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsSwiftNumberStepper/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

组合减号、整数输入和加号，统一处理数值边界。

**适用环境**　`JobsSwiftNumberStepper 1.0.0` · `iOS 12.0 及以上 · Swift 5.0`　[JobsSwiftNumberStepper.podspec](./JobsSwiftNumberStepper.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsByUIKit](../JobsByUIKit@Pods/官网/index.html)、[JobsSwiftBaseDefines](../JobsSwiftBaseDefines@Pods/官网/index.html)、[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)、[SnapKit](https://github.com/SnapKit/SnapKit)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsSwiftNumberStepper', :path => 'JobsByPods/JobsSwiftNumberStepper@Pods'
```

**调用示例**　用 configure 或 setBounds 配置 JobsSwiftNumberStepper。监听 valueChanged 读取 value，移除上下限后可继续使用原控件。

```swift
import JobsSwiftNumberStepper

let stepper = JobsSwiftNumberStepper().configure(value: 2,
                                                 minimumValue: 1,
                                                 maximumValue: 8)
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsSwiftNumberStepper"]
  P --> A["JobsSwiftNumberStepper"]
  A --> B["处理加减与手动输入"]
  P -.-> D["JobsByUIKit · JobsSwiftBaseDefines 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["数量与取值边界"] --> B["JobsSwiftNumberStepper"] --> C["处理加减与手动输入"] --> D["通知数值变化"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 90/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsSwiftNumberStepper.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsSwiftNumberStepper.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsByPods/JobsSwiftNumberStepper@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。数值步进控件会修正颠倒的上下限和无效步长，移除边界后允许取值超出原范围。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「处理加减与手动输入 → 通知数值变化」。** |
<!-- /component-guide -->

# <span id="前言">JobsSwiftNumberStepper</span>

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`JobsSwiftNumberStepper` 是可复用的整数步进输入组件，组合“减号按钮 + 整数输入框 + 加号按钮”。上下限均为可选；设置边界后，到达对应边界的按钮会自动置灰并禁止点击。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">目录 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsSwiftNumberStepper@Pods/
├── Core/
│   └── JobsSwiftNumberStepper/
│       └── JobsSwiftNumberStepper.swift
├── JobsSwiftNumberStepper.podspec
└── README.md
```

当前没有资源，不创建空 `Resource`。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">公开能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `value`：当前整数值。
- `minimumValue` / `maximumValue`：只读的可选边界，通过 `configure` 或 `setBounds` 更新。
- `stepValue`：每次加减的步长，非正数自动按 `1` 处理。
- `decreaseButton` / `textField` / `increaseButton`：对外只读，允许按页面需要追加样式。
- `UIControl.Event.valueChanged`：按钮或输入框成功修改数值时发送。
- 手动输入仅接受合法整数；设置边界后，越界输入会被拒绝。
- 最小值大于最大值时按升序自动归一化，避免产生不可达区间。

```swift
import JobsSwiftNumberStepper

let stepper = JobsSwiftNumberStepper()
    .configure(value: 4, minimumValue: 4, maximumValue: 8)

stepper.onJobsChange { (stepper: JobsSwiftNumberStepper) in
    print(stepper.value)
}
```

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">依赖与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 直接依赖 `JobsByUIKit`、`JobsSwiftBaseDefines`、`JobsSwiftDSL` 和 `SnapKit`。
- 未设置某一侧边界时，该方向只受 `Int` 可表示范围约束。
- 允许负数时使用整数标点键盘；下限为非负数时自动使用数字键盘。
- 组件负责边界和输入合法性，业务侧只消费最终 `value`。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c JobsSwiftNumberStepper.podspec
pod install --no-repo-update
xcodebuild -workspace JobsSwiftBaseConfigDemo.xcworkspace -scheme JobsSwiftNumberStepper -sdk iphonesimulator -destination 'generic/platform=iOS Simulator' build
```

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">1.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

将减号、整数输入框与加号收口为 UIControl，以当前整数值、可选上下界与步长作为共同状态。按钮和键盘输入最终进入同一收敛、渲染和事件路径。

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">1.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

点击加减或输入 → 校验整数 → 约束到有效范围 → 更新文字与可用状态 → 按策略发送事件

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">1.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 上下界可分别为 nil，省略表示该侧没有业务边界，但仍受 Int 范围约束。
- 程序调用 setValue 默认不发送事件，需要通知时显式开启，避免双向回写造成循环。
- 允许负数时键盘与临时输入状态不同于非负整数，编辑中的负号不能直接当最终有效值。
- 到达边界后加减按钮状态必须同步，溢出不能以普通加减后再裁剪来掩盖。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">1.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 configure、setBounds 和 setValue，再看 bounded、输入校验与结束编辑收敛。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [Core/JobsSwiftNumberStepper/JobsSwiftNumberStepper.swift](<./Core/JobsSwiftNumberStepper/JobsSwiftNumberStepper.swift>)

依赖与编译入口：[JobsSwiftNumberStepper.podspec](<./JobsSwiftNumberStepper.podspec>)。其中显式依赖声明包括 `JobsByUIKit`、`JobsSwiftBaseDefines`、`JobsSwiftDSL`、`SnapKit`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">二、运行合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

保留 optional 上下界和显式事件策略，业务在主线程配置。回归 Int.min/Int.max、反向上下界、仅负号的编辑中状态、粘贴非法字符和发送/不发送事件。程序回填默认不发事件，双向绑定调用方不要再次形成输入循环。


## <span id="jobs-toc-heading-13" data-jobs-toc="v2">三、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsSwiftNumberStepper --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
