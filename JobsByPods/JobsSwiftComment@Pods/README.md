# `JobsSwiftComment`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [能力](#jobs-toc-heading-2)
- [依赖](#jobs-toc-heading-3)
- [目录](#jobs-toc-heading-4)
- [验证](#jobs-toc-heading-5)
- [明暗主题契约](#jobs-toc-heading-6)
- [Jobs DSL 调用约定](#jobs-toc-heading-7)
- [一、架构脉络与关键设计](#jobs-toc-heading-8)
  - [1.1、设计目的与职责划分](#jobs-toc-heading-9)
  - [1.2、运行脉络](#jobs-toc-heading-10)
  - [1.3、关键设计与边界](#jobs-toc-heading-11)
  - [1.4、阅读与重建顺序](#jobs-toc-heading-12)
- [二、运行合同与边界](#jobs-toc-heading-13)
- [三、生产交付与全量门禁](#jobs-toc-heading-14)

</details>
<!-- jobs-toc:end -->

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：85（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**评论与嵌套回复**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsSwiftComment/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

将评论、嵌套回复和加载动作装配为讨论区。

**适用环境**　`JobsSwiftComment 0.0.1` · `iOS 12.0 及以上 · Swift 5.0`　[JobsSwiftComment.podspec](./JobsSwiftComment.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[SnapKit](https://github.com/SnapKit/SnapKit)、[JobsByUIKit](../JobsByUIKit@Pods/官网/index.html)、[JobsSwiftBaseDefines](../JobsSwiftBaseDefines@Pods/官网/index.html)、[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsSwiftComment', :path => 'JobsByPods/JobsSwiftComment@Pods'
```

**调用示例**　将接口数据转为 JobsSwiftCommentModel，用 JobsSwiftCommentConfig 绑定回复、刷新和加载回调，再交给 JobsSwiftCommentView 渲染。

```swift
import JobsSwiftComment

let item = JobsSwiftCommentModel(messageID: "m-1",
                                 nickname: "小林",
                                 replyID: "",
                                 publishTime: "09:30",
                                 content: "收到，谢谢。")
let comments = JobsSwiftCommentView(config: nil).byComments([item])
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsSwiftComment"]
  P --> A["JobsSwiftCommentModel"]
  A --> B["组装回复层级"]
  P -.-> D["SnapKit · JobsByUIKit 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["评论数据"] --> B["JobsSwiftCommentModel"] --> C["组装回复层级"] --> D["列表渲染"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsSwiftComment.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsSwiftComment.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsSwiftComment@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。评论字段会去除首尾空白，空回复人名按缺失处理，编辑子评论副本不影响原文。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「组装回复层级 → 列表渲染」。** |
<!-- /component-guide -->

# <span id="前言">JobsSwiftComment</span>

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

Swift 本地 Pod，用于在 Swift 侧承接 OC `JobsOCComment` 的评论列表能力。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsSwiftCommentMode` 提供网易、今日头条、自定义三种回复展示模式。
- `JobsSwiftCommentModel` 承载一级评论、多级回复、设备和位置等展示数据。
- `JobsSwiftCommentConfig` 管理展示模式、回复入口、刷新加载和点击回调。
- `JobsSwiftCommentView` 内置评论渲染、更多回复展开、下拉刷新和上拉加载更多。
- 按钮创建、配置和事件统一使用 `JobsByUIKit` / `JobsSwiftDSL`。
- 视图布局和动态缩进约束统一由 `SnapKit` 管理。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `SnapKit`（组件布局和动态约束更新）。
- `JobsByUIKit`（按钮工厂和 UIKit 扩展）。
- `JobsSwiftDSL`（视图、控件和按钮链式 API）。
- `JobsSwiftBaseDefines`（使用 `JobsCor`、`JobsFont` 和 `UIColor(r:g:b:a:)`）。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">目录 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `Core/JobsSwiftCommentMode`：评论展示模式。
- `Core/JobsSwiftCommentModel`：评论数据模型。
- `Core/JobsSwiftCommentConfig`：组件配置和回调。
- `Core/JobsSwiftCommentCell`：内部评论 Cell。
- `Core/JobsSwiftCommentView`：公开评论列表视图。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
pod lib lint JobsSwiftComment.podspec --allow-warnings --verbose
```

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">明暗主题契约 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 页面、列表和弹框的普通承载面使用 `JobsCor.systemBackground` / `JobsCor.secondarySystemBackground`，正文、说明和占位文字使用 `JobsCor.label` / `JobsCor.secondaryLabel` / `JobsCor.placeholderText`，确保白天浅底深字、黑夜深底浅字。
- 品牌色、媒体画布、二维码、相机、视频、手写和马赛克内容保留业务色；颜色写入 `CGColor`、`CALayer` 或自绘上下文时，需要在主题 Trait 变化后重新解析和绘制。
- 验证时从 Demo 全局主题入口分别切换白天和黑夜，检查组件的背景、文字、禁用态、占位态与弹出层对比度。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">Jobs DSL 调用约定 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Pod 内 Jobs 自维护代码统一采用“一镜到底”：同一配置语义的主对象只作为链起点出现一次；子对象通过宿主级 `byXxx` 或配置闭包继续收口。缺少链式入口时，先在低层补齐返回 `Self` 的 DSL，再改调用端。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">1.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

由评论模型、模式配置、Cell 和外层视图组成评论展示组件。模型表达主评论及回复关系，配置决定不同平台风格与可见信息，视图组织展示并回调用户动作。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">1.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

提供评论数据和模式 → 展示主评论及可见回复 → 用户选择、回复或刷新 → 宿主处理业务 → 更新数据

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">1.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 数据层级和屏幕上展开的回复数量是不同概念，“更多回复”不等于模型中没有其余内容。
- 选择评论、请求回复、刷新与加载更多需要区分，避免一次点击触发多次业务动作。
- 组件不包含真实评论提交接口或分页后端，网络结果由宿主更新。
- Model 是值类型，业务修改数据后需按视图接口重载，不能假设已展示 Cell 自动观察所有结构体变化。

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">1.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 Model、Mode 和 Config，再看 View 的层级展开、回调与 Cell 的内容渲染。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [Core/JobsSwiftCommentConfig/JobsSwiftCommentConfig.swift](<./Core/JobsSwiftCommentConfig/JobsSwiftCommentConfig.swift>)
- [Core/JobsSwiftCommentModel/JobsSwiftCommentModel.swift](<./Core/JobsSwiftCommentModel/JobsSwiftCommentModel.swift>)
- [Core/JobsSwiftCommentView/JobsSwiftCommentView.swift](<./Core/JobsSwiftCommentView/JobsSwiftCommentView.swift>)
- [Core/JobsSwiftCommentCell/JobsSwiftCommentCell.swift](<./Core/JobsSwiftCommentCell/JobsSwiftCommentCell.swift>)
- [Core/JobsSwiftCommentMode/JobsSwiftCommentMode.swift](<./Core/JobsSwiftCommentMode/JobsSwiftCommentMode.swift>)

依赖与编译入口：[JobsSwiftComment.podspec](<./JobsSwiftComment.podspec>)。其中显式依赖声明包括 `SnapKit`、`JobsByUIKit`、`JobsSwiftBaseDefines`、`JobsSwiftDSL`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">二、运行合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

评论展开使用迭代帧遍历，不依赖递归调用栈。`maxReplyDepth` 默认 32（允许 0～128），`maxRenderedRows` 默认 1000（允许 1～10000）；超出预算截断渲染并设置 `isRenderTruncated`，不修改原 comments。展开更多仍遵守总预算；服务端分页应配合预算，避免一次下发无限树。

`reloadWithComments` 表示整页替换，结束下拉、清除 loadMore/noMore 状态并移除已不存在根节点的展开状态；`appendComments` 用于追加页，宿主随后调用 `endLoadMore(noMoreData:)`。空列表自动显示 JobsEmptyAuto，点击复用 pullRefreshBlock；失败仍应结束刷新并保留重试入口。所有 UI 数据交付在主线程。


## <span id="jobs-toc-heading-14" data-jobs-toc="v2">三、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsSwiftComment --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
