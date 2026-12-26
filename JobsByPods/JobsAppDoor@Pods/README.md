# `JobsAppDoor`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、能力边界](#jobs-toc-heading-2)
- [二、快速接入](#jobs-toc-heading-3)
- [三、配置与回调](#jobs-toc-heading-4)
- [四、目录结构](#jobs-toc-heading-5)
- [五、资源与验证](#jobs-toc-heading-6)
- [明暗主题契约](#jobs-toc-heading-7)
- [Jobs DSL 调用约定](#jobs-toc-heading-8)
- [六、架构脉络与关键设计](#jobs-toc-heading-9)
  - [6.1、设计目的与职责划分](#jobs-toc-heading-10)
  - [6.2、运行脉络](#jobs-toc-heading-11)
  - [6.3、关键设计与边界](#jobs-toc-heading-12)
  - [6.4、阅读与重建顺序](#jobs-toc-heading-13)
- [七、运行合同与边界](#jobs-toc-heading-14)
- [八、生产交付与全量门禁](#jobs-toc-heading-15)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：125（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**登录与注册**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsAppDoor/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

复用登录、注册与找回密码的表单和转场。

**适用环境**　`JobsAppDoor 1.0.0` · `iOS 15.0 及以上 · Swift 5.0`　[JobsAppDoor.podspec](./JobsAppDoor.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsInheritance](../JobsInheritance@Pods/官网/index.html)、[JobsByUIKit](../JobsByUIKit@Pods/官网/index.html)、[JobsSwiftBaseDefines](../JobsSwiftBaseDefines@Pods/官网/index.html)、[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)、[JobsCountdownButton](../JobsCountdownButton@Pods/官网/index.html)、[JobsSwiftGraphicCaptcha](../JobsSwiftGraphicCaptcha@Pods/官网/index.html)、[JobsSwiftCountryCodeCtrl](../JobsSwiftCountryCodeCtrl@Pods/官网/index.html)、[SnapKit](https://github.com/SnapKit/SnapKit)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsAppDoor', :path => 'JobsByPods/JobsAppDoor@Pods'
```

**调用示例**　宿主展示控制器，在 submitHandler 内按模式提交表单。账号、密码与验证码不要写入日志。

```swift
import JobsAppDoor

let controller = JobsAppDoorVC(configuration: .fullConfig)
controller.submitHandler = { mode, _ in
    print(mode)
}
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsAppDoor"]
  P --> A["JobsAppDoorVC"]
  A --> B["字段采集与校验"]
  P -.-> D["JobsInheritance · JobsByUIKit 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["表单配置"] --> B["JobsAppDoorVC"] --> C["字段采集与校验"] --> D["submitHandler"]
```

**数据库与版本**　登录表单展示和输入保留在页面中，账号及登录凭据的存储由宿主负责，不独立建业务库。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsAppDoor.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsAppDoor.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsAppDoor@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 2 项，失败 0，跳过 0。修改表单副本不影响原账号和验证码标识，完整注册模式会启用手机绑定和图形验证码。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「字段采集与校验 → submitHandler」。** |
<!-- /component-guide -->

> `JobsAppDoor` 是 [**Swift**](https://www.swift.org/) 登录、注册与找回密码模板 Pod，与 OC 侧成熟版保持同一功能语义和动效语言。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、能力边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 提供登录、注册、找回密码三种模式。
- 注册支持可选手机号、国家区号、短信倒计时和图形验证码；国旗与区号保持同行，选择国家后原位回写。
- 背景支持静态图与本地循环视频；视频页右上角可展开竖向音量滑杆，显示实时百分比并支持上下拖动。点击音量区域以外任意位置会收起面板，同一次点击继续响应输入、切换表单等原操作。
- 真机音量面板使用公开的 [**MPVolumeView**](https://developer.apple.com/documentation/mediaplayer/mpvolumeview)，与硬件音量键共用系统输出音量，播放器增益保持 `1`；模拟器不支持该系统控件，面板改为调节当前视频增益，声音还受主机输出音量影响，不能将模拟器侧键等同于真机系统音量键。
- 登录态的“记住我 / 忘记密码”固定横排单行显示，在线客服按钮使用胶囊圆角与独立客服图标。
- `JobsAppDoorVC` 是单面板左右换轨风格，切换时长为 `0.7s`。
- `JobsAppDoorStyle2VC` 是独立卡片横向弹簧风格，切换时长为 `2s`。
- 页面全屏隐藏导航栏，键盘弹出时会自动上移表单。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、快速接入 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```ruby
pod 'JobsAppDoor', :path => 'JobsByPods/JobsAppDoor@Pods'
```

```swift
import JobsAppDoor

let controller = JobsAppDoorVC(configuration: .fullConfig)
controller.submitHandler = { mode, values in
    print(mode, values)
}
controller.byPush(self)
```

Style2 只需替换控制器类型：

```swift
let controller = JobsAppDoorStyle2VC(configuration: .fullConfig)
controller.byPush(self)
```

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、配置与回调 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`JobsAppDoorConfig.defaultConfig` 使用图片背景与基础注册字段；`JobsAppDoorConfig.fullConfig` 使用视频背景，并开启手机绑定与图形验证码。

```swift
controller.submitHandler = { mode, values in
    // 宿主根据 mode 选择接口，并提交表单 values。
}
controller.homeHandler = {
    // 返回宿主首页。
}
controller.customerServiceHandler = {
    // 打开客服入口。
}
controller.verificationCodeHandler = { values in
    // 宿主使用表单中的手机号和国码请求验证码。
}
```

`JobsAppDoorFormValues` 一次性返回用户名、密码、手机号、国码、短信码、图形验证码和“记住我”状态。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsAppDoor@Pods
├── Core
│   ├── 登录注册模块公共件
│   ├── JobsAppDoorStyle1
│   └── JobsAppDoorStyle2
├── Resource
│   ├── AppDoor.xcassets
│   ├── Images
│   ├── Videos
│   └── *.lproj
├── JobsAppDoor.podspec
└── README.md
```

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、资源与验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`Resource` 复用 JobsAppDoor OC 版已确认的图标、Logo、背景和双机型视频，并提供中文简体、英文和塔加洛语本地化。依赖更新后应分别编译 `JobsAppDoor` Scheme 和主工程 Scheme。

`JobsAppDoor.podspec` 通过同名 `Core`、`Resource` subspec 映射真实目录，确保 Swift 与 OC 在 Xcode 的 `Development Pods` 中都按 `Core / Resource / Pod / Support Files` 展开，不再把资源和源码平铺到 Pod 根层。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">明暗主题契约 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 页面、列表和弹框的普通承载面使用 `JobsCor.systemBackground` / `JobsCor.secondarySystemBackground`，正文、说明和占位文字使用 `JobsCor.label` / `JobsCor.secondaryLabel` / `JobsCor.placeholderText`，确保白天浅底深字、黑夜深底浅字。
- 品牌色、媒体画布、二维码、相机、视频、手写和马赛克内容保留业务色；颜色写入 `CGColor`、`CALayer` 或自绘上下文时，需要在主题 Trait 变化后重新解析和绘制。
- 验证时从 Demo 全局主题入口分别切换白天和黑夜，检查组件的背景、文字、禁用态、占位态与弹出层对比度。

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">Jobs DSL 调用约定 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Pod 内 Jobs 自维护代码统一采用“一镜到底”：同一配置语义的主对象只作为链起点出现一次；子对象通过宿主级 `byXxx` 或配置闭包继续收口。缺少链式入口时，先在低层补齐返回 `Self` 的 DSL，再改调用端。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">六、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">6.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

将登录、注册、找回密码分成公共表单能力和两种页面样式。公共层维护字段、表单值、模式与资源；Style1 通过侧轨和面板切换，Style2 通过独立表单卡片切换，组合倒计时、图形验证码和国家区号组件。

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">6.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

选择页面样式 → 配置表单与事件 → 输入或切换模式 → 交付表单值 → 宿主完成认证并更新界面

下图用于说明主要关系；异常、退出与线程边界结合下一节阅读。

```mermaid
flowchart LR
    A["配置与公共表单"] --> B{"选择样式"}
    B --> C["Style1 侧轨面板"]
    B --> D["Style2 独立卡片"]
    C --> E["登录、注册、找回密码模式"]
    D --> E
    E --> F["收集输入并分发动作"]
    F --> G["宿主执行认证业务"]
```

### <span id="jobs-toc-heading-12" data-jobs-toc="v2">6.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 两种样式的布局和切换过程不同，不能仅以换色代替。
- 键盘抬升、Logo 显隐和模式切换需要共同服从当前页面状态，不能让上一次动画结束回调覆盖新状态。
- 组件负责输入与交互，账号校验接口、短信发送和会话保存由宿主接入。
- 资源由公共 Resource 入口定位，复建时要连同字体、图片及文案接入关系一起理解。

### <span id="jobs-toc-heading-13" data-jobs-toc="v2">6.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 Mode、Field、FormValues 与 BaseVC，再分别看两个样式的 switchMode 和公共 FormView。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [Core/登录注册模块公共件/View/JobsAppDoorBackgroundView/JobsAppDoorBackgroundView.swift](<./Core/登录注册模块公共件/View/JobsAppDoorBackgroundView/JobsAppDoorBackgroundView.swift>)
- [Core/登录注册模块公共件/View/JobsAppDoorFormView/JobsAppDoorFormView.swift](<./Core/登录注册模块公共件/View/JobsAppDoorFormView/JobsAppDoorFormView.swift>)
- [Core/登录注册模块公共件/View/JobsAppDoorInputView/JobsAppDoorInputView.swift](<./Core/登录注册模块公共件/View/JobsAppDoorInputView/JobsAppDoorInputView.swift>)
- [Core/登录注册模块公共件/View/JobsAppDoorLogoView/JobsAppDoorLogoView.swift](<./Core/登录注册模块公共件/View/JobsAppDoorLogoView/JobsAppDoorLogoView.swift>)
- [Core/登录注册模块公共件/配置文件/JobsAppDoorConfig/JobsAppDoorConfig.swift](<./Core/登录注册模块公共件/配置文件/JobsAppDoorConfig/JobsAppDoorConfig.swift>)

依赖与编译入口：[JobsAppDoor.podspec](<./JobsAppDoor.podspec>)。其中显式依赖声明包括 `JobsInheritance`、`JobsByUIKit`、`JobsSwiftBaseDefines`、`JobsSwiftDSL`、`JobsCountdownButton`、`JobsSwiftGraphicCaptcha`、`JobsSwiftCountryCodeCtrl`、`SnapKit`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-14" data-jobs-toc="v2">七、运行合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

设置 `submitOperation` 接入宿主请求；它接收模式、表单值和 `Result<Void, Error>` 完成回调，并返回可选取消动作。默认 `submissionTimeout = 15` 秒，非法值回退到 15 秒，最大 300 秒。提交期间禁止重复提交；成功、失败、超时只处理一次。切换模式或页面消失会取消当前请求，旧请求返回不会覆盖新状态。`submissionState` / `onSubmissionStateChanged` 提供 idle、submitting、succeeded、failed；成功后的导航和会话保存由宿主决定。旧 `submitHandler` 继续可用，采用该旧入口时宿主自行管理异步状态。

可选的 `usernameSuggestions` 由宿主提供本地帐号建议，顺序由宿主控制。登录表单在用户名字段聚焦时显示至多三条并高亮匹配部分，选择另一帐号会清除先前输入的密码。模式切换成功时产生轻触，并通过 `onModeChanged` 通知宿主播放声效。组件在内存中使用表单值，密码持久化由宿主安全存储。

在展示前设置 `configureGraphicCaptcha`，给验证码 View 注入服务端 challenge provider、verifier 并启用 `usesServerValidation`。表单会把 `graphicCaptchaChallengeID` 与用户输入交给 `submitOperation`；表单只检查挑战存在、未过期和输入非空，真正校验必须发生在宿主服务端。未启用服务端模式的本地字符比较用于离线演示。短信回调只表示用户点击，业务仍应根据发送结果决定有效期。


## <span id="jobs-toc-heading-15" data-jobs-toc="v2">八、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

每个显式 subspec 同步继承生产排除集合，避免只消费子模块时带入测试/示例源码。

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsAppDoor --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
