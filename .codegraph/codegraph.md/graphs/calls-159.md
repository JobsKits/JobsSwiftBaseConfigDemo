# `calls 符号关系 - 159`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["function:_jobsAnimLog<br/>JobsByPods/JobsSwiftDebugTools@Pods/JobsDebugLog.swift:9"]
  T1["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S1 -->|calls| T1
  S2["property:JobsDeviceGuardReport::detectedCategories<br/>JobsByPods/JobsSwiftDeviceGuard@Pods/Core/JobsDeviceGuardReport/JobsDeviceGuardReport.swift:28"]
  T2["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S2 -->|calls| T2
  S3["struct:JobsDeviceGuardReport<br/>JobsByPods/JobsSwiftDeviceGuard@Pods/Core/JobsDeviceGuardReport/JobsDeviceGuardReport.swift:10"]
  T3["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S3 -->|calls| T3
  S4["method:UserDefaults::bool<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:23"]
  T4["method:UserDefaults::bool<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:23"]
  S4 -->|calls| T4
  S5["method:UserDefaults::int<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:36"]
  T5["method:ASIntegerMap::integerForKey:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:92"]
  S5 -->|calls| T5
  S6["method:UserDefaults::double<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:49"]
  T6["method:UserDefaults::double<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:49"]
  S6 -->|calls| T6
  S7["method:UserDefaults::float<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:62"]
  T7["method:UserDefaults::float<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:62"]
  S7 -->|calls| T7
  S8["method:UserDefaults::date<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:131"]
  T8["method:UserDefaults::double<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:49"]
  S8 -->|calls| T8
  S9["method:UserDefaults::setCodable<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:144"]
  T9["method:ASTextContainer::encodeWithCoder:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/TextExperiment/Component/ASTextLayout.mm:167"]
  S9 -->|calls| T9
  S10["method:UserDefaults::setArray<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:161"]
  T10["method:UserDefaults::setCodable<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:144"]
  S10 -->|calls| T10
  S11["method:UserDefaults::array<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:166"]
  T11["method:UserDefaults::codable<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:152"]
  S11 -->|calls| T11
  S12["method:UserDefaults::setDictionary<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:172"]
  T12["method:UserDefaults::setCodable<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:144"]
  S12 -->|calls| T12
  S13["method:UserDefaults::dictionary<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:177"]
  T13["method:UserDefaults::codable<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:152"]
  S13 -->|calls| T13
  S14["method:UserDefaults::save<br/>JobsByPods/JobsSwiftFoundation@Pods/UserDefaults.swift:202"]
  T14["method:ASTextContainer::encodeWithCoder:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/TextExperiment/Component/ASTextLayout.mm:167"]
  S14 -->|calls| T14
  S15["enum:JobsSwiftGraphicCaptchaGenerator<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:10"]
  T15["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S15 -->|calls| T15
  S16["enum:JobsSwiftGraphicCaptchaGenerator<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:10"]
  T16["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S16 -->|calls| T16
  S17["enum:JobsSwiftGraphicCaptchaGenerator<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:10"]
  T17["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S17 -->|calls| T17
  S18["enum:JobsSwiftGraphicCaptchaGenerator<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:10"]
  T18["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S18 -->|calls| T18
  S19["enum:JobsSwiftGraphicCaptchaGenerator<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:10"]
  T19["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S19 -->|calls| T19
  S20["method:JobsSwiftGraphicCaptchaGenerator::randomText<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:43"]
  T20["method:JobsSwiftGraphicCaptchaGenerator::randomText<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:107"]
  S20 -->|calls| T20
  S21["method:JobsSwiftGraphicCaptchaGenerator::randomText<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:43"]
  T21["method:JobsSwiftGraphicCaptchaGenerator::characterGroups<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:87"]
  S21 -->|calls| T21
  S22["method:JobsSwiftGraphicCaptchaGenerator::randomText<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:43"]
  T22["method:JobsSwiftGraphicCaptchaGenerator::randomMixedText<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:118"]
  S22 -->|calls| T22
  S23["method:JobsSwiftGraphicCaptchaGenerator::randomText<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:43"]
  T23["method:JobsSwiftGraphicCaptchaGenerator::characters<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:23"]
  S23 -->|calls| T23
  S24["method:JobsSwiftGraphicCaptchaGenerator::randomText<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:43"]
  T24["method:JobsSwiftGraphicCaptchaGenerator::characters<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:23"]
  S24 -->|calls| T24
  S25["method:JobsSwiftGraphicCaptchaGenerator::randomText<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:43"]
  T25["method:JobsSwiftGraphicCaptchaGenerator::randomText<br/>JobsByPods/JobsSwiftGraphicCaptcha@Pods/Core/JobsSwiftGraphicCaptchaGenerator/JobsSwiftGraphicCaptchaGenerator.swift:107"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
