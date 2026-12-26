# `JobsSwiftPatch`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、Pod 定位](#jobs-toc-heading-2)
- [二、适用场景](#jobs-toc-heading-3)
- [三、公开能力](#jobs-toc-heading-4)
- [四、风险说明](#jobs-toc-heading-5)
- [五、架构脉络与关键设计](#jobs-toc-heading-6)
  - [5.1、设计目的与职责划分](#jobs-toc-heading-7)
  - [5.2、运行脉络](#jobs-toc-heading-8)
  - [5.3、关键设计与边界](#jobs-toc-heading-9)
  - [5.4、阅读与重建顺序](#jobs-toc-heading-10)
- [六、使用合同与边界](#jobs-toc-heading-11)
- [七、生产交付与全量门禁](#jobs-toc-heading-12)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：79（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**本地补丁管理**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsSwiftPatch/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

在本地演示可撤销的方法返回值替换。

**适用环境**　`JobsSwiftPatch 0.0.1` · `iOS 12.0 及以上 · Swift 5.0`　[JobsSwiftPatch.podspec](./JobsSwiftPatch.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　清单未列出额外的包依赖。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsSwiftPatch', :path => 'JobsByPods/JobsSwiftPatch@Pods'
```

**调用示例**　示例清理已安装的演示补丁。仅在本地测试自己控制的对象，页面退出时按原标识撤销并核对恢复结果。

```swift
import JobsSwiftPatch

let manager = JobsSwiftPatchMgr.shared
let identifier = "demo.title"
if manager.containsPatch(identifier: identifier) {
    let restored = manager.rollbackPatch(identifier: identifier)
    print(restored)
}
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsSwiftPatch"]
  P --> A["JobsSwiftPatchMgr"]
  A --> B["查询安装状态"]
```

**关键流程图**

```mermaid
flowchart LR
  A["示例补丁标识"] --> B["JobsSwiftPatchMgr"] --> C["查询安装状态"] --> D["撤销并恢复原行为"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 90/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsSwiftPatch.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsSwiftPatch.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsByPods/JobsSwiftPatch@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 3 项，失败 0，跳过 0。子类补丁不影响父类和同级子类，替换后旧补丁无法回滚，当前补丁可恢复原方法。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「查询安装状态 → 撤销并恢复原行为」。** |
<!-- /component-guide -->

> `JobsSwiftPatch` 是 Jobs Swift 工程里的本地 Runtime Patch Pod。第一版只支持把 Objective-C runtime 可见的方法临时替换为本地 payload 返回方法，并提供 rollback 能力。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、Pod 定位 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 项目 | 内容 |
| ---- | ---- |
| Pod 名称 | `JobsSwiftPatch` |
| Pod 类型 | 自建本地 Swift Pod |
| 版本 | `0.0.1` |
| 平台 | `ios 12.0` |
| podspec | `JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.podspec` |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- Swift Demo 演示 Runtime 热更新思想。
- 页面级临时 patch：进入页面安装，离开页面 rollback。
- 后续可扩展网络补丁、签名校验、白名单 selector 和脚本解释层。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、公开能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `JobsSwiftPatchModel`：描述 patch 的 identifier、target class、selector 和 payload。
- `JobsSwiftPatchMgr`：安装、回滚、查询 patch。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 当前能力属于高风险 Runtime 演示能力，不建议提交 App Store。
- 第一版只支持 payload provider，不支持任意 Swift/ObjC 消息派发或 JS 脚本执行。
- 被替换方法必须通过无参数对象返回的 ABI 校验，并遵守上述 payload 和方法族限制。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">5.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

以 PatchModel 描述目标与 payload，由管理器保存原始实现、安装受限方法替换并按标识查询和回滚。当前是 Runtime 演示，不是通用脚本热更新系统。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">5.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

配置补丁模型 → 核对目标方法 → 保存原实现并安装 → 调用取得 payload → 回滚恢复

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">5.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 目标方法必须暴露给 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) runtime，纯 [**Swift**](https://www.swift.org/) 静态派发方法不能按同样方式替换。
- 返回值与 payload block 签名必须匹配，当前不支持任意消息派发或 JS 脚本执行。
- 标识、目标方法和原始 IMP 的对应关系决定回滚是否正确，不应覆盖后丢失原记录。
- 保留原文的高风险演示边界，不将这一能力扩大成生产热更新承诺。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">5.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 Model 与支持的签名，再看 installPayloadPatch 的记录、查询和 rollback。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsSwiftPatch.swift](<./JobsSwiftPatch.swift>)

依赖与编译入口：[JobsSwiftPatch.podspec](<./JobsSwiftPatch.podspec>)。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">六、使用合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 仅接受无业务参数、Objective-C runtime 可见、对象返回编码为 `@` 或 NSDictionary 的 payload provider。调用方须保证对象返回在业务上可由 NSDictionary 替代，`@` 编码本身不提供具体对象类型证明。标量、额外参数、Block 返回以及 ARC retained-return 方法族 `alloc/new/copy/mutableCopy/init` 拒绝安装。
- payload 必须能转换为不可变 Foundation 快照：字符串键的字典、数组、字符串、有限 NSNumber、NSNull、Data 和有限 Date；任意自定义可变对象与过深结构拒绝安装。安装期间不得并发修改输入 payload；安装成功后外部修改原容器不改变补丁快照。
- 同一 Class + Selector 只有一个当前 patch；替换会撤销旧 identifier 的回滚资格，新的 identifier 才能回滚当前实现。子类继承方法先落成本类方法，不修改父类或兄弟类。
- 安装与回滚串行事务化，外部 swizzle 发生冲突时返回失败，不覆盖其它组件的实现。每个目标槽保留可复用 trampoline 直到管理器生命周期结束，避免释放正在执行的 IMP。
- 此模块仍是受限 Runtime 演示能力；不会因为加锁和 ABI 校验而扩展成任意生产热更新承诺。


## <span id="jobs-toc-heading-12" data-jobs-toc="v2">七、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsSwiftPatch --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
