# <span id="前言">JobsAvatarInitials</span>

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
- [一、头像文字和底色](#behavior)
- [二、工程接入](#integration)

</details>
<!-- jobs-toc:end -->

---

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 前言</span><!-- jobs-toc:heading-end -->

> 当前总行数：40（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**文字头像**　[组件官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

为缺少照片的联系人生成文字头像。

**适用环境**　`JobsAvatarInitials 0.1.0` · `iOS 12.0 及以上 · Swift 5.0`　[JobsAvatarInitials.podspec](./JobsAvatarInitials.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　清单未列出额外的包依赖。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsAvatarInitials', :path => 'JobsByPods/JobsAvatarInitials@Pods'
```

**调用示例**　给标签传入 JobsAvatarInitials.text(for:) 和 backgroundColor(for:) 的结果。姓名变化时同时更新文字与颜色，尺寸与圆角留给宿主。

```swift
import JobsAvatarInitials

let name = "陈小雨"
let text = JobsAvatarInitials.text(for: name)
let color = JobsAvatarInitials.backgroundColor(for: name)
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsAvatarInitials"]
  P --> A["JobsAvatarInitials"]
  A --> B["提取首字和配色索引"]
```

**关键流程图**

```mermaid
flowchart LR
  A["联系人姓名"] --> B["JobsAvatarInitials"] --> C["提取首字和配色索引"] --> D["头像文字与背景色"]
```

**数据库与版本**　此接入流程不要求独立的业务数据库。业务数据的持久化和迁移策略由宿主决定。

**工程评分 · 接入就绪度 75/100**　按当前包及宿主的静态接入证据计分。测试声明数量只反映可见的测试入口，运行结果须单独验证。

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsAvatarInitials.podspec 标明版本和适用环境。 |
| 入口与授权 | 10 / 15 | JobsAvatarInitials.podspec 可查。 **包根未见独立许可证。** |
| 宿主接入 | 20 / 20 | JobsByPods/JobsAvatarInitials@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 测试证据 | 10 / 30 | 在 Tests/ 识别 2 个测试声明，每项 5 分，上限 20 分。 **声明不足 4 项。缺少本次运行与设备验证记录，预留 10 分。** |
<!-- /component-guide -->

## 一、<span id="behavior">头像文字和底色</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

去掉昵称首尾空白后，取第一个完整字符。英文字母显示大写，保留汉字、数字、旗帜和组合 Emoji。大写转换会产生多个字符时显示原字符。空昵称显示 `#`。

先对完整昵称做 Unicode NFKC 归一化，再以 `en_US_POSIX` 转小写，对 UTF-8 字节计算 32 位 FNV-1a。哈希映射到十种固定底色，空昵称取第十色。调用方可显示白字，并按界面配置头像尺寸与圆角。

## 二、<span id="integration">工程接入</span> <a href="#前言">🔼</a> <a href="#🔚">🔽</a>

在宿主 `Podfile.deps` 声明 `pod 'JobsAvatarInitials', :path => 'JobsByPods/JobsAvatarInitials@Pods', :testspecs => ['Stability']`。Swift 界面使用 `JobsAvatarInitials.text(for:)` 和 `JobsAvatarInitials.backgroundColor(for:)`。Objective-C 调用方导入 `<JobsAvatarInitials/JobsAvatarInitials-Swift.h>`，使用 `textForName:` 和 `backgroundColorForName:`。

安装依赖后，从工程根目录运行 Swift Pod 测试入口并传入 `--pods JobsAvatarInitials` 与本机模拟器 destination。 [执行入口](../../ScriptsByPods/jobs_swift_pods_tests.rb/README.md) · [测试源码](./Tests/JobsAvatarInitialsTests.swift)

<a id="🔚" href="#前言">返回首页</a>
