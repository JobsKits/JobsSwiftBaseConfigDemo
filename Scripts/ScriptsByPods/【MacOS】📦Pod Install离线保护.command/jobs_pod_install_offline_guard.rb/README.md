# `jobs_pod_install_offline_guard.rb`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、用途与依赖](#jobs-toc-heading-2)
- [二、运行与验证](#jobs-toc-heading-3)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：14（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

在依赖解析前同步执行辅助任务，保留终端输入及 CocoaPods 原始结果。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、用途与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

前置报告通过匿名管道的文件描述符 `8` 返回已验证的 `brew` 路径。挂载器只读取本次结果，后续脚本可通过 `JOBS_POD_CHECKED_BREW` 复用。每次进入挂载器先清除旧值，不读取上一次日志，也不向用户配置写入状态。

`pod update` 不生成安装报告。仅在交互式更新确认进入 Flutter / Unity 辅助流程后，通过 `prepare_update_homebrew!` 查询已有 `brew --prefix` 并核对入口。有效结果供本次 FVM、Unity 和 CodeGraph 复用。纯净、跳过、只读、离线和无终端时不执行此查询。

- 运行时：Ruby；命名按实际解释器区分，Ruby 不加 `【MacOS】`，系统 zsh 使用 `【MacOS】`。
- 内部 Ruby 功能文件；若实现提供命令行参数，按其帮助与上级工具说明调用。
- 本脚本随所属工具一起分发。被其它 Ruby 文件加载时，不要把它当作独立安装入口；调用关系与参数以本脚本及上级说明为准。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、运行与验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在本目录执行：

```shell
ruby -c './jobs_pod_install_offline_guard.rb'
```

本目录与脚本同名并保留 `.rb` 后缀。复制时保留所属工具的完整目录及相对依赖；本说明不替代上级工具对输入、输出和副作用的约定。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
