# `calls 符号关系 - 168`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:JobsTaskManager::byExecuteNow<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:525"]
  T1["method:JobsTaskManager::executeNow<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:189"]
  S1 -->|calls| T1
  S2["method:JobsTaskManager::bySuspend<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:531"]
  T2["method:JobsTaskManager::suspend<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:201"]
  S2 -->|calls| T2
  S3["method:JobsTaskManager::bySuspend<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:537"]
  T3["method:JobsTaskManager::suspend<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:215"]
  S3 -->|calls| T3
  S4["method:JobsTaskManager::byAddTaskAsync<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:555"]
  T4["method:JobsTaskManager::addTaskAsync<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:304"]
  S4 -->|calls| T4
  S5["method:JobsTaskManager::byRemoveTaskAsync<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:561"]
  T5["method:JobsTaskManager::removeTaskAsync<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:311"]
  S5 -->|calls| T5
  S6["method:JobsTaskManager::byExecuteNowAsync<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:567"]
  T6["method:JobsTaskManager::executeNowAsync<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:318"]
  S6 -->|calls| T6
  S7["method:JobsTaskManager::backgroundState<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:576"]
  T7["method:JobsTaskManager::applicationStatusDidChanged<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:584"]
  S7 -->|calls| T7
  S8["method:JobsTaskManager::activeState<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:580"]
  T8["method:JobsTaskManager::applicationStatusDidChanged<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:584"]
  S8 -->|calls| T8
  S9["method:JobsTaskManager::applicationStatusDidChanged<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:584"]
  T9["method:JobsTaskManager::tasksSnapshot<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:389"]
  S9 -->|calls| T9
  S10["method:JobsTaskManager::applicationStatusDidChanged<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:584"]
  T10["method:JobsTaskExecutionSequence::forEach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:113"]
  S10 -->|calls| T10
  S11["method:JobsTaskManager::applicationStatusDidChanged<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:584"]
  T11["method:JobsTaskManager::executeNow<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:175"]
  S11 -->|calls| T11
  S12["method:JobsTaskManager::applicationStatusDidChanged<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:584"]
  T12["method:JobsTaskExecutionSequence::forEach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:113"]
  S12 -->|calls| T12
  S13["method:JobsTaskManager::applicationStatusDidChanged<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:584"]
  T13["method:JobsTaskManager::suspend<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:215"]
  S13 -->|calls| T13
  S14["method:JobsTaskManager::applicationStatusDidChanged<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:584"]
  T14["method:JobsTaskManager::updateStatus<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:413"]
  S14 -->|calls| T14
  S15["struct:JobsTaskManagerExecutionStream::AsyncIterator<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManagerExecutionStream.swift:32"]
  T15["method:JobsTaskManagerExecutionStream::makeAsyncIterator<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManagerExecutionStream.swift:27"]
  S15 -->|calls| T15
  S16["struct:JobsTaskManagerStatusStream::AsyncIterator<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManagerStatusStream.swift:28"]
  T16["method:JobsTaskManager::addStatusObserver<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:374"]
  S16 -->|calls| T16
  S17["struct:JobsTaskManagerStatusStream::AsyncIterator<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManagerStatusStream.swift:28"]
  T17["method:JobsTaskManager::removeStatusObserver<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskManager.swift:383"]
  S17 -->|calls| T17
  S18["method:JobsCoreTextScrollLayer::update<br/>JobsByPods/JobsSwiftUILabelScrolling@Pods/Core/JobsCoreTextScrollLayer/JobsCoreTextScrollLayer.swift:49"]
  T18["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S18 -->|calls| T18
  S19["method:JobsCoreTextScrollLayer::update<br/>JobsByPods/JobsSwiftUILabelScrolling@Pods/Core/JobsCoreTextScrollLayer/JobsCoreTextScrollLayer.swift:49"]
  T19["method:ASImageNode::setNeedsDisplayWithCompletion:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASImageNode.mm:590"]
  S19 -->|calls| T19
  S20["property:JobsSwiftWebSocketClient::reconnectEnabled<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:33"]
  T20["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S20 -->|calls| T20
  S21["property:JobsSwiftWebSocketClient::reconnectEnabled<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:33"]
  T21["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S21 -->|calls| T21
  S22["property:JobsSwiftWebSocketClient::heartbeatInterval<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:46"]
  T22["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S22 -->|calls| T22
  S23["property:JobsSwiftWebSocketClient::heartbeatInterval<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:46"]
  T23["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S23 -->|calls| T23
  S24["property:JobsSwiftWebSocketClient::pongTimeout<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:59"]
  T24["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S24 -->|calls| T24
  S25["property:JobsSwiftWebSocketClient::pongTimeout<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:59"]
  T25["method:JobsSwiftWebSocketClient::withPropertyLock<br/>JobsByPods/JobsSwiftWebSocket@Pods/Core/JobsSwiftWebSocketClient/JobsSwiftWebSocketClient.swift:165"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
