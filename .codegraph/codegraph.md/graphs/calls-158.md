# `calls 符号关系 - 158`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["class:UIColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:14"]
  T1["field:UIColor::cString<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:177"]
  S1 -->|calls| T1
  S2["method:UIColor::hex<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:293"]
  T2["method:UIColor::hexAlpha<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:298"]
  S2 -->|calls| T2
  S3["method:UIColor::getRGB<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:306"]
  T3["method:UIColor::jobsRGBComponents<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:311"]
  S3 -->|calls| T3
  S4["method:UIColor::getRGBDelta<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:346"]
  T4["method:UIColor::getRGB<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:306"]
  S4 -->|calls| T4
  S5["method:UIColor::getRGBDelta<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:346"]
  T5["method:UIColor::getRGB<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:306"]
  S5 -->|calls| T5
  S6["property:UIColor::randomColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:385"]
  T6["method:UIColor::randomColor<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/Others@SDK/UIColor.swift:378"]
  S6 -->|calls| T6
  S7["method:UIDatePicker::byDateByAnimated<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UIDatePicker/UIDatePicker+DSL.swift:67"]
  T7["method:UIDatePicker::byDate<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UIDatePicker/UIDatePicker+DSL.swift:59"]
  S7 -->|calls| T7
  S8["method:UIDatePicker::byDateBy<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UIDatePicker/UIDatePicker+DSL.swift:73"]
  T8["method:UIDatePicker::byDate<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UIDatePicker/UIDatePicker+DSL.swift:59"]
  S8 -->|calls| T8
  S9["method:UINavigationController::pushViewControllerByAnimated<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:122"]
  T9["method:UINavigationController::pushViewController<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:129"]
  S9 -->|calls| T9
  S10["method:UINavigationController::pushViewController<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:129"]
  T10["method:UINavigationController::pushViewController<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:129"]
  S10 -->|calls| T10
  S11["method:UINavigationController::popViewControllerByAnimated<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:136"]
  T11["method:UINavigationController::popViewController<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:142"]
  S11 -->|calls| T11
  S12["method:UINavigationController::popViewController<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:142"]
  T12["method:UINavigationController::popViewController<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:142"]
  S12 -->|calls| T12
  S13["method:UINavigationController::popToViewControllerByAnimated<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:148"]
  T13["method:UINavigationController::popToViewController<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:155"]
  S13 -->|calls| T13
  S14["method:UINavigationController::popToViewController<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:155"]
  T14["method:UINavigationController::popToViewController<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:155"]
  S14 -->|calls| T14
  S15["method:UINavigationController::popToRootViewControllerByAnimated<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:162"]
  T15["method:UINavigationController::popToRootViewController<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:168"]
  S15 -->|calls| T15
  S16["method:UINavigationController::popToRootViewController<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:168"]
  T16["method:UINavigationController::popToRootViewController<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:168"]
  S16 -->|calls| T16
  S17["method:UINavigationController::jobs_pushOrPopTo<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:197"]
  T17["method:JobsTaskExecutionSequence::first<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:119"]
  S17 -->|calls| T17
  S18["method:UINavigationController::jobs_pushOrPopTo<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:197"]
  T18["method:UINavigationController::popToViewController<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:155"]
  S18 -->|calls| T18
  S19["method:UINavigationController::jobs_pushOrPopTo<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:197"]
  T19["method:UINavigationController::pushViewController<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UINavigationController/UINavigationController+DSL.swift:129"]
  S19 -->|calls| T19
  S20["method:UIToolbar::byItemsAnimated<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UIToolbar/UIToolbar+DSL.swift:18"]
  T20["method:ASCollectionSectionController::setItems:animated:completion:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples/ASDKgram/Sample/ASCollectionSectionController.m:42"]
  S20 -->|calls| T20
  S21["method:UIToolbar::byItems<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UIToolbar/UIToolbar+DSL.swift:24"]
  T21["method:ASCollectionSectionController::setItems:animated:completion:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples/ASDKgram/Sample/ASCollectionSectionController.m:42"]
  S21 -->|calls| T21
  S22["method:UIToolbar::byItemsAnimated<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UIToolbar/UIToolbar+DSL.swift:104"]
  T22["method:ASCollectionSectionController::setItems:animated:completion:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples/ASDKgram/Sample/ASCollectionSectionController.m:42"]
  S22 -->|calls| T22
  S23["method:UIToolbar::byItems<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UIToolbar/UIToolbar+DSL.swift:111"]
  T23["method:ASCollectionSectionController::setItems:animated:completion:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/examples/ASDKgram/Sample/ASCollectionSectionController.m:42"]
  S23 -->|calls| T23
  S24["method:UIView::jobsTransition<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UIView/UIView+AnimationDSL.swift:83"]
  T24["method:UnityAppController::transitionToViewController:<br/>Unity/xcode_effectTest/Classes/UI/UnityAppController+ViewHandling.mm:225"]
  S24 -->|calls| T24
  S25["method:UIView::jobsTransitionFromViewToView<br/>JobsByPods/JobsSwiftDSL@Pods/UIKit/iOS.SDK/UIView/UIView+AnimationDSL.swift:95"]
  T25["method:UnityAppController::transitionToViewController:<br/>Unity/xcode_effectTest/Classes/UI/UnityAppController+ViewHandling.mm:225"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
