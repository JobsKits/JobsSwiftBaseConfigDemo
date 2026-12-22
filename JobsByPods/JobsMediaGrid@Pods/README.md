# JobsMediaGrid · Swift

## 🔥 <span id="前言">前言</span>

> 当前总行数：14（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

JobsMediaGrid 提供使用 UIKit 的媒体九宫格和统一的全屏浏览器。最低 iOS 15.6。

## 一、<span id="usage">网格配置与布局</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
import JobsMediaGrid

private lazy var grid = JobsMediaGridView()
    .byPresenter(self)
    .byEditing(true)
    .byAccessibilityPrefix("profile.media")
    .byOnItemsChange { [weak self] in self?.save($0) }
    .byItems(initialItems)
```

使用 Auto Layout 时约束左右位置与宽度。网格按三列方格自然定高。手工布局时调用 `height(for:)`。只读的空网格高度为零，编辑时从第一格显示描边的添加入口。添加格始终紧跟最后一个资源，满九格后隐藏。删除后其余资源按原顺序向前补齐，保留已加载的缩略图。两种模式下长按已有资源格都触发一次强触感反馈。编辑时长按资源格触发节奏错开的左右轻晃。拖到另一格可换位，拖到底部带垃圾桶的红色区域可删除。原格抬手可进入阅览。结束、取消拖动或退出编辑模式时停止晃动。系统开启「减少动态效果」时关闭晃动和补位动画。

## 二、<span id="actions">资源选择、预览与测试</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

点击编辑状态的加号，通过 [JobsPhotoSourceSheet](../JobsPhotoSourceSheet@Pods/README.md) 打开全宽面板，依次显示「📷 拍摄」「从手机相册选择」「取消」。拍摄支持照片或视频。相册支持图像及视频多选、保留选择顺序。相机依赖宿主提供 `NSCameraUsageDescription` 和录制视频所需的 `NSMicrophoneUsageDescription`。外部编辑流程可通过 `byOnAddRequested` 接管选择并使用 `byAddingItems` 更新网格。

`JobsMediaGridItem` 支持静态图像数据、动图原始数据、视频 URL 和延迟资源。缩略图展示动图的第一帧，全屏查看时播放动图。只读模式点按或长按资源后全屏查看，横滑翻页、双指捏合图片缩放、上下拖退出。视频默认静音，右上角可以切换声音。通过 `byPreviewLoader` 可以接入授权加载，`setThumbnail(_:for:)` 接入独立的缩略图加载流程。应用可用 `takingOwnershipOfVideo(at:id:)` 把可删除的临时视频交由资源管理，资源释放后自动删除文件。将选中的视频持久化前应复制到应用自己的持久目录。

Pod 配置使用本地路径和 `:testspecs => ['Stability']`。长按使用 `JobsSwiftDSL` 的 `UILongPressGestureRecognizer.byConfig`。稳定性用例覆盖九格上限、位置交换、删除后紧凑排列及缩略图复用、模式切换、重复 ID、编辑回调与自高。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
