# ⏱️ `JobsSwiftTimerMgr`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、定位](#jobs-toc-heading-2)
- [二、创建与控制](#jobs-toc-heading-3)
- [三、治理策略](#jobs-toc-heading-4)
  - [3.1、同 identifier 去重](#jobs-toc-heading-5)
  - [3.2、前后台策略](#jobs-toc-heading-6)
- [四、并发与线程保证](#jobs-toc-heading-7)
- [五、复用场景](#jobs-toc-heading-8)
- [六、验证](#jobs-toc-heading-9)
- [七、系统计时机制对比与 Manager 选型](#jobs-toc-heading-10)
  - [7.1、Manager 不替代内核选择](#jobs-toc-heading-11)
  - [7.2、四种内核怎么选](#jobs-toc-heading-12)
  - [7.3、经常被误当成 Timer 的 API](#jobs-toc-heading-13)
  - [7.4、场景决策顺序](#jobs-toc-heading-14)
  - [7.5、什么时候必须上 Manager](#jobs-toc-heading-15)
- [八、架构脉络与关键设计](#jobs-toc-heading-16)
  - [8.1、设计目的与职责划分](#jobs-toc-heading-17)
  - [8.2、运行脉络](#jobs-toc-heading-18)
  - [8.3、关键设计与边界](#jobs-toc-heading-19)
  - [8.4、阅读与重建顺序](#jobs-toc-heading-20)
- [九、使用合同与边界](#jobs-toc-heading-21)
- [十、生产交付与全量门禁](#jobs-toc-heading-22)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：183（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**计时器注册与去重**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsSwiftTimerMgr/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

按业务标识集中管理多个计时器。

**适用环境**　`JobsSwiftTimerMgr 0.1.0` · `iOS 12.0 及以上 · Swift 5.0`　[JobsSwiftTimerMgr.podspec](./JobsSwiftTimerMgr.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsSwiftTimer](../JobsSwiftTimer@Pods/官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsSwiftTimerMgr', :path => 'JobsByPods/JobsSwiftTimerMgr@Pods'
```

**调用示例**　在主线程可抛错上下文中执行。相同标识按替换策略处理，业务结束时调用 JobsSwiftTimerMgr.shared.stopAndRemove(identifier: id)。

```swift
import JobsSwiftTimer
import JobsSwiftTimerMgr

let id = "home.countdown"
let timer = try JobsSwiftTimerMgr.shared.create(kind: .foundation,
                                                identifier: id,
                                                config: JobsSwiftTimerConfig(interval: 1),
                                                dedupPolicy: .replace) {
    print("更新倒计时")
}
timer.start()
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsSwiftTimerMgr"]
  P --> A["JobsSwiftTimerMgr"]
  A --> B["按冲突策略注册"]
  P -.-> D["JobsSwiftTimer"]
```

**关键流程图**

```mermaid
flowchart LR
  A["计时标识与配置"] --> B["JobsSwiftTimerMgr"] --> C["按冲突策略注册"] --> D["按标识停止并移除"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 90/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsSwiftTimerMgr.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsSwiftTimerMgr.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsByPods/JobsSwiftTimerMgr@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 3 项，失败 0，跳过 0。缺少标识的计时器无法注册，重复注册按策略处理，清理旧计时器不会误删替代项。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「按冲突策略注册 → 按标识停止并移除」。** |
<!-- /component-guide -->

> `JobsSwiftTimerMgr` 负责 identifier 注册、受管生命周期句柄、去重和应用状态策略。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`JobsSwiftTimerMgr` 是 `JobsSwiftTimer` 之上的 identifier 管理层，负责原子注册、去重、生命周期派发、批量清理和前后台策略。单个 timer 的内核行为留在 `JobsSwiftTimer`，页面或列表内多个 timer 的编排放在 Manager。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、创建与控制 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
import JobsSwiftTimer
import JobsSwiftTimerMgr

let identifier = "home.countdown"
let config = JobsSwiftTimerConfig(
    interval: 1,
    repeats: true,
    queue: .main,
    runLoop: .main,
    runLoopMode: .common
)

let timer = try JobsSwiftTimerMgr.shared.create(
    kind: .foundation,
    identifier: identifier,
    config: config,
    dedupPolicy: .replace,
    backgroundPolicy: .pauseAndResume,
    scopeIdentifier: "home.page"
) {
    // 更新倒计时 UI
}

timer.start()
try JobsSwiftTimerMgr.shared.act(.pause, identifier: identifier)
try JobsSwiftTimerMgr.shared.act(.resume, identifier: identifier)
try JobsSwiftTimerMgr.shared.act(.cancel, identifier: identifier)
```

`.cancel` 会停止并移除；`.stop` 只停止，注册项仍可查询。

`create` 返回的是受管句柄：直接调用它的 `start`、`pause`、`resume`、`stop`，Manager 仍会同步 Entry 的手动 / 自动暂停状态。旧句柄在同 identifier 被替换后只能作用于自己的旧内核，不会误控制新注册项。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、治理策略 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-5" data-jobs-toc="v2">3.1、同 identifier 去重 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 策略 | 行为 |
| ---- | ---- |
| `.keepExisting` | 返回旧 timer，不覆盖旧配置和回调 |
| `.replace` | 原子替换注册项，再在锁外停止旧 timer |
| `.error` | 抛出 `duplicatedIdentifier` |

原子替换保证并发 `create` 时字典不会短暂缺失；停止旧 timer 不占用 Manager 锁，避免回调重入造成死锁。

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">3.2、前后台策略 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 策略 | 行为 |
| ---- | ---- |
| `.ignore` | 不干预 |
| `.pauseAndResume` | 失去活跃态即暂停，重新活跃只恢复自动暂停项 |
| `.cancel` | 后台停止并移除 |

Manager 接管应用状态治理后，会关闭具体 `JobsTimer` 自己的监听，避免双重暂停或恢复。每次 `start` / `resume` 后还会读取当前应用状态：即使 Timer 在应用已经 inactive / background 时才启动，策略也会立即生效；`.cancel` 仍只在真实 background 时停止并移除。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">四、并发与线程保证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `defaultDedupPolicy` 与注册字典均在锁内访问。
- `.cancel` 移除前会核对 Entry 身份，不会误删同 identifier 的并发替换项。
- `stopAndRemove(identifier:expectedTimer:)` 同时核对 identifier 与受管句柄；旧 Cell 的延迟清理不会误杀复用后的新 Timer。
- Scope 暂停使用独立的 `.scopePaused` 状态，只恢复 Scope 自己暂停的 Timer，不改变业务主动暂停状态。
- 非 GCD timer 的生命周期动作由 Manager 路由到主线程；GCD timer 保持可跨线程调用。
- 生命周期线程要求来自 `JobsSwiftTimerProtocol`，不再通过 `JobsTimer` 具体类型强转判断。
- Manager、受管句柄和具体 Timer 都声明了受锁保护的并发边界，便于 Swift 6 严格并发检查继续收口。
- `removeAll(stopAll: true)` 先取快照并清空注册表，再在锁外逐个停止。

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">五、复用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
let identifier = "cell.\(model.id)"
let scopeIdentifier = "countdown.page"

let timer = try? JobsSwiftTimerMgr.shared.create(
    kind: .foundation,
    identifier: identifier,
    config: JobsSwiftTimerConfig(interval: 1),
    dedupPolicy: .replace,
    scopeIdentifier: scopeIdentifier
) {
    // 用 model.endAt 重新计算剩余时间，不累计 tick
}
timer?.start()

// prepareForReuse / didEndDisplaying
if let timer {
    JobsSwiftTimerMgr.shared.stopAndRemove(
        identifier: identifier,
        expectedTimer: timer
    )
}

// viewWillDisappear / viewWillAppear / deinit
JobsSwiftTimerMgr.shared.pause(scopeIdentifier: scopeIdentifier)
JobsSwiftTimerMgr.shared.resume(scopeIdentifier: scopeIdentifier)
JobsSwiftTimerMgr.shared.stopAndRemove(scopeIdentifier: scopeIdentifier)
```

iOS 13 以上也保留同名 `async` 入口；当前内部仍按同步生命周期语义执行。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">六、验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
xcrun swiftc -frontend -parse JobsSwiftTimerMgr.swift JobsSwiftTimerMgrDefs.swift
```

```shell
xcodebuild -workspace JobsSwiftBaseConfigDemo.xcworkspace -scheme JobsSwiftTimerMgr -configuration Debug -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO build
```

应用测试 target 还覆盖受管句柄的手动暂停保护、并发替换后的旧句柄隔离、实例安全取消与 Scope 暂停恢复。

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">七、系统计时机制对比与 Manager 选型 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">7.1、Manager 不替代内核选择 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`JobsSwiftTimerMgr` 解决的是“谁拥有 Timer、如何查找、去重、暂停、恢复和清理”，不是把所有系统计时机制抹成同一种行为。日常所说的“iOS 系统 Timer”实际分属多个框架：

- `Timer` 位于 [**Foundation**](https://developer.apple.com/documentation/foundation/timer)，Objective-C 名称是 `NSTimer`。
- `DispatchSourceTimer` 位于 [**Dispatch**](https://developer.apple.com/documentation/dispatch/dispatchsourcetimer)。
- `CADisplayLink` 位于 [**QuartzCore**](https://developer.apple.com/documentation/quartzcore/cadisplaylink)。
- `CFRunLoopTimer` 位于 [**Core Foundation**](https://developer.apple.com/documentation/corefoundation/cfrunlooptimer)，并与 `Timer/NSTimer` toll-free bridged。

它们都不是硬实时机制，也都不会赋予 App 后台保活能力。Manager 创建 Timer 时仍要先按场景选择 `kind`。

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">7.2、四种内核怎么选 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 系统机制 | 调度模型 | 优势 | 代价与风险 | 推荐场景 | `JobsTimerKind` |
| ---- | ---- | ---- | ---- | ---- | ---- |
| `Timer/NSTimer` | 依赖指定线程的 RunLoop 与 Mode | API 简单；适合 UI 低频刷新；支持 `tolerance` 节能 | RunLoop 忙或 Mode 不匹配会延后；不是实时计时器；需处理失效与引用关系 | 轮播、验证码、普通 UI 倒计时 | `.foundation` |
| `DispatchSourceTimer` | 在指定 GCD Queue 上投递事件，不依赖 RunLoop | 可选择串行/并发队列；适合非 UI 调度；`leeway` 可平衡功耗 | suspend/resume/cancel 状态必须配平；仍受 QoS、系统负载和队列阻塞影响 | 心跳、轮询、缓存清理、工作队列节拍 | `.gcd` |
| `CADisplayLink` | 跟随显示刷新周期回调 | 与屏幕刷新协调；提供 `timestamp` / `targetTimestamp`；适配高刷屏 | 实际帧率会受硬件、低电量、温控和主线程负载影响；不适合业务倒计时 | 逐帧动画、进度绘制、视觉插值 | `.displayLink` |
| `CFRunLoopTimer` | Core Foundation 级 RunLoop Timer | 可显式控制 RunLoop、Mode、下一次触发时间与上下文 | C API 更冗长；所有权与线程亲和更容易出错；仍受 RunLoop 延迟 | 基础设施、需要精细 RunLoop 集成或 C/CF 互操作 | `.runLoop` |

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">7.3、经常被误当成 Timer 的 API <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| API | 适合 | 不适合 |
| ---- | ---- | ---- |
| `DispatchQueue.asyncAfter` | 一次性延迟执行 | 重复、暂停、恢复、统一生命周期管理 |
| `Task.sleep` / `Clock.sleep` | Swift 并发流程中的一次性、可取消等待；等待时不阻塞线程 | 页面多 Timer 注册表、OC 调用、天然重复调度 |
| `BGTaskScheduler` | 由系统择机执行后台刷新或维护任务 | 秒级准点触发、常驻后台 Timer |

### <span id="jobs-toc-heading-14" data-jobs-toc="v2">7.4、场景决策顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

1. 屏幕逐帧刷新选择 `.displayLink`。
2. 非 UI 工作队列、心跳或轮询选择 `.gcd`。
3. 主线程低频 UI 刷新选择 `.foundation`，并使用 `.common` Mode。
4. 需要直接控制 RunLoop Timer 或进行 Core Foundation 互操作时选择 `.runLoop`。
5. 只有一次延迟等待时使用 `Task.sleep` 或 `DispatchQueue.asyncAfter`，不创建受管重复 Timer。
6. App 被系统挂起后需要执行工作时，改用匹配业务资格的后台系统机制；任何 `kind` 都不是后台保活方案。

### <span id="jobs-toc-heading-15" data-jobs-toc="v2">7.5、什么时候必须上 Manager <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 单个对象私有、生命周期清楚、无需跨对象查找时，直接使用 `JobsTimer`。
- 同一业务可能重复创建 Timer 时，用 identifier + `dedupPolicy`。
- 列表复用时，用稳定 Model identifier，并使用 `expectedTimer` 精准解绑。
- 页面或业务域有多条 Timer 时，用 `scopeIdentifier` 整组 pause/resume/remove。
- 倒计时把绝对 `endAt` 作为时间真值，Timer 只触发重算；Manager 管物理 Timer，不承担业务时间真值。
- “更准”不等于硬实时；选择 GCD 只能避开 RunLoop Mode 影响，仍需面对队列阻塞、QoS、系统负载和 `leeway`。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-16" data-jobs-toc="v2">八、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-17" data-jobs-toc="v2">8.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在 JobsSwiftTimer 之上按 identifier 登记和治理物理计时器，提供保留、替换或报错的去重策略、Scope 分组控制与前后台暂停策略。受管包装层校验动作是否仍属于当前登记项。

### <span id="jobs-toc-heading-18" data-jobs-toc="v2">8.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

按标识创建 → 应用去重策略 → 登记并返回受管计时器 → 按标识或 Scope 控制 → 精准停止移除

下图用于说明主要关系；异常、退出与线程边界结合下一节阅读。

```mermaid
flowchart TD
    A["按 identifier 创建"] --> B{"已有登记项？"}
    B -->|否| C["登记新计时器"]
    B -->|是| D{"去重策略"}
    D -->|保留| E["返回已有项"]
    D -->|替换| C
    D -->|报错| F["交付冲突"]
    C --> G["按标识或 Scope 管理"]
    G --> H["清理时核对 expectedTimer"]
    H --> I["停止并移除对应项"]
```

### <span id="jobs-toc-heading-19" data-jobs-toc="v2">8.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 旧持有者可能在同标识已替换后清理，expectedTimer 用于确认仍是原对象，避免误杀新计时器。
- remove 不自动 stop，与 stopAndRemove 不同，重建时不能隐藏这一区别。
- 手动、Scope 和前后台暂停原因需分开，恢复 Scope 不应恢复业务手动暂停项。
- 锁保护登记与状态，实际生命周期动作还需遵循底层内核线程要求；不能在锁内执行任意回调。
- Manager 管理物理计时器，不管理业务剩余时长；页面倒计时仍以 endAt 为准。

### <span id="jobs-toc-heading-20" data-jobs-toc="v2">8.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 Defs 的策略，再看 create 与 ManagedTimer 的当前项校验，最后看 expectedTimer、Scope 和应用状态治理。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsSwiftTimerMgr.swift](<./JobsSwiftTimerMgr.swift>)
- [JobsSwiftTimerMgrDefs.swift](<./JobsSwiftTimerMgrDefs.swift>)

依赖与编译入口：[JobsSwiftTimerMgr.podspec](<./JobsSwiftTimerMgr.podspec>)。其中显式依赖声明包括 `JobsSwiftTimer`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-21" data-jobs-toc="v2">九、使用合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 托管计时器沿用 `JobsSwiftTimer` 的规范化时间配置与生命周期门面；暂停、恢复和停止保持现有已治理语义。
- 业务回调内部的可变数据由调用方负责隔离；统一队列与回调校验不把任意捕获对象变成 `Sendable`。
- 宿主的真实 Timer / TimerMgr 回归覆盖并发投递；独立 Task/Worker 测试中的计时器 fixture 只用于上层状态机。
- 管理句柄的 `fireOnce()` 先按实例身份移除 Manager 注册，再停止底层内核，并在配置队列交付一次当前 `tick`、随后可选 `finish`；不要求先启动。终态投递持有回调快照，所以提前移除注册不会丢失最后一次 tick；旧句柄不能借此移除同 identifier 的替代实例。


## <span id="jobs-toc-heading-22" data-jobs-toc="v2">十、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsSwiftTimerMgr --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
