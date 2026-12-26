# `JobsSwiftCountryCodeCtrl`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [能力](#jobs-toc-heading-2)
- [选择结果](#jobs-toc-heading-3)
- [验证](#jobs-toc-heading-4)
- [Jobs DSL 调用约定](#jobs-toc-heading-5)
- [一、架构脉络与关键设计](#jobs-toc-heading-6)
  - [1.1、设计目的与职责划分](#jobs-toc-heading-7)
  - [1.2、运行脉络](#jobs-toc-heading-8)
  - [1.3、关键设计与边界](#jobs-toc-heading-9)
  - [1.4、阅读与重建顺序](#jobs-toc-heading-10)
- [二、运行合同与边界](#jobs-toc-heading-11)
- [三、生产交付与全量门禁](#jobs-toc-heading-12)

</details>
<!-- jobs-toc:end -->

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：75（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**国家与电话区号**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsSwiftCountryCodeCtrl/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

从随包资源选择国家或地区及电话区号。

**适用环境**　`JobsSwiftCountryCodeCtrl 0.0.1` · `iOS 12.0 及以上 · Swift 5.0`　[JobsSwiftCountryCodeCtrl.podspec](./JobsSwiftCountryCodeCtrl.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsSwiftBaseDefines](../JobsSwiftBaseDefines@Pods/官网/index.html)、[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)、[JobsByUIKit](../JobsByUIKit@Pods/官网/index.html)、[Jobsl10n](../Jobsl10n@Pods/官网/index.html)、[SnapKit](https://github.com/SnapKit/SnapKit)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsSwiftCountryCodeCtrl', :path => 'JobsByPods/JobsSwiftCountryCodeCtrl@Pods'
```

**调用示例**　展示 JobsSwiftCountryCodeCtrl，在返回时读取可选的 selectedCountry，再更新区号输入控件。打包时保留 Pod 的国家资源。

```swift
import JobsSwiftCountryCodeCtrl

let controller = JobsSwiftCountryCodeCtrl()
controller.countrySelectionHandler = { country in
    print(country.displayName, country.code)
}
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsSwiftCountryCodeCtrl"]
  P --> A["JobsSwiftCountryCodeCtrl"]
  A --> B["读取本地资源与选择项"]
  P -.-> D["JobsSwiftBaseDefines · JobsSwiftDSL 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["搜索国家或地区"] --> B["JobsSwiftCountryCodeCtrl"] --> C["读取本地资源与选择项"] --> D["返回电话区号"]
```

**数据库与版本**　从本地资源读取区号，UserDefaults 记住所选国家名称、电话区号和地区代码，不独立建业务库。

**工程评分 · 接入就绪度 90/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsSwiftCountryCodeCtrl.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsSwiftCountryCodeCtrl.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsByPods/JobsSwiftCountryCodeCtrl@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 1 项，失败 0，跳过 0。国家和地区数据可从资源中载入，无效分区返回空结果。 |
| 应用联验 | 0 / 5 |  **待验证宿主流程「读取本地资源与选择项 → 返回电话区号」。** |
<!-- /component-guide -->

# <span id="前言">`JobsSwiftCountryCodeCtrl`</span>

> 中文架构入口：[架构脉络与关键设计](#jobs-architecture)。

`JobsSwiftCountryCodeCtrl` 是 Swift 侧国家 / 地区代码选择器本地 Pod，对齐 OC 侧 `JobsOCCountryCodeCtrl` 的功能边界。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">能力 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 二级页面展示国家 / 地区代码列表。
- 根据 `Jobsl10n` 当前语言选择 Pod 内中文或英文索引数据；中文使用中文表，其它语言使用英文表并由 Pod 按当前区域语言生成国家名，不读取宿主 App 的国家词条。
- 每个国家 / 地区显示对应 Unicode 旗帜；台湾固定使用 `🇹🇼`。
- 支持 delegate 和旧 closure 回传 `countryName`、`code`，也支持 `countrySelectionHandler` 回传包含 `flag`、`regionCode` 的完整选择结果。
- 选择结果由 Pod 持久化；`selectedCountry` 可供宿主读取，`localizedName` / `displayName` 会按当前语言实时计算国家名。
- 默认使用动态系统色。宿主可通过 `appearance` 提供成对的动态主题颜色，覆盖页面、行、分组、文字、分割线和索引条。
- 依赖 `JobsSwiftBaseDefines`、`JobsSwiftDSL`、`JobsByUIKit`、`Jobsl10n`、`SnapKit`；动态系统色统一从 `JobsCor` 获取。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">选择结果 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```swift
let controller = JobsSwiftCountryCodeCtrl()
controller.countrySelectionHandler = { country in
    print(country.displayName, country.code, country.regionCode)
}

if let country = JobsSwiftCountryCodeCtrl.selectedCountry {
    print(country.displayName)
}
```

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```shell
ruby -c JobsSwiftCountryCodeCtrl.podspec
pod install --no-repo-update
```

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">Jobs DSL 调用约定 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Pod 内 Jobs 自维护代码统一采用“一镜到底”：同一配置语义的主对象只作为链起点出现一次；子对象通过宿主级 `byXxx` 或配置闭包继续收口。缺少链式入口时，先在低层补齐返回 `Self` 的 DSL，再改调用端。

<a id="jobs-architecture"></a>

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">一、架构脉络与关键设计 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

本节用于用中文快速理解组件，并为按框架重建提供入口；关注职责、运行关系和关键边界，不要求逐行复刻。

### <span id="jobs-toc-heading-7" data-jobs-toc="v2">1.1、设计目的与职责划分 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

从资源读取国家区号，组织分组列表与索引，将国家显示名称和拨号区号通过代理或闭包交回，同时记录当前选择供再次进入使用。

### <span id="jobs-toc-heading-8" data-jobs-toc="v2">1.2、运行脉络 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

读取国家区号资源 → 按语言组织显示 → 浏览分组或使用索引 → 选择国家 → 保存选择并回调

### <span id="jobs-toc-heading-9" data-jobs-toc="v2">1.3、关键设计与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 本地化显示名、地区编码和电话区号不是同一字段，不能用显示文字当稳定地区标识。
- 同一区号可对应多个地区，不能仅按区号反推唯一国家。
- 资源加载需通过正确 Bundle 定位，复制控制器而缺少国家数据会导致功能不完整。
- 代理与闭包的配置及关闭页面行为应按实际入口协调，业务仍负责电话号码校验。

### <span id="jobs-toc-heading-10" data-jobs-toc="v2">1.4、阅读与重建顺序 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

先读 Country 与资源读取，再看国家名归一化和 selectCountry，最后看选择持久化。

源码定位（路径以本 README 所在目录为基准；只带走 README 时，可把文件名作为职责定位线索）：

- [JobsSwiftCountryCodeCtrl.swift](<./JobsSwiftCountryCodeCtrl.swift>)

依赖与编译入口：[JobsSwiftCountryCodeCtrl.podspec](<./JobsSwiftCountryCodeCtrl.podspec>)。其中显式依赖声明包括 `JobsSwiftBaseDefines`、`JobsSwiftDSL`、`JobsByUIKit`、`Jobsl10n`、`SnapKit`。源码范围、资源及可选 subspec 以这里的声明为准；辅助脚本动态补充的依赖不在上述摘录中展开。

## <span id="jobs-toc-heading-11" data-jobs-toc="v2">二、运行合同与边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

国家 plist 从模块/主 Bundle 按资源名读取，目录组织由 Resource 和 Podspec 管理，调用方不拼绝对路径。展示名、regionCode、flag 和电话区号保持独立含义。回归语言切换、空数据、选择回传和返回导航；正式电话号码有效性由业务服务校验。


## <span id="jobs-toc-heading-12" data-jobs-toc="v2">三、生产交付与全量门禁 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

生产源码排除 Tests / Test、Demo / Example、build / DerivedData、测试入口及临时文件；回归脚本位于宿主 `Scripts/Tests/JobsPodsUpgrade`，不被 Pod 生产 target 编入。

隐私清单通过独立资源 bundle 交付。当前所需理由 API：`UserDefaults`（CA92.1）。理由对应本库实际用途；宿主仍需核对业务数据收集、App Group / 用户授权文件等实际使用场景，资源声明与最终 App 内 bundle 都应验收。

从宿主根目录执行当前 Pod 单元验证：

```shell
ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb --pods JobsSwiftCountryCodeCtrl --skip-host
```

全量命令为 `ruby Scripts/Tests/JobsPodsUpgrade/validate_builds.rb`：逐个自建 Pod 编译成功后才构建宿主 workspace。当前集成验证使用最低部署目标 iOS 15.6 / arm64 Simulator / Swift 5 语言模式；独立 Pod 更低部署目标、动态集成和真机行为需相应消费配置验证。编译日志、JSON 结果及行为回归边界见宿主项目相关报告目录《JobsByPods升级与编译验收报告.md》，不能用 Parse 或 fixture 的成功替代真实模块 / App 编译。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
