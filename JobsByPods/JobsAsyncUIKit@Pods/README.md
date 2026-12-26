# JobsAsyncUIKit · Swift

## 🔥 <span id="前言">前言</span>

> 当前总行数：61（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**异步图文渲染**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsAsyncUIKit/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

在原生 UIView 中异步准备文字和图片。

**适用环境**　`JobsAsyncUIKit 0.1.0` · `iOS 15.6 及以上 · Swift 5.0`　[JobsAsyncUIKit.podspec](./JobsAsyncUIKit.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　清单未列出额外的包依赖。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsAsyncUIKit', :path => 'JobsByPods/JobsAsyncUIKit@Pods'
```

**调用示例**　调用 JobsAsyncUIKitControls.renderView()，设置 byPlaceholderColor 和 byContent，再挂到容器并约束尺寸。已缩放的字体应关闭自动缩放。

```swift
import JobsAsyncUIKit

let text = JobsAsyncUIKitText(text: "消息摘要",
                              numberOfLines: 2)
let host = JobsAsyncUIKitControls.renderView().byContent(.text(text))
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsAsyncUIKit"]
  P --> A["JobsAsyncUIKitControls"]
  A --> B["后台排版与绘制"]
```

**关键流程图**

```mermaid
flowchart LR
  A["文字与排版参数"] --> B["JobsAsyncUIKitControls"] --> C["后台排版与绘制"] --> D["更新渲染视图"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsAsyncUIKit.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsAsyncUIKit.podspec 可查。Podspec 指定的 ../../LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsAsyncUIKit@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 9 项，失败 0，跳过 0。模拟图片请求可合并、取消和复用缓存，复用视图不会被迟到的渲染结果覆盖。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「后台排版与绘制 → 更新渲染视图」。** |
<!-- /component-guide -->

JobsAsyncUIKit 为 [**UIKit**](https://developer.apple.com/documentation/uikit) 提供标准 `UIView` 宿主。接入本地 `JobsAsyncUIKit` Pod，最低 iOS 15.6。应用可用 [**SnapKit**](https://github.com/SnapKit/SnapKit) 或系统约束指定大小。

## 一、<span id="host">宿主视图与动态字体</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
import JobsAsyncUIKit
import UIKit

let host = JobsAsyncUIKitControls.renderView()
    .byPlaceholderColor(.secondarySystemBackground)
    .byContent(.text(.init(text: "文字和 👩🏽‍💻", numberOfLines: 2)))
container.addSubview(host)
```

开启动态字体时传入基准字号的字体。使用调用方已经按目标字号配置的字体时，关闭宿主的自动字号调整。

## 二、<span id="controls">控件配置与渲染</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`JobsAsyncUIKitControls` 提供表格、集合、滚动视图、按钮、输入框、容器控制器和系统面板的公开构造入口。控件在主线程管理手势、键盘和系统 UI；列表行的大段正文、图片缩略图和图形用 `renderView()` 创建宿主并提交内容。控件目录和朋友圈都采用这套入口。

```swift
import JobsAsyncUIKit
import JobsByUIKit
import JobsSwiftBaseDefines

private lazy var table = JobsAsyncUIKitControls.tableView(style: .insetGrouped)
    .byDataSource(self)
    .byDelegate(self)
    .byRegisterCellOnID(CellCls: MomentCell.self, ID: MomentCell.reuseIdentifier)
    .byAccessibilityIdentifier("moments.list")
```

渲染宿主可在创建时链式配置 `byContent`、`byPlaceholderColor`、`byPlaceholderImage`、`byRenderPriority` 和 `byOnRenderStateChange`。后续内容更新也可使用这些入口。系统视频播放器可通过 `videoPlayer().byPlayer(...)` 配置。

调用方在主线程挂载并约束宿主。文本可调用 `measureText(maximumWidth:completion:)` 异步测量后更新高度。位图、尺寸和主题变更由宿主校验代次，Cell 复用时调用 `prepareForReuse()`。图片输入接受 `Data`，ImageIO 按像素尺寸缩图。网络图从 `JobsAsyncUIKitImageLoader` 获取数据，以返回的请求句柄取消。相同 URL 共享进行中下载，内存缓存默认 16 MiB，单次响应默认上限 12 MiB。编辑、点击和输入沿用 UIKit。

## 三、<span id="demo-tests">示例与测试</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

控件页包括文本、图像、自定义图形、渲染状态与重绘，以及手动填写 HTTPS 地址的网络图加载和取消。朋友圈在截断省略号后显示同字号的蓝色「显示」，展开后显示「收起」。纯媒体帖子直接显示网格。时分右侧的透明省略号弹出细长的横排点赞和评论，两项之间有分隔线。点浮层外侧或滚动会收起。零赞时显示「点赞」，已赞显示「取消」和计数。评论条贴合系统键盘，支持点「发送」或按键盘发送键。列表使用 `JobsSwiftRefresher` 提供下拉更新和上拉分页。

首条帖子通过 `JobsAsyncMediaGrid` 混排照片、GIF 和宿主开屏视频 `welcome_video.mp4`。点击从所在格进入统一的黑底浏览器，可左右滑动、缩放图片、播放视频并切换静音状态，或上下拖动退出。头像内容由 [JobsAvatarInitials](../JobsAvatarInitials@Pods/README.md) 从昵称取首个完整字符。

在 `Podfile.deps` 用 `:testspecs => ['Stability']` 接入测试。本地依赖安装后，从工程根目录运行下方命令，替换为本机可用的模拟器 UUID。独立 XCTest 覆盖过期渲染、取消、文本测量、字体与排版、无效图片、下载合并和字节上限。

```shell
ruby ScriptsByPods/jobs_swift_pods_tests.rb/jobs_swift_pods_tests.rb \
  --pods JobsAsyncUIKit \
  --destination 'platform=iOS Simulator,id=设备UUID'
```

从 `JobsSwiftBaseConfigDemo` Scheme 执行宿主用例 `JobsAsyncUIKitTests` 和页面交互用例 `JobsAsyncUIKitUITests`。 [Demo](<../../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@JobsAsyncUIKit/>) · [资产盘点](../../.项目相关报告/App骨架功能盘点.md#jobsasyncuikit-assets)

入口文件位于 `Demo@JobsAsyncUIKit`，其下是「控件全配置」「朋友圈」。列表配置和异步绘制内容随 App 主题重新取色。两种独立的网格示例位于首页「基础功能与导航容器 → 九宫格」。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
