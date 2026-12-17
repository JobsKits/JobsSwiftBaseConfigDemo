# `calls 符号关系 - 157`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:JobsCallbackable::jobsCallSelfKey<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:155"]
  T1["method:JobsCallbackable::jobs_normalizeFunctionKey<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:148"]
  S1 -->|calls| T1
  S2["method:JobsCallbackable::jobsCallSelfKey<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:161"]
  T2["method:JobsCallbackable::jobsCall<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:129"]
  S2 -->|calls| T2
  S3["method:JobsCallbackable::jobsCallSelfKey<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:161"]
  T3["method:JobsCallbackable::jobs_normalizeFunctionKey<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:148"]
  S3 -->|calls| T3
  S4["method:JobsCallbackable::jobsCallSelfKey<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:169"]
  T4["method:JobsCallbackable::jobsCall<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:129"]
  S4 -->|calls| T4
  S5["method:JobsCallbackable::jobsCallSelfKey<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:169"]
  T5["method:JobsCallbackable::jobs_normalizeFunctionKey<br/>JobsByPods/JobsSwiftBlock@Pods/JobsCallbackable.swift:148"]
  S5 -->|calls| T5
  S6["method:JSONDecoder::byUserInfo<br/>JobsByPods/JobsSwiftDSL@Pods/Foundation/JSONDecoder.swift:131"]
  T6["method:JobsTaskExecutionSequence::forEach<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:113"]
  S6 -->|calls| T6
  S7["method:JSONDecoder::jobsRESTDecoder<br/>JobsByPods/JobsSwiftDSL@Pods/Foundation/JSONDecoder.swift:161"]
  T7["method:JSONDecoder::byKeyConvertFromSnakeCase<br/>JobsByPods/JobsSwiftDSL@Pods/Foundation/JSONDecoder.swift:118"]
  S7 -->|calls| T7
  S8["method:JSONDecoder::jobsJSON5ConfigDecoder<br/>JobsByPods/JobsSwiftDSL@Pods/Foundation/JSONDecoder.swift:168"]
  T8["method:JSONDecoder::byAllowsJSON5<br/>JobsByPods/JobsSwiftDSL@Pods/Foundation/JSONDecoder.swift:146"]
  S8 -->|calls| T8
  S9["method:MTLSamplerDescriptor::videoLinearClamp<br/>JobsByPods/JobsSwiftDSL@Pods/MetalKit/MTLSamplerDescriptor.swift:121"]
  T9["method:MTLSamplerDescriptor::byLabel<br/>JobsByPods/JobsSwiftDSL@Pods/MetalKit/MTLSamplerDescriptor.swift:19"]
  S9 -->|calls| T9
  S10["method:DateFormatter::byRelativeDateFormatting<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/DateFormatter/DateFormatter+DSL.swift:109"]
  T10["method:DateFormatter::byDoesRelativeDateFormatting<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/DateFormatter/DateFormatter+DSL.swift:103"]
  S10 -->|calls| T10
  S11["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T11["enum_member:TextFormatStrategy::lowercased<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:17"]
  S11 -->|calls| T11
  S12["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T12["method:UIColor::hex<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:293"]
  S12 -->|calls| T12
  S13["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T13["method:UIColor::hex<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:293"]
  S13 -->|calls| T13
  S14["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T14["method:ASEditableTextNode::indexOfAccessibilityElement:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASEditableTextNode.mm:875"]
  S14 -->|calls| T14
  S15["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T15["method:UIColor::hex<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:293"]
  S15 -->|calls| T15
  S16["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T16["method:ASEditableTextNode::indexOfAccessibilityElement:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASEditableTextNode.mm:875"]
  S16 -->|calls| T16
  S17["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T17["method:ASEditableTextNode::indexOfAccessibilityElement:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASEditableTextNode.mm:875"]
  S17 -->|calls| T17
  S18["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T18["field:UIColor::cString<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:177"]
  S18 -->|calls| T18
  S19["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T19["method:ASEditableTextNode::indexOfAccessibilityElement:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASEditableTextNode.mm:875"]
  S19 -->|calls| T19
  S20["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T20["field:UIColor::cString<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:177"]
  S20 -->|calls| T20
  S21["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T21["method:ASEditableTextNode::indexOfAccessibilityElement:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASEditableTextNode.mm:875"]
  S21 -->|calls| T21
  S22["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T22["method:ASEditableTextNode::indexOfAccessibilityElement:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASEditableTextNode.mm:875"]
  S22 -->|calls| T22
  S23["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T23["field:UIColor::cString<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:177"]
  S23 -->|calls| T23
  S24["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T24["method:ASEditableTextNode::indexOfAccessibilityElement:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASEditableTextNode.mm:875"]
  S24 -->|calls| T24
  S25["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T25["method:ASEditableTextNode::indexOfAccessibilityElement:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASEditableTextNode.mm:875"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
