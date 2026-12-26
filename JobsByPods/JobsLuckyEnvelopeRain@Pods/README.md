# `JobsLuckyEnvelopeRain`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、架构脉络与关键设计](#jobs-toc-heading-2)
  - [1.1、设计目的与职责划分](#jobs-toc-heading-3)
  - [1.2、运行脉络](#jobs-toc-heading-4)
  - [1.3、关键设计与边界](#jobs-toc-heading-5)
  - [1.4、阅读与重建顺序](#jobs-toc-heading-6)
- [二、运行合同与边界](#jobs-toc-heading-7)
- [三、生产交付与全量门禁](#jobs-toc-heading-8)

</details>
<!-- jobs-toc:end -->

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：62（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**红包雨动画**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsLuckyEnvelopeRain/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

用可点击的下落动画实现红包雨。

**适用环境**　`JobsLuckyEnvelopeRain 0.0.1` · `iOS 12.0 及以上 · Swift 5.0`　[JobsLuckyEnvelopeRain.podspec](./JobsLuckyEnvelopeRain.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[SnapKit](https://github.com/SnapKit/SnapKit)、[JobsSwiftTimer](../JobsSwiftTimer@Pods/官网/index.html)、[JobsByUIKit](../JobsByUIKit@Pods/官网/index.html)、[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)、[JobsSwiftBaseDefines](../JobsSwiftBaseDefines@Pods/官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsLuckyEnvelopeRain', :path => 'JobsByPods/JobsLuckyEnvelopeRain@Pods'
```

**调用示例**　rain 是已加入页面的 RedPacketRainView。页面离开时调用 stop(clear:)，点击次数只驱动界面，奖品以业务系统确认为准。

```swift
import JobsLuckyEnvelopeRain

rain.onPacketTap { _, count in
    print(count)
}
    .byStart()
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsLuckyEnvelopeRain"]
  P --> A["RedPacketRainView"]
  A --> B["下落与点击检测"]
  P -.-> D["SnapKit · JobsSwiftTimer 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["活动页面"] --> B["RedPacketRainView"] --> C["下落与点击检测"] --> D["返回累计点击次数"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsLuckyEnvelopeRain.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsLuckyEnvelopeRain.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsLuckyEnvelopeRain@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。红包雨允许将并发数量设为零，并会限制分配数量、修正非有限数值。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「下落与点击检测 → 返回累计点击次数」。** |
<!-- /component-guide -->

# <span id="前言">红包雨</span>

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

Jobs 自维护的 UIKit 配置统一使用 `JobsByUIKit` / `JobsSwiftDSL`；使用 `YES` 的源码显式依赖并导入 `JobsSwiftBaseDefines`。
红包绘制路径使用 `UIBezierPath.make(...)` 创建，实例操作使用 `JobsSwiftDSL` 链式 API。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-3" data-jobs-toc="v2">1.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

RedPacketRainConfig 提供生成与运动参数，RedPacketRainView 维护在场红包按钮、各自运动数据和累计点击数，通过计时器推进生成及下落。

### <span id="jobs-toc-heading-4" data-jobs-toc="v2">1.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

配置并开始 → 在数量限制内生成红包 → tick 更新运动 → 点击或离场后移除 → 停止或重置

### <span id="jobs-toc-heading-5" data-jobs-toc="v2">1.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- start、pause、resume、stop(clear:) 和 reset 的语义不同；reset 还要清空累计点击数。
- 生成节拍与下落速度共同决定在场数量，必须考虑并发上限和离场清理。
- 点击回调交付视图与累计数量，不代表奖励计算、中奖判断或发放已经完成。
- 暂停应同时考虑生成与既有红包运动，恢复不能额外创建重复驱动器。

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">1.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读配置，再跟踪 spawnPacketIfNeeded、updatePackets 和 removePacket，最后看停止与重置。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [红包雨视图.swift](<./红包雨视图.swift>)
- [红包雨配置.swift](<./红包雨配置.swift>)

依赖与编译入口：[JobsLuckyEnvelopeRain.podspec](<./JobsLuckyEnvelopeRain.podspec>)。其中显式依赖声明包括 `SnapKit`、`JobsSwiftTimer`、`JobsByUIKit`、`JobsSwiftDSL`、`JobsSwiftBaseDefines`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">二、运行合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

配置会归一化为有限正数：生成间隔 0.05～60 秒、下落时间 0.05～120 秒、单红包最大 1024 点、在场最多 500 个；并发上限为零表示不生成。运行中重新配置会更新生成定时器，已有红包保留生成时的运动参数。

手动 pause 暂停生成与运动；resume 修正各红包的起始时间，不会把暂停时长变成跳跃下落。resume 在尚未建立定时器时按 start 处理。stop(clear: false) 停止生成并允许现有红包落完；reset 清空运动和累计计数。页面结束时由宿主 stop/reset，奖励校验和发放仍由服务端负责。


## <span id="jobs-toc-heading-8" data-jobs-toc="v2">三、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

隐私清单通过独立资源 bundle 交付。单调运动计时使用 `SystemBootTime`（35F9.1）；该理由只用于库内时间间隔计算，宿主仍需核对业务采集与实际用途。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsLuckyEnvelopeRain --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
