# `calls 符号关系 - 164`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:JobsTaskCenterComponent::createRunLoopTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:152"]
  T1["method:JobsTaskCenterComponent::createRunLoopTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:137"]
  S1 -->|calls| T1
  S2["method:JobsTaskCenterComponent::createRunLoopTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:152"]
  T2["method:JobsTaskCenterComponent::millisecondsClamped<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:63"]
  S2 -->|calls| T2
  S3["method:JobsTaskCenterComponent::createRunLoopTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:152"]
  T3["method:JobsTaskCenterComponent::millisecondsClamped<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:63"]
  S3 -->|calls| T3
  S4["method:JobsTaskCenterComponent::createTimerTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:182"]
  T4["method:JobsTaskCenterComponent::createTimerTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:166"]
  S4 -->|calls| T4
  S5["method:JobsTaskCenterComponent::createTimerTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:182"]
  T5["method:JobsTaskCenterComponent::millisecondsClamped<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:63"]
  S5 -->|calls| T5
  S6["method:JobsTaskCenterComponent::createTimerTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:182"]
  T6["method:JobsTaskCenterComponent::millisecondsClamped<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:63"]
  S6 -->|calls| T6
  S7["method:JobsTaskCenterComponent::appendTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:196"]
  T7["method:_ASDisplayView::actionForLayer:forKey:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayView.mm:83"]
  S7 -->|calls| T7
  S8["method:JobsTaskCenterComponent::attach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:233"]
  T8["method:JobsTaskManager::addTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:68"]
  S8 -->|calls| T8
  S9["method:JobsTaskCenterComponent::attach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:233"]
  T9["method:JobsTaskManager::executeNow<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:175"]
  S9 -->|calls| T9
  S10["method:JobsTaskCenterComponent::makeTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:251"]
  T10["method:_ASDisplayView::actionForLayer:forKey:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayView.mm:83"]
  S10 -->|calls| T10
  S11["method:JobsTaskCenterComponent::makeTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:251"]
  T11["method:_ASDisplayView::actionForLayer:forKey:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayView.mm:83"]
  S11 -->|calls| T11
  S12["method:JobsTaskCenterComponent::byAppendTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:279"]
  T12["method:JobsTaskCenterComponent::appendTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:196"]
  S12 -->|calls| T12
  S13["method:JobsTaskCenterComponent::bySuspend<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:293"]
  T13["method:JobsTaskCenterComponent::suspend<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:215"]
  S13 -->|calls| T13
  S14["method:JobsTaskCenterComponent::byExecuteNow<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:307"]
  T14["method:JobsTaskCenterComponent::executeNow<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:227"]
  S14 -->|calls| T14
  S15["method:JobsTaskCenterComponent::createAsyncTimerTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:344"]
  T15["method:JobsPlan::doAsync<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:217"]
  S15 -->|calls| T15
  S16["method:JobsTaskCenterComponent::createAsyncTimerTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:344"]
  T16["method:JobsPlan::every<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:112"]
  S16 -->|calls| T16
  S17["method:JobsTaskCenterComponent::createAsyncOneShotTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:373"]
  T17["method:JobsPlan::doAsync<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:217"]
  S17 -->|calls| T17
  S18["method:JobsTaskCenterComponent::createAsyncOneShotTask<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterComponent.swift:373"]
  T18["method:JobsPlan::after<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:138"]
  S18 -->|calls| T18
  S19["method:JobsPlan::at<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:153"]
  T19["method:JobsPlan::after<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:138"]
  S19 -->|calls| T19
  S20["property:JobsPlan::now<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:161"]
  T20["method:JobsPlan::after<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:138"]
  S20 -->|calls| T20
  S21["method:JobsPlan::makeIterator<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:165"]
  T21["field:JobsPlan::builder<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:99"]
  S21 -->|calls| T21
  S22["method:JobsPlan::concat<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:169"]
  T22["method:JobsPlan::makeIterator<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:165"]
  S22 -->|calls| T22
  S23["method:JobsPlan::concat<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:169"]
  T23["method:JobsPlan::makeIterator<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:165"]
  S23 -->|calls| T23
  S24["method:JobsPlan::`do`<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:184"]
  T24["method:_ASDisplayView::actionForLayer:forKey:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayView.mm:83"]
  S24 -->|calls| T24
  S25["method:JobsPlan::`do`<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskCenterDefine.swift:192"]
  T25["method:_ASDisplayView::actionForLayer:forKey:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayView.mm:83"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
