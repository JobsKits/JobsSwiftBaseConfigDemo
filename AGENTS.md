# JobsSwiftBaseConfigDemo 项目级 AI 工作规约

![Jobs出品，必属精品](./icon.png)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、按差异定位](#diff)
- [二、改动与官网对应关系](#mapping)
- [三、目录治理与后续推广](#governance)
- [四、依赖数据中心](#dependency-data)
- [五、验证和交付](#checks)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

执行本 Swift UIKit 子仓内任何任务前，必须先读取并遵守本规约。规约适用于本仓全部目录。官网源码、交互素材和内容统一维护在 [官网](./官网/README.md)。每次项目代码变化都必须同步官网中受影响的部分，修改和验收在同一任务内完成。保持范围与实际影响一致，不做例行全站重审。

## 一、<span id="diff">按差异定位</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

- 在本子仓执行 `git status --short`、`git diff --name-status`、`git diff --cached --name-status`。包含新增、删除、重命名和未跟踪文件，区分任务前已有工作与本轮修改。已提交的跨版本变更按明确的基线和目标提交用 `git diff --name-status 基线 目标`，必要时用 `git log -p -- 路径` 核对语义。
- 从变动路径查找公开入口、调用者和文案，确认变更的是功能、默认值、限制、版本、测试结果还是显示方式。只读相关差异及必要上下文。项目有 CodeGraph 时按全局规则先定位相关符号。
- 内部改动不影响官网已述事实时，记录核对对象和不用改正文的理由。禁止为留痕修改日期、伪造数据或整站重写。多项修改可合并一次同步，不能遗漏其中一项。

## 二、<span id="mapping">改动与官网对应关系</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

| 变更对象 | 同步目标和核验 |
| --- | --- |
| 本地 Pod、公开 API、Podspec、测试规格 | 定位 [组件接入说明](./官网/Tools/pod-guides.mjs) 的对应项，校准功能、引用、样例和评分证据，刷新 [组件数据](./官网/Data/pods.json) 并核对直接使用方。 |
| Podspec、Podfile.lock、安装钩子 | 以[依赖数据中心](./官网/Dependencies/graph.json)为官网唯一图谱底稿。按下方的[更新规则](#dependency-data)核对声明、解析结果和受影响的评分。 |
| 首页注册表、控制器、交互、资源或默认配置 | 更新 [路由](./官网/Data/routes.json)、[实屏与热区](./官网/Data/screens.json) 和 [对应交互](./官网/Source/lab.js)。只重采相关页面，检查隐私、返回路径和可访问名称。状态示例与真实设备行为分开标注。 |
| Podfile、Podfile.deps、Scripts、跨端环境、Build Phases、构建产物 | 按变更修改 [中文工程资料](./官网/Data/engineering.json) 与 [英文工程资料](./官网/Data/engineering.en.json) 中相应章节、流程图和路径。确认 YES、精简、安装、更新的受影响分支。 |
| 架构、存储、测试、Git 属性、持续集成及部署 | 同步工程资料对应条目，必要时更新 [项目评分](./官网/Source/guide.js) 依据。保留结果的版本和范围，区分测试声明、已运行、跳过、待核。 |
| 文档和站点入口、交付方式 | 核对相应站内链接、[根说明](./README.md)、[资产盘点](./.项目相关报告/App骨架功能盘点.md) 和 Git 发布白名单。新增入口同步登记，删除或改名清理旧引用。 |

## 三、<span id="governance">目录治理与后续推广</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

- 每个独立工程以本仓为边界，根 README.md 导航，AGENTS.md 直接承载项目规约，不另建 Agent.md。组件在各自目录维护对应的 AGENTS.md、README.md 与官网。先读本仓与所改组件的规则，检查实际消费方。手工托管第三方保留来源与授权边界。
- 可读的专题盘点、验证记录集中在 [.项目相关报告](./.项目相关报告/)。工具和自动化测试随职责放在 [Scripts](./Scripts/) 及对应脚本包，保留依赖工具要求的固定入口。构建缓存与临时产物不进入官网和 Git。移动或清退文件时逐项查找引用、相对链接、索引、Git 属性、过滤清单和构建入口。先验证替代产物，再清理同功能旧产物，保留用户文件。
- [官网/index.html](./官网/index.html) 是工程站唯一首页。首屏手机完整呈现示例、抽屉、目录、搜索、浮钟和逐层返回。操作只更新机内画面，不改网址、不滚到下方、不新开页面。统计区后的 #lab 嵌在正文中，保留顶栏、筛选、示例和资料上下文。两处共用示例实现和持久偏好，独立维护导航、搜索和计时器。抽屉与浮钟按 Three.js 投影后的坐标交互。首屏全名单行自适应。组件汇总入口在 [JobsByPods/官网](./JobsByPods/官网/index.html)，独立组件保留各自入口。站内数据与源码分开，本地构建复用根入口，Pages 导出到临时目录。不要在官网里叠放第二套发布目录。
- 以后经用户指定推广至 JobsBaseConfig 各子工程或同级 JobsOCBaseConfigDemo@ByPods 时，逐仓盘点技术栈、产品名、依赖管理器、真实挂载点、组件边界及分支。沿用本节的目录职责与验收方法。不得照搬 Swift 路径、锁文件、组件数量、测试结论或发布授权。OC 老仓保持宿主内集成，新仓保留本地 Pod 边界。此次规约只作用于本 Swift 子仓。

## 四、<span id="dependency-data">依赖数据中心</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

1. 人从[官网依赖图谱](https://jobskits.github.io/JobsSwiftBaseConfigDemo/#graph)查看上下游、版本与直接或传递关系。AI 读取 [graph.json](./官网/Dependencies/graph.json)，先检查 schemaVersion。顶层是 Podspec 声明，resolved 是 Podfile.lock 锁定结果。边的顺序为使用方、依赖方。定位原文时读 specs 中的相对路径。静态兜底、缺失锁文件与未收录节点需标明，不推断成零依赖。
2. [Podfile](./Podfile) 在 post_integrate 注册成功退出回调。install 和 update 的完整、精简模式都用同一 [Ruby 生成器](./Scripts/ScriptsByPods/【MacOS】🔍查询Xcode工程依赖关系.command/generate_graph.rb/README.md) 离线新建或增量同步文件。只读、显式跳过、安装失败及缺锁不覆盖。内容相同不改写，失败保留上一版并告警。禁止恢复根目录冗长报告、平行图谱、网络安装或另一套 HTML。
3. 按变更在工程根运行以下只读检查。必要时去掉 --check 按当前工程重建，再检查差异。复核同名 Pod、动态声明、循环、第三方版本和受影响的上下游。发布前核对全部来源均已跟踪，排除本机路径与私有源信息。官网从同一份图谱计算组件依赖成本，构建时用 jobs-pages 明确列出公开文件。安装不会自动提交或部署。

```shell
ruby "Scripts/ScriptsByPods/【MacOS】🔍查询Xcode工程依赖关系.command/generate_graph.rb/generate_graph.rb" --root . --check
```

## 五、<span id="checks">验证和交付</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

1. 先核实生成器读取的版本。默认读取 HEAD，未提交的本轮代码用隔离的候选索引配合 `--index`，不混入他人或用户的无关修改。生成后只审查变化的数据记录、必要的汇总和受影响的页面。
2. 按[官网维护说明](./官网/README.md)构建，实点改动的路由、筛选或图表。行为变动核对桌面与窄屏、深浅主题和对应语言，报告实际测试范围。必要时补充相应自动化断言。官网构建和整体验收脚本不能替代对变更本身的核对。
3. 结束前对账「代码差异 → 官网改动 → 验证结果」，记录未覆盖项。禁止将本地路径、账号、敏感字段、调试记录和未获授权的内容发布到公开站点。遵守本仓源码所有权和提交授权边界。
4. 仅在用户授权后提交或推送。获准推送 GitHub 主分支时，核对同一提交的 [Pages 工作流](./.github/workflows/website-pages.yml)、实际站点和[模拟器工作流](./.github/workflows/build_simulator_app.yml)。此仓的授权不扩展至父仓 gitlink、其他平台或其他分支。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
