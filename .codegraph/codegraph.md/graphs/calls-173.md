# `calls 符号关系 - 173`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:JobsText::rtfData<br/>JobsByPods/JobsTextTools@Pods/JobsText.swift:195"]
  T1["method:JobsText::asAttributedString<br/>JobsByPods/JobsTextTools@Pods/JobsText.swift:101"]
  S1 -->|calls| T1
  S2["method:Bundle::enableLanguageOverride<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/Bundle+多语言国际化.swift':36"]
  T2["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S2 -->|calls| T2
  S3["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T3["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S3 -->|calls| T3
  S4["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T4["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S4 -->|calls| T4
  S5["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T5["enum_member:TextFormatStrategy::lowercased<br/>JobsByPods/JobsSwiftBaseTools@Pods/TextInputStrategies.swift:17"]
  S5 -->|calls| T5
  S6["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  T6["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S6 -->|calls| T6
  S7["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T7["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S7 -->|calls| T7
  S8["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T8["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S8 -->|calls| T8
  S9["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T9["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S9 -->|calls| T9
  S10["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T10["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S10 -->|calls| T10
  S11["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T11["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S11 -->|calls| T11
  S12["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T12["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S12 -->|calls| T12
  S13["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T13["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S13 -->|calls| T13
  S14["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T14["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S14 -->|calls| T14
  S15["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T15["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S15 -->|calls| T15
  S16["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T16["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S16 -->|calls| T16
  S17["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T17["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S17 -->|calls| T17
  S18["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T18["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S18 -->|calls| T18
  S19["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T19["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S19 -->|calls| T19
  S20["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T20["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S20 -->|calls| T20
  S21["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T21["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S21 -->|calls| T21
  S22["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T22["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S22 -->|calls| T22
  S23["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T23["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S23 -->|calls| T23
  S24["method:String::normalizeToSupportedLproj<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':37"]
  T24["function:String::normalizeToSupportedLproj::pick<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/String+多语言国际化.swift':73"]
  S24 -->|calls| T24
  S25["method:UILabel::tr_setAttributedText<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':29"]
  T25["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
