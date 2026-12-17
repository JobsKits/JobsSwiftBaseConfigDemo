# `calls 符号关系 - 148`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:NgramLM::logp_key<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:115"]
  T1["function:low_mask<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:154"]
  S1 -->|calls| T1
  S2["method:NgramLM::logp_key<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:115"]
  T2["function:low_mask<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:154"]
  S2 -->|calls| T2
  S3["method:NgramLM::logp_key<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:115"]
  T3["function:low_mask<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:154"]
  S3 -->|calls| T3
  S4["method:BeamState::score<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:184"]
  T4["function:log_add<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:163"]
  S4 -->|calls| T4
  S5["function:add<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:190"]
  T5["function:log_add<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:163"]
  S5 -->|calls| T5
  S6["function:add<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:190"]
  T6["function:log_add<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:163"]
  S6 -->|calls| T6
  S7["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  T7["function:low_mask<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:154"]
  S7 -->|calls| T7
  S8["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  T8["function:low_mask<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:154"]
  S8 -->|calls| T8
  S9["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  T9["function:log_add<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:163"]
  S9 -->|calls| T9
  S10["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  T10["function:log_add<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:163"]
  S10 -->|calls| T10
  S11["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  T11["function:add<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:190"]
  S11 -->|calls| T11
  S12["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  T12["function:add<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:190"]
  S12 -->|calls| T12
  S13["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  T13["method:NgramLM::max_logp<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:110"]
  S13 -->|calls| T13
  S14["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  T14["function:log_add<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:163"]
  S14 -->|calls| T14
  S15["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  T15["function:add<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:190"]
  S15 -->|calls| T15
  S16["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  T16["method:NgramLM::logp_key<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:115"]
  S16 -->|calls| T16
  S17["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  T17["function:add<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:190"]
  S17 -->|calls| T17
  S18["function:array<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:363"]
  T18["function:header_value<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:353"]
  S18 -->|calls| T18
  S19["function:array<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:363"]
  T19["function:header_value<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:353"]
  S19 -->|calls| T19
  S20["function:array<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:363"]
  T20["function:header_value<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:353"]
  S20 -->|calls| T20
  S21["method:Npy::as_keys<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:458"]
  T21["method:Npy::raw<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:446"]
  S21 -->|calls| T21
  S22["method:Npy::as_floats<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:476"]
  T22["method:Npy::raw<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:446"]
  S22 -->|calls| T22
  S23["method:Npy::as_floats<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:476"]
  T23["method:Npy::raw<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:446"]
  S23 -->|calls| T23
  S24["function:scalar<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:506"]
  T24["method:Npy::as_keys<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:458"]
  S24 -->|calls| T24
  S25["function:run<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/main.rs:18"]
  T25["function:dlopen<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/main.rs:8"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
