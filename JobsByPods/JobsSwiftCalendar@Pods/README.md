# `JobsSwiftCalendar`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、用途](#jobs-toc-heading-2)
- [二、目录结构](#jobs-toc-heading-3)
- [三、公开能力](#jobs-toc-heading-4)
  - [3.1、引用方式](#jobs-toc-heading-5)
  - [3.2、创建入口](#jobs-toc-heading-6)
  - [3.3、稳定性 API](#jobs-toc-heading-7)
- [四、验证方式](#jobs-toc-heading-8)
- [五、风险说明](#jobs-toc-heading-9)
- [Jobs DSL 调用约定](#jobs-toc-heading-10)
- [六、架构脉络与关键设计](#jobs-toc-heading-11)
  - [6.1、设计目的与职责划分](#jobs-toc-heading-12)
  - [6.2、运行脉络](#jobs-toc-heading-13)
  - [6.3、关键设计与边界](#jobs-toc-heading-14)
  - [6.4、阅读与重建顺序](#jobs-toc-heading-15)
- [七、运行合同与边界](#jobs-toc-heading-16)
- [八、生产交付与全量门禁](#jobs-toc-heading-17)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：103（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**月历与周历**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsSwiftCalendar/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

提供可切换月历与周历的日期选择视图。

**适用环境**　`JobsSwiftCalendar 0.0.1` · `iOS 12.0 及以上 · Swift 5.0`　[JobsSwiftCalendar.podspec](./JobsSwiftCalendar.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsSwiftBaseDefines](../JobsSwiftBaseDefines@Pods/官网/index.html)、[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsSwiftCalendar', :path => 'JobsByPods/JobsSwiftCalendar@Pods'
```

**调用示例**　本例的 Date.now 需要 iOS 15，低版本可传入已有的 Date 实例。容器尺寸变化后按需调用 jobsReloadDataSafely。

```swift
import Foundation
import JobsSwiftCalendar

let calendar = JobsSwiftCalendar()
let today = Date.now
calendar.setCurrentPage(today,
                        animated: false)
calendar.selectDate(today)
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsSwiftCalendar"]
  P --> A["JobsSwiftCalendar"]
  A --> B["切换至对应月份"]
  P -.-> D["JobsSwiftBaseDefines · JobsSwiftDSL"]
```

**关键流程图**

```mermaid
flowchart LR
  A["目标日期"] --> B["JobsSwiftCalendar"] --> C["切换至对应月份"] --> D["选中日期"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsSwiftCalendar.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsSwiftCalendar.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsSwiftCalendar@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。同一天不会被重复选中，月视图与周视图的高度差为五行日期。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「切换至对应月份 → 选中日期」。** |
<!-- /component-guide -->

`JobsSwiftCalendar` 是 Swift 侧对齐 `JobsOCCalendar` 的独立日历控件。它不包裹第三方日历视图，内部负责年月标题、星期栏、日期格、选中态、翻页、日期范围、节假日副标题和安全刷新。

本 Pod 直接依赖 `JobsSwiftBaseDefines` 和 `JobsSwiftDSL`；系统字体统一走 `JobsFont`，Jobs 自维护的 UIKit 属性和装配统一走 `byXxx` 链式入口。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、用途 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- Demo、业务页、组件页需要稳定月历视图，并希望规避约束变化或异步刷新导致的错位。
- 业务层通过 `JobsSwiftCalendarDataSource`、`JobsSwiftCalendarDelegate` 和 `JobsSwiftCalendarAppearance` 配置标题、副标题、日期范围、选中态和外观。
- Swift 侧需要和 OC 侧 `JobsOCCalendar` 保持同一套 Jobs 自研日历能力。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsSwiftCalendar@Pods
├── JobsSwiftCalendar.podspec
├── LICENSE
├── README.md
└── Core
    ├── JobsSwiftCalendar
    │   └── JobsSwiftCalendar.swift
    ├── JobsSwiftCalendarDefines
    │   └── JobsSwiftCalendarDefines.swift
    ├── JobsSwiftCalendarAppearance
    │   └── JobsSwiftCalendarAppearance.swift
    └── JobsSwiftCalendarDayCell
        └── JobsSwiftCalendarDayCell.swift
```

`Core` 只放公开 Swift 代码；当前暂无资源。后续图片、bundle、声音、json、`*.xcprivacy` 等非代码资源统一放到根级 `Resource`。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、公开能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-5" data-jobs-toc="v2">3.1、引用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
import JobsSwiftCalendar
```

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">3.2、创建入口 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
let calendar = JobsSwiftCalendar()
calendar.dataSource = self
calendar.delegate = self
calendar.allowsMultipleSelection = true
```

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">3.3、稳定性 API <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| API | 说明 |
| --- | --- |
| `jobsAutomaticallyInvalidateLayoutOnBoundsChange` | bounds 变化时自动刷新内部布局 |
| `jobsReloadDataAfterBoundsChange` | bounds 变化后在下一轮主线程防抖 reload |
| `jobsInvalidateCalendarLayout()` | 手动触发内部布局刷新 |
| `jobsReloadDataSafely()` | 主线程安全刷新日历 |
| `setCurrentPage(_:animated:)` | 切换当前月份 |
| `selectDate(_:)` / `deselectDate(_:)` | 主动选中或取消日期 |
| `JobsSwiftCalendarDayCell.byDate(_:)` / `byMonthPosition(_:)` | 在同一 Cell 链中配置日期与月份位置 |
| `JobsSwiftCalendarDayCell.jobsConfigure(...) -> Self` | 完成日期 Cell 配置后继续返回当前具体对象 |

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">四、验证方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
pod install --no-repo-update
xcodebuild -workspace JobsSwiftBaseConfigDemo.xcworkspace -scheme JobsSwiftBaseConfigDemo -configuration Debug -sdk iphonesimulator -destination 'generic/platform=iOS Simulator' build
```

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">五、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前主打月历稳定渲染、翻页、选择、范围限制和基础外观；复杂农历、跨时区业务规则、深度自定义 cell 可继续沿 Jobs API 扩展。
- 如果业务页设置超过父视图宽度的固定约束，控件会尽量稳定内部布局，但正确做法仍是限制在 safe area / 父视图宽度内。

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">Jobs DSL 调用约定 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Pod 内 Jobs 自维护代码统一采用“一镜到底”：同一配置语义的主对象只作为链起点出现一次；子对象通过宿主级 `byXxx` 或配置闭包继续收口。缺少链式入口时，先在低层补齐返回 `Self` 的 DSL，再改调用端。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">六、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">6.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

把日历日期组织、日期 Cell、样式和公共定义分开。容器根据 Calendar、当前页和显示范围生成日期，样式对象统一外观，数据与事件入口连接宿主。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">6.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

确定当前月份或周 → 生成日期单元 → 应用选择与样式 → 用户切页或选择 → 更新日期与布局

### <span id="jobs-toc-heading-14" data-jobs-toc="v2">6.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前页、今天与选中日期是不同状态，切换月份不应自动把页首当作用户选择。
- 日期比较需按日历与日粒度处理，不能单纯比较时间戳是否相等。
- 占位日期、可选范围和多选策略分别影响显示和交互，重建先确定这些规则。
- bounds 变化会触发布局失效与安全重载，宿主仍应将控件限制在实际可用宽度内。

### <span id="jobs-toc-heading-15" data-jobs-toc="v2">6.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 Defines 与容器公开接口，再看日期生成、选择判定和高度通知，最后看 Appearance/DayCell。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [Core/JobsSwiftCalendar/JobsSwiftCalendar.swift](<./Core/JobsSwiftCalendar/JobsSwiftCalendar.swift>)
- [Core/JobsSwiftCalendarAppearance/JobsSwiftCalendarAppearance.swift](<./Core/JobsSwiftCalendarAppearance/JobsSwiftCalendarAppearance.swift>)
- [Core/JobsSwiftCalendarDayCell/JobsSwiftCalendarDayCell.swift](<./Core/JobsSwiftCalendarDayCell/JobsSwiftCalendarDayCell.swift>)
- [Core/JobsSwiftCalendarDefines/JobsSwiftCalendarDefines.swift](<./Core/JobsSwiftCalendarDefines/JobsSwiftCalendarDefines.swift>)

依赖与编译入口：[JobsSwiftCalendar.podspec](<./JobsSwiftCalendar.podspec>)。其中显式依赖声明包括 `JobsSwiftBaseDefines`、`JobsSwiftDSL`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">七、运行合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

month 以所在月份第一天为锚点，week 以 `gregorian.firstWeekday` 指定的周首为锚点；week 翻页按一周推进，跨月日期仍为本周可选日期，不受月份占位策略禁用。切换 scope 优先围绕最后选中日期，否则使用当前页。

设置 timeZone、locale、firstWeekday 后显式 reloadData；日期范围和选择以同一 Calendar 的 startOfDay 判断。日期回归应包含跨月、跨年、闰日及夏令时，不以固定 24 小时时长推算下一天。布局和数据源回调仍由主线程执行。


## <span id="jobs-toc-heading-17" data-jobs-toc="v2">八、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsSwiftCalendar --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
