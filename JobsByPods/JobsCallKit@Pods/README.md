# JobsCallKit

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、接入与权限](#integration)
- [二、通话生命周期](#lifecycle)
- [三、验证边界](#checks)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：53（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**系统来电与 VoIP**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsCallKit/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

把音视频邀请交给系统来电界面，协调接听、挂断与音频会话。

**适用环境**　`JobsCallKit 1.0.0` · `iOS 14.0 及以上 · Swift 5.0`　[JobsCallKit.podspec](./JobsCallKit.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　清单未列出额外的包依赖。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsCallKit', :path => 'JobsByPods/JobsCallKit@Pods'
```

**调用示例**　宿主在主线程持续持有 JobsCallCenter 实例 center，预先绑定接听和挂断回调，callID 使用服务端 UUID。回调表示上报结果，媒体和信令由宿主承接。

```swift
import JobsCallKit

let call = JobsIncomingCall(id: callID,
                            name: "客服",
                            video: false)
center.reportIncoming(call) { accepted in
    print(accepted)
}
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsCallKit"]
  P --> A["JobsIncomingCall"]
  A --> B["JobsCallCenter 上报"]
```

**关键流程图**

```mermaid
flowchart LR
  A["服务端邀请"] --> B["JobsIncomingCall"] --> C["JobsCallCenter 上报"] --> D["系统接听或挂断回调"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsCallKit.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsCallKit.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsCallKit@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 8 项，失败 0，跳过 0。模拟来电流程中，重复推送不会挂断已有通话，超时后的接听回调不会再次生效。 |
| 应用联验 | 0 / 5 |  **待验证真机来电、接听与音频会话切换。** |
<!-- /component-guide -->

为 iOS 应用协调系统来电、VoIP 推送、通话操作和音频会话。

## 一、<span id="integration">接入与权限</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

- [**Xcode**](https://developer.apple.com/xcode/) 中输入 `JobsCallKit` 生成来电处理成员，按需用 `JobsPushKit` 接入 VoIP。两个片段在同一个 `@MainActor` 类中展开，见[工程配置与使用示例](../../SwiftDoc.md/Swift工程项目框架配置方案.md/Swift工程项目框架配置方案.md#jobs-call-kit)。
- 通过本地 [Pod](./JobsCallKit.podspec) 或 [Swift Package](./Package.swift) 引入 `JobsCallKit`，最低 iOS 14。宿主在主线程持有一个 [JobsCallCenter](./Core/JobsCallCenter/JobsCallCenter.swift)，先用[链式接口](./Core/JobsCallCenter/JobsCallCenter+DSL.swift)注册回调。只需要前台来电时，直接调用 `reportIncoming(_:completion:)`。以同一个服务端 UUID 调用 `end(_:reason:)`，例如异机接听传入 `.answeredElsewhere`。
- 真实 VoIP 接入要在应用标识与描述文件启用推送，宿主配置 Push Notifications 和 Background Modes 中的 Voice over IP，真机启动时尽早调用 `startVoIP()`。使用 VoIP 令牌和对应应用的 VoIP 主题，区分开发与生产环境。用 `byOnToken` 安全绑定当前账号和设备，收到 nil 解绑。令牌不写日志，退出时撤销原绑定、调用 `endAll()`，停用通道时调用 `stopVoIP()`。宿主负责鉴权、信令和媒体传输。
- `byDecodePush` 在主线程同步解析真实来电，返回 [JobsIncomingCall](./Core/JobsCallCenter/JobsIncomingCall.swift) 或 nil。不要等待网络、授权弹窗或登录。系统要求上报时，重复包沿用同一 UUID 上报，已终结或无法解析的邀请上报后立即关闭。允许忽略时跳过无效包。新代理使用 [Apple 的 mustReport 说明](https://developer.apple.com/documentation/pushkit/pkpushregistrydelegate/pushregistry%28_%3Adidreceiveincomingvoippushwith%3Ametadata%3Awithcompletionhandler%3A%29)，旧代理对 VoIP 一律上报。通话取消、聊天消息和保活不走此通道。

## 二、<span id="lifecycle">通话生命周期</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

| 回调 | 宿主责任 |
| --- | --- |
| `byOnReport` | 系统拒绝后回收业务邀请。每个业务来电只通知一次，最近 256 个结束标识仅在进程内防重。重启后的有效期和业务终态仍由宿主核验。 |
| `byOnAnswer`、`byOnEnd`、`byOnMute` | 按通话标识执行接听、拒接或挂断、静音。异步返回一次结果，约 5 秒或系统截止前结束等待，以较早者为准。系统挂断成功时只答复成功，无需再报告远端结束。 |
| `byOnTimeout`、`byOnReset` | 回收超时的接听或结束动作关联的业务资源，系统重置时清空相关会话。静音超时仅使本次动作失败。 |
| `byOnAudio` | 系统激活后接入媒体，停用后停止使用本次音频会话。录音、摄像头权限和后台音频能力按宿主实际业务配置。 |

## 三、<span id="checks">验证边界</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

基座从「系统能力与硬件通信 → CallKit · PushKit」进入，也可添加启动参数 `--jobs-coverage-route JobsCallKitDemoVC`。本机来电和有效样本都请求系统显示来电，30 秒后自动结束。样本与真实推送共用解码器，传入 `callId`（UUID）、`expiresAt`（Unix 秒）及 `hasVideo`。过期样本仅提示拒绝，未调用系统推送代理。样本无需推送证书，不发送推送。注册真实推送需单独启用，离开页面就停止注册并清理通话。

[独立测试](./Tests/JobsCallKitStabilityTests/JobsCallKitStabilityTests.swift)注入系统结果，不发送推送。真机需另测授权、令牌轮换、锁屏、强退后启动边界、勿扰模式、异机已接、撤权与迟到邀请。参考 [Apple 的来电处理说明](https://developer.apple.com/documentation/pushkit/responding-to-voip-notifications-from-pushkit)。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
