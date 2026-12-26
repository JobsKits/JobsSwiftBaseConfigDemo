# JobsMediaGrid · Swift

## 🔥 <span id="前言">前言</span>

> 当前总行数：52（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**媒体九宫格**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsMediaGrid/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

编辑照片、动图与视频组成的三列九宫格。

**适用环境**　`JobsMediaGrid 0.1.0` · `iOS 15.6 及以上 · Swift 5.0`　[JobsMediaGrid.podspec](./JobsMediaGrid.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsPhotoSourceSheet](../JobsPhotoSourceSheet@Pods/官网/index.html)、[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)、[SDWebImage](https://github.com/SDWebImage/SDWebImage)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsMediaGrid', :path => 'JobsByPods/JobsMediaGrid@Pods'
```

**调用示例**　在控制器中创建空白编辑网格。将网格加入视图并按 height(for:) 设置高度，数据变化后由宿主持久化。

```swift
import JobsMediaGrid

let grid = JobsMediaGridView().byPresenter(self)
    .byEditing(true)
    .byOnItemsChange { items in
        print(items.count)
    }
    .byItems([])
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsMediaGrid"]
  P --> A["JobsMediaGridView"]
  A --> B["增删与预览"]
  P -.-> D["JobsPhotoSourceSheet · JobsSwiftDSL 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["照片与视频模型"] --> B["JobsMediaGridView"] --> C["增删与预览"] --> D["byOnItemsChange 回写"]
```

**数据库与版本**　从选择器导入的视频可复制到临时目录，组件拥有的副本在媒体项释放时清理，不独立建业务库。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsMediaGrid.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsMediaGrid.podspec 可查。Podspec 指定的 ../../LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsMediaGrid@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 4 项，失败 0，跳过 0。网格最多容纳九项，删除后剩余项目依次补位，新增项目排在末尾。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「增删与预览 → byOnItemsChange 回写」。** |
<!-- /component-guide -->

JobsMediaGrid 提供使用 UIKit 的媒体九宫格和统一的全屏浏览器。最低 iOS 15.6。

## 一、<span id="usage">网格配置与布局</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
import JobsMediaGrid

private lazy var grid = JobsMediaGridView()
    .byPresenter(self)
    .byEditing(true)
    .byAccessibilityPrefix("profile.media")
    .byOnItemsChange { [weak self] in
        self?.save($0)
    }
    .byItems(initialItems)
```

使用 Auto Layout 时约束左右位置与宽度。网格按三列方格自然定高。手工布局时调用 `height(for:)`。只读的空网格高度为零，编辑时从第一格显示描边的添加入口。添加格始终紧跟最后一个资源，满九格后隐藏。删除后其余资源按原顺序向前补齐，保留已加载的缩略图。两种模式下长按已有资源格都触发一次强触感反馈。编辑时长按资源格触发节奏错开的左右轻晃。拖到另一格可换位，拖到底部带垃圾桶的红色区域可删除。原格抬手可进入阅览。结束、取消拖动或退出编辑模式时停止晃动。系统开启「减少动态效果」时关闭晃动和补位动画。

## 二、<span id="actions">资源选择、预览与测试</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

点击编辑状态的加号，通过 [JobsPhotoSourceSheet](../JobsPhotoSourceSheet@Pods/README.md) 打开全宽面板，依次显示「📷 拍摄」「从手机相册选择」「取消」。拍摄支持照片或视频。相册支持图像及视频多选、保留选择顺序。相机依赖宿主提供 `NSCameraUsageDescription` 和录制视频所需的 `NSMicrophoneUsageDescription`。外部编辑流程可通过 `byOnAddRequested` 接管选择并使用 `byAddingItems` 更新网格。

`JobsMediaGridItem` 支持静态图像数据、动图原始数据、视频 URL 和延迟资源。缩略图展示动图的第一帧，全屏查看时播放动图。只读模式点按或长按资源后全屏查看，横滑翻页、双指捏合图片缩放、上下拖退出。视频默认静音，右上角可以切换声音。通过 `byPreviewLoader` 可以接入授权加载，`setThumbnail(_:for:)` 接入独立的缩略图加载流程。应用可用 `takingOwnershipOfVideo(at:id:)` 把可删除的临时视频交由资源管理，资源释放后自动删除文件。将选中的视频持久化前应复制到应用自己的持久目录。

Pod 配置使用本地路径和 `:testspecs => ['Stability']`。长按使用 `JobsSwiftDSL` 的 `UILongPressGestureRecognizer.byConfig`。稳定性用例覆盖九格上限、位置交换、删除后紧凑排列及缩略图复用、模式切换、重复 ID、编辑回调与自高。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
