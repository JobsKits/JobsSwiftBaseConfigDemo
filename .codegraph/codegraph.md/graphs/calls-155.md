# `calls 符号关系 - 155`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["property:JobsCor::secondarySystemFill<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:222"]
  T1["method:JobsCor::dynamic13<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:29"]
  S1 -->|calls| T1
  S2["property:JobsCor::tertiarySystemFill<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:227"]
  T2["method:JobsCor::dynamic13<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:29"]
  S2 -->|calls| T2
  S3["property:JobsCor::quaternarySystemFill<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:232"]
  T3["method:JobsCor::dynamic13<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:29"]
  S3 -->|calls| T3
  S4["property:JobsCor::systemIndigo<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:241"]
  T4["method:JobsCor::dynamic13<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:29"]
  S4 -->|calls| T4
  S5["property:JobsCor::systemBrown<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:245"]
  T5["method:JobsCor::dynamic13<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:29"]
  S5 -->|calls| T5
  S6["property:JobsCor::systemMint<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:253"]
  T6["method:JobsCor::dynamic15<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:41"]
  S6 -->|calls| T6
  S7["property:JobsCor::systemCyan<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:257"]
  T7["method:JobsCor::dynamic15<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:41"]
  S7 -->|calls| T7
  S8["property:JobsCor::tintColor<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:261"]
  T8["method:JobsCor::dynamic15<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:41"]
  S8 -->|calls| T8
  S9["method:JSONValue::encode<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseEnumDefs.swift:1156"]
  T9["method:ASTextContainer::encodeWithCoder:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/TextExperiment/Component/ASTextLayout.mm:167"]
  S9 -->|calls| T9
  S10["method:JSONValue::encode<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseEnumDefs.swift:1156"]
  T10["method:ASTextContainer::encodeWithCoder:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/TextExperiment/Component/ASTextLayout.mm:167"]
  S10 -->|calls| T10
  S11["method:JSONValue::encode<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseEnumDefs.swift:1156"]
  T11["method:ASTextContainer::encodeWithCoder:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/TextExperiment/Component/ASTextLayout.mm:167"]
  S11 -->|calls| T11
  S12["method:JSONValue::encode<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseEnumDefs.swift:1156"]
  T12["method:ASTextContainer::encodeWithCoder:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/TextExperiment/Component/ASTextLayout.mm:167"]
  S12 -->|calls| T12
  S13["method:JSONValue::encode<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseEnumDefs.swift:1156"]
  T13["method:ASTextContainer::encodeWithCoder:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/TextExperiment/Component/ASTextLayout.mm:167"]
  S13 -->|calls| T13
  S14["method:JSONValue::encode<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseEnumDefs.swift:1156"]
  T14["method:ASTextContainer::encodeWithCoder:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/TextExperiment/Component/ASTextLayout.mm:167"]
  S14 -->|calls| T14
  S15["method:JobsFont::systemFont<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseFont.swift:21"]
  T15["method:JobsFont::systemFont<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseFont.swift:21"]
  S15 -->|calls| T15
  S16["method:JobsFont::preferredFont<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseFont.swift:52"]
  T16["method:JobsFont::preferredFont<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseFont.swift:52"]
  S16 -->|calls| T16
  S17["method:ViewDataProtocol::byData<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseProtocolDefs.swift:85"]
  T17["method:ASThrashTestItem::itemsWithCount:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Tests/ASThrashUtility.m:55"]
  S17 -->|calls| T17
  S18["method:ViewDataProtocol::sendResult<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseProtocolDefs.swift:91"]
  T18["method:ASThrashTestItem::itemsWithCount:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Tests/ASThrashUtility.m:55"]
  S18 -->|calls| T18
  S19["method:JobsDisplay::bounds<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseStructDefs.swift:17"]
  T19["method:JobsTaskExecutionSequence::first<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:119"]
  S19 -->|calls| T19
  S20["method:JobsGraphics::image<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseStructDefs.swift:51"]
  T20["method:JobsGraphics::legacyImage<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseStructDefs.swift:78"]
  S20 -->|calls| T20
  S21["method:SnowflakeSwift::nextID<br/>JobsByPods/JobsSwiftBaseTools@Pods/SnowflakeSwift.swift:72"]
  T21["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S21 -->|calls| T21
  S22["method:TextFormatStrategy::chain<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:30"]
  T22["method:_ASPendingState::applyToLayer:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Private/_ASPendingState.mm:932"]
  S22 -->|calls| T22
  S23["method:TextFormatStrategy::apply<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:38"]
  T23["method:ASEditableTextNode::indexOfAccessibilityElement:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASEditableTextNode.mm:875"]
  S23 -->|calls| T23
  S24["method:TextFormatStrategy::apply<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:38"]
  T24["method:ASEditableTextNode::indexOfAccessibilityElement:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASEditableTextNode.mm:875"]
  S24 -->|calls| T24
  S25["method:TextFormatStrategy::apply<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:38"]
  T25["method:JobsTaskExecutionSequence::dropFirst<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:87"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
