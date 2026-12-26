# `ScriptsByPods`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、安装与更新入口](#entry-points)
- [二、脚本目录与终端输出](#script-layout)
- [三、集成、测试与缓存管理](#build-support)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：17（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

* 此目录存放用于 [**CocoaPods**](https://cocoapods.org/) 的安装辅助脚本，以及手动调用的 [Xcode 当前工程通用入口](<./【MacOS@Xcode】🫘当前工程Pod Install.command/README.md>)。入口包随本工程复制，使用与其它 iOS 工程相同的通用实现，不依赖外部脚本库。

## 一、<span id="entry-points">安装与更新入口</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

* 值得注意的是，运行脚本文件需要的授权操作，进一步放在了执行`pod install`期间

* 自动脚本以 `Podfile` 中的实际调用配置为准；本地手动入口在 `Xcode → Behaviors → 🫘当前工程 · Pod Install` 按需运行，核对当前工程后在终端空回车启动基础 `pod install`，精确输入大写 `YES` 才执行完整流程。两种模式均在集成完成后自动恢复 Xcode PIF 会话。其它输入、Ctrl+C 或输入结束（EOF）均取消。基础模式跳过附加探测、报告、CodeGraph、Flutter / Unity 准备和 SPM 编译门禁等可选辅助任务，保留本地 Swift Package 清单生成和必要工程配置。手动入口不加入安装钩子或构建流程。

* 与安装包并列的 [Pod Update 通用入口](<./【MacOS@Xcode】🫘当前工程Pod Update.command/README.md>)用于更新全部依赖：空回车基础 `pod update`，大写 `YES` 保留现有健康检查及 Podfile 对 update 的完整流程；其它输入、EOF 或 Ctrl+C 取消。基础复用四个进程级跳过开关，保留必要依赖声明和工程配置；完整保留用户已有开关与子脚本确认，不强制触发仅限 install 的前置任务。可能更新 `Pods/`、`Podfile.lock` 和工作空间，独立日志为 `jobs-xcode-pod-update.log.*`，保留真实退出码。本机已接入 `Xcode → Behaviors → 🫘当前工程 · Pod Update`，以工程相对路径调用本包；用户级 Behaviors 不随工程分发，换电脑首次按包说明登记。

## 二、<span id="script-layout">脚本目录与终端输出</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

* 每份自维护脚本均放在与完整文件名一致的目录内，包含真实脚本和对应 `README.md`。系统 Shell 入口使用 `【MacOS】`；挂载 Xcode Behavior 的入口使用 `【MacOS@Xcode】`；Ruby 辅助与测试脚本保留 `.rb` 原名，不添加系统前缀。复制时保留整个 `ScriptsByPods`，以携带全部相对依赖。

安装与更新共用 [终端输出说明](jobs_pod_output.rb/README.md) 中的 `jobs_pod_output.rb`。移动工程时保留同名目录，项目根目录终端、Xcode、Sourcetree 与 Finder 入口均可使用它。

[官网依赖数据](../../官网/Dependencies/graph.json)在两种模式的安装和更新成功后由 [Ruby 生成器](./【MacOS】🔍查询Xcode工程依赖关系.command/generate_graph.rb/README.md)离线同步。更新时，用户确认进入 Flutter / Unity 辅助流程后只查一次 `brew --prefix`。Unity 分卷脚本不再重复询问自检，CodeGraph 复用有效结果。详见[工程配置说明](../../README.md)。

## 三、<span id="build-support">集成、测试与缓存管理</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

* [恢复 Xcode PIF 构建会话](<./【MacOS】🧹恢复Xcode PIF构建会话.command/README.md>)由 `pod install` 的 `post_integrate` 同步调用。集成成功后自动解锁并验证，失败时安装返回非零。
* [本地包清单生成](./jobs_podspec_to_spm.rb/README.md)在 `pod install` 启动及成功退出时同步运行，基础模式也执行。脚本生成本地适配包、各库清单和根汇总包，生成失败仅告警。仅通过 [**CocoaPods**](https://cocoapods.org/) 接入的 `JobsMobileDB` 不参与生成。
* [Pod Install 本地脚本保护](<./【MacOS】📦Pod Install离线保护.command/README.md>)在完整模式中按各自提示前台同步执行：`post_integrate` 在 PIF 解锁完成后按可选模式运行 [CodeGraph 初始化脚本](./【MacOS】codegraph_init.command/README.md)，完整体检工具链并更新 `.codegraph` 索引和 Markdown。Homebrew 没有该官方 CodeGraph 对应 formula，缺失 / 损坏的 Node/npm 优先通过 Brew 的 `node@24` 补齐，CLI 使用官方 npm 包 `@colbymchenry/codegraph` 与用户独立前缀；已有健康 CLI 不升级。`JOBS_SKIP_CODEGRAPH=1` 跳过，显式离线或 `CODEGRAPH_ALLOW_INSTALL=0` 禁止工具安装。日志为系统临时目录中按工程摘要隔离的 `codegraph_init.<工程摘要>.log`；工程锁控制并发，主流程等待辅助任务、索引和导出结束。子任务失败仅告警，不改变 CocoaPods 自身安装结果；基础模式跳过这些可选辅助任务。

* [Unity 缓存清理](./【MacOS】清理Unity缓存.sh/README.md)在 [Podfile](../../Podfile) 的 `pre_install` 阶段按需运行。进入 Flutter / Unity 辅助流程后，编译中间目录与 `Library` 缓存分别展示实际路径。直接回车清理，输入任意字符后回车跳过，EOF 跳过。基础模式不清理。`brew cleanup` 单独询问。

  

* Swift Pod Stability 测试读取已安装的独立测试 target，在临时 workspace 中执行 Debug XCTest 并保存官方结果与日志。支持全量、按 Pod 定向和仅审计，由手动或 CI 显式运行。 [测试入口](./jobs_swift_pods_tests.rb/README.md)

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
