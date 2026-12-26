# `JobsLocalNotification`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、配置与提交](#jobs-toc-heading-2)
- [二、参数与生命周期](#jobs-toc-heading-3)
- [三、源码与回归](#jobs-toc-heading-4)
- [四、生产交付与全量门禁](#jobs-toc-heading-5)

</details>
<!-- jobs-toc:end -->

## 🔥 <span id="前言">前言</span>

> 当前总行数：62（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**本地通知**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsLocalNotification/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

把提醒模型提交给本地通知中心。

**适用环境**　`JobsLocalNotification 0.0.1` · `iOS 12.0 及以上 · Swift 5.0`　[JobsLocalNotification.podspec](./JobsLocalNotification.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsSwiftTools](../JobsSwiftTools@Pods/官网/index.html)、[JobsByUIKit](../JobsByUIKit@Pods/官网/index.html)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsLocalNotification', :path => 'JobsByPods/JobsLocalNotification@Pods'
```

**调用示例**　先由宿主申请授权。给 JobsLocalNotificationModel 设置唯一标识、标题和触发间隔，调用 JobsMakeLocalNotification().triggerLocalNotification，前台展示由代理决定。

```swift
import JobsLocalNotification

let reminder = JobsLocalNotificationModel().byIdentifier("reminder.order.123")
    .byTitle("订单提醒")
    .byTriggerWithTimeInterval(60)
    .byRepeats(false)
JobsMakeLocalNotification().triggerLocalNotification(reminder) { result in
    print(result)
}
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsLocalNotification"]
  P --> A["JobsLocalNotificationModel"]
  A --> B["提交通知中心"]
  P -.-> D["JobsSwiftTools · JobsByUIKit"]
```

**关键流程图**

```mermaid
flowchart LR
  A["提醒标识和触发时间"] --> B["JobsLocalNotificationModel"] --> C["提交通知中心"] --> D["返回调度结果"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsLocalNotification.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsLocalNotification.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsLocalNotification@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。空白通知标识和无效触发间隔会在调用系统通知中心前被拒绝。 |
| 应用联验 | 0 / 5 |  **待验证真机授权及后台通知送达。** |
<!-- /component-guide -->

基于 [**UserNotifications**](https://developer.apple.com/documentation/usernotifications) 将模型提交为本地通知。授权申请、前台展示和业务路由由宿主实现。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、配置与提交 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`JobsLocalNotificationModel` 字段公开，支持直接赋值及 `byIdentifier`、`byTitle`、`byBody`、`byTriggerWithTimeInterval`、`byRepeats`、`bySound` 链式配置。默认标识 `DemoNotification`、一次通知、间隔 1 秒、默认声音；同标识会替换系统已有请求，应按业务规划唯一标识。

```swift
let model = JobsLocalNotificationModel()
    .byIdentifier("reminder.order.123")
    .byTitle("订单提醒")
    .byTriggerWithTimeInterval(60)
    .byRepeats(true)
JobsMakeLocalNotification().triggerLocalNotification(model) { result in
    // 主队列，提交结果恰好一次；业务自行展示或记录错误。
    print(result)
}
```

原来的无 completion 调用保留并记录结果。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、参数与生命周期 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

提交前校验：标识去掉首尾空白后不能为空；间隔必须是有限正数；重复通知至少 60 秒。不合法参数通过 `JobsLocalNotificationError` 返回，绝不创建非法系统触发器。一次通知允许小于 60 秒。提交时快照模型，配置和提交须在同一执行上下文，提交后修改模型不修改已经组装的请求。模型不宣称 Sendable；跨线程使用时由宿主串行配置。

所有完成回调异步回到主队列。成功表示系统接受请求，实际展示仍取决于通知授权、系统策略和宿主 delegate。移除待发/已展示通知使用系统通知中心的标识管理；本组件不自动请求权限或批量清除通知。tvOS 不开放 sound 配置。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、源码与回归 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

[模型](./JobsLocalNotificationModel.swift)、[提交入口](./JobsMakeLocalNotification.swift)、[错误类型](./JobsLocalNotificationError.swift)。回归应覆盖一次 1 秒、重复 60 秒、重复 1 秒、0/负数/NaN/无穷以及空标识；非法值必须返回失败，完成回调在主队列且一次。无需安排真实通知即可检查参数拒绝。权限拒绝与前台展示需在设备宿主验证。


## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsLocalNotification --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
