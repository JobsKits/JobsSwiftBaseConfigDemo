# JobsAsyncUIKit · Swift

## 🔥 <span id="前言">前言</span>

> 当前总行数：29（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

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

从 `JobsSwiftBaseConfigDemo` Scheme 执行宿主用例 `JobsAsyncUIKitTests` 和页面交互用例 `JobsAsyncUIKitUITests`。 [Demo](<../../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Demo@JobsAsyncUIKit/>) · [资产盘点](../../项目相关报告.md/App骨架功能盘点.md#jobsasyncuikit-assets)

入口文件位于 `Demo@JobsAsyncUIKit`，其下是「控件全配置」「朋友圈」。列表配置和异步绘制内容随 App 主题重新取色。两种独立的网格示例位于首页「基础功能与导航容器 → 九宫格」。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
