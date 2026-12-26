# `JobsBluetooth` 低功耗蓝牙通信原理与接口说明

![封面](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [前言](#%E5%89%8D%E8%A8%80)
- [一、BLE 通信原理与模块范围](#jobs-toc-heading-2)
  - [1.1、低功耗机制与设备角色](#ble-basics)
  - [1.2、GATT 数据模型与 ATT 属性访问](#ble-gatt)
  - [1.3、特征写入确认与应用层应答](#ble-reply)
- [二、架构](#jobs-toc-heading-6)
- [三、模拟扫描与真实设备接入](#ble-quick-start)
- [四、线程与生命周期](#jobs-toc-heading-8)
- [五、权限配置](#jobs-toc-heading-9)
- [六、协议扩展](#jobs-toc-heading-10)
- [七、Demo 覆盖](#jobs-toc-heading-11)
- [八、架构脉络与关键设计](#jobs-toc-heading-12)
  - [8.1、设计目的与职责划分](#jobs-toc-heading-13)
  - [8.2、运行脉络](#jobs-toc-heading-14)
  - [8.3、关键设计与边界](#jobs-toc-heading-15)
  - [8.4、实现分析与源码索引](#jobs-toc-heading-16)
- [九、回归验收](#jobs-toc-heading-17)
- [十、生产集成与构建验证](#jobs-toc-heading-18)

</details>
<!-- jobs-toc:end -->

---

## <span id="前言">前言</span>

> 当前总行数：153（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**蓝牙外设通信**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsBluetooth/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

用设备配置和命令模型组织 BLE 中心端通信。

**适用环境**　`JobsBluetooth 1.0.0` · `iOS 12.0 及以上 · Swift 5.0`　[JobsBluetooth.podspec](./JobsBluetooth.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　清单未列出额外的包依赖。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsBluetooth', :path => 'JobsByPods/JobsBluetooth@Pods'
```

**调用示例**　示例使用模拟传输，宿主需持续持有 manager。真机扫描前配置蓝牙用途说明，并按外设协议填写服务与特征 UUID。

```swift
import JobsBluetooth

let manager = JobsBluetoothManager().byMockTransport(JobsBluetoothMockTransport().byEnabled(true))
    .onPeripheralDiscovered { device in
        print(device.name)
    }
manager.startScan()
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsBluetooth"]
  P --> A["JobsBluetoothManager"]
  A --> B["扫描匹配外设"]
```

**关键流程图**

```mermaid
flowchart LR
  A["设备配置"] --> B["JobsBluetoothManager"] --> C["扫描匹配外设"] --> D["发现设备回调"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsBluetooth.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsBluetooth.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsBluetooth@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。模拟蓝牙传输完成指令应答，负数重试次数和超时值归零，响应匹配规则保持有效。 |
| 应用联验 | 0 / 5 |  **待验证真机连接、断开及外设应答。** |
<!-- /component-guide -->

> `JobsBluetooth` 基于 [**iOS**](https://developer.apple.com/ios/) 的 [**Core Bluetooth**](https://developer.apple.com/documentation/corebluetooth) 框架，实现[**低功耗蓝牙（BLE）**](https://www.bluetooth.com/bluetooth-le-primer/)中心设备的数据通信。本地 Pod 负责扫描、连接和数据收发，宿主通过链式 DSL 配置设备协议。下文介绍 [BLE 通信原理](#ble-basics)、[模拟扫描示例](#ble-quick-start)与[模块架构](#jobs-architecture)。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、BLE 通信原理与模块范围 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 每个 `JobsBluetoothManager` 可以发现多台外设，同一时刻仅维护一个连接。连接后支持发现服务和特征、读写数据、订阅通知和断开连接。
- `JobsBluetoothProfile` 配置服务、特征和编解码策略。`JobsBluetoothCommand` 描述待发数据、优先级、超时、重试和应答匹配规则。
- `JobsBluetoothMockTransport` 默认开启，可在模拟器上验证扫描和回调。与真实外设的互操作性需单独验证。
- 本模块的范围限于 BLE 数据通信，不涉及[**经典蓝牙**](https://www.bluetooth.com/learn-about-bluetooth/tech-overview/)通用接口、音频路由或 [**External Accessory**](https://developer.apple.com/documentation/externalaccessory) 配件会话。

### 1.1、<span id="ble-basics">低功耗机制与设备角色</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**低功耗蓝牙**（Bluetooth Low Energy，**BLE**）是蓝牙核心规范 4.0 引入的近距离无线通信技术。以环境温度传感器为例，设备可以周期性地传输测量值，在两次通信事件之间让射频收发器进入休眠状态，从而降低平均功耗。缩短广播间隔通常有助于更快地发现设备，同时也会增加广播次数。实际功耗还受连接间隔、数据量和硬件设计影响。

经典蓝牙（BR/EDR）常用于耳机、音箱等持续传输音频的场景。BLE 常用于可穿戴设备、环境监测和近距离控制。两者的应用范围存在交集，设备选型需要核对其支持的传输方式和服务。

[**通用访问规范（GAP）**](https://www.bluetooth.com/wp-content/uploads/Files/Specification/HTML/Core-61/out/en/host/generic-access-profile.html)定义设备发现与建立连接时的角色。在本例中，传感器作为**外设**（Peripheral）发送可连接广播，手机作为**中心设备**（Central）扫描并发起连接。在 [**Core Bluetooth 的对象模型**](https://developer.apple.com/library/archive/documentation/NetworkingInternetWeb/Conceptual/CoreBluetooth_concepts/CoreBluetoothOverview/CoreBluetoothOverview.html)中，`CBCentralManager` 管理扫描和连接，`CBPeripheral` 代表远端设备。手机若要作为外设发布服务并广播，需使用 `CBPeripheralManager`，该角色超出本模块范围。

### 1.2、<span id="ble-gatt">GATT 数据模型与 ATT 属性访问</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[**通用属性配置文件（GATT）**](https://www.bluetooth.com/wp-content/uploads/Files/Specification/HTML/Core-61/out/en/host/generic-attribute-profile--gatt-.html)规定数据的组织方式和访问过程。[**属性协议（ATT）**](https://www.bluetooth.com/wp-content/uploads/Files/Specification/HTML/Core-61/out/en/host/attribute-protocol--att-.html)负责传递请求、响应、命令、通知等消息。GATT 的客户端与服务端角色独立于 GAP 的连接角色。本例中，手机作为 GATT 客户端访问数据，传感器作为 GATT 服务端提供数据。

**服务**（`CBService`）将相关功能分组。每个**特征**（`CBCharacteristic`）包含一个值及其支持的操作，例如读取、写入或通知。特征还可包含**描述符**（`CBDescriptor`），用于补充说明或配置特征的行为。

服务和特征通过通用唯一标识符（UUID）区分类型。同型号的多台设备可以使用相同的服务和特征 UUID。应用从扫描结果中选择具体设备时，使用的是外设标识符 `peripheral.identifier`。

下表沿用示例工程中的 UUID，以虚构的温度监测服务说明配置方法。实际设备的映射以其服务表为准。

| UUID | 属性类型与操作 | 温度监测示例 | `JobsBluetoothProfile` 配置 |
| --- | --- | --- | --- |
| `FFF0` | 服务（Service） | 组织温度监测相关特征 | `byServiceUUIDStrings` |
| `FFF1` | 特征写入（Write） | 设置上报周期 | `byWriteUUIDString` |
| `FFF2` | 特征通知（Notify） | 订阅后接收执行结果和周期读数 | `byNotifyUUIDString` |
| `FFF3` | 特征读取（Read） | 主动获取当前温度 | `byReadUUIDString` |

### 1.3、<span id="ble-reply">特征写入确认与应用层应答</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

本例将温度上报周期设为 5 秒。应用先订阅 `FFF2`，再向 `FFF1` 写入命令，以便接收传感器返回的执行结果。下图假定设备支持本地配置、授权已完成且采用带响应写入。

```mermaid
sequenceDiagram
    participant App as 手机应用
    participant Sensor as 环境温度传感器
    Sensor-->>App: 广播服务 UUID FFF0
    App->>Sensor: 建立连接，发现服务和特征
    App->>Sensor: 订阅 FFF2
    Sensor-->>App: 订阅成功
    App->>Sensor: 写入 FFF1（10 2A 05）
    Sensor-->>App: ATT 写响应，确认特征已写入
    Sensor-->>App: FFF2 通知（90 2A 00），确认设置成功
```

**ATT 写入确认**取决于[写入方式](https://developer.apple.com/documentation/corebluetooth/cbperipheral/writevalue%28_%3Afor%3Atype%3A%29)。带响应写入（`withResponse`）的成功回调确认特征值已写入。无响应写入（`withoutResponse`）没有逐次写入确认，应用无法仅凭本地提交判断外设是否收到数据。

**应用层的执行结果**由设备协议定义。下表以十六进制表示各字节。命令码、请求号和状态码均为示例协议的约定。

| 消息 | 字节序列 | 字段含义 |
| --- | --- | --- |
| 设置请求 | `10 2A 05` | `10` 表示设置周期，`2A` 为请求号，`05` 表示 5 秒 |
| 成功应答 | `90 2A 00` | `90` 表示设置结果，`2A` 对应原请求，`00` 表示成功 |
| 拒绝应答 | `90 2A 01` | 同一请求的应答，`01` 表示设备拒绝该设置 |

校验帧长和格式后，`responseMatcher` 可根据应答类型 `90` 和请求号 `2A` 识别对应消息，再由业务层解析状态码。若仅匹配成功状态，明确的拒绝应答也可能被误判为超时。周期性温度读数即使通过同一特征上报，也不应结束当前命令。

BLE 规范定义数据传输过程。具体命令、帧格式、字节序、鉴权及重试条件由相应的标准服务规范或设备协议规定。示例工程的 Mock 模拟扫描和数据回显，未实现上述温度监测协议。

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">二、架构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

流程图见[架构脉络与关键设计](#jobs-architecture-diagram-1)。

## 三、<span id="ble-quick-start">模拟扫描与真实设备接入</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

以下示例使用默认的模拟传输。宿主应在异步操作期间持有 `manager` 的强引用。扫描日志应列出 `Jobs Sensor`、`Jobs Light` 和 `Jobs OTA` 三台模拟设备。

```swift
let profile = JobsBluetoothProfile()
    .byIdentifier("jobs.sensor")
    .byServiceUUIDStrings(["FFF0"])
    .byWriteUUIDString("FFF1")
    .byNotifyUUIDString("FFF2")
    .byReadUUIDString("FFF3")
    .byScanTimeout(10)
    .byMaximumReconnectCount(3)

let manager = JobsBluetoothManager(profile: profile)
    .byMockTransport(JobsBluetoothMockTransport().byEnabled(true))
    .onPeripheralDiscovered { peripheral in
        print(peripheral.name, peripheral.identifier)
    }
    .onLog { message in
        print(message)
    }

manager.startScan()
```

**真实设备接入**需将 `byEnabled(true)` 改为 `byEnabled(false)`，按外设服务表替换示例 UUID。若设备不支持主动读取，应省略 `byReadUUIDString`。若同一特征支持多种操作，可为相应操作配置同一个 UUID。

- 扫描前应确认宿主的蓝牙授权状态及系统蓝牙状态。若首次扫描时蓝牙尚未就绪，应在蓝牙可用后重新扫描。按服务过滤时，广播中缺少目标服务 UUID 可能导致扫描结果为空。
- 在 `onPeripheralDiscovered` 的扫描结果中选定设备后，调用 `manager.connect(identifier: peripheral.identifier)`。配置了通知特征时，管理器默认发起订阅，订阅成功后进入 `.ready`。
- 就绪后可调用 `manager.read()` 读取已配置的读特征，通过 `onDataReceived` 接收读值和通知。发送命令前先按设备协议编码 `payload`，需要确认执行结果时配置 [`responseMatcher`](#ble-reply)。
- 在真实传输模式下，当前实现要求带 `responseMatcher` 的命令在通知订阅生效后发送。若通知特征未配置或尚未订阅，命令将以 `characteristicNotFound` 结束。

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">四、线程与生命周期 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 内部状态、CoreBluetooth 调用、队列与截止时间均在主线程。公开操作/状态查询会同步切主线程；宿主不要让主线程等待调用这些操作的后台任务。
- 回调（包含 send completion）默认投递到主队列，可通过 `byCallbackQueue` 指定；它只影响用户回调，不改变内部工作上下文。
- Profile、MockTransport、Command 在主线程配置，send 时快照命令；不要在执行中跨线程修改可变模型。需要改 Profile/Transport 时使用 Manager DSL，它会结束现有扫描/连接/命令。
- 公开回调属性与对应 DSL 的读写统一到主线程；自定义队列回调里的耗时解析不得反向阻塞主线程。
- decoder/matcher 在主线程同步执行，允许重入断连/连接/发送；返回后按连接、命令与尝试身份复核，旧数据不能完成新命令。decoder 内切换连接时不再发布原连接的数据。
- 活跃连接与扫描均属于当前 Manager；释放时取消截止时间/连接并向未完成命令返回 cancelled。
- 业务层只接触不可变外设快照，不直接修改 `CBPeripheral`。
- 配置 DSL 返回当前对象；扫描、连接、发送等终止动作保持真实异步语义。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">五、权限配置 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- App 的 `Info.plist` 至少配置 `NSBluetoothAlwaysUsageDescription`。
- 兼容旧系统时同时配置 `NSBluetoothPeripheralUsageDescription`。
- 后台 BLE 由宿主 App 显式启用 `bluetooth-central`。

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">六、协议扩展 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- UUID 与连接策略写入 Profile。
- Encoder 把业务命令转换为字节。
- Decoder 把 Notify 字节转换为业务对象。
- CRC、加密、设备业务握手、OTA 协议和包重组由设备协议层提供；发送入口消费已经编码的 payload，encoder 为宿主可用的编码策略。
- `allowsChunking` 默认为 `false`，单次写入超出当前写入方式的 `maximumWriteValueLength` 时返回错误。仅当设备协议允许连续字节分片时才可设为 `true`，由管理器按该上限分片。包头、序号和 CRC 由上层协议提供。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">七、Demo 覆盖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Demo 的功能入口包含扫描、RSSI、连接、Read/Write/Notify、Profile/Codec 与 Mock，以及 OTA/未知协议的扩展展示。入口数量不证明存在设备协议实现。Core 管理单个当前连接，多个设备需独立 Manager；不提供固件协议、录制回放、业务鉴权或后台恢复保证。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">八、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节说明设备配置、连接管理、命令调度与模拟传输之间的关系。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">8.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

以 Manager 组织 BLE 扫描、单个当前连接、服务特征发现、读写和通知，Profile 描述 UUID 与编解码入口，Command 保存 payload 及扩展参数，MockTransport 提供模拟广播与数据回显。Manager 提供单连接身份、就绪检查与可靠命令队列；设备业务协议由宿主承接。

### <span id="jobs-toc-heading-14" data-jobs-toc="v2">8.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

配置 Profile → 扫描/连接与截止时间 → 全部必需服务/特征及通知就绪 → 优先级队列执行 → 写确认/业务应答或错误一次终结

<a id="jobs-architecture-diagram-1"></a>

管理器根据传输配置选择真实设备或模拟设备。

```mermaid
flowchart TD
    A["业务与 Demo"] --> B["Device Profile"]
    B --> C["Command 与 Codec"]
    C --> D["JobsBluetoothManager 状态机"]
    D --> E["CoreBluetooth Transport"]
    D --> F["Mock Transport"]
```

### <span id="jobs-toc-heading-15" data-jobs-toc="v2">8.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 扫描每次有独立 generation 和可取消截止时间，旧扫描不结束新扫描。scanTimeout 有限正数启用截止（最高一天）；0/非法数停用截止。重新扫描会结束已有连接，避免单一状态同时表示 ready/scanning。
- 一个 Manager 只有一个当前连接。A→B 先结束 A、清空特征及命令，收到 A 断开后再连接 B；所有设备回调按当前 peripheral 身份过滤。未知外设返回失败。连接/服务/特征/notify 整个准备阶段受 connectTimeout 约束（默认 12 秒，非有限/非正值使用默认，最高一天）。
- ready 要求 Profile 指定的全部服务存在；所有 service 的特征回调结束后检查 UUID 与 read/write/notify 属性，指定 Notify 默认自动订阅并等待系统确认。ready 不代表设备业务鉴权完成。
- 异常断连/超时最多重连 maximumReconnectCount（0...10，默认 3），退避 1/2/4/8/16 秒，主动 disconnect 不重连；蓝牙关→开恢复 idle，业务决定是否重新扫描/连接。
- 命令队列最多 256 个等待项，同优先级 FIFO，较高 priority 优先；当前命令不被抢占。timeout 必须为有限正数，默认 5 秒，截止最高一天；retryCount 0...10，默认 0。responseMatcher 等待匹配通知/读取响应；没有应答不得回报 applicationResponse。
- 优先 `.withResponse` 并等待 didWrite；只有外设仅支持无响应写时选择 `.withoutResponse` 并等待系统背压允许。写入未完成时发生超时会断开并失败全部队列，避免迟到 ACK 被下一命令误用。应用应答超时可按显式 retryCount 重试；重试可能重复设备动作，payload/matcher 必须带业务事务身份并具备幂等策略。
- `sendReliably` 回报 `submitted`（无响应写已提交）、`writeAcknowledged`（系统写确认）、`applicationResponse`（matcher 匹配的数据）；三者不混淆。旧 send 回报 receipt.data，前两者为空 Data，matcher/Mock 回显有数据。主动断连、Profile切换、通知关闭、释放、超时都终结命令一次。
- Mock 默认开启，不实例化真实 CBCentralManager；固定三个模拟外设标识，latency 可控，dropsResponses/injectedError/responseTransform 可注入丢应答、错误与不匹配数据。Mock 结果只是本地协议演示。

### <span id="jobs-toc-heading-16" data-jobs-toc="v2">8.4、实现分析与源码索引 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

分析实现时，可从 Profile、Command 和状态定义入手，沿 Manager 的扫描、连接、发送与通知回调追踪数据，再对照 MockTransport 的行为。扩展协议时需明确命令完成条件和错误处理方式。

下列源码路径均相对于本文档所在目录。

- [Core/JobsBluetoothManager/JobsBluetoothManager.swift](<./Core/JobsBluetoothManager/JobsBluetoothManager.swift>)
- [Core/JobsBluetoothCommand/JobsBluetoothCommand.swift](<./Core/JobsBluetoothCommand/JobsBluetoothCommand.swift>)
- [Core/JobsBluetoothMockTransport/JobsBluetoothMockTransport.swift](<./Core/JobsBluetoothMockTransport/JobsBluetoothMockTransport.swift>)
- [Core/JobsBluetoothPeripheral/JobsBluetoothPeripheral.swift](<./Core/JobsBluetoothPeripheral/JobsBluetoothPeripheral.swift>)
- [Core/JobsBluetoothProfile/JobsBluetoothProfile.swift](<./Core/JobsBluetoothProfile/JobsBluetoothProfile.swift>)

依赖与编译入口：[JobsBluetooth.podspec](<./JobsBluetooth.podspec>)。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-17" data-jobs-toc="v2">九、回归验收 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`../../Scripts/Tests/JobsPodsUpgrade/Network/BluetoothRegression.swift` 直接编译真实 Core，使用 Mock 验证扫描重启不受旧截止影响、matcher、丢应答超时/重试、优先级顺序、断连后迟到回显隔离、decoder/matcher 重入后旧响应隔离、释放与取消一次结束。原生 macOS CoreBluetooth 编译与 Mock 回归已通过；不申请系统蓝牙权限，不连接真实设备。工程根执行 `ruby Scripts/Tests/JobsPodsUpgrade/Network/run_regressions.rb --output-dir /tmp/JobsPodsUpgradeNetwork` 可复现并保存日志。

真机仍需验证缺服务/缺特征、多个 service 回调顺序、A→B、旧设备迟到、写入拒绝、超过 MTU、无响应背压、通知订阅失败、蓝牙关开与连接超时。宿主权限、后台 BLE 和设备实际协议必须独立验证。源码包括 [命令回执](./Core/JobsBluetoothCommand/JobsBluetoothCommandReceipt.swift) 与 [队列快照](./Core/JobsBluetoothCommand/JobsBluetoothPendingCommand.swift)。


## <span id="jobs-toc-heading-18" data-jobs-toc="v2">十、生产集成与构建验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

隐私清单通过独立资源 bundle 交付。当前所需理由 API：清单内未声明所需理由 API。理由对应本库实际用途；宿主仍需核对业务数据收集、App Group / 用户授权文件等实际使用场景，资源声明与最终 App 内 bundle 都应验收。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsBluetooth --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">返回前言</a>
