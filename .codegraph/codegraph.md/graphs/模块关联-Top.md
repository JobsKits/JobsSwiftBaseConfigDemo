# `模块关联 Top 图`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

模块级关系图来自 `edges/module-coupling.tsv`，每条边的数字是聚合权重。

```mermaid
flowchart LR
  M1["JobsByPods/ManualBySwiftPods@Pods"]
  M2["Unity"]
  M3["JobsByPods/JobsSwiftTaskCenter@Pods"]
  M4["JobsByPods/JobsNetworking@Pods"]
  M5["JobsByPods/Jobsl10n@Pods"]
  M6["JobsByPods/JobsSwiftWorker@Pods"]
  M7["JobsByPods/JobsSwiftBaseDefines@Pods"]
  M8["JobsByPods/JobsSwiftDSL@Pods"]
  M9["JobsByPods/JobsRustOCR@Pods"]
  M10["JobsByPods/JobsSwiftBaseTools@Pods"]
  M11["JobsByPods/JobsSwiftPatch@Pods"]
  M12["SwiftDoc.md"]
  M13["JobsByPods/JobsByUIKit@Pods"]
  M14["JobsByPods/JobsSwiftGraphicCaptcha@Pods"]
  M15["JobsByPods/JobsAudioRecorder@Pods"]
  M16["JobsByPods/JobsSwiftBlock@Pods"]
  M17["Generated"]
  M18["JobsByPods/JobsGetWindow@Pods"]
  M19["JobsByPods/JobsSwiftFoundation@Pods"]
  M20["JobsByPods/JobsSwiftWebSocket@Pods"]
  M21["JobsByPods/JobsTextTools@Pods"]
  M22["JobsBySwiftPackageManager"]
  M23["TODO"]
  M24["JobsByPods/JobsInheritance@Pods"]
  M25["JobsByPods/JobsSwiftDeviceGuard@Pods"]
  M26["JobsByPods/JobsSwiftMarkdown@Pods"]
  M27["JobsByPods/JobsSwiftUILabelScrolling@Pods"]
  M28["JobsSwiftBaseConfigDemo"]
  M29["JobsByPods/JobsDebugPanel@Pods"]
  M30["JobsByPods/JobsSwiftDebugTools@Pods"]
  M31["JobsByPods/JobsSwiftSplash@Pods"]
  M1 -->|calls:51| M2
  M3 -->|calls:44| M1
  M4 -->|calls:37| M1
  M5 -->|calls:27| M1
  M6 -->|calls:22| M1
  M1 -->|calls:22| M7
  M2 -->|calls:17| M1
  M8 -->|calls:12| M1
  M9 -->|calls:11| M1
  M1 -->|calls:11| M3
  M10 -->|calls:9| M1
  M7 -->|calls:8| M1
  M11 -->|calls:8| M1
  M1 -->|calls:7| M12
  M6 -->|calls:6| M3
  M1 -->|calls:6| M8
  M13 -->|calls:5| M1
  M14 -->|calls:5| M1
  M15 -->|calls:4| M2
  M16 -->|calls:4| M1
  M17 -->|calls:3| M2
  M13 -->|calls:3| M18
  M10 -->|calls:3| M3
  M19 -->|calls:3| M1
  M20 -->|calls:3| M2
  M21 -->|calls:3| M1
  M22 -->|calls:3| M1
  M23 -->|calls:3| M1
  M24 -->|calls:2| M1
  M4 -->|calls:2| M3
  M8 -->|calls:2| M3
  M8 -->|calls:2| M2
  M25 -->|calls:2| M1
  M26 -->|calls:2| M3
  M26 -->|calls:2| M1
  M27 -->|calls:2| M1
  M1 -->|calls:2| M24
  M28 -->|calls:2| M1
  M15 -->|calls:1| M3
  M13 -->|calls:1| M3
  M29 -->|calls:1| M1
  M18 -->|calls:1| M3
  M18 -->|calls:1| M1
  M4 -->|calls:1| M2
  M9 -->|calls:1| M2
  M7 -->|calls:1| M3
  M8 -->|calls:1| M10
  M30 -->|calls:1| M1
  M11 -->|calls:1| M2
  M31 -->|calls:1| M19
  M31 -->|calls:1| M1
  M20 -->|calls:1| M1
  M21 -->|calls:1| M3
  M5 -->|calls:1| M10
  M12 -->|calls:1| M9
  M12 -->|calls:1| M3
  M12 -->|calls:1| M1
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
