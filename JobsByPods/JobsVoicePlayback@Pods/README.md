# JobsVoicePlayback

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、调用与生命周期](#lifecycle)
- [二、验证](#verification)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：52（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<!-- component-guide -->
<span id="component-guide"></span>**语音播放与进度同步**　[组件官网](https://jobskits.github.io/JobsSwiftBaseConfigDemo/JobsByPods/JobsVoicePlayback/) · [本地官网](./官网/index.html) · [AI 维护规约](./AGENTS.md)

播放本地语音文件，同步顶部控制条与消息波形。

**适用环境**　`JobsVoicePlayback 0.0.1` · `iOS 15.0 及以上 · Swift 5.0`　[JobsVoicePlayback.podspec](./JobsVoicePlayback.podspec)

最低系统按组件清单列出。宿主还需满足所选子模块及传递依赖的要求。

**清单依赖**　[JobsByUIKit](../JobsByUIKit@Pods/官网/index.html)、[JobsSwiftDSL](../JobsSwiftDSL@Pods/官网/index.html)、[SnapKit](https://github.com/SnapKit/SnapKit)。

**接入示例**　在宿主 Podfile 的目标内声明本地路径，补齐本地依赖后运行 pod install，打开生成的工作空间。

```ruby
pod 'JobsVoicePlayback', :path => 'JobsByPods/JobsVoicePlayback@Pods'
```

**调用示例**　在 @MainActor 异步抛错上下文中传入本地 fileURL。持续持有 player，开始录音前用 stop() 停止播放。

```swift
import JobsVoicePlayback

let player = JobsVoicePlayback().byOnChange { state in
    print(state?.elapsed ?? 0)
}
try await player.play(fileURL,
                      id: "voice-1")
```

**架构图**　[**Mermaid**](https://mermaid.js.org)

```mermaid
flowchart TD
  H["iOS 宿主"] --> P["JobsVoicePlayback"]
  P --> A["JobsVoicePlayback"]
  A --> B["激活播放会话"]
  P -.-> D["JobsByUIKit · JobsSwiftDSL 等"]
```

**关键流程图**

```mermaid
flowchart LR
  A["本地语音文件"] --> B["JobsVoicePlayback"] --> C["激活播放会话"] --> D["byOnChange 返回播放状态"]
```

**数据库与版本**　从调用方指定的 URL 读取音频波形及播放内容，录音输出路径由宿主提供，不独立建业务库。

**工程评分 · 接入就绪度 95/100**　清单、入口、接入与说明共 70 分。可复核检查占 5 分，自动化通过率占 15 分，全过且无跳过再得 5 分，应用联验占 5 分。网页模拟不计分。 [验证记录](./官网/验证记录.json)

| 维度 | 得分 / 满分 | 证据与扣分原因 |
| --- | ---: | --- |
| 发布信息 | 20 / 20 | JobsVoicePlayback.podspec 标明版本和适用环境。 |
| 入口与授权 | 15 / 15 | JobsVoicePlayback.podspec 可查。LICENSE 可查。 |
| 宿主接入 | 20 / 20 | JobsByPods/JobsVoicePlayback@Pods 已出现在宿主依赖清单。 |
| 使用说明 | 15 / 15 | 提供安装、调用、边界说明和两张可编辑图。 |
| 自动化验证 | 25 / 25 | 2026-12-26 · Xcode 27.3 · iPhone 17 模拟器 · iOS 27.3 · Debug arm64。XCTest 通过 5 项，失败 0，跳过 0。本地音频可生成归一化波形，无障碍拖动不会超出播放范围，播放栏随暂停和清空状态更新。 |
| 应用联验 | 0 / 5 |  **待验证真机音频路由与播放中断。** |
<!-- /component-guide -->

`JobsVoicePlayback` 为本地语音文件提供原生播放、暂停、进度、关闭和 1×／2×／3×／5× 倍速。`JobsVoicePlaybackBar` 接收播放状态，宿主提供文字、主题和排版位置。

## 一、<span id="lifecycle">调用与生命周期</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

播放器通过 `byOnChange(_:)` 交付状态。播放条从 `byColors(panel:primary:secondary:accent:)` 接入主题，通过 `byPlayLabel(_:)`、`byPauseLabel(_:)`、`byRateLabel(_:)` 和 `byCloseLabel(_:)` 提供无障碍文案，再链上 `byOnToggle(_:)`、`byOnChangeRate(_:)` 和 `byOnClose(_:)` 绑定按钮。这些方法都返回原实例，传入 `nil` 可移除对应回调。[UIKit Demo](<../../JobsSwiftBaseConfigDemo/业务逻辑/控制器/Demo@功能列表根目录/Section@系统能力与硬件通信/Demo@语音消息播放/JobsVoicePlaybackDemoVC/JobsVoicePlaybackDemoVC.swift>)

- 宿主取得本地文件后调用 `try await play(_:id:from:)`，绑定 `onChange` 刷新顶部控制条及消息气泡。播放条直接调用 `cycleRate()` 循环切换速度。文件下载与授权由宿主管理。
- `JobsVoiceWaveformView` 根据实际文件振幅绘制波形，显示已播放和剩余进度。宿主将 `onSeek` 接到活跃音频的 `seek(to:)`，未打开的文件可从落点开始播放。控件拖动中只预览，松手重排音频片段，已暂停的音频维持暂停。波形支持辅助功能增减定位。[Apple AVAudioPlayerNode](https://developer.apple.com/documentation/avfaudio/avaudioplayernode)
- 同一 App 使用录音与播放时，宿主先结束旧操作，再以当次唯一的 `UUID` 调用 `try await JobsVoicePlayback.activateRecording(id)`。重新检查录音授权和触发状态后用 `try await JobsVoicePlayback.startRecording(id, to: url, makeRecorder: factory)` 启动采样。正常结束用 `finishRecording(id, completion:)` 在主线程取得时长，取消用 `deactivateRecording(id)`。录音器创建、采样、停止、音频会话配置与启停共用一条后台串行队列。仍有其它操作占用时新请求会收到错误，过时的释放只作用于其对应的 `UUID`。
- 宿主需要在采样成功开始时给触感反馈，可在 `startRecording` 传入 `allowsHaptics: true`，等待调用成功返回后由页面触发。参数默认为 `false`，原有调用可直接编译。组件在录音失败、结束和取消时恢复改动过的系统反馈设置。[Apple 录音期间的触感与系统音效](https://developer.apple.com/documentation/avfaudio/avaudiosession/allowhapticsandsystemsoundsduringrecording)
- 同一音频队列独占播放引擎和录音器，从打开文件、建图和启动硬件，到暂停、恢复、定位、变速、读取进度和释放。宿主在主线程接收不可变播放状态，播放中的进度约每 80 毫秒发布一次。自然播完先发布已到达时长的终态，再清除活跃状态。系统中断、后台或设备重配导致引擎停止时清除活跃状态。[Apple 音频引擎启动](https://developer.apple.com/documentation/avfaudio/avaudioengine/start())
- iOS 27 及以上使用系统的异步激活和停用，等待回调时保持操作顺序。更早系统在音频队列执行兼容启停。关闭或替换语音会使正在准备硬件的旧播放请求失效。[Apple 异步激活](https://developer.apple.com/documentation/avfaudio/avaudiosession/activate(options:completionhandler:))、[Apple 异步停用](https://developer.apple.com/documentation/avfaudio/avaudiosession/deactivate(options:completionhandler:))
- 宿主离开当前页面或失去消息访问权限时调用 `stop()`。完成播放、关闭和切到新语音时释放原音频引擎。
- 功能实验室搜索「语音消息」进入 Demo。可试听合成样例，授权后从底部开始及结束录音，播放新增临时语音。录音行从右向左滑后可删除，离页清理 Demo 临时文件。

## 二、<span id="verification">验证</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

2026-11-27 完整工作区通过 Xcode 27.2 的签名真机目标构建。iOS 27.2 模拟器运行 Demo，验证示例音频播放、暂停和恢复、2×／3×／5× 倍速切换及关闭。实机交互待验。[App 骨架功能盘点](../../.项目相关报告/App骨架功能盘点.md#voice-playback-20261127)

本次波形与采样改动通过同一工作区 iOS 27.2 模拟器构建。两项 UI 回归实测速率回环、暂停定位、麦克风录音、播放新录音与左滑删除，Xcode 运行时诊断无 `AVAudioSession Hang Risk`。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
