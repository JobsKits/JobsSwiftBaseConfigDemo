# `JobsAppIconRibbon`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、功能特点](#jobs-toc-heading-2)
- [二、目录结构](#jobs-toc-heading-3)
- [三、接入方式](#jobs-toc-heading-4)
  - [3.1、引入本地 Pod](#jobs-toc-heading-5)
  - [3.2、创建项目配置](#jobs-toc-heading-6)
  - [3.3、切换 AppIcon 名称](#jobs-toc-heading-7)
  - [3.4、用 Swift Package Manager 运行图标工具](#jobs-toc-heading-8)
- [四、配置项](#jobs-toc-heading-9)
- [五、自定义环境](#jobs-toc-heading-10)
- [六、工作流程](#jobs-toc-heading-11)
- [七、手动验证](#jobs-toc-heading-12)
- [八、常见问题](#jobs-toc-heading-13)
  - [8.1、提示找不到配置文件](#jobs-toc-heading-14)
  - [8.2、提示找不到源 AppIcon](#jobs-toc-heading-15)
  - [8.3、构建后仍显示原始 AppIcon](#jobs-toc-heading-16)
  - [8.4、字体没有生效](#jobs-toc-heading-17)
- [九、风险边界](#jobs-toc-heading-18)
- [十、架构脉络与关键设计](#jobs-toc-heading-19)
  - [10.1、设计目的与职责划分](#jobs-toc-heading-20)
  - [10.2、运行脉络](#jobs-toc-heading-21)
  - [10.3、关键设计与边界](#jobs-toc-heading-22)
  - [10.4、阅读与重建顺序](#jobs-toc-heading-23)
- [十一、运行合同与边界](#jobs-toc-heading-24)
- [十二、生产交付与全量门禁](#jobs-toc-heading-25)

</details>
<!-- jobs-toc:end -->

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font></span><!-- jobs-toc:heading-end -->

> 当前总行数：148（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**构建环境图标绶带**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsAppIconRibbon/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

构建时给桌面图标加上可辨认的环境绶带。

**适用环境**　`JobsAppIconRibbon 1.0.0` · `iOS 12.0 及以上`　[JobsAppIconRibbon.podspec](./JobsAppIconRibbon.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　清单未列出额外的包依赖。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsAppIconRibbon', :path => 'JobsByPods/JobsAppIconRibbon@Pods'
```

**调用示例**　编辑工程根目录 JobsAppIconRibbon.config 的 SOURCE_APPICONSET，核对各配置的 ASSETCATALOG_COMPILER_APPICON_NAME 与派生图标集同名。无须 Swift import。

```bash
SOURCE_APPICONSET=JobsSwiftBaseConfigDemo/其他/Resources/xcassets/Assets.xcassets/AppIcon@Host.appiconset
OUTPUT_NAME_PREFIX=JobsAppIconRibbon
DEBUG_TEXT=DEBUG
RELEASE_TEXT=RELEASE
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsAppIconRibbon"]
  P --> A["JobsAppIconRibbon.sh"]
  A --> B["Swift 绘制绶带"]
```

**关键流程图**

```mermaid
flowchart LR
  A["源图标与构建配置"] --> B["JobsAppIconRibbon.sh"] --> C["Swift 绘制绶带"] --> D["派生图标集"]
```

**数据库与版本**　构建时读取图标源文件和配置，将派生图标写入资源目录，应用运行时无此步骤，不独立建业务库。

**工程评分 · 接入就绪度 90/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsAppIconRibbon.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsAppIconRibbon.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsByPods/JobsAppIconRibbon@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · macOS 27.3.1 · Xcode 27.3。图标构建检查 通过 6 项，失败 0，跳过 0。Debug 和 Release 分别生成不同的 1024 × 1024 图标，错误前缀或色值不会覆盖已有产物。 |
| 应用联验 | 0 / 5 |  **待验证归档后安装包的实际图标。** |
<!-- /component-guide -->

> `JobsAppIconRibbon` 是一个构建期 App 图标环境绶带生成器。它会在原始 AppIcon 的右上角绘制 `DEBUG`、`RELEASE` 或自定义文案，方便从桌面图标直接识别安装包环境。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、功能特点 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

该模块没有运行时代码，不需要在 [**Swift**](https://www.swift.org/) 或 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 中 `import`。它由 [**CocoaPods**](https://cocoapods.org/) 注册到 [**Xcode**](https://developer.apple.com/xcode) Build Phase，并在资源编译前生成派生 AppIcon。

- 原始 `.appiconset` 始终只读，不覆盖设计源图。
- Debug 默认显示 `DEBUG`，Release 默认显示 `RELEASE`。
- 绶带背景默认棕色 `#8B4513`，文字默认白色 `#FFFFFF`。
- 默认字体为 `HelveticaNeue-Bold`，字体名称和字号比例均可配置。
- 支持自定义构建环境及对应文案，例如 `UAT`、`TEST`、`PRE`。
- 每次构建仅重建当前 Configuration 对应的派生 `.appiconset`。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、目录结构 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```text
JobsAppIconRibbon@Pods/
├── JobsAppIconRibbon.podspec
├── README.md
└── Scripts/
    ├── JobsAppIconRibbon.sh
    └── JobsAppIconRibbonGenerator.swift
```

- `JobsAppIconRibbon.podspec`：声明构建前脚本阶段。
- `Scripts/JobsAppIconRibbon.sh`：解析 [**Xcode**](https://developer.apple.com/xcode) 构建环境并调用生成器。
- `Scripts/JobsAppIconRibbonGenerator.swift`：读取 AppIcon、绘制绶带并输出派生图标集。
- 项目根目录的 `../../JobsAppIconRibbon.config`：调用方配置入口。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、接入方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-5" data-jobs-toc="v2">3.1、引入本地 Pod <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在项目的 `Podfile` 或依赖拆分文件中加入：

```ruby
pod 'JobsAppIconRibbon', :path => './JobsByPods/JobsAppIconRibbon@Pods'
```

然后在项目根目录执行：

```shell
pod install --no-repo-update
```

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">3.2、创建项目配置 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在项目根目录创建 `JobsAppIconRibbon.config`：

```properties
SOURCE_APPICONSET=项目内原始AppIcon.appiconset的相对路径
OUTPUT_NAME_PREFIX=JobsAppIconRibbon

RIBBON_TEXT=
DEBUG_TEXT=DEBUG
RELEASE_TEXT=RELEASE

BACKGROUND_COLOR=#8B4513
TEXT_COLOR=#FFFFFF
FONT_NAME=HelveticaNeue-Bold
FONT_SIZE_RATIO=0.105
```

`SOURCE_APPICONSET` 必须相对于项目根目录，且必须指向包含 `Contents.json` 的原始 `.appiconset`。

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">3.3、切换 AppIcon 名称 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在 App Target 的 Build Settings 中配置 `Asset Catalog App Icon Set Name`：

| Configuration | AppIcon 名称 |
| --- | --- |
| Debug | `JobsAppIconRibbon-Debug` |
| Release | `JobsAppIconRibbon-Release` |

对应的原始配置键为：

```text
ASSETCATALOG_COMPILER_APPICON_NAME
```

完成后直接构建 App 即可，不需要添加任何业务层调用代码。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">3.4、用 Swift Package Manager 运行图标工具 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

从工程根目录调用本地包的 macOS 可执行产品，可以生成指定构建配置的绶带图标。

```shell
xcrun swift run --package-path './JobsByPods/JobsAppIconRibbon@Pods' \
  jobs-app-icon-ribbon --project-root "$PWD" \
  --config './JobsAppIconRibbon.config' \
  --configuration Debug
```

用 `Release` 或宿主的自定义配置名替换 `Debug` 即可生成其它图标。需要在 Xcode 构建中自动生成时，由 App Target 在资源编译前调用图标工具。

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">四、配置项 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 配置项 | 默认值 | 说明 |
| --- | --- | --- |
| `SOURCE_APPICONSET` | 无 | 原始 AppIcon 的项目相对路径，必填 |
| `OUTPUT_NAME_PREFIX` | `JobsAppIconRibbon` | 派生 AppIcon 名称前缀 |
| `RIBBON_TEXT` | 空 | 非空时强制所有环境使用同一文案 |
| `DEBUG_TEXT` | `DEBUG` | 名称包含 Debug 的构建环境文案 |
| `RELEASE_TEXT` | `RELEASE` | 名称包含 Release 的构建环境文案 |
| `BACKGROUND_COLOR` | `#8B4513` | 绶带背景色，支持 `#RRGGBB`、`#RRGGBBAA` |
| `TEXT_COLOR` | `#FFFFFF` | 文字颜色，支持 `#RRGGBB`、`#RRGGBBAA` |
| `FONT_NAME` | `HelveticaNeue-Bold` | macOS 字体名称，不存在时回退到系统粗体 |
| `FONT_SIZE_RATIO` | `0.105` | 字号占图标边长的比例 |

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">五、自定义环境 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

例如新增名为 `UAT` 的 Build Configuration：

1. 在 `JobsAppIconRibbon.config` 中添加：

   ```properties
   TEXT_UAT=验收
   ```

2. 将该 Configuration 的 `ASSETCATALOG_COMPILER_APPICON_NAME` 设置为：

   ```text
   JobsAppIconRibbon-UAT
   ```

自定义 Configuration 会转换为大写配置键；非字母数字字符转换为下划线。例如 `Pre-Release` 对应 `TEXT_PRE_RELEASE`，生成的图标集名称为 `JobsAppIconRibbon-Pre-Release`。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">六、工作流程 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

流程图见[架构脉络与关键设计](#jobs-architecture-diagram-1)。

生成目录与原始 `.appiconset` 位于同一个 `.xcassets` 中，名称为：

```text
<OUTPUT_NAME_PREFIX>-<CONFIGURATION>.appiconset
```

建议在项目 `.gitignore` 中忽略：

```gitignore
**/JobsAppIconRibbon-*.appiconset/
```

## <span id="jobs-toc-heading-12" data-jobs-toc="v2">七、手动验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

正常使用时直接通过 [**Xcode**](https://developer.apple.com/xcode) 构建。需要单独验证脚本时，在项目根目录执行：

```shell
JOBS_APP_ICON_RIBBON_NONINTERACTIVE=1 \
CONFIGURATION=Debug \
PODS_PODFILE_DIR_PATH="$PWD" \
zsh './JobsByPods/JobsAppIconRibbon@Pods/Scripts/JobsAppIconRibbon.sh'
```

日志写入系统临时目录中的 `JobsAppIconRibbon.log`。

## <span id="jobs-toc-heading-13" data-jobs-toc="v2">八、常见问题 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-14" data-jobs-toc="v2">8.1、提示找不到配置文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

确认 `JobsAppIconRibbon.config` 位于项目根目录；多工程目录还要确认 `PODS_PODFILE_DIR_PATH` 指向正确项目。

### <span id="jobs-toc-heading-15" data-jobs-toc="v2">8.2、提示找不到源 AppIcon <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

确认 `SOURCE_APPICONSET` 是项目根目录下的相对路径，并检查目录名大小写及 `Contents.json` 是否存在。

### <span id="jobs-toc-heading-16" data-jobs-toc="v2">8.3、构建后仍显示原始 AppIcon <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

确认当前 Configuration 的 `ASSETCATALOG_COMPILER_APPICON_NAME` 已切换到派生名称，并重新构建 App。

### <span id="jobs-toc-heading-17" data-jobs-toc="v2">8.4、字体没有生效 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`FONT_NAME` 使用 macOS PostScript 字体名称。找不到指定字体时会自动使用系统粗体，构建不会因此中断。

## <span id="jobs-toc-heading-18" data-jobs-toc="v2">九、风险边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 模块只替换当前环境对应的完整派生 `.appiconset`，不会删除或覆盖 `SOURCE_APPICONSET`；生成失败保留上一次成品。
- 不要把 `SOURCE_APPICONSET` 指向 `JobsAppIconRibbon-*` 派生目录，否则会重复叠加绶带。
- App Store 包是否保留 `RELEASE` 绶带由项目自行决定；如正式包不需要文字，可使用独立 Configuration 和透明度配置，或将该 Configuration 切回原始 AppIcon 名称。
- 修改图标、配置或脚本后应至少构建 Debug 与 Release 各一次，确认文字长度和图标编译结果。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-19" data-jobs-toc="v2">十、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-20" data-jobs-toc="v2">10.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

构建期读取原始 AppIcon 与构建环境参数，通过 [**Swift**](https://www.swift.org/) 生成器绘制环境绶带，输出派生 appiconset 供构建使用。它不是运行时页面，也不负责 App 内切换网络环境。

### <span id="jobs-toc-heading-21" data-jobs-toc="v2">10.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

读取配置与原始图标 → 解析文案和绘制参数 → 生成带绶带图标集 → 构建使用派生资源名

<a id="jobs-architecture-diagram-1"></a>

原「六、工作流程」流程图集中于此，原章节的参数说明和示例仍保留。

```mermaid
flowchart LR
    A[读取当前 Configuration] --> B[读取项目配置]
    B --> C[复制原始 AppIcon 结构]
    C --> D[绘制右上角环境绶带]
    D --> E[生成派生 appiconset]
    E --> F[Xcode 编译派生 AppIcon]
```

### <span id="jobs-toc-heading-22" data-jobs-toc="v2">10.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 源图标与派生图标分开，不能把 SOURCE_APPICONSET 指向上一次生成结果造成绶带重复叠加。
- 构建参数改变后需重新构建；运行时修改变量不会改变已经安装的桌面图标。
- 生成器使用 macOS 图形环境，重建应保留脚本调用、配置文件和输出资源的关系。
- 字体回退和正式包是否展示绶带属于配置边界，不能在生成器里写死所有环境。

### <span id="jobs-toc-heading-23" data-jobs-toc="v2">10.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读构建入口与参数说明，再看生成器的配置解析、render 和输出路径。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [Scripts/JobsAppIconRibbonGenerator.swift](<./Scripts/JobsAppIconRibbonGenerator.swift>)

依赖与编译入口：[JobsAppIconRibbon.podspec](<./JobsAppIconRibbon.podspec>)。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-24" data-jobs-toc="v2">十一、运行合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生成器先在与源图标集同目录的独立临时 appiconset 中完成所有文件，校验后才替换当前环境的派生产物；任何读取或渲染失败均保留上一次完整产物。输出前缀不能含路径分隔符，输出解析后的路径不得等于源目录；Contents 中 filename 必须是图标集内的单一文件名，不能越出源目录或经符号链接引用外部文件。

`FONT_SIZE_RATIO` 必须有限且大于零，非法值使用 0.105，最大 1。多构建任务应使用各自 Configuration 的派生名称；源目录仍只读。


## <span id="jobs-toc-heading-25" data-jobs-toc="v2">十二、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

本次没有为未使用所需理由 API 的模块机械添加空隐私清单；业务用途变化后再按实际调用核对。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsAppIconRibbon --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
