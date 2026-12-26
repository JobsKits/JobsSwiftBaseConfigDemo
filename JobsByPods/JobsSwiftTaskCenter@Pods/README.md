# <span id="前言">`JobsSwiftTaskCenter`</span>

![Language Swift](https://img.shields.io/badge/language-Swift-0f766e) ![Type Task Scheduler](https://img.shields.io/badge/type-Task%20Scheduler-475569)

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、简介](#jobs-toc-heading-2)
- [二、✨ 特性](#jobs-toc-heading-3)
  - [1、完整任务生命周期](#jobs-toc-heading-4)
  - [2、Swift Concurrency 原生支持](#jobs-toc-heading-5)
  - [3、灵活调度策略](#jobs-toc-heading-6)
- [三、🚀 快速开始](#jobs-toc-heading-7)
- [四、📄 License](#jobs-toc-heading-8)
- [五、架构脉络与关键设计](#jobs-toc-heading-9)
  - [5.1、设计目的与职责划分](#jobs-toc-heading-10)
  - [5.2、运行脉络](#jobs-toc-heading-11)
  - [5.3、关键设计与边界](#jobs-toc-heading-12)
  - [5.4、阅读与重建顺序](#jobs-toc-heading-13)
- [六、使用合同与边界](#jobs-toc-heading-14)
- [七、生产交付与全量门禁](#jobs-toc-heading-15)

</details>
<!-- jobs-toc:end -->

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：122（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**延迟与重复任务**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsSwiftTaskCenter/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

将一次性和重复任务拆成执行计划、动作与等待。

**适用环境**　`JobsSwiftTaskCenter 0.0.1` · `iOS 12.0 及以上 · Swift 5.0`　[JobsSwiftTaskCenter.podspec](./JobsSwiftTaskCenter.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsSwiftTimer](../JobsSwiftTimer@Pods/官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsSwiftTaskCenter', :path => 'JobsByPods/JobsSwiftTaskCenter@Pods'
```

**调用示例**　在异步上下文中安排一次延迟 3 秒的动作。需要提前结束时调用 task.cancel()，取消后检查任务状态。

```swift
import JobsSwiftTaskCenter

let task = JobsPlan.after(JobsPeriod(3)).do {
    print("等待结束")
}
await task.waitUntilFinished()
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsSwiftTaskCenter"]
  P --> A["JobsPlan.after"]
  A --> B["到期执行动作"]
  P -.-> D["JobsSwiftTimer"]
```

**关键流程图**

```mermaid
flowchart LR
  A["延迟时间"] --> B["JobsPlan.after"] --> C["到期执行动作"] --> D["等待任务结束"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsSwiftTaskCenter.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsSwiftTaskCenter.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsSwiftTaskCenter@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。任务计划可独立遍历并按设定次数结束，异常周期与运算下溢会被修正。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「到期执行动作 → 等待任务结束」。** |
<!-- /component-guide -->

> 一个管理计划、执行与等待生命周期的 **Swift** 任务调度框架，专为 **Apple** 平台设计。内部状态受锁保护，业务 action 遵守调用方自己的并发合同。

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、简介 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* **`JobsSwiftTaskCenter`** 提供一套完整的 **任务调度模型 (Task Scheduling
  Model)**，用于在应用中统一管理：
  * 定时任务
  * 延迟任务
  * 重复任务
  * 任务生命周期
  * 执行事件流
  * 并发任务组合

* 底层使用 [**JobsSwiftTimer**]() 提供高精度定时能力，上层负责**任务调度、生命周期管理与执行观察**

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、✨ 特性 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-4" data-jobs-toc="v2">1、完整任务生命周期 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 任务拥有清晰的生命周期：`idle → running → suspended → cancelled / finished`
* 支持：
  * **suspend**
  * **resume**
  * **cancel**
  * **executeNow**
  * 生命周期观察

### <span id="jobs-toc-heading-5" data-jobs-toc="v2">2、`Swift Concurrency` 原生支持 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

* 完全支持 `Swift Concurrency`

  * `async / await`
  * `AsyncSequence`
  * `structured concurrency`
  * `Sendable`

* 示例：

  ```swift
  await task.waitUntilFinished()
  
  for await execution in task.executions() {
      print(execution)
  }
  ```

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">3、灵活调度策略 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> **`JobsSwiftTaskCenter`** 支持多种任务调度策略：

| 类型 | 示例 |
|---|---|
| **延迟执行** | `JobsPlan.after(.second * 5)` |
| **指定时间执行** | `JobsPlan.at(date)` |
| **立即执行** | `JobsPlan.now` |
| **定时执行** | `JobsPlan.every(.second)` |
| **限定次数** | `repeatCount` |
| **初始延迟** | `initialDelay` |
| **立即执行一次** | `fireImmediately` |

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">三、🚀 快速开始 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

``` swift
import JobsSwiftTaskCenter

let task = JobsPlan.after(.second * 2).do {
    print("2 秒后执行")
}
```

------------------------------------------------------------------------

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">四、📄 License <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

MIT

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">五、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">5.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在计时器之上建立任务计划与集中治理。JobsPeriod/JobsPlan 描述执行间隔，JobsTask 执行动作并维护生命周期，Center 与 Manager 管理实例和标签，执行及状态通过 AsyncSequence 向外观察。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">5.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

建立计划 → 创建并登记任务 → 按计划执行 → 产出执行或状态事件 → 暂停、取消或自然结束 → 移除观察与任务

下图用于说明主要关系；异常、退出与线程边界结合下一节阅读。

```mermaid
flowchart LR
    A["Period 与 Plan"] --> B["JobsTask"]
    B --> C["底层计时与动作执行"]
    D["Center 或 Manager"] -->|登记和控制| B
    B --> E["执行与生命周期事件"]
    E --> F["AsyncSequence 观察与组合"]
    D --> G["取消任务与清理观察"]
```

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">5.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 任务计划、一次执行和整体任务生命周期不同，重复次数结束不能只停止 UI 观察而留下底层计时。
- Center 可给同一实例多个标签，Manager 按任务项和标签提供治理，不能把两者的数据关系混为一个字典。
- 等待、取消和异步完成可能竞争，continuation 必须只恢复一次；锁用于内部状态，不应把任意业务闭包长时间放在锁内。
- filter、map、prefix、window、merge 等执行流组合不等于重新执行原任务，停止订阅与取消任务需要区分。
- 前后台状态接入不代表系统保证后台持续运行，计划时间仍需考虑应用挂起。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">5.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 Period/Plan 与 TaskLifecycle，再看 JobsTask 的调度和取消，随后读 Manager/Center，最后读执行流组合。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsTask.swift](<./JobsTask.swift>)
- [JobsTaskManager.swift](<./JobsTaskManager.swift>)
- [JobsTaskManagerExecutionStream.swift](<./JobsTaskManagerExecutionStream.swift>)
- [JobsTaskManagerStatusStream.swift](<./JobsTaskManagerStatusStream.swift>)
- [JobsDropFirstTaskExecutionSequence.swift](<./JobsDropFirstTaskExecutionSequence.swift>)

依赖与编译入口：[JobsSwiftTaskCenter.podspec](<./JobsSwiftTaskCenter.podspec>)。其中显式依赖声明包括 `JobsSwiftTimer`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">六、使用合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 等待执行次数返回实际发生的次数；任务提前结束或等待者被取消时，不会把目标次数当作已执行次数。等待者取消会及时退出，并且不会取消底层 `JobsTask`。
- `waitAny` 选出首个终态任务后撤销其余等待者；其余底层任务继续按自身生命周期运行。所有 continuation 只恢复一次。
- 每次执行完成同步 action 快照后唤醒已登记的次数等待者；新登记若发现次数已经达标可立即返回，次数等待不作为通用业务副作用完成屏障。执行序列通过注册的观察 action 产生事件；有限计划的最后一次事件可被 `executions()` 消费，随后才发布自然完成。
- `doAsync` 创建的子任务归属对应 JobsTask。自然 `finished` 等待这些子任务结束；`cancel` 传播取消并立即发布 `cancelled`，业务必须协作处理取消，已进入的清理仍可能继续。
- 同步 action 串行进入，业务回调和生命周期通知都在锁外。空闲时 executeNow 由调用线程立即处理；同一任务正在执行时的重入或并发 executeNow 只登记请求并返回，由当前执行者顺序处理，避免两个任务互相调用时死锁；action 中暂停保留下一时间片，恢复后继续。TaskCenter 对终态任务自动解除登记，不累积历史任务。
- Component 的 tag 读写受锁保护，整数秒转毫秒在溢出时饱和到受支持的时间范围。
- 自定义 Plan iterator 在同步状态事务中生成下一时间片，应只生成 `JobsPeriod`，不重入对应任务或等待其它需要该实例的操作。
- `JobsPeriod` 接受有限的 `0...1_000_000_000` 秒；非法时间归零。异步执行序列默认保留完整事件，长期高速流的消费与内存预算由调用方评估。


## <span id="jobs-toc-heading-15" data-jobs-toc="v2">七、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsSwiftTaskCenter --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
