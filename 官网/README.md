# JobsSwiftBaseConfigDemo 官网

![Jobs出品，必属精品](../icon.png)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、构建与验证](#local)
- [二、按改动同步](#refresh)
- [三、自动发布](#release)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

[打开官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/) · [体验功能实验室](https://jobskits.github.io/JobsSwiftBaseConfigDemo/#lab) · [项目说明](../README.md) · [查看发布记录](https://github.com/JobsKits/JobsSwiftBaseConfigDemo/actions/workflows/website-pages.yml)

[Swift/JobsByPods 本地汇总官网](../JobsByPods/官网/index.html)按组件用途统计，链接到各包的独立官网或本地接入说明。它随工程目录离线使用，由[组件工具](../Scripts/组件官网.mjs/README.md)更新，同一工作流在主站检查通过后，将[在线组件目录](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/)放入 `JobsByPods/` 子路径，一并发布。

这个站点展示 Swift UIKit 示例、组件接入和工程流程。首页手机可拖动旋转，按方向键调整角度，按 Home 复位。进入交互体验后，点按屏幕上的控件或通过侧边列表直达指定示例。实屏来自模拟器，网页仅实现可演示的局部操作。相机、传感器、跨端环境和联网行为使用本地样本。不要在示例中输入个人信息。

首页手机和放大体验共用[抽屉与浮钟交互](./Source/home.js)。点左上角或从屏幕左缘向右滑，侧栏展开至半屏。默认主页跟随，点蒙层或左滑收回。在「设置 → 侧滑菜单」可切换内容固定。最近使用、设置链接到站内页面，用户信息、崩溃日志使用本地示例。抽屉显示[应用图标](./Media/JobsAppIcon.webp)和本浏览器首次体验时间。

轻点蓝色浮钟打开世界时钟。拖动时按手机当前姿态把指针映射到屏幕，松开吸附最近的安全区边缘。长按 0.45 秒不移动再松手可隐藏，在「设置 → 悬浮时间」恢复。显隐和抽屉模式保存在本地，位置只在当前网页会话中共享。

## 一、<span id="local">构建与验证</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

用 Node.js 24、npm 和 Google Chrome，在官网目录执行下列命令。首次安装需要访问 npm。浏览器运行不依赖外部 CDN。

```shell
npm ci --ignore-scripts --no-audit --no-fund
npm run build
npm test
node Tools/tour.mjs
npm run preview
```

`npm test` 包含[首页手势回归](./Tools/home-gestures.mjs)，使用鼠标和模拟触摸验证抽屉开合、四边吸附、旋转后的指针跟随、跳转与隐藏恢复。也可单独运行 `node Tools/home-gestures.mjs`。

打开[本机预览](http://127.0.0.1:8765/)，按 Ctrl+C 停止。也可直接打开构建后的 `Dist/index.html`。构建输入为 [HTML](./index.html)、[样式](./style.css)、[源码](./Source)、[数据](./Data)和[实屏](./Media/Screens)。复制完整 Dist 可独立运行，提交源码及锁文件即可，依赖目录和构建结果已忽略。

[浏览器回归](./Tools/verify.mjs)检查入口、示例操作、组件搜索、依赖边、流程切换、图表显示、语言、主题和不同宽度。可传入本机导出目录或已部署的 HTTPS 站点。另用[全路由巡检](./Tools/tour.mjs)检查所有登记页面能否加载、实屏能否解码、是否有返回入口或遗漏的只读页面。两项检查均不能证明全部 UIKit 行为相同。

## 二、<span id="refresh">按改动同步</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

按[项目级 AGENTS.md](../AGENTS.md)选择下列相关操作。构建只读取已维护的资料。普通 push 不重采模拟器、不重写产品描述或评分。

| 变更 | 同步方法 |
| --- | --- |
| JobsByPods | 编辑 [pod-guides.mjs](./Tools/pod-guides.mjs) 中变化的条目。用 `node Tools/pods.mjs` 按 HEAD 重新生成，用 `node Tools/pods.mjs --check` 比对。提供 `--index` 时读取当前候选索引的树。评分按五项证据计算，规则和明细随数据发布。 |
| 依赖报告 | 在项目现有流程刷新 [PodspecDependencyReport](../PodspecDependencyReport) 后再运行组件生成器，校对日期、边方向、静态兜底和缺项。依赖图可搜索、筛选、点选、滚轮或双指缩放、拖动平移。 |
| Demo 分组和源码位置 | `node Tools/routes.mjs` 从 HEAD 的 RootListVC 和 Swift 声明映射生成目录，`--index` 改用候选索引。条件编译项按源码入口计数，新增语法时同步调整解析和断言。 |
| 界面 | [采集工具](./Tools/screens.mjs)使用已有的模拟器安装包、Xcode、模拟器和 cwebp。先用 `node Tools/screens.mjs capture TimerDemoVC` 采集指定 ID，在输出目录人工确认内容和隐私，再用 `node Tools/screens.mjs import 审核目录 TimerDemoVC` 导入，最后执行 `node Tools/screens.mjs check`。新增 ID 先在 [screens.json](./Data/screens.json) 登记。只改对应页面、热区与状态处理。 |
| 脚本、工程和测试 | 同步 [中文](./Data/engineering.json) 与 [英文](./Data/engineering.en.json) 对应章节和 Mermaid 图。更改评分依据时核对 [guide.js](./Source/guide.js)。保留测试记录对应的版本、设备与跳过项。 |

## 三、<span id="release">自动发布</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

[Git 属性](../.gitattributes)中的 `jobs-pages` 用于选择公开输入。[构建工具](./Tools/build.mjs)在发布模式下用 Git 索引核对所有匹配文件与实际依赖、媒体清单，拒绝未登记项、空文件和无效媒体。新增资源类型时同步更新属性和允许的路径规则。仅由构建器写入全新产物目录的文件会上传。

[Pages 工作流](../.github/workflows/website-pages.yml)随 GitHub 的每次 main 推送自动运行，也可选择 main 手动触发。构建任务只有读取权限，检查及 Chrome 回归通过后由独立部署任务发布。Git 目录转换只对已登记的 Markdown 生效，部署由 Actions 的 push 事件触发。发布后核对同一提交的任务与线上页面。

[Three.js](https://threejs.org/) 使用 CSS3DRenderer 投影设备和可聚焦的 DOM 屏幕。[Mermaid](https://mermaid.js.org/) 仅在需要图表时加载。图标来自 [Lucide](https://lucide.dev/) 和 [Simple Icons](https://simpleicons.org/)，品牌归相应权利方。精确版本见[锁文件](./package-lock.json)，许可证随构建输出到 `licenses.txt`。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
