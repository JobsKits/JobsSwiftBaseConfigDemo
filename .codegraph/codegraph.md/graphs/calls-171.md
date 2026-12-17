# `calls 符号关系 - 171`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:JobsObservable::filter<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Transform.swift:25"]
  T1["method:JobsObservable::observe<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:59"]
  S1 -->|calls| T1
  S2["method:JobsObservable::filter<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Transform.swift:25"]
  T2["method:JobsObservable::retainUpstream<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:29"]
  S2 -->|calls| T2
  S3["method:JobsObservable::filter<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Transform.swift:25"]
  T3["method:JobsObservable::removeObserver<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:68"]
  S3 -->|calls| T3
  S4["method:JobsObservable::distinctUntilChanged<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Transform.swift:42"]
  T4["method:JobsObservable::observe<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:59"]
  S4 -->|calls| T4
  S5["method:JobsObservable::distinctUntilChanged<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Transform.swift:42"]
  T5["method:JobsObservable::retainUpstream<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:29"]
  S5 -->|calls| T5
  S6["method:JobsObservable::distinctUntilChanged<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Transform.swift:42"]
  T6["method:JobsObservable::removeObserver<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:68"]
  S6 -->|calls| T6
  S7["method:JobsObservable::distinctUntilChanged<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Transform.swift:62"]
  T7["method:JobsObservable::distinctUntilChanged<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Transform.swift:42"]
  S7 -->|calls| T7
  S8["method:JobsObservable::retainUpstream<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:29"]
  T8["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S8 -->|calls| T8
  S9["class:JobsObservable<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:10"]
  T9["method:JobsTaskExecutionSequence::forEach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:113"]
  S9 -->|calls| T9
  S10["property:JobsObservable::value<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:41"]
  T10["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S10 -->|calls| T10
  S11["property:JobsObservable::value<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:41"]
  T11["method:JobsObservable::_setValue<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:123"]
  S11 -->|calls| T11
  S12["method:JobsObservable::observe<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:59"]
  T12["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S12 -->|calls| T12
  S13["method:JobsObservable::removeObserver<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:68"]
  T13["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S13 -->|calls| T13
  S14["method:JobsObservable::removeObserver<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:68"]
  T14["method:OrderedDictionary::removeValue<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples_extra/ASDKgram-Swift/ASDKgram-Swift/OrderedDictionary/OrderedDictionary.swift:193"]
  S14 -->|calls| T14
  S15["method:JobsObservable::acceptSilently<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:80"]
  T15["method:JobsObservable::_setValue<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:123"]
  S15 -->|calls| T15
  S16["method:JobsObservable::mutate<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:87"]
  T16["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S16 -->|calls| T16
  S17["method:JobsObservable::mutate<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:87"]
  T17["method:_ASDisplayLayer::setTransform:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayLayer.mm:52"]
  S17 -->|calls| T17
  S18["method:JobsObservable::mutate<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:87"]
  T18["method:JobsTaskExecutionSequence::forEach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:113"]
  S18 -->|calls| T18
  S19["method:JobsObservable::notifyCurrentValue<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:108"]
  T19["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S19 -->|calls| T19
  S20["method:JobsObservable::notifyCurrentValue<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:108"]
  T20["method:JobsTaskExecutionSequence::forEach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:113"]
  S20 -->|calls| T20
  S21["method:JobsObservable::_setValue<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:123"]
  T21["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S21 -->|calls| T21
  S22["method:JobsObservable::_setValue<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:123"]
  T22["method:JobsTaskExecutionSequence::forEach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:113"]
  S22 -->|calls| T22
  S23["method:JobsObservable::observeAny<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:148"]
  T23["method:JobsObservable::observe<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:59"]
  S23 -->|calls| T23
  S24["property:JobsWorker::isDisposed<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorker.swift:20"]
  T24["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S24 -->|calls| T24
  S25["method:JobsWorker::setDisposer<br/>JobsByPods/JobsSwiftWorker@Pods/JobsWorker.swift:36"]
  T25["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
