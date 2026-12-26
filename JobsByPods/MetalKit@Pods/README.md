# `JobsSwiftMetalKit`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [DSL 迁移说明](#%E5%89%8D%E8%A8%80)
- [一、架构脉络与关键设计](#jobs-toc-heading-3)
  - [1.1、设计目的与职责划分](#jobs-toc-heading-4)
  - [1.2、运行脉络](#jobs-toc-heading-5)
  - [1.3、关键设计与边界](#jobs-toc-heading-6)
  - [1.4、阅读与重建顺序](#jobs-toc-heading-7)
- [二、稳定性与编译验收](#jobs-toc-heading-8)
- [三、生产交付与全量门禁](#jobs-toc-heading-9)

</details>
<!-- jobs-toc:end -->

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：62（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**Metal 采样与深度配置**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsSwiftMetalKit/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

为 Metal 描述符提供可复用的配置预设。

**适用环境**　`JobsSwiftMetalKit 0.1.0` · `iOS 12.0 及以上 · Swift 5.0`　[JobsSwiftMetalKit.podspec](./JobsSwiftMetalKit.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsSwiftMetalKit', :path => 'JobsByPods/MetalKit@Pods'
```

**调用示例**　目录名是 MetalKit@Pods，导入名为 JobsSwiftMetalKit。配合系统 Metal 调用 MTLSamplerDescriptor.videoLinearClamp(aniso:)，再由设备创建采样状态。

```swift
import Metal
import JobsSwiftMetalKit

let sampler = MTLSamplerDescriptor.videoLinearClamp(aniso: 8)
print(sampler.maxAnisotropy)
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsSwiftMetalKit"]
  P --> A["MTLSamplerDescriptor"]
  A --> B["应用线性过滤和边界预设"]
  P -.-> D["JobsSwiftDSL"]
```

**关键流程图**

```mermaid
flowchart LR
  A["纹理采样需求"] --> B["MTLSamplerDescriptor"] --> C["应用线性过滤和边界预设"] --> D["返回采样描述符"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsSwiftMetalKit.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsSwiftMetalKit.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/MetalKit@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。深度描述符经链式配置后仍是原对象，视频采样预设会限制各向异性等级。 |
| 应用联验 | 0 / 5 |  **待验证真机 GPU 上的采样与深度测试。** |
<!-- /component-guide -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。


## <span id="前言">DSL 迁移说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span>

- 本 Pod 原有的链式 DSL / 点语法封装已经抽离到 `JobsSwiftDSL`。
- 继续使用 `byXxx(...)`、`dsl { ... }` 这类语法时，请在调用文件显式 `import JobsSwiftDSL`。
- 本 Pod 保留薄桥接文件和 `JobsSwiftDSL` 依赖，用于兼容旧代码的过渡期。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-4" data-jobs-toc="v2">1.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

这个本地 Pod 保留 JobsSwiftMetalKit 模块入口，原有 MetalKit 对象 DSL 已迁到 JobsSwiftDSL。当前目录并不实现 GPU 渲染管线或 Shader 引擎。

### <span id="jobs-toc-heading-5" data-jobs-toc="v2">1.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

引入兼容模块 → 到 JobsSwiftDSL 获取 MetalKit 扩展 → 配置系统对象 → 宿主执行渲染

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">1.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 本地 Pod 名 MetalKit 与系统框架名称相同，理解依赖时需区分本地包装和 Apple 系统框架。
- 重建应恢复桥接关系和所需配置入口，不要凭空新增着色器、资源管理或渲染循环。
- 调用 byXxx 等方法按原文显式导入 JobsSwiftDSL，并核对实际可用系统类型。

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">1.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 JobsSwiftMetalKit.swift 和 podspec，再看 JobsSwiftDSL/MetalKit 下的扩展。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsSwiftMetalKit.swift](<./JobsSwiftMetalKit.swift>)

依赖与编译入口：[JobsSwiftMetalKit.podspec](<./JobsSwiftMetalKit.podspec>)。其中显式依赖声明包括 `JobsSwiftDSL`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。


## <span id="jobs-toc-heading-8" data-jobs-toc="v2">二、稳定性与编译验收 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

真实 Pod / Scheme 名为 `JobsSwiftMetalKit`。该模块保留 JobsSwiftDSL 的 MetalKit 桥接，生产 target 显式排除测试、Demo 和临时文件。PNPlayer 的资源失败传播和生命周期由 JobsBy3rdTools 的播放器层承接。

从宿主工程根目录执行单模块编译：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsSwiftMetalKit --skip-host
```

完整入口按 Pod → 宿主顺序构建，日志和 DerivedData 位于临时目录，不能把 Parse 成功视为模块编译成功。最低系统与集成形式以 Podspec / 消费工程为准；当前宿主按 iOS 15.6 构建。


## <span id="jobs-toc-heading-9" data-jobs-toc="v2">三、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsSwiftMetalKit --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
