# JobsListCellSwipeActions

## 🔥 <span id="前言">前言</span>

> 当前总行数：46（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**单元格侧滑操作**　[组件官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

为可复用单元格配置侧滑操作。

**适用环境**　`JobsListCellSwipeActions 0.0.1` · `iOS 15.0 及以上 · Swift 5.0`　[JobsListCellSwipeActions.podspec](./JobsListCellSwipeActions.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　清单未列出额外的包依赖。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsListCellSwipeActions', :path => 'JobsByPods/JobsListCellSwipeActions@Pods'
```

**调用示例**　cell 可为表格或集合单元格。removeItem 是删除闭包，把行内容放进 swipe.foreground，复用前调用 swipe.close(animated: false)。

```swift
import UIKit
import JobsListCellSwipeActions

let action = JobsListCellSwipeAction.delete(title: "删除",
                                            perform: removeItem)
let swipe = JobsListCellSwipeView().byActions([action],
                                              identifierPrefix: "message")
cell.jobsInstallSwipeView(swipe)
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsListCellSwipeActions"]
  P --> A["JobsListCellSwipeView"]
  A --> B["侧滑露出按钮"]
```

**关键流程图**

```mermaid
flowchart LR
  A["可复用单元格"] --> B["JobsListCellSwipeView"] --> C["侧滑露出按钮"] --> D["执行删除回调"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 70/100**　按当前包及宿主的静态接入证据计分。测试声明数量只反映可见的测试入口，运行结果须单独验证。

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsListCellSwipeActions.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsListCellSwipeActions.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsByPods/JobsListCellSwipeActions@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 测试证据 | 5 / 30 | 在 Tests/ 识别 1 个测试声明，每项 5 分，上限 20 分。 **声明不足 4 项。缺少本次运行与设备验证记录，预留 10 分。** |
<!-- /component-guide -->

Use `JobsListCellSwipeView` to add swipe actions to table or collection view cells.

## 一、<span id="swipe-actions">Installation and cell reuse</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

Pass a `JobsListCellSwipeView` to `UITableViewCell.jobsInstallSwipeView` or
`UICollectionViewCell.jobsInstallSwipeView`. Place row content in its
`foreground`. Configure actions through `byActions` and close the previous
row through the `onOpen` callback. Pass an empty action array to disable
swiping during editing or for individual rows. Call `close(animated: false)`
during cell reuse.

## 二、<span id="buttons">Action buttons</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`JobsListCellSwipeAction.delete` shows a white trash icon on red and retains
the supplied accessibility name. Custom actions can display text and an
optional symbol. The action strip scrolls when its contents exceed its width.

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
