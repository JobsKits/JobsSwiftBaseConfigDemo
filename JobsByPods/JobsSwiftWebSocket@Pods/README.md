# `JobsSwiftWebSocket`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、默认策略](#jobs-toc-heading-2)
- [二、接入示例](#jobs-toc-heading-3)
- [三、架构脉络与关键设计](#jobs-toc-heading-4)
  - [3.1、设计目的与职责划分](#jobs-toc-heading-5)
  - [3.2、运行脉络](#jobs-toc-heading-6)
  - [3.3、关键设计与边界](#jobs-toc-heading-7)
  - [3.4、阅读与重建顺序](#jobs-toc-heading-8)
- [四、线程、资源与参数合同](#jobs-toc-heading-9)
- [五、生产交付与全量门禁](#jobs-toc-heading-10)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：93（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**WebSocket 长连接**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsSwiftWebSocket/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

管理基于 URLSession 的 WebSocket 长连接。

**适用环境**　`JobsSwiftWebSocket 1.0.0` · `iOS 13.0 及以上 · Swift 5.0`　[JobsSwiftWebSocket.podspec](./JobsSwiftWebSocket.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　清单未列出额外的包依赖。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsSwiftWebSocket', :path => 'JobsByPods/JobsSwiftWebSocket@Pods'
```

**调用示例**　socketURL 是业务服务的 wss 地址。宿主持续持有 client，按业务约定处理鉴权和消息，退出时调用 disconnect()。

```swift
import JobsSwiftWebSocket

let client = JobsSwiftWebSocketClient()
client.onStateChange = { state in
    print(state)
}
client.connect(to: socketURL)
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsSwiftWebSocket"]
  P --> A["JobsSwiftWebSocketClient"]
  A --> B["建连与心跳"]
```

**关键流程图**

```mermaid
flowchart LR
  A["业务连接地址"] --> B["JobsSwiftWebSocketClient"] --> C["建连与心跳"] --> D["状态和消息回调"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 90/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsSwiftWebSocket.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsSwiftWebSocket.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsByPods/JobsSwiftWebSocket@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。非 WebSocket 协议地址在联网前被拒绝，连接前发送会返回失败且不会自动建连。 |
| 应用联验 | 0 / 5 |  **待验证宿主断网、重连及超时恢复。** |
<!-- /component-guide -->

> `JobsSwiftWebSocket` 是基于 [**URLSessionWebSocketTask**](https://developer.apple.com/documentation/foundation/urlsessionwebsockettask) 的轻量 WebSocket Pod，只封装连接生命周期、收包循环、线程切换、心跳、退避重连和状态回调，不介入业务协议、鉴权或消息模型。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、默认策略 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 心跳间隔：30 秒；`pongTimeout` 默认 10 秒，超时进入断线恢复。
- 自动重连：默认开启。
- 退避序列：1、2、4、8、16 秒。
- 最大重连次数：5 次。
- 状态、消息和发送完成回调统一切回主线程。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、接入示例 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
import JobsSwiftWebSocket

private let webSocketClient = JobsSwiftWebSocketClient()

webSocketClient.onStateChange = { state in
    print(state)
}
webSocketClient.onTextMessage = { text in
    print("← \(text)")
}
webSocketClient.connect(
    to: URL(string: "wss://ws.postman-echo.com/raw")!
)
webSocketClient.send(text: "Hello WebSocket") { result in
    print(result)
}
```

主动退出页面时调用 `disconnect()`，它会停止心跳并取消待执行的自动重连。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-5" data-jobs-toc="v2">3.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

基于 URLSessionWebSocketTask 封装连接、持续接收、心跳、退避重连与状态回调。业务消息模型、认证和协议解释留给宿主，客户端只管理传输生命周期。

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">3.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

发起连接 → 握手成功 → 接收消息并继续下一次接收 → 心跳检查 → 失败退避重连或主动断开

下图用于说明主要关系；异常、退出与线程边界结合下一节阅读。

```mermaid
flowchart TD
    A["connect"] --> B["建立连接"]
    B --> C["持续接收与心跳"]
    C -->|收到消息| D["交付消息"]
    D --> C
    C -->|异常结束| E{"允许继续重连？"}
    E -->|是| F["退避等待"]
    F --> B
    E -->|否| G["失败状态"]
    H["主动 disconnect"] --> I["停止心跳并取消重连"]
```

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">3.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 接收 API 每次返回一条消息，需要继续安排下一轮，不能收到一条后就停止监听。
- 主动 disconnect 会停止心跳并取消待重连任务，与异常断线后的自动恢复不同。
- 默认心跳 30 秒、重连最多 5 次，退避为 1、2、4、8、16 秒；这些是库的默认策略。
- 状态、消息与发送完成回调统一回到主线程，业务不应在这些回调里执行耗时解析。
- 旧 task 的回调与新连接要区分，避免旧连接失败误触发新连接重连。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">3.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 State 和 connect/disconnect，再看 receiveNextMessage、心跳、scheduleReconnect 与 delegate。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift](<./Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift>)

依赖与编译入口：[JobsSwiftWebSocket.podspec](<./JobsSwiftWebSocket.podspec>)。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">四、线程、资源与参数合同 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

连接、接收、重连和心跳状态在私有串行队列管理，公开配置/回调/state 读写由锁保护，所有业务回调在主队列。heartbeatInterval 在下一次建立连接时生效，pongTimeout 在下一轮 ping 生效；重连参数在下一次重连计算生效。URL 只接受含主机的 ws/wss。每个回调比对当前 task，旧连接不能关闭新连接。

URLSession 使用弱 owner 代理，释放客户端会取消连接/心跳/待重连，不要求靠 disconnect 才能释放；页面退出仍推荐主动 disconnect。每轮只允许一个待 pong 的 ping，pong 截止时间到达后取消连接。heartbeatInterval 非有限或 <=0 停用心跳，正数最高一天；pongTimeout 非有限回退 10 秒，有限值收口 0.1...3600 秒。退避基数收口 0.1...3600 秒，最大延迟最高 3600 秒；非有限值使用默认；次数收口 0...100。

[弱代理](./Core/JobsSwiftWebSocketClient/JobsWebSocketDelegateProxy.swift) 与客户端共同管理资源。原生 Swift 编译和本机 WebSocket loopback 回归已通过：真实 URLSessionWebSocketTask 连接/回显/pong、活跃连接释放、无 pong 截止失败及重连等待中的 owner 释放。工程根执行 `ruby Scripts/Tests/JobsPodsUpgrade/Network/run_regressions.rb --output-dir /tmp/JobsPodsUpgradeNetwork` 可复现；旧 task 迟到、复杂连续重连、TLS 与真机后台切换仍应按宿主场景验收。发送成功表示传输 API 接受消息，不保证应用层 ACK、消息重放、离线队列或登录鉴权。


## <span id="jobs-toc-heading-10" data-jobs-toc="v2">五、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsSwiftWebSocket --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
