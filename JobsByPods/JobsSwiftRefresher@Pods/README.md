# <span id="前言">`JobsSwiftRefresher`</span>

![Language Swift](https://img.shields.io/badge/language-Swift-0f766e) ![Type Pull to Refresh](https://img.shields.io/badge/type-Pull%20to%20Refresh-475569)

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [JobsFuseAnimation 插件热插拔](#jobs-toc-heading-2)
- [一、简介](#jobs-toc-heading-3)
- [二、使用方式](#jobs-toc-heading-4)
  - [1、UITableView（演示垂直）](#jobs-toc-heading-5)
  - [2、UICollectionView（演示水平）collectionView](#jobs-toc-heading-6)
- [三、未尽事宜](#jobs-toc-heading-7)
- [四、其他](#jobs-toc-heading-8)
- [五、特别鸣谢](#jobs-toc-heading-9)
- [Jobs DSL 调用约定](#jobs-toc-heading-10)
- [六、架构脉络与关键设计](#jobs-toc-heading-11)
  - [6.1、设计目的与职责划分](#jobs-toc-heading-12)
  - [6.2、运行脉络](#jobs-toc-heading-13)
  - [6.3、关键设计与边界](#jobs-toc-heading-14)
  - [6.4、阅读与重建顺序](#jobs-toc-heading-15)
- [七、运行合同与边界](#jobs-toc-heading-16)
- [八、生产交付与全量门禁](#jobs-toc-heading-17)

</details>
<!-- jobs-toc:end -->

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：227（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**滚动视图刷新**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsSwiftRefresher/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

给滚动视图安装纵向或横向刷新与加载。

**适用环境**　`JobsSwiftRefresher 0.0.1` · `iOS 12.0 及以上 · Swift 5.0`　[JobsSwiftRefresher.podspec](./JobsSwiftRefresher.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[SnapKit](https://github.com/SnapKit/SnapKit)、[JobsByUIKit](../JobsByUIKit@Pods/官网/index.html)、[JobsSwiftBaseDefines](../JobsSwiftBaseDefines@Pods/官网/index.html)、[JobsSwiftBlock](../JobsSwiftBlock@Pods/官网/index.html)、[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)、[JobsFuseAnimation](../JobsFuseAnimation@Pods/官网/index.html)、[lottie-ios](https://github.com/airbnb/lottie-ios)、[SDWebImage](https://github.com/SDWebImage/SDWebImage)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsSwiftRefresher', :path => 'JobsByPods/JobsSwiftRefresher@Pods'
```

**调用示例**　scrollView 为 UIScrollView。宿主的 reloadItems() 完成后调用 switchRefreshHeader(to: .normal)，失败时传入 .failed。

```swift
import UIKit
import JobsSwiftRefresher

scrollView.byRefreshHeader(trigger: 64) { [weak self] in
    self?.reloadItems()
}
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsSwiftRefresher"]
  P --> A["byRefreshHeader"]
  A --> B["请求新数据"]
  P -.-> D["SnapKit · JobsByUIKit 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["下拉列表"] --> B["byRefreshHeader"] --> C["请求新数据"] --> D["switchRefreshHeader 结束刷新"]
```

**数据库与版本**　刷新动画可读取本地素材，组件本身不保存列表数据，不独立建业务库。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsSwiftRefresher.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsSwiftRefresher.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsSwiftRefresher@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。左右刷新与加载更多的职责可互换，上下方向的行为保持不变，提示音名称会去除首尾空白。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「请求新数据 → switchRefreshHeader 结束刷新」。** |
<!-- /component-guide -->

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">JobsFuseAnimation 插件热插拔 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`JobsSwiftRefresher` 只持有状态机和动画槽位；具体表现由 `JobsFuseAnimation` 的 `JobsRefreshAnimatorProtocol` 提供。系统菊花、单图、多图定时轮播、GIF、Lottie、今日头条和抖音都是同级插件。配置阶段可以直接注入，挂载后也可以原位替换，不会重建或打断当前刷新状态。

```swift
scrollView.byRefreshHeader(
    animator: JobsTodayNewsRefreshView(config: JobsTodayNewsRefreshConfig()),
    container: self,
    height: 72,
    trigger: 64
) {
    // 刷新任务
}

scrollView.byReplaceRefreshAnimator(
    JobsDouyinRefreshView(config: JobsDouyinRefreshConfig()),
    at: .header
)
```

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">一、简介 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 开发动机 ➤ 逐步舍弃[**MJRefresh**](https://github.com/CoderMJLee/MJRefresh)
  * 年久失修，不更新维护
  * OC代码，需要上升到纯Swift支持
  * 里面存在很多废弃代码
  * 不兼容[**Lottie**](https://github.com/airbnb/lottie-ios)动画，需要额外开支
  * 不支持水平方向的刷新和拉新
  * 不支持阿拉伯习惯（从右往左）
* 已实现功能
  * 横向 / 纵向的刷新和拉新
  * 支持显示最近一次的刷新的时间
  * 支持静默刷新和拉新  ➤ 隐藏刷新的头部和拉新的尾部
  * 支持[**Lottie**](https://github.com/airbnb/lottie-ios)动画  ➤ 如果没有配置[**Lottie**](https://github.com/airbnb/lottie-ios)动画则回退到普通模式
  * 拉动到触发实际操作的时候，有用户感官反馈
    * 震动反馈 ➤ 可以开启 / 关闭
    * 播放声音 ➤ 支持**文件全名**和**主文件名**
    * 支持 ScrollView 全局配置，也支持 Header / Footer / Left / Right 独立配置

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">二、使用方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-5" data-jobs-toc="v2">1、`UITableView`（演示垂直） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
private lazy var tableView: UITableView = {
    UITableView(frame: .zero, style: .plain)
        .byRowHeight(52)
        .byTableFooterView(UIView())
        .byDataSource(self)
        .byAddTo(view) { [unowned self] make in
            make.top.equalTo(collectionView.snp.bottom)
            make.left.right.equalToSuperview()
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
        }
        .showRefreshHeaderInfo(YES)   // 竖向Header + 横向Left
        .showRefreshFooterInfo(NO)  // 竖向Footer + 横向Right
        .setHeaderLottie(.custom(.init(animationName: "LottieLogo1")))
        .setFooterLottie(.disabled) // 强制 footer 回退菊花（即使全局配置了）
        .setHeaderRefreshFeedback(
            JobsRefreshFeedback(
                enablesHaptics: true,
                soundFileName: "Sound.wav"
            )
        )
        // 下拉刷新 Header
        .byRefreshHeader(component: JobsDefaultHeader(),
                         container: self,
                         trigger: 66) { [weak self] in
            guard let self else {
                return
            }
            onMainAsync(self) { vc in
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                self.rows = 20
                self.tableView.byReloadData()
                self.tableView.switchRefreshHeader(to: .normal)
                self.tableView.switchRefreshFooter(to: .normal) // 复位“无更多”
            }
        }
        // 上拉加载 Footer
        .byRefreshFooter(component: JobsDefaultFooter(),
                         container: self,
                         trigger: 66) { [weak self] in
            guard let self else {
                return
            }
            onMainAsync(self) { vc in
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                if self.rows < 60 {
                    self.rows += 20
                    self.tableView.byReloadData()
                    self.tableView.switchRefreshFooter(to: .normal)
                } else {
                    self.tableView.switchRefreshFooter(to: .noMoreData)
                }
            }
        }
}()
```

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">2、`UICollectionView`（演示水平）collectionView <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
private lazy var collectionView: UICollectionView = {
    UICollectionView(frame: .zero, collectionViewLayout: hLayout)
        .byDataSource(self)
        .byDelegate(self)
        .byRegisterCell(HCell.self)
        .byBackgroundView(nil)
        .byShowsHorizontalScrollIndicator(false)
        .byAlwaysBounceHorizontal(true)// 即使不满一屏也允许左右拉
        .byAddTo(view) { [unowned self] make in
            make.left.right.equalToSuperview()
            make.height.equalTo(topHeight)
            if view.jobs_hasVisibleTopBar() {
                make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
            } else {
                make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
            }
        }
				.showRefreshHeaderInfo(NO)   // 竖向Header + 横向Left
				.showRefreshFooterInfo(YES)  // 竖向Footer + 横向Right
        .setLeftLottie(.custom(.init(animationName: "9squares_AlBoardman")))
        .setRightLottie(.inherit)     // 继承全局（没有全局就回退菊花）
        .enableRefreshHaptics(true)
        .setRefreshSound("Sound.wav") 
        // 左侧拉：比如“上一页/回退”
        .bySideRefresh(with: JobsDefaultLeftRefresher(),
                       container: self,
                       at: .left,
                       trigger: 70) { [weak self] in
            guard let self else {
                return
            }
            onMainAsync(self) { vc in
                try? await Task.sleep(nanoseconds: 900_000_000)
                // 模拟“刷新完成”：减少一个 item 并刷新
                self.hItems = max(8, self.hItems - 1)
                self.collectionView.byReloadData()
                self.collectionView.switchSideRefresh(.left, to: .normal)
            }
        }
        // 右侧拉：比如“下一页/加载更多卡片”
        .bySideRefresh(with: JobsDefaultRightRefresher(),
                       container: self,
                       at: .right,
                       trigger: 70) { [weak self] in
            guard let self else {
                return
            }
            onMainAsync(self) { vc in
                try? await Task.sleep(nanoseconds: 900_000_000)
                self.hItems += 3
                self.collectionView.byReloadData()
                self.collectionView.switchSideRefresh(.right, to: .normal)
            }
        }
}()
```

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">三、未尽事宜 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 需要支持阿拉伯方式，即：
  * 从左到右拉 ➤ 拉新
  * 从右往左拉 ➤ 刷新

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">四、其他 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 附：[⏬ **Lottie** 动画文件下载](https://lottiefiles.com/)
* [演示**Demo**](https://github.com/JobsKits/JobsSwiftBaseConfigDemo)

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">五、特别鸣谢 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* [**MJRefresh**](https://github.com/CoderMJLee/MJRefresh) ➤ 关键词：纵向刷新、**Objc**
* [**XZMRefresh**](https://github.com/xiezhongmin/XZMRefresh) ➤ 关键词：横向刷新、参考[**MJRefresh**](https://github.com/CoderMJLee/MJRefresh)、**Objc**
* [**CollectionViewSideRefresh**](https://github.com/dangercheng/CollectionViewSideRefresh) ➤ **Objc**
* [**DGElasticPullToRefresh**](https://github.com/gontovnik/DGElasticPullToRefresh) ➤ **Swift**
* [**ESPullToRefresh**](https://github.com/eggswift/pull-to-refresh) ➤ **Swift**

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">Jobs DSL 调用约定 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Pod 内 Jobs 自维护代码统一采用“一镜到底”：同一配置语义的主对象只作为链起点出现一次；子对象通过宿主级 `byXxx` 或配置闭包继续收口。缺少链式入口时，先在低层补齐返回 `Self` 的 DSL，再改调用端。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">六、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">6.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

通过 UIScrollView 扩展挂接代理，在上、下、左、右槽位追踪滚动距离与刷新状态。组件定义状态和表现接口，Proxy 管理阈值、占位 inset 和业务动作，动画容器只适配 JobsFuseAnimation。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">6.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

挂载槽位 → 观察滚动 → 下拉进度到达就绪 → 释放触发刷新 → 宿主结束或报错 → 恢复 inset 与表现

下图用于说明主要关系；异常、退出与线程边界结合下一节阅读。

```mermaid
flowchart TD
    A["观察滚动距离"] --> B["下拉进度"]
    B --> C{"达到阈值并释放？"}
    C -->|否| A
    C -->|是| D["刷新状态与 inset 占位"]
    D --> E["业务回调发起加载"]
    E --> F{"宿主交付结果"}
    F -->|结束| G["收尾并恢复 inset"]
    F -->|失败或无更多| H["对应终态与表现"]
    G --> A
    D -.-> I["动画插件消费当前阶段"]
```

### <span id="jobs-toc-heading-14" data-jobs-toc="v2">6.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- idle、pulling、ready、refreshing、ending、failed、disabled、noMore、removed 是不同状态，不能只有开始和停止两个布尔值。
- 刷新占用的 inset 必须在结束、禁用或移除时正确恢复，不能覆盖宿主原有边距。
- 换动画插件应保留当前槽位、阈值和刷新状态，并同步当前阶段，不能重建整个状态机。
- 动画结束不代表请求结束；业务需要显式回报结束、失败或没有更多数据。
- Lottie、GIF 等扩展依赖可能来自可选 subspec，应按使用范围接入。

### <span id="jobs-toc-heading-15" data-jobs-toc="v2">6.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 Enums 与 UIScrollView 入口，再看 Proxy 的观察、状态和 inset，最后读 Component 与 AnimatorContainerView。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsRefreshAnimatorContainerView.swift](<./JobsRefreshAnimatorContainerView.swift>)
- [UIScrollView+JobsSwiftRefresher.swift](<./UIScrollView+JobsSwiftRefresher.swift>)
- [JobsRefreshComponent.swift](<./JobsRefreshComponent.swift>)
- [JobsRefreshDefaultSkins.swift](<./JobsRefreshDefaultSkins.swift>)
- [JobsRefreshEnums.swift](<./JobsRefreshEnums.swift>)

依赖与编译入口：[JobsSwiftRefresher.podspec](<./JobsSwiftRefresher.podspec>)。其中显式依赖声明包括 `SnapKit`、`JobsByUIKit`、`JobsSwiftBaseDefines`、`JobsSwiftBlock`、`JobsSwiftDSL`、`JobsFuseAnimation`、`lottie-ios`、`SDWebImage`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">七、运行合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

每个刷新槽位单独记录自己对 contentInset 的实际贡献。替换整个槽位会先 detach 旧代理并恢复该贡献；原位替换 animator 保留槽位状态。刷新中修改组件高度不会改变应恢复的旧贡献，也不会覆盖宿主后续独立增加的边距。负 inset 保留原值，不强制裁剪成零。

结束动画使用代次校验：重启、重置、禁用、移除后的旧完成回调不能覆盖新状态。`byNoMore` 在刷新中会先结束并恢复 inset，再落到 noMore。trigger 必须为有限正数，否则按 60 处理。业务在请求成功、失败、空页或取消时显式结束刷新；动画本身不代替请求状态。


## <span id="jobs-toc-heading-17" data-jobs-toc="v2">八、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

每个显式 subspec 同步继承生产排除集合，避免只消费子模块时带入测试/示例源码。

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsSwiftRefresher --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
