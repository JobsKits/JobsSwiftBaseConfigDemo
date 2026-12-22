# JobsAsyncMediaGrid · Swift

## 🔥 <span id="前言">前言</span>

> 当前总行数：10（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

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
