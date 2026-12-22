# `【MacOS】配置Flutter环境.sh`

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

自述页和 FVM 安装或升级页的提示单独占一行，在下一行输入。由 Podfile 首次进入 Flutter / Unity 辅助流程时，自述页的 `←` 返回总确认。FVM 安装或升级选择页的 `←` 返回自述。

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：75（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

- 用途：检查 [**fvm**](https://fvm.app) 与 [**Flutter**](https://flutter.dev/) `stable`，按需补齐 SDK、iOS 引擎缓存和模块依赖。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 本目录包含同名入口 `【MacOS】配置Flutter环境.sh`、随包[SDK 网络模块](./【MacOS】FlutterSDK网络选路.zsh/README.md)、隔离测试和当前 `README.md`。

- 优先复用健康 FVM；需要安装时先尝试已有的 [**Homebrew**](https://brew.sh/)，不可用、安装失败或安装后复检失败时，自动回退 [FVM 官方安装器](https://fvm.app/install.sh)。不为安装 FVM 强制安装或更新 Homebrew。

- 新机器首次准备 [**Flutter**](https://flutter.dev/) iOS 构建环境时。
- 需要通过 [**fvm**](https://fvm.app) 管理 `stable` 版本时。
- 需要执行 `flutter precache --ios` 和 `flutter pub get` 时。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、运行方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 交互提示 | 直接回车 | 输入任意字符后回车（含空格） |
| --- | --- | --- |
| 安装或升级 FVM 管理器 | 跳过 | 执行 |
| 更新并绑定 Flutter stable | 升级到最新 stable，并设为 FVM 全局版本 | 继续用现有 SDK，不修改全局绑定 |
| 在 `my_flutter` 执行 `flutter pub get` | 跳过 | 执行 |

- 在当前目录执行：

  ```shell
  zsh './【MacOS】配置Flutter环境.sh'
  ```

- 独立运行先打印脚本内置自述，按回车继续，按 `Ctrl+C` 取消；必要 SDK 获取自动推进；管理器安装及可选升级仍按其提示确认。
- 非交互独立运行须显式设置 `JOBS_FLUTTER_AUTO_SETUP=1`，否则退出并提示在终端运行。该开关允许自动补齐缺失环境、执行 `flutter precache --ios` 和 `flutter pub get`；已有 FVM / Flutter 的可选升级仍默认跳过。
- [工程 Podfile](../../../Podfile) 在安装准备阶段同步调用本脚本；默认 `interactive` 模式每次展示内置说明并等待本脚本的回车确认，随后管理器安装及可选升级按提示选择；必需 SDK 获取与 iOS 预缓存自动推进。`JOBS_SKIP_README`、`JOBS_POD_INSTALL_HOOK` 不再代替确认。脚本失败会报告退出码，Podfile 按 `required: false` 记录警告并继续依赖安装。
- `JOBS_POD_INSTALL_INTERACTION=check-only` 或 `skip` 只展示说明并跳过本脚本，不初始化日志、不探测安装工具、不下载或改动配置；优先级高于 `JOBS_FLUTTER_AUTO_SETUP=1`。其它模式值报错退出。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、执行前检查 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

**SDK 网络准备：** 实际获取前检测当前网络，再选择可用且更优的原始源／可信镜像／现有代理路线；不把某一次本机镜像更快固化为默认。显式 SDK 源、包源和代理（包括空值）优先保留；仅本任务子进程接收选择结果，不写系统代理、Shell 或全局 Git 配置。日志标明目标版本、实际 SDK 与选路理由，探测使用小 Range 样本；候选失效后重测，全部网络失败持续退避重试，Ctrl+C 结束并清理自有子树。健康本地 SDK 可离线复用。

脚本优先读取 `fvm api context` 中的 `versionsCachePath`，在该目录下查找 `stable/bin/flutter`。Git 源标识 `default` 和 `configured` 单独处理，缓存路径可含中文和空格。缺少 stable 时自动安装，重新读取缓存位置并初始化 SDK，成功后执行 `fvm global stable`。已有 stable 时，在更新提示处选择是否升级。跳过升级后仍执行 `flutter --version` 并检查 iOS 引擎，缓存就绪时直接复用。

已有缓存时，[FVM 的安装流程](https://github.com/btwld/fvm/blob/4.3.2/lib/src/workflows/ensure_cache.workflow.dart#L149-L181)可能直接返回已安装版本。确认更新后，脚本先检查当前 SDK，再通过随包网络模块执行该 SDK 的 [`flutter upgrade`](https://docs.flutter.dev/install/upgrade)。只有 SDK 跟踪 stable 分支且升级成功，才执行 `fvm global stable`。升级在工程外运行，避免连带更新模块依赖。输入结束或非交互运行不会触发已有 SDK 的升级。

- 确认脚本目录位于工程的 `Scripts/ScriptsByPods/` 下：

  ```text
  工程根目录/
  └── Scripts/ScriptsByPods/
      └── 【MacOS】配置Flutter环境.sh/
          ├── 【MacOS】配置Flutter环境.sh
          └── README.md
  ```

- 脚本沿同名包、`ScriptsByPods` 和 `Scripts` 三层目录定位工程根目录。
- 需要明确跳过写入任务时：

  ```shell
  JOBS_POD_INSTALL_INTERACTION=skip zsh './【MacOS】配置Flutter环境.sh'
  ```

- [**GitHub**](https://github.com) Actions 等非交互环境需要自动补齐 [**Flutter**](https://flutter.dev/) 环境时，可显式设置：

  ```shell
  JOBS_FLUTTER_AUTO_SETUP=1 zsh './【MacOS】配置Flutter环境.sh'
  ```

- FVM 候选路径依次包括当前 `PATH`、官方安装目录、用户 `fvm/bin`、Pub 缓存及两种 Homebrew 前缀；候选必须实际通过 `fvm --version`，残缺 shim 会被跳过。
- 官方安装目录由 `FVM_INSTALL_DIR` 指定，默认是用户主目录下的 `fvm`，支持 `~/` 前缀。它只决定 FVM 二进制位置；现有 `FVM_HOME` 与 Flutter `versions` 缓存继续按原规则使用。
- 调用 `fvm global stable` 前先把本次 FVM 缓存的 `default/bin` 放在当前脚本 `PATH` 首位，保留软链接路径。绑定后核对 `flutter` 与 stable 是否为同一可执行文件。路径不一致时停止后续 Flutter 操作，不覆盖 Homebrew 安装或 Shell 配置。Pod 流程已验证 Homebrew 时，FVM 安装或升级复用该路径。

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">四、流程图 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 执行流程：

  ```mermaid
  flowchart TD
    A["打印内置自述并按入口确认"] --> B{"FVM 健康且跳过升级?"}
    B -->|是| F["按需安装或更新 Flutter stable"]
    B -->|否| C{"确认安装或升级 FVM?"}
    C -->|执行| D{"已有官方安装?"}
    C -->|跳过| X["报错或取消并停止 Flutter 操作"]
    D -->|是| O["运行官方 install.sh"]
    D -->|否| E{"已有健康 Homebrew?"}
    E -->|是| I["brew install 或 upgrade fvm"]
    E -->|否| O
    I --> J{"命令及 FVM 复检成功?"}
    J -->|否| O
    J -->|是| P["激活当前进程 PATH"]
    O --> K{"安装及指定路径复检成功?"}
    K -->|是| P
    K -->|否| X
    P --> F
    F --> G["按需执行 flutter precache --ios"]
    G --> H["按需执行 flutter pub get"]
    H --> Z["写入日志并结束"]
  ```

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">五、风险说明 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 脚本涉及工具安装、网络下载、Flutter 缓存与模块生成文件。`fvm global stable` 会持久改变 FVM 的默认 SDK。确认一次 FVM 安装后，Homebrew 到官方来源的回退不重复确认。
- Homebrew 只复用已有健康安装，使用 `brew install fvm` 或用户选择的 `brew upgrade fvm`，不自动更新 Homebrew。官方安装采用先下载临时脚本、再执行、最后检查指定二进制的方式；两种来源均失败时停止后续 Flutter 操作。
- 官方安装器可能迁移旧 `.fvm_flutter` 和旧系统目录中的 `fvm` 链接，保留 `versions` 缓存。当前脚本不写 shell profile；成功后只刷新本进程 `PATH`，后续拉取脚本会独立探测官方路径。
- 下载官方 `install.sh` 使用 15 秒连接超时、120 秒单次下载上限，失败由 SDK 获取层持续重试；空响应不算成功。这些设置不约束官方安装器内部下载发布文件的耗时，获取和安装后均复检，主动取消不触发其它来源回退。安装仍依赖 `fvm.app`、[**GitHub**](https://github.com) Releases 与 Flutter 下载来源的网络和目录写权限。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、日志文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 日志同步写入 `/tmp/【MacOS】配置Flutter环境.log`，每次确认运行后覆盖上次日志。独立运行时，SDK 命令复用[终端输出模块](../jobs_pod_output.rb/README.md)实时显示进度，普通 URL 用绿色下划线，后续文字恢复原样。重定向、`NO_COLOR` 和日志文件均保留纯文本。迁移时请保留同级 `jobs_pod_output.rb/` 目录。

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、验证与限制 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [隔离回归脚本](./Tests/【MacOS】run_regression.zsh/【MacOS】run_regression.zsh)覆盖 Homebrew / 官方安装成功与失败、损坏工具、空下载、自定义目录、PATH 生效、FVM 默认源与自定义源的缓存复用和下游停止边界。

  ```shell
  zsh './Tests/【MacOS】run_regression.zsh/【MacOS】run_regression.zsh' --run
  ```

- [辅助脚本隔离回归](./Tests/interaction_regression.rb/interaction_regression.rb)用伪终端和命令替身验证 stable 的回车升级、非空跳过、EOF、无 TTY 与升级失败停止绑定，并检查 SDK 进度刷新、URL 样式、纯文本日志及 Flutter、Unity 和 SPM 各入口的交互和退出码。

  ```shell
  ruby './Tests/interaction_regression.rb/interaction_regression.rb' --run
  ```

- 未在真实环境中安装或升级 FVM / Flutter，未执行真实 `pod install`。安装来源与失败处理以脚本日志为排查依据。
- 官方安装方式参见 [FVM 安装文档](https://fvm.app/documentation/getting-started/installation)。



FVM 如果由 Pub 脚本启动并实际依赖 Flutter 的 Dart shim，会先为管理器自身的 Flutter Dart 补齐并测路；独立 FVM 和健康运行时直接复用。该步骤被取消时，不继续其它候选或安装器回退。

**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

Homebrew 下载按当前公网出口选源。仅中国大陆出口优先测试清华和中科大镜像。境外和地区未知时只测官方线路，低速或失败重试也不访问大陆镜像。跳过更新且无需下载时不探测。保留用户显式源，不改全局配置。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
