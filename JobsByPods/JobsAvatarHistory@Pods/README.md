# JobsAvatarHistory

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、接入 UIKit 列表](#api)
- [二、Demo 入口](#demo)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：17（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

本地 Swift UIKit 组件。头像在列表顶端随下拉距离放大，超过展开距离并松手后切换为历史头像轮播。上滑时，当前页沿同一尺寸路径向头像位置缩小。滑动不足或手势取消时，轮播恢复到展开态。

## 一、<span id="api">接入 UIKit 列表</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

- 在 `Podfile.deps` 以本地路径声明 `JobsAvatarHistory`。以 `attach(to:)` 将头部安装到 `UITableView`。
- 将表格的 `scrollViewDidScroll` 和 `scrollViewDidEndDragging` 分别转给 `updateScroll(_:) ` 和 `endPull(in:)`。
- `setContent(currentID:historyIDs:videoIDs:)` 使用稳定头像标识。当前头像居首，同一标识只显示一次。宿主可在构造时传入自定义头像 View，再通过 `configureAvatar` 加载该标识的图片。空标识显示宿主的默认头像。
- 宿主可设置 `includesCurrentInGallery = false`，并只把历史项传入 `historyIDs`。用 `configureHistoryAvatar` 设置展开样式或视频视图，用 `onHistoryVisibilityChanged` 暂停或恢复当前页面媒体。用户上滑且收起完成后，`onUserCollapse` 返回拖动起点的可见页标识。程序调用 `resetExpansion()` 时不提交选择。减少动态效果设置下保留手势和切换，省略连续缩放。
- `editActionTitle` 和 `deleteActionTitle` 由宿主本地化。收起态头像触发 `onEdit`。展开态长按指定头像可看到删除动作，选中后 `onRequestDelete` 将该项稳定标识交给宿主。服务器确认后传回新的条目数组。
- 通过 `usePhotoSourceSheet(from:albumTitle:cameraTitle:cancelTitle:cameraSubtitle:onAlbum:onCamera:)` 打开拍摄、相册与取消面板。可按拍摄能力填写 `cameraSubtitle`。组件依赖本地 [JobsPhotoSourceSheet](../JobsPhotoSourceSheet@Pods/README.md)，宿主在回调中负责授权、选取和数据写入。
- 页面出现／离开时调用 `setVisible(_:) `。账号变化时先收起，再设置新账号的资料和头像历史。纯图片数据、允许自动翻页、展开可见且至少两项时，使用 `JobsSwiftTimer` 每五秒翻页。宿主通过 `allowsAutomaticPaging` 控制此行为。每次数据变更时提交包含当前头像和历史头像的 `videoIDs`，只要有视频便暂停自动翻页，仍可手动翻页及播放当前视频。横滑、长按菜单、后台、减少动态效果或旁白也暂停自动翻页。

- 下拉高度受展开上限约束。轮播展开后，列表下拉停在系统安全区的原始顶部。上滑仍可收起，横滑仍可翻页。每次手势成功展开触发一次轻触反馈，宿主可使用 `onSuccessfulExpansion` 播放短音效。
- 展开页使用 `JobsAvatarHistoryVideoView` 封装 BMPlayer。已缓存媒体传 `localFile`，其余通过 `download` 提供可取消的异步文件与字节比例。总长度未知时报告 `nil`，播放器等待首帧或缓冲时在画面中央显示旋转指示。宿主持有文件与授权，播放器只在可见页工作，默认静音，有音轨时右上角显示喇叭。

## 二、<span id="demo">Demo 入口</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

在 Swift/UIKit 功能实验室的「JobsSwiftTimer系列衍生产品」打开「下拉头像为轮播图」。头像从 GK 导航栏下方开始，点按打开来源面板。下拉展开、手动翻页、长按指定头像并删除、上拖收起均在同一区域完成。示例初始含视频，删除视频后可观察纯图自动轮播。

示例视频对本地内置样片分块拷贝，使用实际已写字节演示下载进度。首次完成后自动播放，喇叭可切换样片自带的合成音轨。公开组件与 UIView 宿主已通过目标 SDK 类型检查。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
