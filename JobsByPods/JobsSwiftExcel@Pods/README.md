# <span id="前言">`JobsSwiftExcel`</span>

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [定位](#jobs-toc-heading-2)
- [使用](#jobs-toc-heading-3)
- [一、架构脉络与关键设计](#jobs-toc-heading-4)
  - [1.1、设计目的与职责划分](#jobs-toc-heading-5)
  - [1.2、运行脉络](#jobs-toc-heading-6)
  - [1.3、关键设计与边界](#jobs-toc-heading-7)
  - [1.4、阅读与重建顺序](#jobs-toc-heading-8)
- [二、使用合同与边界](#jobs-toc-heading-9)
- [三、生产交付与全量门禁](#jobs-toc-heading-10)

</details>
<!-- jobs-toc:end -->

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：95（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**双向滚动表格**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsSwiftExcel/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

用双向滚动的表格视图展示多列结构化数据。

**适用环境**　`JobsSwiftExcel 1.0.0` · `iOS 12.0 及以上 · Swift 5.0`　[JobsSwiftExcel.podspec](./JobsSwiftExcel.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsByUIKit](../JobsByUIKit@Pods/官网/index.html)、[JobsSwiftBaseDefines](../JobsSwiftBaseDefines@Pods/官网/index.html)、[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)、[JobsSwiftUILabelScrolling](../JobsSwiftUILabelScrolling@Pods/官网/index.html)、[SnapKit](https://github.com/SnapKit/SnapKit)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsSwiftExcel', :path => 'JobsByPods/JobsSwiftExcel@Pods'
```

**调用示例**　excelView 是已加入页面的 JobsSwiftExcelView。冻结列从 0 开始计数，传 nil 取消冻结。

```swift
import JobsSwiftExcel

let city = JobsSwiftExcelColumn(title: "城市",
                                width: 104)
let row = JobsSwiftExcelRow(cells: [JobsSwiftExcelCell(text: "深圳")])
excelView.configure(columns: [city],
                    rows: [row],
                    freezeThroughColumn: 0)
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsSwiftExcel"]
  P --> A["JobsSwiftExcelView"]
  A --> B["布局表头与冻结列"]
  P -.-> D["JobsByUIKit · JobsSwiftBaseDefines 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["列定义与行数据"] --> B["JobsSwiftExcelView"] --> C["布局表头与冻结列"] --> D["双向滚动表格"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsSwiftExcel.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsSwiftExcel.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsSwiftExcel@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 3 项，失败 0，跳过 0。表格行保留空单元格与 Unicode 文本的顺序，编辑副本不影响原行，冻结列紧贴滚动边界。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「布局表头与冻结列 → 双向滚动表格」。** |
<!-- /component-guide -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`JobsSwiftExcel` 是通用 Excel 风格 UI 组件，不负责 `.xlsx` 文件解析。它可以放进普通 View、`UITableViewCell` 或 `UICollectionViewCell`。

- 所有单元格宽高固定。
- 启用冻结列后，横向滚动在内容边缘停止，冻结列和滚动列的边界始终相接。
- `freezeThroughColumn = N` 时冻结第 `0...N` 列；传 `nil` 不冻结。
- 未冻结列由内部 `UIScrollView` 横向滚动。传入 `freezeThroughRow: N` 时固定表头和第 `0...N` 条数据行，在有限高度中由内部滚动容器展示其余行。原配置方法及传入 `nil` 时由外层列表负责纵向滚动。
- 每个表头和数据格都能独立使用 `JobsLabelTextDisplayMode` 的四种文字策略。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">使用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
import JobsSwiftExcel
import JobsSwiftUILabelScrolling

let columns = [
    JobsSwiftExcelColumn(title: "城市", width: 104),
    JobsSwiftExcelColumn(title: "说明", width: 180)
]
let rows = [
    JobsSwiftExcelRow(cells: [
        JobsSwiftExcelCell(text: "深圳"),
        JobsSwiftExcelCell(
            text: "固定格内完整滚动展示的长文案",
            textDisplayMode: .scrolling
        )
    ])
]

excelView.configure(
    columns: columns,
    rows: rows,
    freezeThroughColumn: 0,
    freezeThroughRow: 0
)
```

`requiredHeight` 和 intrinsic content size 由固定表头高、行高与行数共同决定。调用方可以读取或同步 `horizontalContentOffset`，也可调用 `setVerticalContentOffset(_:animated:)` 同步启用冻结行的内部纵向偏移。有限高度中为未冻结数据保留空间。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-5" data-jobs-toc="v2">1.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

以 Column、Row、Cell、Style 描述表格，ExcelView 生成表头、冻结区和横向滚动区，CellContext 把点击转换成明确的行列上下文，长文字策略交给 UILabelScrolling。

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">1.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

提供列行模型 → 划分冻结与滚动区域 → 生成单元并计算高度 → 横向滚动 → 按坐标回调点击

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">1.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 冻结参数 nil 表示不冻结，N 表示冻结第 0 到 N 列，不能沿用 OC 的 NSNotFound 表达。
- 组件负责横向滚动。只有启用冻结行才由组件承担表格内部的纵向滚动。
- requiredHeight 与固有高度由表头、行高和行数决定；无效列宽会采用样式默认值。
- 表头与每个数据格可分别设置文字显示方式，复建不能只给整张表一个统一裁剪规则。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">1.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 Column/Row/Cell，再看 ExcelView 的冻结分区、高度和偏移同步，最后看 CellContext。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [Core/JobsSwiftExcelView/JobsSwiftExcelView.swift](<./Core/JobsSwiftExcelView/JobsSwiftExcelView.swift>)
- [Core/JobsSwiftExcelCell/JobsSwiftExcelCell.swift](<./Core/JobsSwiftExcelCell/JobsSwiftExcelCell.swift>)
- [Core/JobsSwiftExcelCellContext/JobsSwiftExcelCellContext.swift](<./Core/JobsSwiftExcelCellContext/JobsSwiftExcelCellContext.swift>)
- [Core/JobsSwiftExcelColumn/JobsSwiftExcelColumn.swift](<./Core/JobsSwiftExcelColumn/JobsSwiftExcelColumn.swift>)
- [Core/JobsSwiftExcelRow/JobsSwiftExcelRow.swift](<./Core/JobsSwiftExcelRow/JobsSwiftExcelRow.swift>)

依赖与编译入口：[JobsSwiftExcel.podspec](<./JobsSwiftExcel.podspec>)。其中显式依赖声明包括 `JobsByUIKit`、`JobsSwiftBaseDefines`、`JobsSwiftDSL`、`JobsSwiftUILabelScrolling`、`SnapKit`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">二、使用合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- View 配置、重载、偏移读写与布局属于 MainActor；业务后台计算完成后在主线程提交模型快照。
- 负冻结索引表示不冻结；超过列数或 `Int.max` 先限到最后一列，再计算冻结数量，不发生整数加法溢出。
- 行高、表头高和默认宽度的有限值钳制到 `1...100000`，非有限值采用默认样式；列宽非有限或非正时采用默认宽度，过大时限制到 100000。网格线宽限制在 `0...100`，非有限偏移忽略。
- 当前使用完整单元格视图构建，适合嵌入式小表格。大行列数据应先测量首屏耗时、内存与滚动帧率，再选择宿主分页或独立虚拟化方案；本模块不承诺任意数据规模。


## <span id="jobs-toc-heading-10" data-jobs-toc="v2">三、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsSwiftExcel --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
