# JobsMobileDB 项目级 AI 维护规约

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、同步与验收](#sync)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

处理本组件前，先阅读并遵守本规约，同步核对 [README.md](./README.md)、[官网](./官网/index.html)及实际消费方。

本目录负责本地数据库。每次升级都要在同一任务内对照[清单](./JobsMobileDB.podspec)、公开入口和真实调用，平行同步代码、[README.md](./README.md)与[组件官网](./官网/index.html)。

## 一、<span id="sync">同步与验收</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

- 对照 `JobsMobileDBKit` 和最低 iOS、模块、子规格和依赖，更新两端的适用环境、接入示例、调用结果、存储和限制。以当前工程为准，旧文档仅供参考。
- 两端保留满分 100 分的工程评分，列分项、依据与扣分原因。用 [**Mermaid**](https://mermaid.js.org) 维护架构图与关键流程图，按真实变化修改 README 中的源码。测试声明、编译结果和真机验证分开记录。
- 本组件官网全部放在根目录 `官网/`，只保留一个 `index.html`。使用 [**Three.js**](https://threejs.org/) 实现可拖动、可展开的交互 Logo。检查离线打开、键盘与触控、三项主题、图表缩放和无 WebGL 回退。
- 使用对应基础工程 Scripts/组件官网.mjs 中的生成器，按明确的组件目录更新并用 `--check` 复验。
- 同时核对 JobsMobileDB 产品分发包、JobsIM 各期内嵌包、接入示例与基础工程。使用产品现有 Tools/Sync.mjs 校验包清单与回执，保留宿主特有的路径和说明。只核对受影响部分，报告实际验证范围。未获授权不提交、推送或发布。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
