# `calls 符号关系 - 156`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:TextFormatStrategy::apply<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:38"]
  T1["method:JobsTaskExecutionSequence::dropFirst<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:87"]
  S1 -->|calls| T1
  S2["method:TextFormatStrategy::apply<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:38"]
  T2["method:JobsTaskExecutionSequence::dropFirst<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:87"]
  S2 -->|calls| T2
  S3["method:TextFormatStrategy::apply<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:38"]
  T3["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S3 -->|calls| T3
  S4["method:TextFormatStrategy::apply<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:38"]
  T4["method:ASEditableTextNode::indexOfAccessibilityElement:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASEditableTextNode.mm:875"]
  S4 -->|calls| T4
  S5["method:TextFormatStrategy::apply<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:38"]
  T5["method:ASEditableTextNode::indexOfAccessibilityElement:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASEditableTextNode.mm:875"]
  S5 -->|calls| T5
  S6["method:TextValidateStrategy::all<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:138"]
  T6["method:ASAbsoluteLayoutSpecSnapshotTests::testWithSizeRange:identifier:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Tests/ASAbsoluteLayoutSpecSnapshotTests.mm:43"]
  S6 -->|calls| T6
  S7["method:TextValidateStrategy::test<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:146"]
  T7["method:ASTextRange::rangeWithRange:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/TextExperiment/Component/ASTextInput.mm:86"]
  S7 -->|calls| T7
  S8["property:TextInputStrategyFactory::PhoneCN::formatter<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:199"]
  T8["method:TextFormatStrategy::chain<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:30"]
  S8 -->|calls| T8
  S9["property:TextInputStrategyFactory::BankCard::formatter<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:209"]
  T9["method:TextFormatStrategy::chain<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:30"]
  S9 -->|calls| T9
  S10["property:TextInputStrategyFactory::Email::formatter<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:219"]
  T10["method:TextFormatStrategy::chain<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:30"]
  S10 -->|calls| T10
  S11["method:JobsCallbackStore::set<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:18"]
  T11["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S11 -->|calls| T11
  S12["method:JobsCallbackStore::set<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:18"]
  T12["method:OrderedDictionary::removeValue<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples_extra/ASDKgram-Swift/ASDKgram-Swift/OrderedDictionary/OrderedDictionary.swift:193"]
  S12 -->|calls| T12
  S13["method:JobsCallbackStore::value<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:33"]
  T13["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S13 -->|calls| T13
  S14["property:JobsCallbackable::jobs_callbackStore<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:45"]
  T14["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S14 -->|calls| T14
  S15["method:JobsCallbackable::jobsBySelfKey<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:76"]
  T15["method:JobsCallbackable::jobsBy<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:63"]
  S15 -->|calls| T15
  S16["method:JobsCallbackable::jobsCall<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:89"]
  T16["method:JobsCallbackable::jobs_callback<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:71"]
  S16 -->|calls| T16
  S17["method:JobsCallbackable::jobsCall<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:94"]
  T17["method:JobsCallbackable::jobs_callback<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:71"]
  S17 -->|calls| T17
  S18["method:JobsCallbackable::jobsCall<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:100"]
  T18["method:JobsCallbackable::jobs_callback<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:71"]
  S18 -->|calls| T18
  S19["method:JobsCallbackable::jobsCall<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:108"]
  T19["method:JobsCallbackable::jobs_callback<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:71"]
  S19 -->|calls| T19
  S20["method:JobsCallbackable::jobsCall<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:118"]
  T20["method:JobsCallbackable::jobs_callback<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:71"]
  S20 -->|calls| T20
  S21["method:JobsCallbackable::jobsCall<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:123"]
  T21["method:JobsCallbackable::jobs_callback<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:71"]
  S21 -->|calls| T21
  S22["method:JobsCallbackable::jobsCall<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:129"]
  T22["method:JobsCallbackable::jobs_callback<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:71"]
  S22 -->|calls| T22
  S23["method:JobsCallbackable::jobsCallOptional<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:137"]
  T23["method:JobsCallbackable::jobs_callback<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:71"]
  S23 -->|calls| T23
  S24["method:JobsCallbackable::jobsCallOptional<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:142"]
  T24["method:JobsCallbackable::jobs_callback<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:71"]
  S24 -->|calls| T24
  S25["method:JobsCallbackable::jobsCallSelfKey<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:155"]
  T25["method:JobsCallbackable::jobsCall<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:129"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
