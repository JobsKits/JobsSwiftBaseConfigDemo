# `calls 符号关系 - 176`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:TRAutoRefresh::register<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:116"]
  T1["method:TRAutoRefresh::removeEntriesLocked<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:88"]
  S1 -->|calls| T1
  S2["method:TRAutoRefresh::refreshAll<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:141"]
  T2["method:TRAutoRefresh::refreshAll<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:141"]
  S2 -->|calls| T2
  S3["method:TRAutoRefresh::refreshAll<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:141"]
  T3["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S3 -->|calls| T3
  S4["method:TRAutoRefresh::refreshAll<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:141"]
  T4["method:TRAutoRefresh::removeEntriesLocked<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:88"]
  S4 -->|calls| T4
  S5["method:TRAutoRefresh::refreshAll<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:141"]
  T5["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S5 -->|calls| T5
  S6["method:TRAutoRefresh::refreshAll<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:141"]
  T6["method:_ASPendingState::applyToLayer:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Private/_ASPendingState.mm:932"]
  S6 -->|calls| T6
  S7["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  T7["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S7 -->|calls| T7
  S8["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  T8["method:TRAutoRefresh::removeEntriesLocked<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:88"]
  S8 -->|calls| T8
  S9["property:TRAutoRefresh::bindingCount<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:192"]
  T9["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S9 -->|calls| T9
  S10["property:TRAutoRefresh::bindingCount<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:192"]
  T10["method:TRAutoRefresh::removeEntriesLocked<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:88"]
  S10 -->|calls| T10
  S11["method:TRBind::bind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:209"]
  T11["method:TRAutoRefresh::Marker::consume<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:35"]
  S11 -->|calls| T11
  S12["method:TRBind::bind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:209"]
  T12["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S12 -->|calls| T12
  S13["method:TRBind::bind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:209"]
  T13["method:TRBind::applyOnMain<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:254"]
  S13 -->|calls| T13
  S14["method:TRBind::bind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:209"]
  T14["method:TRAutoRefresh::register<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:116"]
  S14 -->|calls| T14
  S15["method:TRBind::bind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:209"]
  T15["method:_ASPendingState::applyToLayer:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Private/_ASPendingState.mm:932"]
  S15 -->|calls| T15
  S16["method:TRBind::bind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:209"]
  T16["method:TRBind::applyOnMain<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:254"]
  S16 -->|calls| T16
  S17["method:TRBind::bind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:235"]
  T17["method:TRAutoRefresh::Marker::consume<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:35"]
  S17 -->|calls| T17
  S18["method:TRBind::bind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:235"]
  T18["method:TRAutoRefresh::register<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:116"]
  S18 -->|calls| T18
  S19["method:TRBind::bind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:235"]
  T19["method:TRBind::applyOnMain<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:254"]
  S19 -->|calls| T19
  S20["method:TRBind::applyOnMain<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:254"]
  T20["method:_ASPendingState::applyToLayer:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Private/_ASPendingState.mm:932"]
  S20 -->|calls| T20
  S21["method:TRBind::applyOnMain<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:254"]
  T21["method:_ASPendingState::applyToLayer:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Private/_ASPendingState.mm:932"]
  S21 -->|calls| T21
  S22["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  T22["method:TRAutoRefresh::Marker::consume<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:35"]
  S22 -->|calls| T22
  S23["property:TRLang::bundleProvider<br/>JobsByPods/Jobsl10n@Pods/TRLang.swift:22"]
  T23["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S23 -->|calls| T23
  S24["property:TRLang::bundleProvider<br/>JobsByPods/Jobsl10n@Pods/TRLang.swift:22"]
  T24["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S24 -->|calls| T24
  S25["property:TRLang::localeCodeProvider<br/>JobsByPods/Jobsl10n@Pods/TRLang.swift:39"]
  T25["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
