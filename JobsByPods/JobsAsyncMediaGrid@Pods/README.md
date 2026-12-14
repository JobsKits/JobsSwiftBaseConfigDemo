# JobsAsyncMediaGrid · Swift

JobsAsyncMediaGrid 在 [JobsMediaGrid](../JobsMediaGrid@Pods/README.md) 的可编辑九宫格上使用 [JobsAsyncUIKit](../JobsAsyncUIKit@Pods/README.md) 准备格子缩略图。保持相同媒体模型、三列布局、相机相册面板、长按阅览、编辑晃动与尾位加号。静态照片、动图首帧和视频海报可以经异步渲染宿主在后台准备。

```swift
import JobsAsyncMediaGrid
import JobsMediaGrid

private lazy var grid = JobsAsyncMediaGridView()
    .byPresenter(self)
    .byEditing(true)
    .byItems(initialItems)
```

最低 iOS 15.6。Pod 配置使用本地路径和 `:testspecs => ['Stability']`，稳定性用例覆盖缩略图使用异步渲染宿主以及编辑网格状态。
