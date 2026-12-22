# `jobs_podspec_to_spm.rb`

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、运行方式](#run-generator)
- [二、生成结果](#generated-packages)
- [三、Flutter 本地产物](#jobs-toc-heading-4)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：20（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

本脚本从 `JobsByPods/` 的自维护 `.podspec` 生成本地清单，供工程使用 [**Swift Package Manager**](https://www.swift.org/package-manager/)。[本地依赖文档](https://docs.swift.org/swiftpm/documentation/packagemanagerdocs/addingdependencies/)

## 一、<span id="run-generator">运行方式</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- [工程 Podfile](../../../Podfile) 在 `pod install` 通过离线保护后同步调用 [生成脚本](./jobs_podspec_to_spm.rb)。启动读取现有沙盒，安装成功退出时用新锁文件再生成一次。基础、完整和无交互安装都执行。`pod update` 及查询命令跳过。生成失败仅在当前终端告警。
- 从工程根目录也可手动运行。使用能加载 CocoaPods 的 Ruby。迁移工程时保留 `Scripts/ScriptsByPods/jobs_podspec_to_spm.rb/` 完整目录。

  ```shell
  ruby Scripts/ScriptsByPods/jobs_podspec_to_spm.rb/jobs_podspec_to_spm.rb
  ```

## 二、<span id="generated-packages">生成结果</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- [JobsMobileDB](<../../../JobsByPods/JobsMobileDB@Pods/README.md>) 只由 [**CocoaPods**](https://cocoapods.org/) 接入。`JobsByPods/JobsMobileDB@Pods` 目录不生成单库清单，也不进入 `JobsAllPods`。
- 单库清单与各自 `.podspec` 同级。再次生成时，即使 Pod 的通配符匹配了根目录的 `Package.swift`，生成器也会将它从目标的 `sources` 中排除。工程根目录的 `Package.swift` 提供 `JobsAllPods` 汇总库产品，并通过相对路径引用符合生成规则的本地库。Xcode 添加本地包时选择对应清单所在的目录，再为 App target 选择库产品。同一 App target 对同一模块只采用一种依赖入口，避免重复链接。
- 生成器从 `Pods/Manifest.lock` 和对应 Podspec 读取实际安装版本，将第三方包的源码、必要资源和许可证暂存到 `SPMSupport/Dependencies/` 下。缓存由 Git 忽略，换机可用 `pod install` 重建。供应商源码与手写清单保留原状。
- [依赖映射](./jobs_spm_dependencies.json) 可用 `path`、`product` 引用指定本地包。无法从沙盒生成的依赖可回退到指定的 `url`、`version`、`product`。上游包首次由 Xcode 解析时需要网络。诊断清单记录缺失库产品和跳过的可选功能。
- 运行摘要输出到终端。每个 Pod 的处理状态与待适配原因见[本地 Swift Package 生成清单](<../../../项目相关报告.md/本地 Swift Package 生成清单.md>)。生成结果和实际 Xcode 编译验收分别核对。
- 汇总入口与本地缓存的目录用途见 [SPMSupport 说明](../../../SPMSupport/README.md)。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、Flutter 本地产物</span><!-- jobs-toc:heading-end -->

当需要在 Swift Package 中继续使用 `JobsSwiftTools` 的 Flutter 桥接能力时，将当前 `my_flutter` 模块构建出的 `App.xcframework`、`Flutter.xcframework` 及插件产物所在的配置目录交给 [Flutter 适配器](./jobs_spm_flutter.rb)。插件注册源码默认取自该模块生成的 iOS 工程，也可以作为第二个参数传入。

```shell
ruby Scripts/ScriptsByPods/jobs_podspec_to_spm.rb/jobs_spm_flutter.rb /path/to/Flutter/Debug
ruby Scripts/ScriptsByPods/jobs_podspec_to_spm.rb/jobs_podspec_to_spm.rb
```

适配包放在 Git 忽略的 `SPMSupport/Flutter/`。构建模拟器时使用支持模拟器的 Debug 产物。构建发布包前，先用该工程对应的 Release 产物重新准备本地适配包。未准备 Flutter 产物时，生成清单会标明可选功能的省略。

当前工程用锁定的 Dart 依赖生成了 Debug 和 Release 产物。arm64 模拟器 App 已链接完整的 `JobsAllPods` 与 Debug 产物。另用原始 Release 产物完成了隔离真机 App 的编译和链接。验收范围见[资产盘点](<../../../项目相关报告.md/App骨架功能盘点.md>)。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
