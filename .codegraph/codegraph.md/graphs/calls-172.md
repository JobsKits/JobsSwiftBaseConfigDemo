# `calls 符号关系 - 172`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:JobsWorker::setDisposer<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorker.swift:36"]
  T1["field:JobsWorker::disposer<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorker.swift:18"]
  S1 -->|calls| T1
  S2["method:JobsWorker::dispose<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorker.swift:50"]
  T2["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S2 -->|calls| T2
  S3["method:JobsWorker::dispose<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorker.swift:50"]
  T3["method:_ASDisplayView::actionForLayer:forKey:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayView.mm:83"]
  S3 -->|calls| T3
  S4["class:JobsWorker<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorker.swift:10"]
  T4["method:JobsWorker::dispose<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorker.swift:50"]
  S4 -->|calls| T4
  S5["property:JobsWorkerBag::count<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorker.swift:76"]
  T5["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S5 -->|calls| T5
  S6["method:JobsWorkerBag::insert<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorker.swift:84"]
  T6["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S6 -->|calls| T6
  S7["method:JobsWorkerBag::removeAll<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorker.swift:90"]
  T7["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S7 -->|calls| T7
  S8["method:JobsWorkerBag::removeAll<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorker.swift:90"]
  T8["method:JobsTaskExecutionSequence::forEach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:113"]
  S8 -->|calls| T8
  S9["class:JobsWorkerBag<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorker.swift:69"]
  T9["method:JobsWorkerBag::removeAll<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorker.swift:90"]
  S9 -->|calls| T9
  S10["method:JobsWorkerCenter::bag<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorkerCenter.swift:19"]
  T10["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S10 -->|calls| T10
  S11["method:JobsWorkerCenter::bag<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorkerCenter.swift:19"]
  T11["field:JobsWorkerCenter::buckets<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorkerCenter.swift:15"]
  S11 -->|calls| T11
  S12["method:JobsWorkerCenter::bag<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorkerCenter.swift:19"]
  T12["field:JobsWorkerCenter::buckets<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorkerCenter.swift:15"]
  S12 -->|calls| T12
  S13["method:JobsWorkerCenter::dispose<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorkerCenter.swift:33"]
  T13["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S13 -->|calls| T13
  S14["method:JobsWorkerCenter::dispose<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorkerCenter.swift:33"]
  T14["method:OrderedDictionary::removeValue<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples_extra/ASDKgram-Swift/ASDKgram-Swift/OrderedDictionary/OrderedDictionary.swift:193"]
  S14 -->|calls| T14
  S15["method:JobsWorkerCenter::dispose<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorkerCenter.swift:33"]
  T15["method:JobsWorkerBag::removeAll<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorker.swift:90"]
  S15 -->|calls| T15
  S16["method:JobsWorkerCenter::disposeAll<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorkerCenter.swift:41"]
  T16["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S16 -->|calls| T16
  S17["method:JobsWorkerCenter::disposeAll<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorkerCenter.swift:41"]
  T17["method:JobsTaskExecutionSequence::forEach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:113"]
  S17 -->|calls| T17
  S18["method:JobsText::applying<br/>JobsByPods/JobsTextTools@Pods/JobsText.swift:124"]
  T18["method:JobsTaskExecutionSequence::forEach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:113"]
  S18 -->|calls| T18
  S19["method:JobsText::mapAttributed<br/>JobsByPods/JobsTextTools@Pods/JobsText.swift:151"]
  T19["method:_ASDisplayLayer::setTransform:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayLayer.mm:52"]
  S19 -->|calls| T19
  S20["method:JobsText::mapAttributed<br/>JobsByPods/JobsTextTools@Pods/JobsText.swift:151"]
  T20["method:_ASDisplayLayer::setTransform:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayLayer.mm:52"]
  S20 -->|calls| T20
  S21["method:JobsText::+<br/>JobsByPods/JobsTextTools@Pods/JobsText.swift:162"]
  T21["method:JobsText::asAttributedString<br/>JobsByPods/JobsTextTools@Pods/JobsText.swift:101"]
  S21 -->|calls| T21
  S22["method:JobsText::+<br/>JobsByPods/JobsTextTools@Pods/JobsText.swift:162"]
  T22["method:JobsText::asAttributedString<br/>JobsByPods/JobsTextTools@Pods/JobsText.swift:101"]
  S22 -->|calls| T22
  S23["method:JobsText::==<br/>JobsByPods/JobsTextTools@Pods/JobsText.swift:179"]
  T23["method:NSObject::isEqual<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples_extra/RepoSearcher/RepoSearcher/NSObject+IGListDiffable.swift:15"]
  S23 -->|calls| T23
  S24["method:JobsText::==<br/>JobsByPods/JobsTextTools@Pods/JobsText.swift:179"]
  T24["method:JobsText::asAttributedString<br/>JobsByPods/JobsTextTools@Pods/JobsText.swift:101"]
  S24 -->|calls| T24
  S25["method:JobsText::==<br/>JobsByPods/JobsTextTools@Pods/JobsText.swift:179"]
  T25["method:JobsText::asAttributedString<br/>JobsByPods/JobsTextTools@Pods/JobsText.swift:101"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
