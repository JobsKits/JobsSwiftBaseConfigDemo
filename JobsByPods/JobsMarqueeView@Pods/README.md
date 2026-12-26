# <span id="前言">`JobsMarqueeView`</span>

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、简介](#jobs-toc-heading-2)
- [二、相关配置属性](#jobs-toc-heading-3)
  - [1、滚动方向](#jobs-toc-heading-4)
  - [2、滚动模式](#jobs-toc-heading-5)
  - [3、item 尺寸模式](#jobs-toc-heading-6)
  - [4、数据源配置](#jobs-toc-heading-7)
  - [5、内容可视化区域配置](#jobs-toc-heading-8)
- [三、初始化方案](#jobs-toc-heading-9)
  - [1、跑马灯](#jobs-toc-heading-10)
  - [2、轮播图](#jobs-toc-heading-11)
- [Jobs DSL 调用约定](#jobs-toc-heading-12)
- [四、架构脉络与关键设计](#jobs-toc-heading-13)
  - [4.1、设计目的与职责划分](#jobs-toc-heading-14)
  - [4.2、运行脉络](#jobs-toc-heading-15)
  - [4.3、关键设计与边界](#jobs-toc-heading-16)
  - [4.4、阅读与重建顺序](#jobs-toc-heading-17)
- [五、运行合同与边界](#jobs-toc-heading-18)
- [六、生产交付与全量门禁](#jobs-toc-heading-19)

</details>
<!-- jobs-toc:end -->

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：597（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**公告滚动视图**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsMarqueeView/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

将多条公告或卡片排成可滚动的展示区域。

**适用环境**　`JobsMarqueeView 0.0.1` · `iOS 12.0 及以上 · Swift 5.0`　[JobsMarqueeView.podspec](./JobsMarqueeView.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsByUIKit](../JobsByUIKit@Pods/官网/index.html)、[JobsSwiftTimer](../JobsSwiftTimer@Pods/官网/index.html)、[JobsSwiftBaseDefines](../JobsSwiftBaseDefines@Pods/官网/index.html)、[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)、[Kingfisher](https://github.com/onevcat/Kingfisher)、[SDWebImage](https://github.com/SDWebImage/SDWebImage)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsMarqueeView', :path => 'JobsByPods/JobsMarqueeView@Pods'
```

**调用示例**　marquee 是已完成布局的 JobsMarqueeView，buttons 是非空的 UIButton 数组。离屏时暂停，重新出现时恢复。

```swift
import JobsMarqueeView

marquee.byDirection(.top)
    .byDataSourceButtons(buttons)
    .start()
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsMarqueeView"]
  P --> A["JobsMarqueeView"]
  A --> B["定时滚动"]
  P -.-> D["JobsByUIKit · JobsSwiftTimer 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["公告按钮数组"] --> B["JobsMarqueeView"] --> C["定时滚动"] --> D["循环展示内容"]
```

**数据库与版本**　网络图像可交给图片加载库缓存，轮播进度由视图维护，不独立建业务库。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsMarqueeView.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsMarqueeView.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsMarqueeView@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。数据为空时不启动自动计时器，手动铺满模式可开启和关闭分页滚动。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「定时滚动 → 循环展示内容」。** |
<!-- /component-guide -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、简介 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 定时器核心依托于 [<font size=5>**`JobsSwiftTimer`**</font>](https://github.com/JobsKits/JobsSwiftTimer)
* 显示的UI为**UIButton** ➤ 充分利用**UIButton**自带的：
  * 主标题/副标题/前景图/背景图/点击事件（可续）/长按事件（可续）
  * 按钮图片支持2种获取模式 ➤ 本地图片 / 网络图片（[**Kingfisher**](https://github.com/onevcat/Kingfisher) / [**SDWebImage**](https://github.com/SDWebImage/SDWebImage)）
* 支持**轮播图**和**跑马灯**2种常见的UI业务场景
  * 轮播图 ➤ 间隔滚动
  * 跑马灯 ➤ 连续滚动
* 支持设置滚动方向 ➤ 上/下/左/右
* 支持手势拖拽后定时器继续计时
* 支持**`UIPageControl`**
  * 【当前 / 其他】背景图支持2种获取模式 ➤ 本地图片 / 网络图片（[**Kingfisher**](https://github.com/onevcat/Kingfisher) / [**SDWebImage**](https://github.com/SDWebImage/SDWebImage)）
  * 支持定义**`UIPageControl`**与**`JobsMarqueeView`**的位置 ➤ 左下/底部/右下

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、相关配置属性 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-4" data-jobs-toc="v2">1、滚动方向 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
.byDirection(.bottom)
```

```swift
public enum JobsDirection: UInt {
    case top,   /// 上面
         bottom,/// 下面
         left,  /// 左边
         right  /// 右边
    public var isHorizontal: Bool {
        switch self {
        case .top, .bottom: return false
        case .left, .right: return true
        }
    }
    /// 是否垂直方向（与 isHorizontal 语义对称）
    public var isVertical: Bool {
        switch self {
        case .top, .bottom: return true
        case .left, .right: return false
        }
    }
}
```

### <span id="jobs-toc-heading-5" data-jobs-toc="v2">2、滚动模式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
.byScrollMode(.frequency(interval: 1.0))
```

```swift
/// 滚动模式
public enum ScrollMode {
    /// 按频率滚动（间隔滚动）：interval = 每次触发时间（秒）
    case frequency(interval: TimeInterval)
    /// 一直滚动（连续滚动）：speed = 每秒滚动的点数（pt/s）
    case continuous(speed: CGFloat)
}
```

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">3、**item** 尺寸模式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
.byItemSizeMode(.fillBounds)
```

```swift
/// item 尺寸模式
/// - fitContent: 使用按钮本身内容尺寸（跑马灯）
/// - fillBounds: 每个按钮尺寸 = JobsMarqueeView 的宽/高（轮播图）
public enum ItemSizeMode {
    case fitContent
    case fillBounds
}
```

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">4、数据源配置 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
.byDataSourceButtons([ 
  UIButton.sys()...]
```

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">5、<font color=red>内容可视化区域配置</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 执行**`UIButton`**方面的配置即可

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">三、初始化方案 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">1、跑马灯 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 连续滚动（**向上**）

  ```swift
  import JobsSwiftBaseDefines

  private lazy var upContinuousMarquee: JobsMarqueeView = { [unowned self] in
          JobsMarqueeView()
              .byDirection(.top)
              .byScrollMode(.continuous(speed: 40))
              .byItemSizeMode(.fitContent)   // 典型公告跑马灯
              .byDataSourceButtons([
                  UIButton.sys()
                      .byBackgroundColor(JobsCor.systemYellow.withAlphaComponent(0.2))
                      .byTitle("向上连续 · 公告 1")
                      .byTitleColor(JobsCor.label)
                      .byTitleFont(JobsFont.systemFont(ofSize: 14, weight: .medium))
                      .bySubTitle("更多内容 1")
                      .bySubTitleColor(JobsCor.secondaryLabel)
                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11, weight: .regular))
                      .byImage("megaphone.fill".sysImg)
                      .byContentEdgeInsets(UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8))
                      .byTitleEdgeInsets(UIEdgeInsets(top: 0, left: 6, bottom: 0, right: -6))
                      .byTapSound("Sound.wav")
                      .onTap { sender in
                          print("🔔 向上连续 · 公告 1 tapped, selected=\(sender.jobs_effectiveState == .selected)")
                          sender.title?.toast
                      }
                      .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                          if gr.state == .began {
                              btn.byAlpha(0.6)
                              print("长按开始 on \(btn)")
                          } else if gr.state == .ended || gr.state == .cancelled {
                              btn.byAlpha(1.0)
                              print("长按结束")
                          }
                      },
                  UIButton.sys()
                      .byBackgroundColor(JobsCor.systemYellow.withAlphaComponent(0.2))
                      .byTitle("向上连续 · 公告 2")
                      .byTitleColor(JobsCor.label)
                      .byTitleFont(JobsFont.systemFont(ofSize: 14, weight: .medium))
                      .bySubTitle("更多内容 2")
                      .bySubTitleColor(JobsCor.secondaryLabel)
                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11, weight: .regular))
                      .byImage("megaphone.fill".sysImg)
                      .byContentEdgeInsets(UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8))
                      .byTitleEdgeInsets(UIEdgeInsets(top: 0, left: 6, bottom: 0, right: -6))
                      .byTapSound("Sound.wav")
                      .onTap { sender in
                          print("🔔 向上连续 · 公告 2 tapped, selected=\(sender.jobs_effectiveState == .selected)")
                          sender.title?.toast
                      }
                      .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                          if gr.state == .began {
                              btn.byAlpha(0.6)
                              print("长按开始 on \(btn)")
                          } else if gr.state == .ended || gr.state == .cancelled {
                              btn.byAlpha(1.0)
                              print("长按结束")
                          }
                      },
                  UIButton.sys()
                      .byBackgroundColor(JobsCor.systemYellow.withAlphaComponent(0.2))
                      .byTitle("向上连续 · 公告 3")
                      .byTitleColor(JobsCor.label)
                      .byTitleFont(JobsFont.systemFont(ofSize: 14, weight: .medium))
                      .bySubTitle("更多内容 3")
                      .bySubTitleColor(JobsCor.secondaryLabel)
                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11, weight: .regular))
                      .byImage("megaphone.fill".sysImg)
                      .byContentEdgeInsets(UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8))
                      .byTitleEdgeInsets(UIEdgeInsets(top: 0, left: 6, bottom: 0, right: -6))
                      .byTapSound("Sound.wav")
                      .onTap { sender in
                          print("🔔 向上连续 · 公告 3 tapped, selected=\(sender.jobs_effectiveState == .selected)")
                          sender.title?.toast
                      }
                      .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                          if gr.state == .began {
                              btn.byAlpha(0.6)
                              print("长按开始 on \(btn)")
                          } else if gr.state == .ended || gr.state == .cancelled {
                              btn.byAlpha(1.0)
                              print("长按结束")
                          }
                      }
              ])
              .byBackgroundColor(.randomColor)
              .byAddTo(self.scrollView) { [unowned self] make in
                  if #available(iOS 11.0, *) {
                      make.top.equalTo(self.scrollView.contentLayoutGuide.snp.top).offset(10)
                      make.left.equalTo(self.scrollView.frameLayoutGuide.snp.left).offset(self.horizontalInset)
                      make.right.equalTo(self.scrollView.frameLayoutGuide.snp.right).inset(self.horizontalInset)
                  } else {
                      make.top.equalTo(self.scrollView.snp.top).offset(10)
                      make.left.equalTo(self.scrollView).offset(self.horizontalInset)
                      make.right.equalTo(self.scrollView).inset(self.horizontalInset)
                  }
                  make.height.equalTo(self.marqueeHeight)
              }
      }()
  ```

* 间隔滚动（**向上**）

  ```swift
  import JobsSwiftBaseDefines

  private lazy var upFrequencyMarquee: JobsMarqueeView = { [unowned self] in
          JobsMarqueeView()
              .byDirection(.top)
              .byScrollMode(.frequency(interval: 1.0))
              .byItemSizeMode(.fillBounds)   // 每页 1 行
              .byDataSourceButtons([
                  UIButton.sys()
                      .byBackgroundColor(JobsCor.systemBlue.withAlphaComponent(0.2))
                      .byTitle("向上间隔 · 公告 1")
                      .byTitleColor(JobsCor.label)
                      .byTitleFont(JobsFont.systemFont(ofSize: 14, weight: .medium))
                      .bySubTitle("每 1 秒翻页")
                      .bySubTitleColor(JobsCor.secondaryLabel)
                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11, weight: .regular))
                      .byImage("arrow.up.square.fill".sysImg)
                      .byContentEdgeInsets(UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8))
                      .byTitleEdgeInsets(UIEdgeInsets(top: 0, left: 6, bottom: 0, right: -6))
                      .byTapSound("Sound.wav")
                      .onTap { sender in
                          print("🔔 向上间隔 · 公告 1 tapped, selected=\(sender.jobs_effectiveState == .selected)")
                          sender.title?.toast
                      }
                      .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                          if gr.state == .began {
                              btn.byAlpha(0.6)
                              print("长按开始 on \(btn)")
                          } else if gr.state == .ended || gr.state == .cancelled {
                              btn.byAlpha(1.0)
                              print("长按结束")
                          }
                      },
                  UIButton.sys()
                      .byBackgroundColor(JobsCor.systemBlue.withAlphaComponent(0.2))
                      .byTitle("向上间隔 · 公告 2")
                      .byTitleColor(JobsCor.label)
                      .byTitleFont(JobsFont.systemFont(ofSize: 14, weight: .medium))
                      .bySubTitle("每 1 秒翻页")
                      .bySubTitleColor(JobsCor.secondaryLabel)
                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11, weight: .regular))
                      .byImage("arrow.up.square.fill".sysImg)
                      .byContentEdgeInsets(UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8))
                      .byTitleEdgeInsets(UIEdgeInsets(top: 0, left: 6, bottom: 0, right: -6))
                      .byTapSound("Sound.wav")
                      .onTap { sender in
                          print("🔔 向上间隔 · 公告 2 tapped, selected=\(sender.jobs_effectiveState == .selected)")
                          sender.title?.toast
                      }
                      .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                          if gr.state == .began {
                              btn.byAlpha(0.6)
                              print("长按开始 on \(btn)")
                          } else if gr.state == .ended || gr.state == .cancelled {
                              btn.byAlpha(1.0)
                              print("长按结束")
                          }
                      },
                  UIButton.sys()
                      .byBackgroundColor(JobsCor.systemBlue.withAlphaComponent(0.2))
                      .byTitle("向上间隔 · 公告 3")
                      .byTitleColor(JobsCor.label)
                      .byTitleFont(JobsFont.systemFont(ofSize: 14, weight: .medium))
                      .bySubTitle("每 1 秒翻页")
                      .bySubTitleColor(JobsCor.secondaryLabel)
                      .bySubTitleFont(JobsFont.systemFont(ofSize: 11, weight: .regular))
                      .byImage("arrow.up.square.fill".sysImg)
                      .byContentEdgeInsets(UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8))
                      .byTitleEdgeInsets(UIEdgeInsets(top: 0, left: 6, bottom: 0, right: -6))
                      .byTapSound("Sound.wav")
                      .onTap { sender in
                          print("🔔 向上间隔 · 公告 3 tapped, selected=\(sender.jobs_effectiveState == .selected)")
                          sender.title?.toast
                      }
                      .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                          if gr.state == .began {
                              btn.byAlpha(0.6)
                              print("长按开始 on \(btn)")
                          } else if gr.state == .ended || gr.state == .cancelled {
                              btn.byAlpha(1.0)
                              print("长按结束")
                          }
                      }
              ])
              .byBackgroundColor(.randomColor)
              .byAddTo(self.scrollView) { [unowned self] make in
                  make.top.equalTo(self.rightContinuousMarquee.snp.bottom).offset(self.verticalSpacing * 2)
                  make.left.right.height.equalTo(self.upContinuousMarquee)
              }
      }()
  ```

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">2、轮播图 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 本地@背景图

  ```swift
  import JobsSwiftBaseDefines

  private lazy var localImageButtonsMarquee: JobsMarqueeView = {  [unowned self] in
          JobsMarqueeView()
              .byDirection(.left)
              .byScrollMode(.frequency(interval: 1.0))
              .byItemSizeMode(.fillBounds)
              .byManualScrollEnabled(true)   // ✅ 开启手动拖拽
              .byDataSourceButtons([
                  UIButton.sys()
                      .byImage("唐老鸭".img)
                      .byContentEdgeInsets(UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12))
                      .byTapSound("Sound.wav")
                      .onTap { sender in
                          print("🔴 极端 本地图 · 唐老鸭 tapped, selected=\(sender.jobs_effectiveState == .selected)")
                          "点击了唐老鸭".toast
                      }
                      .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                          if gr.state == .began {
                              btn.byAlpha(0.6)
                              print("长按开始 on \(btn)")
                          } else if gr.state == .ended || gr.state == .cancelled {
                              btn.byAlpha(1.0)
                              print("长按结束")
                          }
                      },
                  UIButton.sys()
                      .byImage("米老鼠".img)
                      .byContentEdgeInsets(UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12))
                      .byTapSound("Sound.wav")
                      .onTap { sender in
                          print("🔴 极端 本地图 · 米老鼠 tapped, selected=\(sender.jobs_effectiveState == .selected)")
                          "点击了米老鼠".toast
                      }
                      .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                          if gr.state == .began {
                              btn.byAlpha(0.6)
                              print("长按开始 on \(btn)")
                          } else if gr.state == .ended || gr.state == .cancelled {
                              btn.byAlpha(1.0)
                              print("长按结束")
                          }
                      },
                  UIButton.sys()
                      .byImage("迪斯尼".img)
                      .byContentEdgeInsets(UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12))
                      .byTapSound("Sound.wav")
                      .onTap { sender in
                          print("🔴 极端 本地图 · 迪斯尼 tapped, selected=\(sender.jobs_effectiveState == .selected)")
                          "点击了迪斯尼".toast
                      }
                      .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                          if gr.state == .began {
                              btn.byAlpha(0.6)
                              print("长按开始 on \(btn)")
                          } else if gr.state == .ended || gr.state == .cancelled {
                              btn.byAlpha(1.0)
                              print("长按结束")
                          }
                      }
              ])
              .byBackgroundColor(.randomColor)
              .byAddTo(self.scrollView) { [unowned self] make in
                  make.top.equalTo(self.twoButtonsMarquee.snp.bottom).offset(self.verticalSpacing)
                  make.left.right.height.equalTo(self.upContinuousMarquee)
              }
              .then { v in
  //                v.pageControlPosition = .bottomCenter   // 默认（不写也行）
  //                v.pageControlPosition = .leftBottom
                  v.pageControlPosition = .rightBottom
                  v.isPageControlEnabled = true
                  v.pageControl.jobs_setIndicatorImageURLs(
                      normalURL: URL(string: "https://picsum.photos/seed/dot_normal/18/18"),
                      currentURL: URL(string: "https://picsum.photos/seed/dot_current/18/18"),
                      fallbackNormal: "circle".sysImg,
                      fallbackCurrent: "circle.fill".sysImg
                  )
              }
      }()
  ```

* [**SDWebImage**](https://github.com/SDWebImage/SDWebImage)@背景图

  ```swift
  import JobsSwiftBaseDefines

  private lazy var sdWebImageButtonsMarquee: JobsMarqueeView = { [unowned self] in
          JobsMarqueeView()
              .byDirection(.left)
              .byScrollMode(.frequency(interval: 1.0))
              .byItemSizeMode(.fillBounds)
              .byManualScrollEnabled(true)   // ✅ 开启手动拖拽
              .byDataSourceButtons([
                  UIButton.sys()
                      .byBorderColor(JobsCor.systemGray3)
                      .byTitle("我是UIButton主标题@SDWebImage")
                      .bySubTitle("我是UIButton副标题@SDWebImage")
                      .sd_imageURL("https://picsum.photos/" + ScreenWidth().toString(0) + "/" + self.marqueeHeight.toString(0))
                      .sd_placeholderImage(nil)
                      .sd_options([.retryFailed, .highPriority, .scaleDownLargeImages])
                      .sd_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
                      .byTapSound("Sound.wav")
                      .onTap { sender in
                          print("🔴 SDWebImage@背景图 1 tapped, selected=\(sender.jobs_effectiveState == .selected)")
                          "点击了SDWebImage@背景图".toast
                      }
                      .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                          if gr.state == .began {
                              btn.byAlpha(0.6)
                              print("长按开始 on \(btn)")
                          } else if gr.state == .ended || gr.state == .cancelled {
                              btn.byAlpha(1.0)
                              print("长按结束")
                          }
                      },
                  UIButton.sys()
                      .byBorderColor(JobsCor.systemGray3)
                      .byTitle("我是UIButton主标题@SDWebImage")
                      .bySubTitle("我是UIButton副标题@SDWebImage")
                      .sd_imageURL("https://picsum.photos/" + ScreenWidth().toString(0) + "/" + self.marqueeHeight.toString(0))
                      .sd_placeholderImage(nil)
                      .sd_options([.retryFailed, .highPriority, .scaleDownLargeImages])
                      .sd_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
                      .byTapSound("Sound.wav")
                      .onTap { sender in
                          print("🔴 SDWebImage@背景图 2 tapped, selected=\(sender.jobs_effectiveState == .selected)")
                          "点击了SDWebImage@背景图".toast
                      }
                      .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                          if gr.state == .began {
                              btn.byAlpha(0.6)
                              print("长按开始 on \(btn)")
                          } else if gr.state == .ended || gr.state == .cancelled {
                              btn.byAlpha(1.0)
                              print("长按结束")
                          }
                      },
                  UIButton.sys()
                      .byBorderColor(JobsCor.systemGray3)
                      .byTitle("我是UIButton主标题@SDWebImage")
                      .bySubTitle("我是UIButton副标题@SDWebImage")
                      .sd_imageURL("https://picsum.photos/" + ScreenWidth().toString(0) + "/" + self.marqueeHeight.toString(0))
                      .sd_placeholderImage(nil)
                      .sd_options([.retryFailed, .highPriority, .scaleDownLargeImages])
                      .sd_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
                      .byTapSound("Sound.wav")
                      .onTap { sender in
                          print("🔴 SDWebImage@背景图 3 tapped, selected=\(sender.jobs_effectiveState == .selected)")
                          "点击了SDWebImage@背景图".toast
                      }
                      .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                          if gr.state == .began {
                              btn.byAlpha(0.6)
                              print("长按开始 on \(btn)")
                          } else if gr.state == .ended || gr.state == .cancelled {
                              btn.byAlpha(1.0)
                              print("长按结束")
                          }
                      }
              ])
              .byBackgroundColor(.randomColor)
              .byAddTo(self.scrollView) { [unowned self] make in
                  make.top.equalTo(self.localImageButtonsMarquee.snp.bottom).offset(self.verticalSpacing)
                  make.left.right.height.equalTo(self.upContinuousMarquee)
              }
              .then { v in
  //                v.pageControlPosition = .bottomCenter   // 默认（不写也行）
  //                v.pageControlPosition = .leftBottom
                  v.pageControlPosition = .rightBottom
                  v.isPageControlEnabled = true
                  v.pageControl.jobs_setIndicatorImageURLs(
                      normalURL: URL(string: "https://picsum.photos/seed/dot_normal/18/18"),
                      currentURL: URL(string: "https://picsum.photos/seed/dot_current/18/18"),
                      fallbackNormal: "circle".sysImg,
                      fallbackCurrent: "circle.fill".sysImg
                  )
              }
              .then { v in
  //                v.pageControlPosition = .bottomCenter   // 默认（不写也行）
  //                v.pageControlPosition = .leftBottom
                  v.pageControlPosition = .rightBottom
                  v.isPageControlEnabled = true
                  v.pageControl.jobs_setIndicatorImageURLs(
                      normalURL: URL(string: "https://picsum.photos/seed/dot_normal/18/18"),
                      currentURL: URL(string: "https://picsum.photos/seed/dot_current/18/18"),
                      fallbackNormal: "circle".sysImg,
                      fallbackCurrent: "circle.fill".sysImg
                  )
              }
      }()

  ```

* [**Kingfisher**](https://github.com/onevcat/Kingfisher)@背景图

  ```swift
  import JobsSwiftBaseDefines

  private lazy var kingfisherImageButtonsMarquee: JobsMarqueeView = { [unowned self] in
          JobsMarqueeView()
              .byDirection(.left)
              .byScrollMode(.frequency(interval: 1.0))
              .byItemSizeMode(.fillBounds)
              .byManualScrollEnabled(true)   // ✅ 开启手动拖拽
              .byDataSourceButtons ([
                  UIButton.sys()
                      .byTitle("我是UIButton主标题@Kingfisher").byTitleColor(JobsCor.red)
                      .bySubTitle("我是UIButton副标题@Kingfisher").bySubTitleColor(JobsCor.yellow)
                      .kf_imageURL("https://picsum.photos/" + ScreenWidth().toString(0) + "/" + self.marqueeHeight.toString(0))
                      .kf_placeholderImage("唐老鸭".img)
                      .kf_options([
                          .processor(DownsamplingImageProcessor(size: CGSize(width: 500, height: 200))),
                          .scaleFactor(UIScreen.main.scale),
                          .cacheOriginalImage,
                          .transition(.fade(0.25)),
                          .retryStrategy(DelayRetryStrategy(maxRetryCount: 2, retryInterval: .seconds(1)))
                      ])
                      .kf_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
                      .byTapSound("Sound.wav")
                      .onTap { sender in
                          print("🔴 Kingfisher@背景图 1 tapped, selected=\(sender.jobs_effectiveState == .selected)")
                          "点击了Kingfisher@背景图".toast
                      }
                      .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                          if gr.state == .began {
                              btn.byAlpha(0.6)
                              print("长按开始 on \(btn)")
                          } else if gr.state == .ended || gr.state == .cancelled {
                              btn.byAlpha(1.0)
                              print("长按结束")
                          }
                      },
                  UIButton.sys()
                      .byTitle("我是UIButton主标题@Kingfisher").byTitleColor(JobsCor.red)
                      .bySubTitle("我是UIButton副标题@Kingfisher").bySubTitleColor(JobsCor.yellow)
                      .kf_imageURL("https://picsum.photos/" + ScreenWidth().toString(0) + "/" + self.marqueeHeight.toString(0))
                      .kf_placeholderImage("唐老鸭".img)
                      .kf_options([
                          .processor(DownsamplingImageProcessor(size: CGSize(width: 500, height: 200))),
                          .scaleFactor(UIScreen.main.scale),
                          .cacheOriginalImage,
                          .transition(.fade(0.25)),
                          .retryStrategy(DelayRetryStrategy(maxRetryCount: 2, retryInterval: .seconds(1)))
                      ])
                      .kf_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
                      .byTapSound("Sound.wav")
                      .onTap { sender in
                          print("🔴 Kingfisher@背景图 2 tapped, selected=\(sender.jobs_effectiveState == .selected)")
                          "点击了Kingfisher@背景图".toast
                      }
                      .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                          if gr.state == .began {
                              btn.byAlpha(0.6)
                              print("长按开始 on \(btn)")
                          } else if gr.state == .ended || gr.state == .cancelled {
                              btn.byAlpha(1.0)
                              print("长按结束")
                          }
                      },
                  UIButton.sys()
                      .byTitle("我是UIButton主标题@Kingfisher").byTitleColor(JobsCor.red)
                      .bySubTitle("我是UIButton副标题@Kingfisher").bySubTitleColor(JobsCor.yellow)
                      .kf_imageURL("https://picsum.photos/" + ScreenWidth().toString(0) + "/" + self.marqueeHeight.toString(0))
                      .kf_placeholderImage("唐老鸭".img)
                      .kf_options([
                          .processor(DownsamplingImageProcessor(size: CGSize(width: 500, height: 200))),
                          .scaleFactor(UIScreen.main.scale),
                          .cacheOriginalImage,
                          .transition(.fade(0.25)),
                          .retryStrategy(DelayRetryStrategy(maxRetryCount: 2, retryInterval: .seconds(1)))
                      ])
                      .kf_bgNormalLoad()// 之前是配置项，这里才是真正决定渲染背景图/前景图
                      .byTapSound("Sound.wav")
                      .onTap { sender in
                          print("🔴 Kingfisher@背景图 3 tapped, selected=\(sender.jobs_effectiveState == .selected)")
                          "点击了Kingfisher@背景图".toast
                      }
                      .onLongPress(minimumPressDuration: 0.8) { btn, gr in
                          if gr.state == .began {
                              btn.byAlpha(0.6)
                              print("长按开始 on \(btn)")
                          } else if gr.state == .ended || gr.state == .cancelled {
                              btn.byAlpha(1.0)
                              print("长按结束")
                          }
                      },
              ])
              .byBackgroundColor(.randomColor)
              .byAddTo(self.scrollView) { [unowned self] make in
                  make.top.equalTo(self.sdWebImageButtonsMarquee.snp.bottom).offset(self.verticalSpacing)
                  make.left.right.height.equalTo(self.upContinuousMarquee)
                  // 🔚 最后一条封底，决定 scrollView.contentSize.height
                  if #available(iOS 11.0, *) {
                      make.bottom.equalTo(self.scrollView.contentLayoutGuide.snp.bottom).inset(20)
                  } else {
                      make.bottom.equalTo(self.scrollView.snp.bottom).inset(20)
                  }
              }
              .then { v in
  //                v.pageControlPosition = .bottomCenter   // 默认（不写也行）
  //                v.pageControlPosition = .leftBottom
                  v.pageControlPosition = .rightBottom
                  v.isPageControlEnabled = true
                  v.pageControl.jobs_setIndicatorImageURLs(
                      normalURL: URL(string: "https://picsum.photos/seed/dot_normal/18/18"),
                      currentURL: URL(string: "https://picsum.photos/seed/dot_current/18/18"),
                      fallbackNormal: "circle".sysImg,
                      fallbackCurrent: "circle.fill".sysImg
                  )
              }
      }()
  ```

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">Jobs DSL 调用约定</span><!-- jobs-toc:heading-end -->

Pod 内 Jobs 自维护代码统一采用“一镜到底”：同一配置语义的主对象只作为链起点出现一次；子对象通过宿主级 `byXxx` 或配置闭包继续收口。缺少链式入口时，先在低层补齐返回 `Self` 的 DSL，再改调用端。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">四、架构脉络与关键设计</span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-14" data-jobs-toc="v2">4.1、设计目的与职责划分</span><!-- jobs-toc:heading-end -->

以可配置内容单元组织跑马灯和轮播，方向、模式及单元尺寸策略决定布局和滚动，页面指示器独立配置，计时驱动与用户拖动需要协调。

### <span id="jobs-toc-heading-15" data-jobs-toc="v2">4.2、运行脉络</span><!-- jobs-toc:heading-end -->

提供内容与尺寸策略 → 布局单元 → 自动滚动或用户拖动 → 校正循环位置 → 更新页码

### <span id="jobs-toc-heading-16" data-jobs-toc="v2">4.3、关键设计与边界</span><!-- jobs-toc:heading-end -->

- fillBounds 模式会开启分页，不能把它和连续滚动视为同一种速度模型。
- 页面指示器默认不开启，内置位置与外部 [**SnapKit**](https://github.com/SnapKit/SnapKit) 约束闭包属于不同配置路径。
- 内容不足一屏、空内容、数据数量变化及 bounds 变化都会影响循环边界。
- 更新配置时应保留是否正在运行的含义，不能每次改方向都叠加一个计时器。

### <span id="jobs-toc-heading-17" data-jobs-toc="v2">4.4、阅读与重建顺序</span><!-- jobs-toc:heading-end -->

先读方向、模式和 itemSizeMode，再看单元布局、滚动校正与 PageControl 更新。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsMarqueeView.swift](<./JobsMarqueeView.swift>)

依赖与编译入口：[JobsMarqueeView.podspec](<./JobsMarqueeView.podspec>)。其中显式依赖声明包括 `JobsByUIKit`、`JobsSwiftTimer`、`JobsSwiftBaseDefines`、`JobsSwiftDSL`、`Kingfisher`、`SDWebImage`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-18" data-jobs-toc="v2">五、运行合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

跑马灯的开始、暂停和停止由页面生命周期控制；离开页面时停止长期动画，恢复时避免重复驱动。短文字不应强行滚动，文字/字体/宽度变化后重新计算布局。动态字体、横竖屏及 Reduce Motion 场景需由宿主选择合适的静态展示策略。


## <span id="jobs-toc-heading-19" data-jobs-toc="v2">六、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsMarqueeView --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
