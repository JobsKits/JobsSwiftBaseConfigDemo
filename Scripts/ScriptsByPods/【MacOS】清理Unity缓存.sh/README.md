# `【MacOS】清理Unity缓存.sh`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、适用场景](#jobs-toc-heading-2)
- [二、运行方式](#jobs-toc-heading-3)
- [三、执行前检查](#jobs-toc-heading-4)
- [四、流程图](#jobs-toc-heading-5)
- [五、风险说明](#jobs-toc-heading-6)
- [六、日志文件](#jobs-toc-heading-7)
- [七、验证与限制](#jobs-toc-heading-8)

</details>
<!-- jobs-toc:end -->

---

自述页和 Unity 缓存确认页的提示单独占一行，在下一行输入。由 Podfile 首次进入 Flutter / Unity 辅助流程时，自述页的 `←` 返回总确认。列出 Unity 缓存后按 `←` 返回自述，继续后重新盘点缓存目录。

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：58（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

- 本目录包含同名脚本 `【MacOS】清理Unity缓存.sh` 和当前 `README.md`。
- 使用 `zsh` 入口、运行时内置说明、回车确认、业务选择和日志落盘。
- 用途：清理 [**Unity**](https://unity.com) `Library` 下常见构建缓存，并可独立选择执行 [**Homebrew**](https://brew.sh/) 的 `brew cleanup`。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- Unity Bee / Tundra / Il2cppBuildCache 缓存导致跨机器或路径编译异常时。
- 需要清理 `Library/BuildCache`、`Library/ScriptAssemblies` 等缓存时。
- 需要先核对实际缓存目录，再决定是否清理时。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、运行方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 在当前目录执行：

  ```shell
  zsh './【MacOS】清理Unity缓存.sh'
  ```

- 默认 `interactive`：每次展示固定内置说明并等待回车；`Ctrl+C` 取消，EOF 或无 TTY 在初始化日志和业务前停止。`JOBS_SKIP_README`、`JOBS_POD_INSTALL_HOOK` 不代替确认。
- 完整模式下，[Podfile](../../../Podfile) 的 `pre_install` 先单独询问是否清理现有的 `.DerivedDataUnity/Build/Intermediates`。本脚本只处理 Unity 的 `Library` 缓存。跳过 Flutter / Unity 总确认时，两处均跳过。
- Unity 缓存确认页会列出目标。**直接回车清理，输入任意字符后回车跳过**。空格和 `YES` 都算输入，EOF 跳过。没有可清理的目录时直接进入下一步。
- 检测到 Homebrew 时，脚本会单独询问是否执行 `brew cleanup`。**直接回车清理旧版本包和缓存，输入任意字符后回车跳过**。空格也算输入，EOF 跳过。
- `JOBS_POD_INSTALL_INTERACTION=check-only` 或 `skip`：只展示说明并跳过整个清理任务，不清空日志、不删除缓存、不执行 `brew cleanup`；其它模式值报错退出。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、执行前检查 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 默认目录布局：

  ```text
  工程根目录/
  └── Scripts/ScriptsByPods/
      └── 【MacOS】清理Unity缓存.sh/
          ├── 【MacOS】清理Unity缓存.sh
          └── README.md
  ```

- 自动从脚本位置解析工程根目录；保留旧的 `工程根目录/【MacOS】清理Unity缓存.sh/脚本本体` 单层布局兼容，不要求拖入目录。
- 需要明确跳过写入任务时：

  ```shell
  JOBS_POD_INSTALL_INTERACTION=skip zsh './【MacOS】清理Unity缓存.sh'
  ```

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、流程图 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 执行流程：

  ```mermaid
  flowchart TD
    A["启动脚本"] --> B["内置说明与模式检查"]
    B -->|"check-only / skip"| X["不写日志、不执行业务"]
    B -->|"interactive 回车确认"| C["初始化日志与工程根目录"]
    C --> D["检查 Unity 目录"]
    D --> D1["目录不存在：跳到清理收尾"]
    D --> D2["目录存在：收集 Unity 缓存目录"]
    D2 -->|"有缓存"| E{"列出缓存并询问"}
    D2 -->|"无缓存"| H
    E -->|"←"| B
    E -->|"非空输入或 EOF"| E1["跳过 Unity 清理"]
    E -->|"直接回车"| E2["复核并清理有效目录"]
    D1 --> H{"检测到 Homebrew？"}
    E1 --> H
    E2 --> H
    H -->|"有"| I{"单独询问是否清理"}
    I -->|"直接回车"| J["执行 brew cleanup"]
    I -->|"非空输入或 EOF"| Z["写入日志并结束"]
    H -->|"无"| Z
    J --> Z
  ```

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 只清理 `Unity/` 及其子工程 `Library/` 下的 `Il2cppBuildCache`、`Bee`、`BuildCache`、`ScriptAssemblies`、`Tundra`。脚本在列出目标时和清理前检查路径，跳过普通文件、符号链接和经过符号链接的目录。
- 这些目录由构建过程重新生成，清理后首次构建可能更慢。请避开正在编译的时段，也不要将手工文件放入这些目录。
- `brew cleanup` 会清理本机 Homebrew 的旧版本包和缓存，范围超出当前工程。即使跳过 Unity 缓存删除，也会在检测到 Homebrew 时单独询问。清理失败只显示警告，主流程继续。
- Pod 挂载时优先使用本次已核验的 Homebrew 路径。清理仍需单独确认，后续分卷合并不再询问通用环境自检。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、日志文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 日志会同步写入：

  ```text
  /tmp/【MacOS】清理Unity缓存.log
  ```

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、验证与限制 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `zsh -n` 静态检查及[脚本入口隔离回归](../【MacOS】配置Flutter环境.sh/Tests/interaction_regression.rb/interaction_regression.rb)通过。测试以临时目录和命令替身验证两处 Unity 确认、子工程缓存收集及符号链接跳过，未清理真实缓存。
- 使用命令替身验证 `brew cleanup` 仅在终端直接回车时执行一次。输入字符、`YES`、空格、EOF 或管道空行均跳过。


**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
