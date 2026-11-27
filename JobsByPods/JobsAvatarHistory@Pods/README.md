# JobsAvatarHistory

![Jobs出品，必属精品](https://picsum.photos/1500/400)

[toc]

---

## 🔥 <span id="前言">前言</span>

本地 Swift UIKit 组件。头像在列表顶端随下拉距离放大，超过展开距离并松手后切换为历史头像轮播。上滑时，当前页沿同一尺寸路径向头像位置缩小。滑动不足或手势取消时，轮播恢复到展开态。

## 一、<span id="api">接入 UIKit 列表</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

- 在 `Podfile.deps` 以本地路径声明 `JobsAvatarHistory`。以 `attach(to:)` 将头部安装到 `UITableView`。
- 将表格的 `scrollViewDidScroll` 和 `scrollViewDidEndDragging` 分别转给 `updateScroll(_:) ` 和 `endPull(in:)`。
- `setContent(currentID:historyIDs:)` 使用稳定头像标识。当前头像居首，同一标识只显示一次。宿主可在构造时传入自定义头像 View，再通过 `configureAvatar` 加载该标识的图片。空标识显示宿主的默认头像。
- 宿主可设置 `includesCurrentInGallery = false`，并只把历史项传入 `historyIDs`。用 `configureHistoryAvatar` 设置展开样式或视频视图，用 `onHistoryVisibilityChanged` 暂停或恢复当前页面媒体。用户上滑且收起完成后，`onUserCollapse` 返回拖动起点的可见页标识。程序调用 `resetExpansion()` 时不提交选择。减少动态效果设置下保留手势和切换，省略连续缩放。
- `editActionTitle` 和 `deleteActionTitle` 由宿主本地化。收起态头像触发 `onEdit`。展开态长按指定头像可看到删除动作，选中后 `onRequestDelete` 将该项稳定标识交给宿主。服务器确认后传回新的条目数组。
- 页面出现／离开时调用 `setVisible(_:) `。账号变化时先收起，再设置新账号的资料和头像历史。播放以 `JobsSwiftTimer` 实现，展开可见、两张以上时每五秒翻页。横滑、长按菜单和后台暂停，开启减少动态效果或旁白时保留手动翻页。

## 二、<span id="demo">Demo 入口</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

在 Swift/UIKit 功能实验室的「JobsSwiftTimer系列衍生产品」打开「下拉头像历史」。可试下拉展开、自动轮播、手动翻页、长按并删除指定头像。两项列表示例操作分别打开头像更换和收起轮播。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
