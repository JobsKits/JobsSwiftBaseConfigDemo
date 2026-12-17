# `calls 符号关系 - 004`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T1["function:managedFiles<br/>.jobs-markdown-toc/MarkdownToc.mjs:276"]
  S1 -->|calls| T1
  S2["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T2["function:readDocument<br/>.jobs-markdown-toc/MarkdownToc.mjs:289"]
  S2 -->|calls| T2
  S3["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T3["function:smudgeMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:232"]
  S3 -->|calls| T3
  S4["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T4["function:cleanMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:236"]
  S4 -->|calls| T4
  S5["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T5["function:inspectMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:259"]
  S5 -->|calls| T5
  S6["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T6["function:smudgeMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:232"]
  S6 -->|calls| T6
  S7["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T7["function:smudgeMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:232"]
  S7 -->|calls| T7
  S8["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T8["function:cleanMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:236"]
  S8 -->|calls| T8
  S9["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T9["function:requireRepository<br/>.jobs-markdown-toc/MarkdownToc.mjs:328"]
  S9 -->|calls| T9
  S10["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T10["function:managedFiles<br/>.jobs-markdown-toc/MarkdownToc.mjs:276"]
  S10 -->|calls| T10
  S11["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T11["function:managedFiles<br/>.jobs-markdown-toc/MarkdownToc.mjs:276"]
  S11 -->|calls| T11
  S12["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T12["function:cleanMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:236"]
  S12 -->|calls| T12
  S13["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T13["function:readDocument<br/>.jobs-markdown-toc/MarkdownToc.mjs:289"]
  S13 -->|calls| T13
  S14["class:Human<br/>Generated/EntityInfo-JobsSwiftBaseConfigDemo.generated.swift:19"]
  T14["type_alias:Human::EntityBindingType<br/>Generated/EntityInfo-JobsSwiftBaseConfigDemo.generated.swift:20"]
  S14 -->|calls| T14
  S15["method:HumanBinding::createEntity<br/>Generated/EntityInfo-JobsSwiftBaseConfigDemo.generated.swift:116"]
  T15["method:UnityWebRequestUploadStream::read:maxLength:<br/>Unity/xcode_effectTest/Classes/Unity/UnityWebRequest.mm:317"]
  S15 -->|calls| T15
  S16["method:HumanBinding::createEntity<br/>Generated/EntityInfo-JobsSwiftBaseConfigDemo.generated.swift:116"]
  T16["method:UnityWebRequestUploadStream::read:maxLength:<br/>Unity/xcode_effectTest/Classes/Unity/UnityWebRequest.mm:317"]
  S16 -->|calls| T16
  S17["method:HumanBinding::createEntity<br/>Generated/EntityInfo-JobsSwiftBaseConfigDemo.generated.swift:116"]
  T17["method:UnityWebRequestUploadStream::read:maxLength:<br/>Unity/xcode_effectTest/Classes/Unity/UnityWebRequest.mm:317"]
  S17 -->|calls| T17
  S18["function:cModel<br/>Generated/EntityInfo-JobsSwiftBaseConfigDemo.generated.swift:136"]
  T18["method:Human::buildEntity<br/>Generated/EntityInfo-JobsSwiftBaseConfigDemo.generated.swift:27"]
  S18 -->|calls| T18
  S19["class:Store<br/>Generated/EntityInfo-JobsSwiftBaseConfigDemo.generated.swift:143"]
  T19["function:cModel<br/>Generated/EntityInfo-JobsSwiftBaseConfigDemo.generated.swift:136"]
  S19 -->|calls| T19
  S20["method:BRiOS12SafePickerReload::reload<br/>JobsByPods/BRPickerViewSwift@Pods/Extensions/BRiOS12SafePickerReload.swift:17"]
  T20["function:br_on_main_async<br/>JobsByPods/BRPickerViewSwift@Pods/Extensions/BRDispatch.swift:10"]
  S20 -->|calls| T20
  S21["class:JobsAudioPlayerEngine<br/>JobsByPods/JobsAudioRecorder@Pods/Core/JobsAudioPlayerEngine.swift:10"]
  T21["property:JobsAudioPlayerEngine::onError<br/>JobsByPods/JobsAudioRecorder@Pods/Core/JobsAudioPlayerEngine.swift:21"]
  S21 -->|calls| T21
  S22["class:JobsAudioPlayerEngine<br/>JobsByPods/JobsAudioRecorder@Pods/Core/JobsAudioPlayerEngine.swift:10"]
  T22["type_alias:NSError<br/>Unity/xcode_effectTest/Classes/Unity/UnityForwardDecls.h:34"]
  S22 -->|calls| T22
  S23["method:JobsAudioPlayerEngine::toggle<br/>JobsByPods/JobsAudioRecorder@Pods/Core/JobsAudioPlayerEngine.swift:60"]
  T23["method:VideoPlayer::playToView:<br/>Unity/xcode_effectTest/Classes/Unity/VideoPlayer.mm:200"]
  S23 -->|calls| T23
  S24["method:JobsAudioPlayerEngine::toggle<br/>JobsByPods/JobsAudioRecorder@Pods/Core/JobsAudioPlayerEngine.swift:60"]
  T24["type_alias:NSError<br/>Unity/xcode_effectTest/Classes/Unity/UnityForwardDecls.h:34"]
  S24 -->|calls| T24
  S25["method:JobsAudioPlayerEngine::audioPlayerDidFinishPlaying<br/>JobsByPods/JobsAudioRecorder@Pods/Core/JobsAudioPlayerEngine.swift:99"]
  T25["property:JobsAudioPlayerEngine::onError<br/>JobsByPods/JobsAudioRecorder@Pods/Core/JobsAudioPlayerEngine.swift:21"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
