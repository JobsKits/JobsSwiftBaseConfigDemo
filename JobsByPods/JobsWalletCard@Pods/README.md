# `JobsWalletCard`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [定位](#jobs-toc-heading-2)
- [开合模式](#jobs-toc-heading-3)
- [目录](#jobs-toc-heading-4)
- [验证](#jobs-toc-heading-5)
- [Jobs DSL 调用约定](#jobs-toc-heading-6)
- [一、架构脉络与关键设计](#jobs-toc-heading-7)
  - [1.1、设计目的与职责划分](#jobs-toc-heading-8)
  - [1.2、运行脉络](#jobs-toc-heading-9)
  - [1.3、关键设计与边界](#jobs-toc-heading-10)
  - [1.4、阅读与重建顺序](#jobs-toc-heading-11)
- [二、运行合同与边界](#jobs-toc-heading-12)
- [三、生产交付与全量门禁](#jobs-toc-heading-13)

</details>
<!-- jobs-toc:end -->

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：94（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**钱包卡片堆叠**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsWalletCard/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

用可展开的卡片堆叠展示钱包列表。

**适用环境**　`JobsWalletCard 1.0.0` · `iOS 12.0 及以上 · Swift 5.0`　[JobsWalletCard.podspec](./JobsWalletCard.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsByUIKit](../JobsByUIKit@Pods/官网/index.html)、[JobsSwiftBaseDefines](../JobsSwiftBaseDefines@Pods/官网/index.html)、[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)、[SnapKit](https://github.com/SnapKit/SnapKit)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsWalletCard', :path => 'JobsByPods/JobsWalletCard@Pods'
```

**调用示例**　cards 为已脱敏的 JobsWalletCardModel 数组。替换数据或改变展开模式前先处理需要保留的选中状态。

```swift
import JobsWalletCard

let wallet = JobsWalletCardView().byCards(cards)
    .byExpansionMode(.individual)
    .onSelectCard { _, index in
        print(index)
    }
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsWalletCard"]
  P --> A["JobsWalletCardView"]
  A --> B["展开当前卡片"]
  P -.-> D["JobsByUIKit · JobsSwiftBaseDefines 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["脱敏卡片模型"] --> B["JobsWalletCardView"] --> C["展开当前卡片"] --> D["选中或添加回调"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 90/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsWalletCard.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsWalletCard.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsByPods/JobsWalletCard@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。切换卡片展开模式会清除旧的展开状态，未关联集合视图时无法单独展开卡片。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「展开当前卡片 → 选中或添加回调」。** |
<!-- /component-guide -->

# <span id="前言">JobsWalletCard</span>

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`JobsWalletCard` 把钱包银行卡堆叠 UI、卡片 Cell、Header、添加银行卡入口、布局动画与开合状态统一封装为一个本地 Pod。业务层只负责传入卡片数据和响应点击回调。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">开合模式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `.individual`：缺省模式。只展开当前点击卡片与下一张卡片之间的间距；再次点击同一张卡片时收起。
- `.all`：点击任意银行卡都会在“全部展开”和“全部收起”之间切换。

```swift
import JobsWalletCard

let walletView = JobsWalletCardView()
    .byCards(cards)
    .byExpansionMode(.individual) // 可省略，缺省就是当前单卡模式
    .onSelectCard { card, index in
        print(card.bankName, index)
    }
    .onAddCard {
        print("添加银行卡")
    }
```

启用全部开合：

```swift
walletView.byExpansionMode(.all)
```

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">目录 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsWalletCard@Pods/
├── Core/
│   ├── JobsWalletAddCardCell/
│   ├── JobsWalletCardCell/
│   ├── JobsWalletCardExpansionMode/
│   ├── JobsWalletCardLayout/
│   ├── JobsWalletCardLayoutDelegate/
│   ├── JobsWalletCardModel/
│   ├── JobsWalletCardView/
│   └── JobsWalletSectionHeaderView/
├── JobsWalletCard.podspec
└── README.md
```

当前没有独立资源，不创建空 `Resource`。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c JobsWalletCard.podspec
pod install --no-repo-update
xcodebuild -workspace JobsSwiftBaseConfigDemo.xcworkspace -scheme JobsWalletCard -sdk iphonesimulator -destination 'generic/platform=iOS Simulator' build
```

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">Jobs DSL 调用约定 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Pod 内 Jobs 自维护代码统一采用“一镜到底”：同一配置语义的主对象只作为链起点出现一次；子对象通过宿主级 `byXxx` 或配置闭包继续收口。缺少链式入口时，先在低层补齐返回 `Self` 的 DSL，再改调用端。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">1.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

以卡片模型、Cell、自定义 CollectionView 布局和外层视图组成钱包式层叠展示，附有添加卡片入口和分组标题。布局负责卡片开合，模型和 Cell 负责内容。

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">1.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

提供卡片数据 → 创建卡片及添加入口 → 布局层叠 → 点击切换开合 → 回调业务或刷新数据

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">1.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 单卡模式只展开当前卡片与下一张之间的间距，全部开合模式则由任意卡片统一切换；重建时应按实际枚举命名保留两种规则。
- 展开状态属于布局状态，模型内容变化与布局刷新需要协调，不能仅修改 Cell frame。
- 添加入口只是交互，不等于库内包含绑卡、支付或账户系统。
- 涉及卡号等敏感展示时由业务确定脱敏规则，不能把 Demo 数据当成生产存储方案。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">1.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 Model、ExpansionMode 和 Layout，再看 CardCell、AddCardCell，最后看 CardView 的数据和点击分发。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [Core/JobsWalletCardModel/JobsWalletCardModel.swift](<./Core/JobsWalletCardModel/JobsWalletCardModel.swift>)
- [Core/JobsWalletCardView/JobsWalletCardView.swift](<./Core/JobsWalletCardView/JobsWalletCardView.swift>)
- [Core/JobsWalletSectionHeaderView/JobsWalletSectionHeaderView.swift](<./Core/JobsWalletSectionHeaderView/JobsWalletSectionHeaderView.swift>)
- [Core/JobsWalletAddCardCell/JobsWalletAddCardCell.swift](<./Core/JobsWalletAddCardCell/JobsWalletAddCardCell.swift>)
- [Core/JobsWalletCardCell/JobsWalletCardCell.swift](<./Core/JobsWalletCardCell/JobsWalletCardCell.swift>)

依赖与编译入口：[JobsWalletCard.podspec](<./JobsWalletCard.podspec>)。其中显式依赖声明包括 `JobsByUIKit`、`JobsSwiftBaseDefines`、`JobsSwiftDSL`、`SnapKit`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">二、运行合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

银行卡数据由宿主 API 提供，`byCards` 替换数据并重置开合状态；空集合且关闭“添加卡”入口时显示 JobsEmptyAuto，点击回调 `onReload` 请求重新加载。保留添加入口时，它仍是一个可操作列表项。添加、选择回调只交付用户意图，卡信息校验与持久化由业务处理。金额和完整卡号不应通过调试文案泄露。


## <span id="jobs-toc-heading-13" data-jobs-toc="v2">三、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsWalletCard --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
