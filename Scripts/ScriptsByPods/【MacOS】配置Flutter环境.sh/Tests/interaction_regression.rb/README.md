# `interaction_regression.rb`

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

> 当前总行数：17（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

提取 Jobs 辅助脚本真实入口，使用伪终端、本地临时 Git 仓库和命令替身。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、用途与依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

通过管道读取 Podfile 的 Flutter / Unity 总确认、Unity 中间缓存清理和 SPM 验证提示，收到问题才发送按键。验证 Flutter stable 直接回车升级并绑定，非空输入、EOF 或无终端不更新已有 SDK，升级失败不绑定。针对 Podfile 的 Unity 中间缓存、脚本的 `Library` 缓存和 `brew cleanup`，验证只有终端直接回车才执行清理，字符、`YES`、空格、EOF 和管道空行均跳过。临时工程同时覆盖子工程和符号链接。测试不安装工具、不切换实际 SDK、不执行真实清理或 SwiftPM 编译。

- 运行时：Ruby；命名按实际解释器区分，Ruby 不加 `【MacOS】`，系统 zsh 使用 `【MacOS】`。
- 在伪终端运行临时 Ruby 替身，验证源选择后的提示先于回车显示、克隆圆点与等待指示刷新、已安装 Skills 标绿、成功和跳过的结论色，以及先跳过后失败时仅输出红色失败结论并保留退出码。
- 回归入口，失败时返回非零退出码；不添加业务确认提示，以免阻塞测试。
- 模拟 Homebrew 抢先命中、带空格的 FVM 缓存路径、旧默认链接切换和绑定失效。工程带有 Unity 分卷脚本时，还检查 Pod 挂载与独立运行的自检差异。
- 本脚本用于隔离回归；测试数据与替身命令由实现创建，不作为真实安装或构建入口。先阅读脚本中的夹具与断言，再按下列命令运行。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、运行与验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在本目录执行：

```shell
ruby './interaction_regression.rb' --run
```

本目录与脚本同名并保留 `.rb` 后缀。复制时保留所属工具的完整目录及相对依赖；本说明不替代上级工具对输入、输出和副作用的约定。

<!-- jobs-language-terminal-style-v1 -->

**终端配色保护：** `interaction_regression.rb` 直接运行时，在可可靠保存与恢复配色的交互终端中临时使用黑底白字和统一强调色；正常退出、失败及可捕获中断后恢复进入前的配色，保留原业务清理和退出状态。导入本文件不接管终端；无法可靠保护、纯文本模式或无交互终端时按纯文本约定降级。运行中另行修改的颜色会保留并报告冲突，强制终止后可按运行提示使用独立恢复入口。 此实现保留原解释器选项和预载状态；无可用 fork、Windows 或预载多线程时不重启脚本，以纯文本继续。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
