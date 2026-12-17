# `calls 符号关系 - 163`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:JobsMappedTaskExecutionSequence::AsyncIterator::next<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsMappedTaskExecutionSequence.swift:40"]
  T1["field:JobsMappedTaskExecutionSequence::AsyncIterator::transform<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsMappedTaskExecutionSequence.swift:34"]
  S1 -->|calls| T1
  S2["struct:JobsMergedTaskExecutionSequence::AsyncIterator<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsMergedTaskExecutionSequence.swift:28"]
  T2["method:JobsTaskManager::addTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:68"]
  S2 -->|calls| T2
  S3["property:JobsTaskCenter::count<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:26"]
  T3["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S3 -->|calls| T3
  S4["class:JobsTaskCenter<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:12"]
  T4["method:JobsTaskCenter::removeAll<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:98"]
  S4 -->|calls| T4
  S5["property:JobsTaskCenter::allTags<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:42"]
  T5["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S5 -->|calls| T5
  S6["method:JobsTaskCenter::add<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:53"]
  T6["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S6 -->|calls| T6
  S7["method:JobsTaskCenter::add<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:53"]
  T7["method:JobsTaskCenter::detach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:82"]
  S7 -->|calls| T7
  S8["method:JobsTaskCenter::add<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:53"]
  T8["field:JobsTaskCenter::lifecycleTokens<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:20"]
  S8 -->|calls| T8
  S9["method:JobsTaskCenter::add<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:53"]
  T9["method:JobsTaskCenter::detach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:82"]
  S9 -->|calls| T9
  S10["method:JobsTaskCenter::remove<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:77"]
  T10["method:JobsTaskCenter::detach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:82"]
  S10 -->|calls| T10
  S11["method:JobsTaskCenter::detach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:82"]
  T11["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S11 -->|calls| T11
  S12["method:JobsTaskCenter::detach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:82"]
  T12["method:OrderedDictionary::removeValue<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples_extra/ASDKgram-Swift/ASDKgram-Swift/OrderedDictionary/OrderedDictionary.swift:193"]
  S12 -->|calls| T12
  S13["method:JobsTaskCenter::detach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:82"]
  T13["method:OrderedDictionary::removeValue<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples_extra/ASDKgram-Swift/ASDKgram-Swift/OrderedDictionary/OrderedDictionary.swift:193"]
  S13 -->|calls| T13
  S14["method:JobsTaskCenter::detach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:82"]
  T14["method:OrderedDictionary::removeValue<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples_extra/ASDKgram-Swift/ASDKgram-Swift/OrderedDictionary/OrderedDictionary.swift:193"]
  S14 -->|calls| T14
  S15["method:JobsTaskCenter::removeAll<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:98"]
  T15["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S15 -->|calls| T15
  S16["method:JobsTaskCenter::addTag<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:117"]
  T16["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S16 -->|calls| T16
  S17["method:JobsTaskCenter::addTag<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:117"]
  T17["field:JobsTaskCenter::taskTags<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenter.swift:22"]
  S17 -->|calls| T17
  S18["property:JobsTaskCenterComponent::tag<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:19"]
  T18["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S18 -->|calls| T18
  S19["property:JobsTaskCenterComponent::tag<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:19"]
  T19["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S19 -->|calls| T19
  S20["method:JobsTaskCenterComponent::schedule<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:92"]
  T20["method:JobsTaskCenterComponent::makeTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:251"]
  S20 -->|calls| T20
  S21["method:JobsTaskCenterComponent::schedule<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:92"]
  T21["method:JobsPlan::every<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:112"]
  S21 -->|calls| T21
  S22["method:JobsTaskCenterComponent::createOneShotTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:105"]
  T22["method:JobsPlan::after<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:138"]
  S22 -->|calls| T22
  S23["method:JobsTaskCenterComponent::createOneShotTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:105"]
  T23["method:JobsTaskCenterComponent::makeTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:251"]
  S23 -->|calls| T23
  S24["method:JobsTaskCenterComponent::createOneShotTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:126"]
  T24["method:JobsTaskCenterComponent::createOneShotTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:105"]
  S24 -->|calls| T24
  S25["method:JobsTaskCenterComponent::createOneShotTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:126"]
  T25["method:JobsTaskCenterComponent::millisecondsClamped<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:63"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
