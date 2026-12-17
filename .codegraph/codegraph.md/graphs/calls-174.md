# `calls 符号关系 - 174`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:UILabel::tr_setAttributedText<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':29"]
  T1["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S1 -->|calls| T1
  S2["method:UIButton::tr_setTitle<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':41"]
  T2["method:ASButtonNode::setTitle:withFont:withColor:forState:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASButtonNode.mm:319"]
  S2 -->|calls| T2
  S3["method:UIButton::tr_setAttributedTitle<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':61"]
  T3["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S3 -->|calls| T3
  S4["method:UIButton::tr_setAttributedTitle<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':61"]
  T4["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S4 -->|calls| T4
  S5["method:UITextField::tr_setAttributedPlaceholder<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':95"]
  T5["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S5 -->|calls| T5
  S6["method:UITextField::tr_setAttributedPlaceholder<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':95"]
  T6["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S6 -->|calls| T6
  S7["method:UITextField::tr_setAttributedText<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':104"]
  T7["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S7 -->|calls| T7
  S8["method:UITextField::tr_setAttributedText<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':104"]
  T8["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S8 -->|calls| T8
  S9["method:UITextView::tr_setAttributedText<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':126"]
  T9["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S9 -->|calls| T9
  S10["method:UITextView::tr_setAttributedText<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':126"]
  T10["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S10 -->|calls| T10
  S11["method:UINavigationItem::tr_setTitle<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':152"]
  T11["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S11 -->|calls| T11
  S12["method:UINavigationItem::tr_setTitle<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':152"]
  T12["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S12 -->|calls| T12
  S13["method:UINavigationItem::tr_setPrompt<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':169"]
  T13["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S13 -->|calls| T13
  S14["method:UINavigationItem::tr_setPrompt<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':169"]
  T14["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S14 -->|calls| T14
  S15["method:UINavigationItem::tr_setBackButtonTitle<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':186"]
  T15["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S15 -->|calls| T15
  S16["method:UINavigationItem::tr_setBackButtonTitle<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':186"]
  T16["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S16 -->|calls| T16
  S17["method:UITabBarItem::tr_setTitle<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':206"]
  T17["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S17 -->|calls| T17
  S18["method:UITabBarItem::tr_setTitle<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':206"]
  T18["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S18 -->|calls| T18
  S19["method:UISegmentedControl::tr_setTitle<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':226"]
  T19["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S19 -->|calls| T19
  S20["method:UISegmentedControl::tr_setTitle<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':226"]
  T20["method:ASButtonNode::setTitle:withFont:withColor:forState:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASButtonNode.mm:319"]
  S20 -->|calls| T20
  S21["method:UISearchBar::tr_setPlaceholder<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':245"]
  T21["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S21 -->|calls| T21
  S22["method:UISearchBar::tr_setPlaceholder<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':245"]
  T22["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S22 -->|calls| T22
  S23["method:UISearchBar::tr_setPrompt<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':262"]
  T23["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S23 -->|calls| T23
  S24["method:UISearchBar::tr_setPrompt<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':262"]
  T24["method:TRBind::consumeMarkerIfNeeded<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:268"]
  S24 -->|calls| T24
  S25["method:UIAlertController::tr_setAlertTitle<br/>'JobsByPods/Jobsl10n@Pods/Foundation&UIKit/UIKit+多语言国际化.swift':283"]
  T25["method:TRAutoRefresh::unbind<br/>JobsByPods/Jobsl10n@Pods/TRAutoRefresh.swift:182"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
