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

这个站点展示 Swift UIKit 示例、组件接入和工程流程。首页手机可拖动旋转，按方向键调整角度，按 Home 复位。打开分组、示例、浮钟、抽屉和下级详情时，顶部手机在自己的屏幕里切换，左上角逐级返回，浏览器地址和页面位置保持不变。统计栏下方的「交互体验」有独立的导航历史、目录和搜索状态。直接点按屏幕控件或从列表切换示例。上下滚动即可对照工程资料，返回时保留示例、筛选和阅读内容。实屏来自模拟器，网页仅实现可演示的局部操作。相机、传感器、跨端环境和联网行为使用本地样本。不要在示例中输入个人信息。

首页手机和站内体验区共用[抽屉与浮钟交互](./Source/home.js)。点左上角或从屏幕左缘向右滑，侧栏展开至半屏。默认主页跟随，点蒙层或左滑收回。在「设置 → 侧滑菜单」可切换内容固定。最近使用、设置在当前手机里打开，用户信息、崩溃日志使用本地示例。抽屉显示[应用图标](./Media/JobsAppIcon.webp)和本浏览器首次体验时间。

轻点蓝色浮钟打开世界时钟。拖动时按手机当前姿态把指针映射到屏幕，松开吸附最近的安全区边缘。长按 0.45 秒不移动再松手可隐藏，在「设置 → 悬浮时间」恢复。显隐和抽屉模式保存在本地，位置只在当前网页会话中共享。

点手机右上角「…」打开[目录菜单](./Source/lab.js)。初始全部折叠，选择「全部展开」可查看所有示例。只要有一组已展开，菜单就会显示「全部收缩」。再点「…」、点手机内菜单外的空白处或按 Esc 可关闭菜单。

「搜索」按分组、示例标题、控制器名和数据库分类筛选。打开结果再返回会保留关键词，点「取消」或按 Esc 恢复搜索前的分组和位置。从设置返回也会保留目录。普通目录进入示例后返回，默认收缩并回到顶部。关闭「返回首页时收缩分组」可保留原位置和分组。两项返回偏好保存在当前浏览器中。

## 一、<span id="local">构建与验证</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

用 Node.js 24、npm 和 Google Chrome，在官网目录执行下列命令。首次安装需要访问 npm。浏览器运行不依赖外部 CDN。

```shell
npm ci --ignore-scripts --no-audit --no-fund
npm run build
npm test
node Tools/tour.mjs
npm run preview
```

`npm test` 包含[目录和首页手势回归](./Tools/home-gestures.mjs)。鼠标和模拟触摸会实际点按两处手机菜单，逐项比对展开链接与[路由表](./Data/routes.json)，并检查单组展开后的收缩、搜索往返、设置偏好、旋转后的菜单命中、抽屉和浮钟。也可单独运行 `node Tools/home-gestures.mjs`。

