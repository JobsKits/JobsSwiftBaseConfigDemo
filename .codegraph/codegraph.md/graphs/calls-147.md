# `calls 符号关系 - 147`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T1["function:top_down<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:147"]
  S1 -->|calls| T1
  S2["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T2["function:order_xycut_subset<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:196"]
  S2 -->|calls| T2
  S3["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T3["function:decode_order<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:107"]
  S3 -->|calls| T3
  S4["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T4["function:class_of<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:300"]
  S4 -->|calls| T4
  S5["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T5["function:union_box<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:533"]
  S5 -->|calls| T5
  S6["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T6["function:markdown_part<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:549"]
  S6 -->|calls| T6
  S7["function:jobs_ocr_recognize_rgba<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:134"]
  T7["function:json_boundary<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:240"]
  S7 -->|calls| T7
  S8["function:jobs_ocr_recognize_rgba<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:134"]
  T8["method:Gray::rgba<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:11"]
  S8 -->|calls| T8
  S9["function:jobs_ocr_recognize_rgba<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:134"]
  T9["function:string_argument<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:219"]
  S9 -->|calls| T9
  S10["function:jobs_ocr_recognize_rgba<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:134"]
  T10["function:parse_options<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:229"]
  S10 -->|calls| T10
  S11["function:jobs_ocr_recognize_file<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:170"]
  T11["function:json_boundary<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:240"]
  S11 -->|calls| T11
  S12["function:jobs_ocr_recognize_file<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:170"]
  T12["function:string_argument<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:219"]
  S12 -->|calls| T12
  S13["function:jobs_ocr_recognize_file<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:170"]
  T13["function:string_argument<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:219"]
  S13 -->|calls| T13
  S14["function:jobs_ocr_recognize_file<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:170"]
  T14["function:parse_options<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:229"]
  S14 -->|calls| T14
  S15["function:jobs_ocr_recognize_file<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:170"]
  T15["method:Gray::rgba<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:11"]
  S15 -->|calls| T15
  S16["function:parse_options<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:229"]
  T16["method:Options::default<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:60"]
  S16 -->|calls| T16
  S17["function:parse_options<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:229"]
  T17["function:string_argument<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:219"]
  S17 -->|calls| T17
  S18["function:parse_options<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:229"]
  T18["method:Options::default<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lib.rs:60"]
  S18 -->|calls| T18
  S19["method:NgramLM::load<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:36"]
  T19["function:scalar<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:506"]
  S19 -->|calls| T19
  S20["method:NgramLM::load<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:36"]
  T20["function:scalar<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:506"]
  S20 -->|calls| T20
  S21["method:NgramLM::load<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:36"]
  T21["function:scalar<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:506"]
  S21 -->|calls| T21
  S22["method:NgramLM::load<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:36"]
  T22["method:Npy::as_keys<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:458"]
  S22 -->|calls| T22
  S23["method:NgramLM::load<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:36"]
  T23["method:Npy::as_floats<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:476"]
  S23 -->|calls| T23
  S24["method:NgramLM::load<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:36"]
  T24["method:Npy::as_keys<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:458"]
  S24 -->|calls| T24
  S25["method:NgramLM::load<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:36"]
  T25["method:Npy::as_floats<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:476"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
