# `calls 符号关系 - 011`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:JobsDownloadValidator::sha256<br/>JobsByPods/JobsNetworking@Pods/Download/JobsDownloadValidator.swift:41"]
  T1["method:UnityWebRequestUploadStream::read:maxLength:<br/>Unity/xcode_effectTest/Classes/Unity/UnityWebRequest.mm:317"]
  S1 -->|calls| T1
  S2["method:JobsDownloadValidator::sha256<br/>JobsByPods/JobsNetworking@Pods/Download/JobsDownloadValidator.swift:41"]
  T2["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S2 -->|calls| T2
  S3["function:example<br/>JobsByPods/JobsNetworking@Pods/Examples/Usage.swift:17"]
  T3["method:JobsWorkflow::chain<br/>JobsByPods/JobsNetworking@Pods/Async/JobsWorkflow.swift:91"]
  S3 -->|calls| T3
  S4["method:JobsValue::JSONValue::snapshot<br/>JobsByPods/JobsNetworking@Pods/Request/JobsValue.swift:40"]
  T4["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S4 -->|calls| T4
  S5["method:JobsValue::JSONValue::snapshot<br/>JobsByPods/JobsNetworking@Pods/Request/JobsValue.swift:40"]
  T5["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S5 -->|calls| T5
  S6["property:JobsValue::JSONValue::object<br/>JobsByPods/JobsNetworking@Pods/Request/JobsValue.swift:96"]
  T6["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S6 -->|calls| T6
  S7["method:Dictionary::normalizedJSONObject<br/>JobsByPods/JobsNetworking@Pods/Request/JobsValue.swift:148"]
  T7["method:JobsValueNormalizer::normalize<br/>JobsByPods/JobsNetworking@Pods/Request/JobsValue.swift:157"]
  S7 -->|calls| T7
  S8["method:JobsRetryPolicy::decision<br/>JobsByPods/JobsNetworking@Pods/RequestConfig/JobsRetryPolicy.swift:70"]
  T8["field:JobsRetryPolicy::customDecider<br/>JobsByPods/JobsNetworking@Pods/RequestConfig/JobsRetryPolicy.swift:52"]
  S8 -->|calls| T8
  S9["method:JobsAsyncResultBox::install<br/>JobsByPods/JobsNetworking@Pods/Support/JobsAsyncResultBox.swift:21"]
  T9["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S9 -->|calls| T9
  S10["method:JobsAsyncResultBox::install<br/>JobsByPods/JobsNetworking@Pods/Support/JobsAsyncResultBox.swift:36"]
  T10["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S10 -->|calls| T10
  S11["method:JobsAsyncResultBox::complete<br/>JobsByPods/JobsNetworking@Pods/Support/JobsAsyncResultBox.swift:50"]
  T11["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S11 -->|calls| T11
  S12["method:JobsAsyncResultBox::cancel<br/>JobsByPods/JobsNetworking@Pods/Support/JobsAsyncResultBox.swift:71"]
  T12["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S12 -->|calls| T12
  S13["struct:JobsLogger<br/>JobsByPods/JobsNetworking@Pods/Support/JobsLogger.swift:19"]
  T13["method:OrderedDictionary::sorted<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples_extra/ASDKgram-Swift/ASDKgram-Swift/OrderedDictionary/OrderedDictionary.swift:468"]
  S13 -->|calls| T13
  S14["struct:JobsLogger<br/>JobsByPods/JobsNetworking@Pods/Support/JobsLogger.swift:19"]
  T14["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S14 -->|calls| T14
  S15["property:JobsRequestToken::isCancelled<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:20"]
  T15["method:JobsRequestToken::locked<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:141"]
  S15 -->|calls| T15
  S16["property:JobsRequestToken::isFinished<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:25"]
  T16["method:JobsRequestToken::locked<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:141"]
  S16 -->|calls| T16
  S17["method:JobsRequestToken::setCancel<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:33"]
  T17["method:JobsRequestToken::locked<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:141"]
  S17 -->|calls| T17
  S18["method:JobsRequestToken::cancel<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:53"]
  T18["method:JobsRequestToken::locked<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:141"]
  S18 -->|calls| T18
  S19["method:JobsRequestToken::finish<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:73"]
  T19["method:JobsRequestToken::locked<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:141"]
  S19 -->|calls| T19
  S20["method:JobsRequestToken::finish<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:73"]
  T20["method:_ASDisplayView::actionForLayer:forKey:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayView.mm:83"]
  S20 -->|calls| T20
  S21["method:JobsRequestToken::scheduleRetry<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:98"]
  T21["method:JobsRequestToken::locked<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:141"]
  S21 -->|calls| T21
  S22["method:JobsRequestToken::scheduleRetry<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:98"]
  T22["method:_ASDisplayView::actionForLayer:forKey:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayView.mm:83"]
  S22 -->|calls| T22
  S23["method:JobsRequestToken::scheduleRetry<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:98"]
  T23["method:JobsRequestToken::locked<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:141"]
  S23 -->|calls| T23
  S24["method:JobsRequestToken::locked<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:141"]
  T24["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S24 -->|calls| T24
  S25["method:JobsRequestToken::locked<br/>JobsByPods/JobsNetworking@Pods/Support/JobsRequestToken.swift:141"]
  T25["method:_ASDisplayView::actionForLayer:forKey:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayView.mm:83"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
