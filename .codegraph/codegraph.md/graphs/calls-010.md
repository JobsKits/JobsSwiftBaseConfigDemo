# `calls 符号关系 - 010`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:JobsMemoryCache::set<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:100"]
  T1["field:JobsMemoryCache::access<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:55"]
  S1 -->|calls| T1
  S2["method:JobsMemoryCache::set<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:100"]
  T2["method:OrderedDictionary::removeValue<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples_extra/ASDKgram-Swift/ASDKgram-Swift/OrderedDictionary/OrderedDictionary.swift:193"]
  S2 -->|calls| T2
  S3["method:JobsMemoryCache::set<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:100"]
  T3["field:JobsMemoryCache::access<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:55"]
  S3 -->|calls| T3
  S4["method:JobsMemoryCache::remove<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:136"]
  T4["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S4 -->|calls| T4
  S5["method:JobsMemoryCache::remove<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:136"]
  T5["method:OrderedDictionary::removeValue<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples_extra/ASDKgram-Swift/ASDKgram-Swift/OrderedDictionary/OrderedDictionary.swift:193"]
  S5 -->|calls| T5
  S6["method:JobsMemoryCache::remove<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:136"]
  T6["field:JobsMemoryCache::access<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:55"]
  S6 -->|calls| T6
  S7["method:JobsMemoryCache::removeAll<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:147"]
  T7["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S7 -->|calls| T7
  S8["class:JobsDiskCache<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:158"]
  T8["field:PhotoModel::urls<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples_extra/ASDKgram-Swift/ASDKgram-Swift/PhotoModel.swift:51"]
  S8 -->|calls| T8
  S9["class:JobsDiskCache<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:158"]
  T9["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S9 -->|calls| T9
  S10["class:JobsDiskCache<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:158"]
  T10["field:JobsDiskCache::onError<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:181"]
  S10 -->|calls| T10
  S11["method:JobsDiskCache::get<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:220"]
  T11["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S11 -->|calls| T11
  S12["method:JobsDiskCache::get<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:220"]
  T12["field:JobsDiskCache::onError<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:181"]
  S12 -->|calls| T12
  S13["method:JobsDiskCache::set<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:263"]
  T13["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S13 -->|calls| T13
  S14["method:JobsDiskCache::set<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:263"]
  T14["method:ASTextContainer::encodeWithCoder:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/TextExperiment/Component/ASTextLayout.mm:167"]
  S14 -->|calls| T14
  S15["method:JobsDiskCache::set<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:263"]
  T15["method:JobsDiskCache::trim<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:328"]
  S15 -->|calls| T15
  S16["method:JobsDiskCache::set<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:263"]
  T16["field:JobsDiskCache::onError<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:181"]
  S16 -->|calls| T16
  S17["method:JobsDiskCache::remove<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:289"]
  T17["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S17 -->|calls| T17
  S18["method:JobsDiskCache::remove<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:289"]
  T18["field:JobsDiskCache::onError<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:181"]
  S18 -->|calls| T18
  S19["method:JobsDiskCache::removeAll<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:306"]
  T19["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S19 -->|calls| T19
  S20["method:JobsDiskCache::removeAll<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:306"]
  T20["field:JobsDiskCache::onError<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:181"]
  S20 -->|calls| T20
  S21["method:JobsDiskCache::trim<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:328"]
  T21["method:OrderedDictionary::sorted<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples_extra/ASDKgram-Swift/ASDKgram-Swift/OrderedDictionary/OrderedDictionary.swift:468"]
  S21 -->|calls| T21
  S22["method:JobsDiskCache::trim<br/>JobsByPods/JobsNetworking@Pods/Cache/JobsCacheStore.swift:328"]
  T22["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S22 -->|calls| T22
  S23["struct:APIResponse<br/>JobsByPods/JobsNetworking@Pods/Core/APIResponse.swift:12"]
  T23["method:ASTextContainer::containerWithSize:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/TextExperiment/Component/ASTextLayout.mm:110"]
  S23 -->|calls| T23
  S24["method:JobsDownloadValidator::validate<br/>JobsByPods/JobsNetworking@Pods/Download/JobsDownloadValidator.swift:13"]
  T24["method:ASMutableAttributedStringBuilder::attributesAtIndex:effectiveRange:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASMutableAttributedStringBuilder.mm:229"]
  S24 -->|calls| T24
  S25["method:JobsDownloadValidator::validate<br/>JobsByPods/JobsNetworking@Pods/Download/JobsDownloadValidator.swift:13"]
  T25["method:JobsDownloadValidator::sha256<br/>JobsByPods/JobsNetworking@Pods/Download/JobsDownloadValidator.swift:41"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
