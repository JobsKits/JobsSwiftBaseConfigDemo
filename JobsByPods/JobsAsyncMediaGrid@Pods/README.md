# JobsAsyncMediaGrid · Swift

## 🔥 <span id="前言">前言</span>

> 当前总行数：44（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**异步媒体九宫格**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsAsyncMediaGrid/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

让可编辑九宫格在后台准备媒体缩略图。

**适用环境**　`JobsAsyncMediaGrid 0.1.0` · `iOS 15.6 及以上 · Swift 5.0`　[JobsAsyncMediaGrid.podspec](./JobsAsyncMediaGrid.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsMediaGrid](../JobsMediaGrid@Pods/官网/index.html)、[JobsAsyncUIKit](../JobsAsyncUIKit@Pods/官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsAsyncMediaGrid', :path => 'JobsByPods/JobsAsyncMediaGrid@Pods'
```

**调用示例**　在控制器中使用，imageData 是已读取的图片 Data。将 grid 加入页面并设置宽度，编辑时沿用同一组条目标识。

```swift
import JobsMediaGrid
import JobsAsyncMediaGrid

let grid = JobsAsyncMediaGridView().byPresenter(self)
    .byEditing(true)
    .byItems([JobsMediaGridItem(kind: .image(imageData))])
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsAsyncMediaGrid"]
  P --> A["JobsAsyncMediaGridView"]
  A --> B["后台准备缩略图"]
  P -.-> D["JobsMediaGrid · JobsAsyncUIKit"]
```

**关键流程图**

```mermaid
flowchart LR
  A["媒体条目"] --> B["JobsAsyncMediaGridView"] --> C["后台准备缩略图"] --> D["三列编辑视图"]
```

**数据库与版本**　沿用 JobsMediaGrid 的临时视频文件管理，静态缩略图交由异步视图渲染，不独立建业务库。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsAsyncMediaGrid.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsAsyncMediaGrid.podspec 可查。Podspec 指定的 ../../LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsAsyncMediaGrid@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 1 项，失败 0，跳过 0。缩略图使用异步渲染视图，单项网格在给定宽度下的高度符合预期。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「后台准备缩略图 → 三列编辑视图」。** |
<!-- /component-guide -->

JobsAsyncMediaGrid 在 [JobsMediaGrid](../JobsMediaGrid@Pods/README.md) 的可编辑九宫格上使用 [JobsAsyncUIKit](../JobsAsyncUIKit@Pods/README.md) 准备格子缩略图。保持相同媒体模型、三列布局、相机相册面板、长按阅览、编辑晃动与尾位加号。静态照片、动图首帧和视频海报可以经异步渲染宿主在后台准备。

## 一、<span id="usage">网格接入与依赖</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
import JobsAsyncMediaGrid
import JobsMediaGrid

private lazy var grid = JobsAsyncMediaGridView()
    .byPresenter(self)
    .byEditing(true)
    .byItems(initialItems)
```

最低 iOS 15.6。Pod 配置使用本地路径和 `:testspecs => ['Stability']`，稳定性用例覆盖缩略图使用异步渲染宿主以及编辑网格状态。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