打开[本机预览](http://127.0.0.1:8765/)，按 Ctrl+C 停止。也可在构建后直接打开[本地交互体验](./index.html#lab)。构建输入为 [HTML](./index.html)、[样式](./style.css)、[源码](./Source)、[数据](./Data)、[依赖图](./Dependencies/graph.json)和[实屏](./Media/Screens)。

[浏览器回归](./Tools/verify.mjs)检查入口、示例操作、组件搜索、依赖边、流程切换、图表显示、语言、主题和不同宽度。可传入本机导出目录或已部署的 HTTPS 站点。另用[全路由巡检](./Tools/tour.mjs)从顶部手机逐项打开登记示例并返回，在下方体验区检查所有登记页面能否加载、实屏能否解码、是否有返回入口或遗漏的只读页面。两项检查均不能证明全部 UIKit 行为相同。

## 二、<span id="refresh">按改动同步</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

按[项目级 AGENTS.md](../AGENTS.md)选择下列相关操作。构建只读取已维护的资料。普通 push 不重采模拟器、不重写产品描述或评分。

| 变更 | 同步方法 |
| --- | --- |
| JobsByPods | 编辑 [pod-guides.mjs](./Tools/pod-guides.mjs) 中变化的条目。用 `node Tools/pods.mjs` 按 HEAD 重新生成，用 `node Tools/pods.mjs --check` 比对。提供 `--index` 时读取当前候选索引的树。评分按五项证据计算，规则和明细随数据发布。 |
| 依赖数据中心 | [声明图](https://jobskits.github.io/JobsSwiftBaseConfigDemo/#graph)与[锁定图](https://jobskits.github.io/JobsSwiftBaseConfigDemo/#graph/JobsCallKit/installed)共用 [Dependencies/graph.json](./Dependencies/graph.json)。搜索组件后可在两种来源间切换、筛选第三方、查上下游、复制节点或下载[完整 JSON](https://jobskits.github.io/JobsSwiftBaseConfigDemo/Dependencies/graph.json)。 |
| Demo 分组和源码位置 | `node Tools/routes.mjs` 从 HEAD 的 RootListVC 和 Swift 声明映射生成目录，`--index` 改用候选索引。条件编译项按源码入口计数，新增语法时同步调整解析和断言。 |
| 界面 | [采集工具](./Tools/screens.mjs)使用已有的模拟器安装包、Xcode、模拟器和 cwebp。先用 `node Tools/screens.mjs capture TimerDemoVC` 采集指定 ID，在输出目录人工确认内容和隐私，再用 `node Tools/screens.mjs import 审核目录 TimerDemoVC` 导入，最后执行 `node Tools/screens.mjs check`。新增 ID 先在 [screens.json](./Data/screens.json) 登记。只改对应页面、热区与状态处理。 |
| 脚本、工程和测试 | 同步 [中文](./Data/engineering.json) 与 [英文](./Data/engineering.en.json) 对应章节和 Mermaid 图。更改评分依据时核对 [guide.js](./Source/guide.js)。保留测试记录对应的版本、设备与跳过项。 |

`pod install` 与 `pod update` 成功退出后，在当前 Ruby 进程内同步 [JSON 数据](./Dependencies/graph.json)。精简模式同样执行。显式跳过、只读和失败不覆盖。手动刷新及 `--check` 见[生成器说明](../Scripts/ScriptsByPods/【MacOS】🔍查询Xcode工程依赖关系.command/generate_graph.rb/README.md)。顶层记录声明，`resolved` 记录实际锁定版本，`edges` 从使用方指向依赖方。锁文件缺失时手动生成的 `resolved` 为 null。组件列表和评分在加载时读取声明边，不另存图谱。刷新后重新构建即可使用最新数据。

## 三、<span id="release">自动发布</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

[Git 属性](../.gitattributes)中的 `jobs-pages` 用于选择公开输入。[构建工具](./Tools/build.mjs)在发布模式下用 Git 索引核对所有匹配文件与实际依赖、媒体清单，拒绝未登记项、空文件和无效媒体。新增资源类型时同步更新属性和允许的路径规则。仅由构建器写入全新产物目录的文件会上传。

[Pages 工作流](../.github/workflows/website-pages.yml)随 GitHub 的每次 main 推送自动运行，也可选择 main 手动触发。构建任务只有读取权限，检查及 Chrome 回归通过后由独立部署任务发布。Git 目录转换只对已登记的 Markdown 生效，部署由 Actions 的 push 事件触发。发布后核对同一提交的任务与线上页面。

[Three.js](https://threejs.org/) 使用 CSS3DRenderer 投影设备和可聚焦的 DOM 屏幕。[Mermaid](https://mermaid.js.org/) 仅在需要图表时加载。图标来自 [Lucide](https://lucide.dev/) 和 [Simple Icons](https://simpleicons.org/)，品牌归相应权利方。精确版本见[锁文件](./package-lock.json)，许可证随构建输出到 `licenses.txt`。

<a id="🔚" href="#前言">我是有底线的➤点我回到首页</a>
