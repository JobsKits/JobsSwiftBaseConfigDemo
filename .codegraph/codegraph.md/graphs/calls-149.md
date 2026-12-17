# `calls 符号关系 - 149`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["function:run<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/main.rs:18"]
  T1["function:LoadLibraryW<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/main.rs:14"]
  S1 -->|calls| T1
  S2["function:run<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/main.rs:18"]
  T2["function:dlsym<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/main.rs:9"]
  S2 -->|calls| T2
  S3["function:run<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/main.rs:18"]
  T3["function:GetProcAddress<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/main.rs:15"]
  S3 -->|calls| T3
  S4["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T4["function:estimate_skew<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:571"]
  S4 -->|calls| T4
  S5["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T5["method:Gray::rotated<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:122"]
  S5 -->|calls| T5
  S6["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T6["method:Model::float<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/runtime.rs:45"]
  S6 -->|calls| T6
  S7["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T7["method:Gray::ink_square<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:142"]
  S7 -->|calls| T7
  S8["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T8["method:Gray::rotate_quarters<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:103"]
  S8 -->|calls| T8
  S9["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T9["function:estimate_skew<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:571"]
  S9 -->|calls| T9
  S10["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T10["method:Gray::rotated<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:122"]
  S10 -->|calls| T10
  S11["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T11["method:Engine::check_cancel<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:116"]
  S11 -->|calls| T11
  S12["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T12["method:Engine::check_cancel<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:116"]
  S12 -->|calls| T12
  S13["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T13["method:Gray::crop_line<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:176"]
  S13 -->|calls| T13
  S14["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T14["method:Engine::check_cancel<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:116"]
  S14 -->|calls| T14
  S15["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T15["method:Engine::recognize_candidate<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:386"]
  S15 -->|calls| T15
  S16["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T16["function:missing_regions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:96"]
  S16 -->|calls| T16
  S17["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T17["method:Engine::check_cancel<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:116"]
  S17 -->|calls| T17
  S18["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T18["function:crop_probe<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:180"]
  S18 -->|calls| T18
  S19["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T19["method:Engine::check_cancel<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:116"]
  S19 -->|calls| T19
  S20["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T20["method:Engine::recognize_candidate<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:386"]
  S20 -->|calls| T20
  S21["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T21["function:coverage<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:146"]
  S21 -->|calls| T21
  S22["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T22["function:coverage<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:146"]
  S22 -->|calls| T22
  S23["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T23["method:Engine::check_cancel<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:116"]
  S23 -->|calls| T23
  S24["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T24["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  S24 -->|calls| T24
  S25["method:Engine::recognize<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:124"]
  T25["function:map_box<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:617"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
