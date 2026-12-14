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

由 Podfile 首次进入 Flutter / Unity 辅助流程时，自述页的 `←` 返回总确认。FVM 安装或升级选择页的 `←` 返回自述。

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

- 本目录包含同名入口 `【MacOS】配置Flutter环境.sh`、随包[SDK 网络模块](./【MacOS】FlutterSDK网络选路.zsh/README.md)、隔离测试和当前 `README.md`。
- 用途：检查 [**fvm**](https://fvm.app) 与 [**Flutter**](https://flutter.dev/) `stable`，按需补齐 SDK、iOS 引擎缓存和模块依赖。
- 优先复用健康 FVM；需要安装时先尝试已有的 [**Homebrew**](https://brew.sh/)，不可用、安装失败或安装后复检失败时，自动回退 [FVM 官方安装器](https://fvm.app/install.sh)。不为安装 FVM 强制安装或更新 Homebrew。

**SDK 网络准备：** 实际获取前检测当前网络，再选择可用且更优的原始源／可信镜像／现有代理路线；不把某一次本机镜像更快固化为默认。显式 SDK 源、包源和代理（包括空值）优先保留；仅本任务子进程接收选择结果，不写系统代理、Shell 或全局 Git 配置。日志标明目标版本、实际 SDK 与选路理由，探测使用小 Range 样本；候选失效后重测，全部网络失败持续退避重试，Ctrl+C 结束并清理自有子树。健康本地 SDK 可离线复用。

FVM 从生效配置取得真实 Git 源和缓存目录，支持时先关闭隐式 setup 获取 Git，再分别准备 Dart／引擎；自定义 fork 保留来源。必要的 Flutter stable 和 iOS 缓存自动准备，已有 FVM／Flutter 的可选升级继续按原提示。原生 `fvm global stable` 在 SDK 成功后执行，后续 `pub get` 保留为单次业务。模块必须随整个脚本目录一起复制。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、适用场景 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 新机器首次准备 [**Flutter**](https://flutter.dev/) iOS 构建环境时。
- 需要通过 [**fvm**](https://fvm.app) 管理 `stable` 版本时。
- 需要执行 `flutter precache --ios` 和 `flutter pub get` 时。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、运行方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 在当前目录执行：

  ```shell
  zsh './【MacOS】配置Flutter环境.sh'
  ```

- 独立运行先打印脚本内置自述，按回车继续，按 `Ctrl+C` 取消；必要 SDK 获取自动推进；管理器安装及可选升级仍按其提示确认。
- 非交互独立运行须显式设置 `JOBS_FLUTTER_AUTO_SETUP=1`，否则退出并提示在终端运行。该开关允许自动补齐缺失环境、执行 `flutter precache --ios` 和 `flutter pub get`；已有 FVM / Flutter 的可选升级仍默认跳过。
- [工程 Podfile](../../../Podfile) 在安装准备阶段同步调用本脚本；默认 `interactive` 模式每次展示内置说明并等待本脚本的回车确认，随后管理器安装及可选升级按提示选择；必需 SDK 获取与 iOS 预缓存自动推进。`JOBS_SKIP_README`、`JOBS_POD_INSTALL_HOOK` 不再代替确认。脚本失败会报告退出码，Podfile 按 `required: false` 记录警告并继续依赖安装。
- `JOBS_POD_INSTALL_INTERACTION=check-only` 或 `skip` 只展示说明并跳过本脚本，不初始化日志、不探测安装工具、不下载或改动配置；优先级高于 `JOBS_FLUTTER_AUTO_SETUP=1`。其它模式值报错退出。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、执行前检查 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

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

- 脚本涉及工具安装、网络下载、Flutter 缓存与模块生成文件；交互环境安装 / 更新动作均为“直接回车跳过；输入任意字符后回车执行”。确认一次 FVM 安装后，Homebrew 到官方来源的回退不重复确认。
- Homebrew 只复用已有健康安装，使用 `brew install fvm` 或用户选择的 `brew upgrade fvm`，不自动更新 Homebrew。官方安装采用先下载临时脚本、再执行、最后检查指定二进制的方式；两种来源均失败时停止后续 Flutter 操作。
- 官方安装器可能迁移旧 `.fvm_flutter` 和旧系统目录中的 `fvm` 链接，保留 `versions` 缓存。当前脚本不写 shell profile；成功后只刷新本进程 `PATH`，后续拉取脚本会独立探测官方路径。
- 下载官方 `install.sh` 使用 15 秒连接超时、120 秒单次下载上限，失败由 SDK 获取层持续重试；空响应不算成功。这些设置不约束官方安装器内部下载发布文件的耗时，获取和安装后均复检，主动取消不触发其它来源回退。安装仍依赖 `fvm.app`、[**GitHub**](https://github.com) Releases 与 Flutter 下载来源的网络和目录写权限。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">六、日志文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 日志同步写入系统临时目录中的 `配置Flutter环境.log`；每次确认运行后覆盖上次日志。

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">七、验证与限制 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [隔离回归脚本](./Tests/【MacOS】run_regression.zsh/【MacOS】run_regression.zsh)覆盖 Homebrew / 官方安装成功与失败、损坏工具、空下载、自定义目录、PATH 生效、缓存保留和下游停止边界，14 项全部通过。复跑命令：

  ```shell
  zsh './Tests/【MacOS】run_regression.zsh/【MacOS】run_regression.zsh' --run
  ```

- [辅助脚本隔离回归](./Tests/interaction_regression.rb/interaction_regression.rb)用真实伪终端与假业务函数覆盖 Flutter 两脚本、Unity 清理 / 解压及 SPM 验证的回车、EOF、无 TTY、旧钩子标记、模式优先级和既有显式自动配置，并用假 `swift` 验证 SPM 成功及五类失败传播，共 49 项；不运行真实安装、清理、依赖拉取或 SwiftPM 编译：

  ```shell
  ruby './Tests/interaction_regression.rb/interaction_regression.rb' --run
  ```

- 未在真实环境中安装或升级 FVM / Flutter，未执行真实 `pod install`。安装来源与失败处理以脚本日志为排查依据。
- 官方安装方式参见 [FVM 安装文档](https://fvm.app/documentation/getting-started/installation)。



FVM 如果由 Pub 脚本启动并实际依赖 Flutter 的 Dart shim，会先为管理器自身的 Flutter Dart 补齐并测路；独立 FVM 和健康运行时直接复用。该步骤被取消时，不继续其它候选或安装器回退。

**终端配色保护：** 独立运行时，在支持完整保存与恢复配色的交互终端中临时使用黑底白字及统一强调色；正常结束、失败或可捕获中断后恢复进入前的配色，不修改终端全局偏好或 Shell 启动配置。不支持完整保护、无交互终端、`NO_COLOR`、既有纯文本模式和 Sourcetree 场景不切换配色，并沿用纯文本输出约定。强制终止（如 `kill -9`）无法由脚本自身保证恢复，请使用运行时显示的独立恢复入口。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
