# `JobsCountdownButton`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [Jobs DSL 调用约定](#jobs-toc-heading-2)
- [一、架构脉络与关键设计](#jobs-toc-heading-3)
  - [1.1、设计目的与职责划分](#jobs-toc-heading-4)
  - [1.2、运行脉络](#jobs-toc-heading-5)
  - [1.3、关键设计与边界](#jobs-toc-heading-6)
  - [1.4、阅读与重建顺序](#jobs-toc-heading-7)
- [二、运行合同与边界](#jobs-toc-heading-8)
- [三、生产交付与全量门禁](#jobs-toc-heading-9)

</details>
<!-- jobs-toc:end -->

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：193（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**验证码倒计时**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsCountdownButton/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

为发送验证码等操作绑定按钮计时状态。

**适用环境**　`JobsCountdownButton 0.0.1` · `iOS 12.0 及以上 · Swift 5.0`　[JobsCountdownButton.podspec](./JobsCountdownButton.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsByUIKit](../JobsByUIKit@Pods/官网/index.html)、[JobsSwiftTimer](../JobsSwiftTimer@Pods/官网/index.html)、[JobsSwiftBaseDefines](../JobsSwiftBaseDefines@Pods/官网/index.html)、[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsCountdownButton', :path => 'JobsByPods/JobsCountdownButton@Pods'
```

**调用示例**　button 是发送验证码的 UIButton。该示例在点击时启动，需要等待服务端发送成功时应改用手动启动。

```swift
import UIKit
import JobsCountdownButton

button.byCountdown { config in
    config.mode = .down(from: 60)
}
    .byCountdownOnTapAuto()
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsCountdownButton"]
  P --> A["byCountdownOnTapAuto"]
  A --> B["按秒更新按钮"]
  P -.-> D["JobsByUIKit · JobsSwiftTimer 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["点击发送按钮"] --> B["byCountdownOnTapAuto"] --> C["按秒更新按钮"] --> D["倒计时结束"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsCountdownButton.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsCountdownButton.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsCountdownButton@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。默认配置为 60 秒倒计时并禁止运行中重复点击，自定义渲染回调能生成指定标题。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「按秒更新按钮 → 倒计时结束」。** |
<!-- /component-guide -->

<a id="前言"></a>

# 倒计时按钮

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

* 并非继承，而是利用分类对`UIButton`能力的补充

* 倒计时内核利用`JobsSwiftTimer`

* ```swift
  /// 是否正在倒计时这个状态除了本页使用以外，也要防止App闪退，所以需要实时记录在UserDefaults
  /// 倒计时剩余的时间，也需要用UserDefaults进行存取，防止App闪退
  /// 只有倒计时正在进行中的状态时，有剩余的时间（数据来源：UserDefaults存取，如果为0，则用默认值）
  private let countdownTimeKey = "com.BSports.countdownTimeKey"
  private let isCountdownTimeKey = "com.BSports.isCountdownTimeKey"
  
  private let defaultCountdownTime = 15 * 60
  /// 为真则正在跑计时器
  var isCountdownTime: Bool {
      get {
          UserDefaults.standard.bool(forKey: isCountdownTimeKey)
      }
      set {
          UserDefaults.standard.set(newValue, forKey: isCountdownTimeKey)
      }
  }
  
  var countdownTime: Int {
      get {
          // 不在倒计时，直接返回默认值
          guard isCountdownTime else {
              return defaultCountdownTime
          }
          let value = UserDefaults.standard.integer(forKey: countdownTimeKey)
          // 如果 UserDefaults 里是 0，说明异常或未存储，用默认值
          return value > 0 ? value : defaultCountdownTime
      }
      set {
          UserDefaults.standard.set(newValue, forKey: countdownTimeKey)
      }
  }
  ```

* 方案 1
  
  ```swift
  import JobsByUIKit
  import JobsSwiftBaseDefines
  
  private lazy var countdownButton: UIButton = {
      UIButton.sys()
          /// 普通@点按事件触发
          .onTap { [weak self] sender in
              guard let self else {
                  return
              }
              self.点击事件()
          }
          .onCountdownTick { [weak self] btn, remain, total, kind in
              guard let self else {
                  return
              }
              /// 正在倒计时
              isCountdownTime = YES
          }
          .onCountdownFinish { [unowned self] _, kind in
              print("✅ [\(kind.displayName)] 倒计时完成")
              isCountdownTime = NO
          }
          .byAddTo(self) { [unowned self] make in
  						/// TODO
          }
  }()
  ```
  
  ```swift
  import JobsSwiftBaseDefines

  /// 启动倒计时
  private func countDown () {
      guard isCountdownTime else {
          countdownButton.startTimer(
              total: 60,
              interval: 1,
              kind: nil) { [weak self] btn in
                  guard let self else {
                      return
                  }
                  isCountdownTime = YES
  								/// TODO
              };return
      }
  }
  ```
  
* 方案 2
  
  ```swift
  import JobsCountdownButton
  import JobsByUIKit
  import JobsSwiftBaseDefines
  
  private lazy var countdownButton: UIButton = {
      UIButton.sys()
          /// 倒计时按钮核心配置
          .byCountdown { cfg in
              cfg.mode = .down(from: 12)
              cfg.clickableWhileRunning = true
              cfg.onTapWhileRunning = { btn, _ in
                  "运行中被点击！".toast
              }
              cfg.renderConfiguration = { sec, base in
                  var c = base
                  c.title = "可点 \(sec)s"
                  return c
              }
          }
          /// 把「点击按钮」和「启动倒计时」自动绑定起来
          //.byCountdownOnTapAuto()
          .onTap { [weak self] sender in
              guard let self = self,
                    let ctrl = sender.jobsCountdownController
              else {
                  return
              }
  
              if ctrl.isRunning {
                  // 正在跑
                  if ctrl.config.clickableWhileRunning {
                      ctrl.config.onTapWhileRunning?(sender, ctrl.config)
                  } else {
                      // 不可点就直接吞掉点击
                  }
              } else {
                  // 未运行 -> 开始
                  ctrl.start()
              }
          }
      
          .byAddTo(self) { [unowned self] make in
              /// TODO
          }
          .byBorderColor(JobsCor.cyan)
          .byBorderWidth(0.5)
          .byMasksToBounds(YES)
          .byClipsToBounds(YES)
          /// 切角@平面四个角全切
          .byCornerRadius(8.h)
          /// 切角@切固定角，iOS11及其以后可用。需要再配合layer.cornerRadius以生效
          .byMaskedCorners([.layerMinXMinYCorner, .layerMaxXMinYCorner])
          /// 切角@切固定角，兼容旧版本iOS系统
          .byCornerRaduis(corner: [.bottomLeft, .bottomRight], raduis: 4)
  }()
  ```

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">Jobs DSL 调用约定</span><!-- jobs-toc:heading-end -->

Pod 内 Jobs 自维护代码统一采用“一镜到底”：同一配置语义的主对象只作为链起点出现一次；子对象通过宿主级 `byXxx` 或配置闭包继续收口。缺少链式入口时，先在低层补齐返回 `Self` 的 DSL，再改调用端。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">一、架构脉络与关键设计</span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-4" data-jobs-toc="v2">1.1、设计目的与职责划分</span><!-- jobs-toc:heading-end -->

为 UIButton 挂接独立倒计时控制器，Config 描述增减方向、时间间隔、渲染方式和回调，Binder 提供便捷绑定，底层由 JobsSwiftTimer 驱动。

### <span id="jobs-toc-heading-5" data-jobs-toc="v2">1.2、运行脉络</span><!-- jobs-toc:heading-end -->

记录按钮原状态 → 按配置启动计时 → 渲染当前秒数 → 完成或停止 → 恢复按钮状态并通知

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">1.3、关键设计与边界</span><!-- jobs-toc:heading-end -->

- 支持倒数和正向计数，回调中的秒数含义要随模式解释。
- iOS 15 的 UIButton.Configuration 与旧系统标题、图片等状态采用不同渲染路径，恢复状态也需分别保存。
- 计时中能否点击、是否立即渲染初始值、是否重置 UI 都是独立策略。
- 按钮不负责验证码请求，也不保证后台精确流逝；业务有效期应有独立的时间依据。

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">1.4、阅读与重建顺序</span><!-- jobs-toc:heading-end -->

先读 Config，再看 Ctrl 的快照、tick 与结束路径，最后看 UIButton 扩展和 Binder 的持有关系。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsCountdownBtnConfig.swift](<./JobsCountdownBtnConfig.swift>)
- [JobsCountdownBinder.swift](<./JobsCountdownBinder.swift>)
- [JobsCountdownBtnCtrl.swift](<./JobsCountdownBtnCtrl.swift>)
- [UIButton+倒计时.swift](<./UIButton+倒计时.swift>)

依赖与编译入口：[JobsCountdownButton.podspec](<./JobsCountdownButton.podspec>)。其中显式依赖声明包括 `JobsByUIKit`、`JobsSwiftTimer`、`JobsSwiftBaseDefines`、`JobsSwiftDSL`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">二、运行合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

控制器 API 在 MainActor 调用。每次 start / stop 推进计时代次；已排入主线程的旧 tick 会被丢弃，`onTick` 内重启倒计时也不会被旧 finish 结束。`stop(resetUI: true)` 恢复创建控制器时的 enabled 状态及 Configuration / legacy 快照，因此原本禁用的按钮不会被意外启用。Binder 也按代次丢弃停止后的旧回调。

按钮秒数用于界面反馈，后台停顿、主线程拥堵与 App 重启的业务过期时间仍应由宿主时间戳或服务端时间决定。初始化和重启行为由 `renderOnInit` 配置；不要同时绑定多个控制器驱动同一按钮。


## <span id="jobs-toc-heading-9" data-jobs-toc="v2">三、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsCountdownButton --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

<a id="🔚" href="#前言">返回首页</a>
