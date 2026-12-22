# Flutter 资源脚本的 SDK 初始化验证

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、运行](#jobs-toc-heading-2)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：9（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

用 Python 标准库运行真实脚本定义和随包适配器，只替换网络探测及 SDK 执行文件。不下载真实 SDK、不运行 CocoaPods，不修改系统环境。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、运行</span><!-- jobs-toc:heading-end -->

`python3 -B <本目录>/test_sdk_network.py`。临时中文空格目录覆盖首次 SDK 失败重试、健康探测取消不进其它候选、pub 准备取消原码、原 pub 业务失败只执行一次，以及健康 module 零探测跳过。配置备份及显式重生成流程沿用原逻辑。

<!-- jobs-language-terminal-style-v1 -->

**终端配色保护：** `test_sdk_network.py` 直接运行时，在可可靠保存与恢复配色的交互终端中临时使用黑底白字和统一强调色；正常退出、失败及可捕获中断后恢复进入前的配色，保留原业务清理和退出状态。导入本文件不接管终端；无法可靠保护、纯文本模式或无交互终端时按纯文本约定降级。运行中另行修改的颜色会保留并报告冲突，强制终止后可按运行提示使用独立恢复入口。 模块启动等无法安全重复初始化的场景不重启原程序。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
