# `calls 符号关系 - 150`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:Engine::recognize_candidate<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:386"]
  T1["method:Gray::crop_line<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:176"]
  S1 -->|calls| T1
  S2["method:Engine::recognize_candidate<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:386"]
  T2["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  S2 -->|calls| T2
  S3["method:Engine::detect<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:509"]
  T3["method:Gray::detector_input<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:157"]
  S3 -->|calls| T3
  S4["method:Engine::detect<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:509"]
  T4["method:Model::float<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/runtime.rs:45"]
  S4 -->|calls| T4
  S5["function:estimate_skew<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pipeline.rs:571"]
  T5["method:Gray::rotated<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:122"]
  S5 -->|calls| T5
  S6["method:Gray::resized<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:39"]
  T6["method:Gray::bilinear<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:78"]
  S6 -->|calls| T6
  S7["method:Gray::thumbnail<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:92"]
  T7["method:Gray::resized<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:39"]
  S7 -->|calls| T7
  S8["method:Gray::rotated<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:122"]
  T8["method:Gray::bilinear<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:78"]
  S8 -->|calls| T8
  S9["method:Gray::ink_square<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:142"]
  T9["method:Gray::resized<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:39"]
  S9 -->|calls| T9
  S10["method:Gray::detector_input<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:157"]
  T10["method:Gray::resized<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:39"]
  S10 -->|calls| T10
  S11["method:Gray::crop_line<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:176"]
  T11["method:Gray::resized<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:39"]
  S11 -->|calls| T11
  S12["function:covered_columns<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:38"]
  T12["function:line_height<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:33"]
  S12 -->|calls| T12
  S13["function:significant_region<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:53"]
  T13["function:line_height<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:33"]
  S13 -->|calls| T13
  S14["function:significant_region<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:53"]
  T14["function:ink<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:25"]
  S14 -->|calls| T14
  S15["function:missing_regions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:96"]
  T15["function:valid_shape<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:13"]
  S15 -->|calls| T15
  S16["function:missing_regions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:96"]
  T16["function:covered_columns<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:38"]
  S16 -->|calls| T16
  S17["function:missing_regions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:96"]
  T17["function:ink<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:25"]
  S17 -->|calls| T17
  S18["function:missing_regions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:96"]
  T18["function:line_height<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:33"]
  S18 -->|calls| T18
  S19["function:missing_regions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:96"]
  T19["function:significant_region<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:53"]
  S19 -->|calls| T19
  S20["function:coverage<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:146"]
  T20["function:valid_shape<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:13"]
  S20 -->|calls| T20
  S21["function:coverage<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:146"]
  T21["function:covered_columns<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:38"]
  S21 -->|calls| T21
  S22["function:coverage<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:146"]
  T22["function:ink<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:25"]
  S22 -->|calls| T22
  S23["function:crop_probe<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:180"]
  T23["function:valid_shape<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:13"]
  S23 -->|calls| T23
  S24["function:crop_probe<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:180"]
  T24["function:line_height<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:33"]
  S24 -->|calls| T24
  S25["function:finds_unexplained_prefix_and_a_better_candidate_covers_it<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:250"]
  T25["function:band<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:224"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
