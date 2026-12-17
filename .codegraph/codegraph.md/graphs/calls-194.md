# `calls 符号关系 - 194`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:ASCollectionView::gestureRecognizer:shouldRecognizeSimultaneouslyWithGestureRecognizer:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASCollectionView.mm:2553"]
  T1["method:ASCollectionNode::gestureRecognizer:shouldRecognizeSimultaneouslyWithGestureRecognizer:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASCollectionNode.mm:1213"]
  S1 -->|calls| T1
  S2["method:ASCollectionView::gestureRecognizer:shouldRequireFailureOfGestureRecognizer:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASCollectionView.mm:2558"]
  T2["method:ASCollectionNode::gestureRecognizer:shouldRequireFailureOfGestureRecognizer:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASCollectionNode.mm:1218"]
  S2 -->|calls| T2
  S3["method:ASCollectionView::gestureRecognizer:shouldBeRequiredToFailByGestureRecognizer:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASCollectionView.mm:2563"]
  T3["method:ASCollectionNode::gestureRecognizer:shouldBeRequiredToFailByGestureRecognizer:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASCollectionNode.mm:1223"]
  S3 -->|calls| T3
  S4["method:ASConfiguration::initWithDictionary:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfiguration.mm:15"]
  T4["function:ASExperimentalFeaturesFromArray<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASExperimentalFeatures.mm:46"]
  S4 -->|calls| T4
  S5["method:ASConfiguration::copyWithZone:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfiguration.mm:32"]
  T5["method:ASConfiguration::initWithDictionary:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfiguration.mm:15"]
  S5 -->|calls| T5
  S6["method:ASConfiguration::textureConfiguration<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfiguration.mm:48"]
  T6["method:ASConfiguration::initWithDictionary:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfiguration.mm:15"]
  S6 -->|calls| T6
  S7["function:ASConfigurationManagerGet<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:17"]
  T7["method:ASConfigurationManager::init<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:39"]
  S7 -->|calls| T7
  S8["method:ASConfigurationManager::init<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:39"]
  T8["method:ASDelegateProxy::respondsToSelector:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASDelegateProxy.mm:196"]
  S8 -->|calls| T8
  S9["method:ASConfigurationManager::init<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:39"]
  T9["method:ASConfiguration::textureConfiguration<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfiguration.mm:48"]
  S9 -->|calls| T9
  S10["method:ASConfigurationManager::init<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:39"]
  T10["method:ASConfigurationManager::defaultConfiguration<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:31"]
  S10 -->|calls| T10
  S11["method:ASConfigurationManager::frameworkDidInitialize<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:52"]
  T11["method:ASDelegateProxy::respondsToSelector:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASDelegateProxy.mm:196"]
  S11 -->|calls| T11
  S12["method:ASConfigurationManager::activateExperimentalFeature:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:67"]
  T12["function:baselib::atomic_fetch_or<br/>Unity/xcode_effectTest/Il2CppOutputProject/IL2CPP/external/baselib/Include/Cpp/Atomic.h:290"]
  S12 -->|calls| T12
  S13["method:ASConfigurationManager::test_resetWithConfiguration:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:93"]
  T13["function:ASConfigurationManagerGet<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:17"]
  S13 -->|calls| T13
  S14["method:ASConfigurationManager::test_resetWithConfiguration:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:93"]
  T14["method:ASConfigurationManager::defaultConfiguration<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:31"]
  S14 -->|calls| T14
  S15["method:ASConfigurationManager::test_resetWithConfiguration:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:93"]
  T15["function:baselib::atomic_store<br/>Unity/xcode_effectTest/Il2CppOutputProject/IL2CPP/external/baselib/Include/Cpp/Atomic.h:266"]
  S15 -->|calls| T15
  S16["function:_ASActivateExperimentalFeature<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:102"]
  T16["function:ASConfigurationManagerGet<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:17"]
  S16 -->|calls| T16
  S17["function:ASNotifyInitialized<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:107"]
  T17["function:ASConfigurationManagerGet<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASConfigurationInternal.mm:17"]
  S17 -->|calls| T17
  S18["method:ASControlNode::didLoad<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASControlNode.mm:95"]
  T18["method:_ASDisplayView::addGestureRecognizer:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayView.mm:280"]
  S18 -->|calls| T18
  S19["method:ASControlNode::setUserInteractionEnabled:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASControlNode.mm:108"]
  T19["method:ASDisplayNode::setUserInteractionEnabled:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Private/ASDisplayNode+UIViewBridge.mm:558"]
  S19 -->|calls| T19
  S20["method:ASControlNode::__exitHierarchy<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASControlNode.mm:114"]
  T20["method:ASControlNode::_cancelTrackingWithEvent:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASControlNode.mm:238"]
  S20 -->|calls| T20
  S21["method:ASControlNode::touchesBegan:withEvent:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASControlNode.mm:129"]
  T21["method:ASControlNode::_cancelTrackingWithEvent:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASControlNode.mm:238"]
  S21 -->|calls| T21
  S22["method:ASControlNode::touchesBegan:withEvent:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASControlNode.mm:129"]
  T22["method:ASControlNode::sendActionsForControlEvents:withEvent:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASControlNode.mm:423"]
  S22 -->|calls| T22
  S23["method:ASControlNode::touchesMoved:withEvent:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASControlNode.mm:160"]
  T23["function:ASControlNode::_ASControlNodeGetExpandedBounds<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASControlNode.mm:485"]
  S23 -->|calls| T23
  S24["method:ASControlNode::touchesMoved:withEvent:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASControlNode.mm:160"]
  T24["method:ASControlNode::sendActionsForControlEvents:withEvent:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASControlNode.mm:423"]
  S24 -->|calls| T24
  S25["method:ASControlNode::touchesCancelled:withEvent:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASControlNode.mm:191"]
  T25["method:ASControlNode::_cancelTrackingWithEvent:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASControlNode.mm:238"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
