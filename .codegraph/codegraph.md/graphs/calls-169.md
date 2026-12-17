# `calls 符号关系 - 169`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["property:JobsSwiftWebSocketClient::reconnectBaseDelay<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:72"]
  T1["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S1 -->|calls| T1
  S2["property:JobsSwiftWebSocketClient::reconnectBaseDelay<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:72"]
  T2["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S2 -->|calls| T2
  S3["property:JobsSwiftWebSocketClient::maximumReconnectDelay<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:85"]
  T3["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S3 -->|calls| T3
  S4["property:JobsSwiftWebSocketClient::maximumReconnectDelay<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:85"]
  T4["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S4 -->|calls| T4
  S5["property:JobsSwiftWebSocketClient::maximumReconnectAttempts<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:98"]
  T5["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S5 -->|calls| T5
  S6["property:JobsSwiftWebSocketClient::maximumReconnectAttempts<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:98"]
  T6["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S6 -->|calls| T6
  S7["property:JobsSwiftWebSocketClient::onStateChange<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:111"]
  T7["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S7 -->|calls| T7
  S8["property:JobsSwiftWebSocketClient::onStateChange<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:111"]
  T8["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S8 -->|calls| T8
  S9["property:JobsSwiftWebSocketClient::onTextMessage<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:127"]
  T9["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S9 -->|calls| T9
  S10["property:JobsSwiftWebSocketClient::onTextMessage<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:127"]
  T10["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S10 -->|calls| T10
  S11["property:JobsSwiftWebSocketClient::onDataMessage<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:143"]
  T11["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S11 -->|calls| T11
  S12["property:JobsSwiftWebSocketClient::onDataMessage<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:143"]
  T12["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S12 -->|calls| T12
  S13["property:JobsSwiftWebSocketClient::state<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:159"]
  T13["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S13 -->|calls| T13
  S14["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  T14["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S14 -->|calls| T14
  S15["method:JobsSwiftWebSocketClient::connect<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:192"]
  T15["method:JobsSwiftWebSocketClient::cancelReconnect<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:444"]
  S15 -->|calls| T15
  S16["method:JobsSwiftWebSocketClient::connect<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:192"]
  T16["method:JobsSwiftWebSocketClient::invalidateCurrentConnection<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:449"]
  S16 -->|calls| T16
  S17["method:JobsSwiftWebSocketClient::connect<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:192"]
  T17["method:JobsSwiftWebSocketClient::cancelReconnect<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:444"]
  S17 -->|calls| T17
  S18["method:JobsSwiftWebSocketClient::connect<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:192"]
  T18["method:JobsSwiftWebSocketClient::invalidateCurrentConnection<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:449"]
  S18 -->|calls| T18
  S19["method:JobsSwiftWebSocketClient::connect<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:192"]
  T19["method:JobsSwiftWebSocketClient::startConnection<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:280"]
  S19 -->|calls| T19
  S20["method:JobsSwiftWebSocketClient::disconnect<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:213"]
  T20["method:JobsSwiftWebSocketClient::cancelReconnect<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:444"]
  S20 -->|calls| T20
  S21["method:JobsSwiftWebSocketClient::disconnect<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:213"]
  T21["method:JobsSwiftWebSocketClient::invalidateCurrentConnection<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:449"]
  S21 -->|calls| T21
  S22["method:JobsSwiftWebSocketClient::send<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:239"]
  T22["type_alias:NSError<br/>Unity/xcode_effectTest/Classes/Unity/UnityForwardDecls.h:34"]
  S22 -->|calls| T22
  S23["method:JobsSwiftWebSocketClient::send<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:239"]
  T23["method:JobsSwiftWebSocketClient::handleConnectionEnd<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:331"]
  S23 -->|calls| T23
  S24["method:JobsSwiftWebSocketClient::receiveNextMessage<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:291"]
  T24["method:JobsSwiftWebSocketClient::receiveNextMessage<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:291"]
  S24 -->|calls| T24
  S25["method:JobsSwiftWebSocketClient::receiveNextMessage<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:291"]
  T25["method:JobsSwiftWebSocketClient::handleConnectionEnd<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:331"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
