# `calls 符号关系 - 006`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:NSObject::visibleViewController<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/NSObject/NSObject+UI.swift:179"]
  T1["method:NSObject::visibleViewController<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/NSObject/NSObject+UI.swift:179"]
  S1 -->|calls| T1
  S2["method:NSObject::visibleViewController<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/NSObject/NSObject+UI.swift:179"]
  T2["method:NSObject::visibleViewController<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/NSObject/NSObject+UI.swift:179"]
  S2 -->|calls| T2
  S3["method:NSObject::visibleViewController<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/NSObject/NSObject+UI.swift:179"]
  T3["method:NSObject::visibleViewController<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/NSObject/NSObject+UI.swift:179"]
  S3 -->|calls| T3
  S4["method:NSObject::jobsDismissKeyboard<br/>'JobsByPods/JobsByUIKit@Pods/iOS.SDK/NSObject/NSObject+软键盘退出.swift':18"]
  T4["method:UIApplication::jobsTopMostVC<br/>JobsByPods/JobsGetWindow@Pods/UIApplication.swift:62"]
  S4 -->|calls| T4
  S5["method:NSObject::jobsDismissKeyboard<br/>'JobsByPods/JobsByUIKit@Pods/iOS.SDK/NSObject/NSObject+软键盘退出.swift':18"]
  T5["method:UIApplication::jobsTopMostVC<br/>JobsByPods/JobsGetWindow@Pods/UIApplication.swift:62"]
  S5 -->|calls| T5
  S6["method:UISegmentedControl::insertSegmentByAnimated<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/Others@SDK/UISegmentedControl.swift:38"]
  T6["method:UISegmentedControl::insertSegment<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/Others@SDK/UISegmentedControl.swift:47"]
  S6 -->|calls| T6
  S7["method:UISegmentedControl::insertSegment<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/Others@SDK/UISegmentedControl.swift:47"]
  T7["method:UISegmentedControl::insertSegment<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/Others@SDK/UISegmentedControl.swift:47"]
  S7 -->|calls| T7
  S8["method:UISegmentedControl::removeSegmentByAnimated<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/Others@SDK/UISegmentedControl.swift:56"]
  T8["method:UISegmentedControl::removeSegment<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/Others@SDK/UISegmentedControl.swift:63"]
  S8 -->|calls| T8
  S9["method:UISegmentedControl::removeSegment<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/Others@SDK/UISegmentedControl.swift:63"]
  T9["method:UISegmentedControl::removeSegment<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/Others@SDK/UISegmentedControl.swift:63"]
  S9 -->|calls| T9
  S10["method:String::emojiStrength<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/String/String+Emoji.swift:117"]
  T10["method:String::isRegionalIndicator<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/String/String+Emoji.swift:112"]
  S10 -->|calls| T10
  S11["method:String::emojiStrength<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/String/String+Emoji.swift:117"]
  T11["method:String::isLikelyStrongEmojiScalar<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/String/String+Emoji.swift:91"]
  S11 -->|calls| T11
  S12["class:String<br/>'JobsByPods/JobsByUIKit@Pods/iOS.SDK/String/String+通用工具.swift':15"]
  T12["method:ASEditableTextNode::indexOfAccessibilityElement:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASEditableTextNode.mm:875"]
  S12 -->|calls| T12
  S13["property:String::rnl<br/>'JobsByPods/JobsByUIKit@Pods/iOS.SDK/String/String+通用工具.swift':79"]
  T13["method:ASTextKitComponents::componentsWithAttributedSeedString:textContainerSize:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/TextKit/ASTextKitComponents.mm:78"]
  S13 -->|calls| T13
  S14["property:String::verticalized<br/>'JobsByPods/JobsByUIKit@Pods/iOS.SDK/String/String+通用工具.swift':83"]
  T14["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S14 -->|calls| T14
  S15["method:String::makeURL<br/>'JobsByPods/JobsByUIKit@Pods/iOS.SDK/String/String+通用工具.swift':99"]
  T15["method:String::percentEncodedURL<br/>'JobsByPods/JobsByUIKit@Pods/iOS.SDK/String/String+通用工具.swift':116"]
  S15 -->|calls| T15
  S16["method:String::makeURL<br/>'JobsByPods/JobsByUIKit@Pods/iOS.SDK/String/String+通用工具.swift':99"]
  T16["method:String::percentEncodedURL<br/>'JobsByPods/JobsByUIKit@Pods/iOS.SDK/String/String+通用工具.swift':116"]
  S16 -->|calls| T16
  S17["method:String::_parseEmails<br/>'JobsByPods/JobsByUIKit@Pods/iOS.SDK/String/String+通用工具.swift':142"]
  T17["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S17 -->|calls| T17
  S18["method:UIFont::DSDigital::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+DSDigital.swift:18"]
  T18["method:UIFont::Roboto::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+Roboto.swift:18"]
  S18 -->|calls| T18
  S19["method:UIFont::DSDigital::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+DSDigital.swift:18"]
  T19["method:UIFont::Mitr::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+Mitr.swift:18"]
  S19 -->|calls| T19
  S20["method:UIFont::DSDigital::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+DSDigital.swift:18"]
  T20["method:UIFont::SFArabic::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+SFArabic.swift:18"]
  S20 -->|calls| T20
  S21["method:UIFont::FZZCHJW::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+FZZCHJW.swift:18"]
  T21["method:UIFont::Roboto::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+Roboto.swift:18"]
  S21 -->|calls| T21
  S22["method:UIFont::FZZCHJW::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+FZZCHJW.swift:18"]
  T22["method:UIFont::Mitr::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+Mitr.swift:18"]
  S22 -->|calls| T22
  S23["method:UIFont::FZZCHJW::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+FZZCHJW.swift:18"]
  T23["method:UIFont::SFArabic::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+SFArabic.swift:18"]
  S23 -->|calls| T23
  S24["method:UIFont::HYNuoMiTuanW::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+HYNuoMiTuanW.swift:18"]
  T24["method:UIFont::Roboto::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+Roboto.swift:18"]
  S24 -->|calls| T24
  S25["method:UIFont::HYNuoMiTuanW::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+HYNuoMiTuanW.swift:18"]
  T25["method:UIFont::Mitr::Regular<br/>JobsByPods/JobsByUIKit@Pods/iOS.SDK/UIFont/UIFont+Mitr.swift:18"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
