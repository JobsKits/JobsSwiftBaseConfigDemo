# `calls 符号关系 - 162`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:JobsMarkdownPackager::resolve_local_reference<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:412"]
  T1["method:JobsMarkdownPackager::root_from_typora_setting<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:432"]
  S1 -->|calls| T1
  S2["method:JobsMarkdownPackager::resolve_local_reference<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:412"]
  T2["method:JobsMarkdownPackager::within_project?<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:440"]
  S2 -->|calls| T2
  S3["method:JobsMarkdownPackager::package_resource<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:445"]
  T3["method:JobsMarkdownPackager::relative_path<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:480"]
  S3 -->|calls| T3
  S4["method:JobsMarkdownPackager::package_resource<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:445"]
  T4["method:JobsMarkdownPackager::relative_path<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:480"]
  S4 -->|calls| T4
  S5["method:JobsMarkdownPackager::package_resource<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:445"]
  T5["method:JobsMarkdownPackager::excluded?<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:341"]
  S5 -->|calls| T5
  S6["method:JobsMarkdownPackager::package_resource<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:445"]
  T6["method:JobsMarkdownPackager::copy_file<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:460"]
  S6 -->|calls| T6
  S7["method:JobsMarkdownPackager::relative_path<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:480"]
  T7["method:JobsMarkdownPackager::utf8_string<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:295"]
  S7 -->|calls| T7
  S8["method:JobsSwiftPatchMgr::Slot::setPayload<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:58"]
  T8["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S8 -->|calls| T8
  S9["method:JobsSwiftPatchMgr::Slot::invoke<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:64"]
  T9["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S9 -->|calls| T9
  S10["method:JobsSwiftPatchMgr::installPayloadPatch<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:86"]
  T10["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S10 -->|calls| T10
  S11["method:JobsSwiftPatchMgr::installPayloadPatch<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:86"]
  T11["method:JobsSwiftPatchMgr::Slot::invoke<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:64"]
  S11 -->|calls| T11
  S12["method:JobsSwiftPatchMgr::installPayloadPatch<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:86"]
  T12["method:JobsSwiftPatchMgr::rollbackLocked<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:156"]
  S12 -->|calls| T12
  S13["method:JobsSwiftPatchMgr::installPayloadPatch<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:86"]
  T13["method:OrderedDictionary::removeValue<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples_extra/ASDKgram-Swift/ASDKgram-Swift/OrderedDictionary/OrderedDictionary.swift:193"]
  S13 -->|calls| T13
  S14["method:JobsSwiftPatchMgr::installPayloadPatch<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:86"]
  T14["method:JobsSwiftPatchMgr::Slot::setPayload<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:58"]
  S14 -->|calls| T14
  S15["method:JobsSwiftPatchMgr::rollbackPatch<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:147"]
  T15["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S15 -->|calls| T15
  S16["method:JobsSwiftPatchMgr::rollbackPatch<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:147"]
  T16["method:JobsSwiftPatchMgr::rollbackLocked<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:156"]
  S16 -->|calls| T16
  S17["method:JobsSwiftPatchMgr::rollbackLocked<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:156"]
  T17["method:JobsSwiftPatchMgr::Slot::setPayload<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:58"]
  S17 -->|calls| T17
  S18["method:JobsSwiftPatchMgr::rollbackLocked<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:156"]
  T18["method:OrderedDictionary::removeValue<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples_extra/ASDKgram-Swift/ASDKgram-Swift/OrderedDictionary/OrderedDictionary.swift:193"]
  S18 -->|calls| T18
  S19["method:JobsSwiftPatchMgr::rollbackAllPatches<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:172"]
  T19["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S19 -->|calls| T19
  S20["method:JobsSwiftPatchMgr::rollbackAllPatches<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:172"]
  T20["method:JobsSwiftPatchMgr::rollbackLocked<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:156"]
  S20 -->|calls| T20
  S21["method:JobsSwiftPatchMgr::containsPatch<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:182"]
  T21["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S21 -->|calls| T21
  S22["method:JobsSwiftPatchMgr::acceptsPayloadMethod<br/>JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.swift:237"]
  T22["function:free<br/>Unity/xcode_effectTest/Il2CppOutputProject/IL2CPP/external/bdwgc/malloc.c:682"]
  S22 -->|calls| T22
  S23["property:JobsSplashPreferences::isEnabledForNextLaunch<br/>JobsByPods/JobsSwiftSplash@Pods/Core/JobsSplashPreferences.swift:15"]
  T23["method:UserDefaults::bool<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:23"]
  S23 -->|calls| T23
  S24["property:JobsSplashPreferences::contentTypeForNextLaunch<br/>JobsByPods/JobsSwiftSplash@Pods/Core/JobsSplashPreferences.swift:28"]
  T24["method:ASIntegerMap::integerForKey:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:92"]
  S24 -->|calls| T24
  S25["method:JobsFilteredTaskExecutionSequence::AsyncIterator::next<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsFilteredTaskExecutionSequence.swift:40"]
  T25["field:JobsFilteredTaskExecutionSequence::AsyncIterator::predicate<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsFilteredTaskExecutionSequence.swift:34"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
