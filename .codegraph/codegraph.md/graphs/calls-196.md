# `calls 符号关系 - 196`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:ASDKNavigationController::popViewControllerAnimated:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKNavigationController.mm:104"]
  T1["function:ASNodeLog<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Base/ASLog.mm:29"]
  S1 -->|calls| T1
  S2["method:ASDKNavigationController::popViewControllerAnimated:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKNavigationController.mm:104"]
  T2["method:ASDKNavigationController::visibilityDepthDidChange<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKNavigationController.mm:30"]
  S2 -->|calls| T2
  S3["method:ASDKViewController::initWithNibName:bundle:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:31"]
  T3["method:ASDKViewController::_initializeInstance<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:78"]
  S3 -->|calls| T3
  S4["method:ASDKViewController::initWithCoder:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:42"]
  T4["method:ASDKViewController::_initializeInstance<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:78"]
  S4 -->|calls| T4
  S5["method:ASDKViewController::initWithNode:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:55"]
  T5["method:ASDKViewController::_initializeInstance<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:78"]
  S5 -->|calls| T5
  S6["method:ASDKViewController::init<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:67"]
  T6["method:ASDKViewController::_initializeInstance<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:78"]
  S6 -->|calls| T6
  S7["method:ASDKViewController::loadView<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:108"]
  T7["method:ASDKViewController::primitiveTraitCollectionForUITraitCollection:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:295"]
  S7 -->|calls| T7
  S8["method:ASDKViewController::loadView<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:108"]
  T8["method:ASDKViewController::propagateNewTraitCollection:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:308"]
  S8 -->|calls| T8
  S9["method:ASDKViewController::viewWillLayoutSubviews<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:138"]
  T9["method:ASDKViewController::primitiveTraitCollectionForUITraitCollection:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:295"]
  S9 -->|calls| T9
  S10["method:ASDKViewController::viewWillLayoutSubviews<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:138"]
  T10["method:ASDKViewController::propagateNewTraitCollection:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:308"]
  S10 -->|calls| T10
  S11["method:ASDKViewController::viewWillLayoutSubviews<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:138"]
  T11["method:ASDisplayNode::layoutThatFits:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Layout.mm:83"]
  S11 -->|calls| T11
  S12["method:ASDKViewController::viewWillLayoutSubviews<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:138"]
  T12["method:ASDKViewController::nodeConstrainedSize<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:273"]
  S12 -->|calls| T12
  S13["method:ASDKViewController::_updateNodeFallbackSafeArea<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:170"]
  T13["function:ASConcatInsets<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASInternalHelpers.h:90"]
  S13 -->|calls| T13
  S14["method:ASDKViewController::viewWillAppear:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:182"]
  T14["function:ASNodeLog<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Base/ASLog.mm:29"]
  S14 -->|calls| T14
  S15["method:ASDKViewController::visibilityDepthDidChange<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:207"]
  T15["function:ASLayoutRangeModeForVisibilityDepth<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASVisibilityProtocols.mm:12"]
  S15 -->|calls| T15
  S16["method:ASDKViewController::visibilityDepthDidChange<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:207"]
  T16["function:ASNodeLog<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Base/ASLog.mm:29"]
  S16 -->|calls| T16
  S17["method:ASDKViewController::visibilityDepthDidChange<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:207"]
  T17["method:ASDKViewController::updateCurrentRangeModeWithModeIfPossible:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:254"]
  S17 -->|calls| T17
  S18["method:ASDKViewController::updateCurrentRangeModeWithModeIfPossible:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:254"]
  T18["method:ASRangeController::updateCurrentRangeWithMode:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASRangeController.mm:157"]
  S18 -->|calls| T18
  S19["method:ASDKViewController::updateCurrentRangeModeWithModeIfPossible:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:254"]
  T19["method:ASRangeController::updateCurrentRangeWithMode:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASRangeController.mm:157"]
  S19 -->|calls| T19
  S20["method:ASDKViewController::nodeConstrainedSize<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:273"]
  T20["function:ASSizeRangeMake<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Layout/ASDimension.h:248"]
  S20 -->|calls| T20
  S21["method:ASDKViewController::primitiveTraitCollectionForUITraitCollection:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:295"]
  T21["method:ASTraitCollection::primitiveTraitCollection<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASTraitCollection.mm:255"]
  S21 -->|calls| T21
  S22["method:ASDKViewController::primitiveTraitCollectionForUITraitCollection:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:295"]
  T22["function:ASPrimitiveTraitCollectionFromUITraitCollection<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASTraitCollection.mm:51"]
  S22 -->|calls| T22
  S23["method:ASDKViewController::propagateNewTraitCollection:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:308"]
  T23["function:ASPrimitiveTraitCollectionIsEqualToASPrimitiveTraitCollection<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASTraitCollection.mm:92"]
  S23 -->|calls| T23
  S24["method:ASDKViewController::propagateNewTraitCollection:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:308"]
  T24["function:ASNodeLog<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Base/ASLog.mm:29"]
  S24 -->|calls| T24
  S25["method:ASDKViewController::propagateNewTraitCollection:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDKViewController.mm:308"]
  T25["function:NSStringFromASPrimitiveTraitCollection<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASTraitCollection.mm:218"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
