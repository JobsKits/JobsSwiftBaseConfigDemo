# `calls 符号关系 - 170`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:JobsSwiftWebSocketClient::publish<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:313"]
  T1["property:JobsSwiftWebSocketClient::onTextMessage<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:127"]
  S1 -->|calls| T1
  S2["method:JobsSwiftWebSocketClient::publish<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:313"]
  T2["property:JobsSwiftWebSocketClient::onDataMessage<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:143"]
  S2 -->|calls| T2
  S3["method:JobsSwiftWebSocketClient::handleConnectionEnd<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:331"]
  T3["method:JobsSwiftWebSocketClient::invalidateCurrentConnection<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:449"]
  S3 -->|calls| T3
  S4["method:JobsSwiftWebSocketClient::handleConnectionEnd<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:331"]
  T4["method:JobsSwiftWebSocketClient::scheduleReconnect<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:348"]
  S4 -->|calls| T4
  S5["method:JobsSwiftWebSocketClient::scheduleReconnect<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:348"]
  T5["method:JobsSwiftWebSocketClient::startConnection<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:280"]
  S5 -->|calls| T5
  S6["method:JobsSwiftWebSocketClient::startHeartbeat<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:386"]
  T6["method:JobsSwiftWebSocketClient::stopHeartbeat<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:435"]
  S6 -->|calls| T6
  S7["method:JobsSwiftWebSocketClient::startHeartbeat<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:386"]
  T7["method:UnityWebRequestUploadStream::scheduleInRunLoop:forMode:<br/>Unity/xcode_effectTest/Classes/Unity/UnityWebRequest.mm:345"]
  S7 -->|calls| T7
  S8["method:JobsSwiftWebSocketClient::startHeartbeat<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:386"]
  T8["method:JobsSwiftWebSocketClient::handleConnectionEnd<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:331"]
  S8 -->|calls| T8
  S9["method:JobsSwiftWebSocketClient::startHeartbeat<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:386"]
  T9["type_alias:NSError<br/>Unity/xcode_effectTest/Classes/Unity/UnityForwardDecls.h:34"]
  S9 -->|calls| T9
  S10["method:JobsSwiftWebSocketClient::startHeartbeat<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:386"]
  T10["method:JobsSwiftWebSocketClient::handleConnectionEnd<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:331"]
  S10 -->|calls| T10
  S11["method:JobsSwiftWebSocketClient::invalidateCurrentConnection<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:449"]
  T11["method:JobsSwiftWebSocketClient::stopHeartbeat<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:435"]
  S11 -->|calls| T11
  S12["method:JobsSwiftWebSocketClient::publish<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:459"]
  T12["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S12 -->|calls| T12
  S13["method:JobsSwiftWebSocketClient::urlSession<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:487"]
  T13["method:JobsSwiftWebSocketClient::receiveNextMessage<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:291"]
  S13 -->|calls| T13
  S14["method:JobsSwiftWebSocketClient::urlSession<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:505"]
  T14["method:JobsSwiftWebSocketClient::handleConnectionEnd<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:331"]
  S14 -->|calls| T14
  S15["method:JobsSwiftWebSocketClient::urlSession<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:521"]
  T15["method:JobsSwiftWebSocketClient::handleConnectionEnd<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:331"]
  S15 -->|calls| T15
  S16["method:JobsObservable::combineLatest<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Combine.swift:12"]
  T16["method:JobsObservable::observe<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:59"]
  S16 -->|calls| T16
  S17["method:JobsObservable::combineLatest<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Combine.swift:12"]
  T17["method:JobsObservable::observe<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:59"]
  S17 -->|calls| T17
  S18["method:JobsObservable::combineLatest<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Combine.swift:12"]
  T18["method:JobsObservable::retainUpstream<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:29"]
  S18 -->|calls| T18
  S19["method:JobsObservable::combineLatest<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Combine.swift:12"]
  T19["method:JobsObservable::removeObserver<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:68"]
  S19 -->|calls| T19
  S20["method:JobsObservable::combineLatest<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Combine.swift:12"]
  T20["method:JobsObservable::removeObserver<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:68"]
  S20 -->|calls| T20
  S21["method:JobsObservable::map<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Transform.swift:12"]
  T21["method:_ASDisplayLayer::setTransform:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayLayer.mm:52"]
  S21 -->|calls| T21
  S22["method:JobsObservable::map<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Transform.swift:12"]
  T22["method:JobsObservable::observe<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:59"]
  S22 -->|calls| T22
  S23["method:JobsObservable::map<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Transform.swift:12"]
  T23["method:_ASDisplayLayer::setTransform:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayLayer.mm:52"]
  S23 -->|calls| T23
  S24["method:JobsObservable::map<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Transform.swift:12"]
  T24["method:JobsObservable::retainUpstream<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:29"]
  S24 -->|calls| T24
  S25["method:JobsObservable::map<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable+Transform.swift:12"]
  T25["method:JobsObservable::removeObserver<br/>JobsByPods/JobsSwiftWorker@Pods/JobsObservable.swift:68"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
