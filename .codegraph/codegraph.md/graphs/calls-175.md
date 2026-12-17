# `calls 符号关系 - 175`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:UIAlertController::tr_setAlertTitle<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':283"]
  T1["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S1 -->|calls| T1
  S2["method:UIAlertController::tr_setMessage<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':300"]
  T2["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S2 -->|calls| T2
  S3["method:UIAlertController::tr_setMessage<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':300"]
  T3["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S3 -->|calls| T3
  S4["method:UIView::tr_setA11yLabel<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':321"]
  T4["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S4 -->|calls| T4
  S5["method:UIView::tr_setA11yLabel<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':321"]
  T5["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S5 -->|calls| T5
  S6["method:UIView::tr_setA11yHint<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':338"]
  T6["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S6 -->|calls| T6
  S7["method:UIView::tr_setA11yHint<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':338"]
  T7["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S7 -->|calls| T7
  S8["function:resolveLanguageCode<br/>JobsByPods/Jobsl10n@Pods/Jobsl10n.swift:18"]
  T8["function:loadLanguageMode<br/>JobsByPods/Jobsl10n@Pods/Jobsl10n.swift:29"]
  S8 -->|calls| T8
  S9["property:LanguageManager::currentLanguageCode<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:19"]
  T9["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S9 -->|calls| T9
  S10["class:LanguageManager<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:10"]
  T10["field:LanguageManager::preferredLanguages<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:16"]
  S10 -->|calls| T10
  S11["method:LanguageManager::bundle<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:49"]
  T11["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S11 -->|calls| T11
  S12["method:LanguageManager::bundle<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:49"]
  T12["method:ASTextContainer::setPath:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/TextExperiment/Component/ASTextLayout.mm:248"]
  S12 -->|calls| T12
  S13["method:LanguageManager::switchTo<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:62"]
  T13["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S13 -->|calls| T13
  S14["method:LanguageManager::switchTo<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:62"]
  T14["method:Bundle::setLanguageBundle<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/Bundle+多语言国际化.swift':47"]
  S14 -->|calls| T14
  S15["method:LanguageManager::switchTo<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:62"]
  T15["method:LanguageManager::notifyLanguageChanged<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:89"]
  S15 -->|calls| T15
  S16["method:LanguageManager::followSystemLanguage<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:75"]
  T16["field:LanguageManager::preferredLanguages<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:16"]
  S16 -->|calls| T16
  S17["method:LanguageManager::followSystemLanguage<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:75"]
  T17["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S17 -->|calls| T17
  S18["method:LanguageManager::followSystemLanguage<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:75"]
  T18["method:NSMapTable::removeObjectForPage:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASPageTable.mm:141"]
  S18 -->|calls| T18
  S19["method:LanguageManager::followSystemLanguage<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:75"]
  T19["method:Bundle::clearLanguageBundle<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/Bundle+多语言国际化.swift':53"]
  S19 -->|calls| T19
  S20["method:LanguageManager::followSystemLanguage<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:75"]
  T20["method:LanguageManager::notifyLanguageChanged<br/>JobsByPods/Jobsl10n@Pods/LanguageManager.swift:89"]
  S20 -->|calls| T20
  S21["method:TRAutoRefresh::removeEntriesLocked<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:88"]
  T21["method:ASThrashDataSource::predicateForDeallocatedHierarchy<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Tests/ASThrashUtility.m:270"]
  S21 -->|calls| T21
  S22["method:TRAutoRefresh::ensureObserver<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:104"]
  T22["method:TRAutoRefresh::refreshAll<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:141"]
  S22 -->|calls| T22
  S23["method:TRAutoRefresh::register<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:116"]
  T23["method:_ASPendingState::applyToLayer:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Private/_ASPendingState.mm:932"]
  S23 -->|calls| T23
  S24["method:TRAutoRefresh::register<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:116"]
  T24["method:ASDisplayNode::lockToRootIfNeededForLayout<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASDisplayNode+Yoga.mm:443"]
  S24 -->|calls| T24
  S25["method:TRAutoRefresh::register<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:116"]
  T25["method:TRAutoRefresh::ensureObserver<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:104"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
