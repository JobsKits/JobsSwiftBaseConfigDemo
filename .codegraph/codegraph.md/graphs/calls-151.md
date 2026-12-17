# `calls 符号关系 - 151`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["function:finds_unexplained_prefix_and_a_better_candidate_covers_it<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:250"]
  T1["function:emissions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:239"]
  S1 -->|calls| T1
  S2["function:finds_unexplained_prefix_and_a_better_candidate_covers_it<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:250"]
  T2["function:missing_regions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:96"]
  S2 -->|calls| T2
  S3["function:finds_unexplained_prefix_and_a_better_candidate_covers_it<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:250"]
  T3["function:coverage<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:146"]
  S3 -->|calls| T3
  S4["function:finds_unexplained_prefix_and_a_better_candidate_covers_it<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:250"]
  T4["function:emissions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:239"]
  S4 -->|calls| T4
  S5["function:finds_unexplained_prefix_and_a_better_candidate_covers_it<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:250"]
  T5["function:coverage<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:146"]
  S5 -->|calls| T5
  S6["function:finds_unexplained_middle<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:265"]
  T6["function:band<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:224"]
  S6 -->|calls| T6
  S7["function:finds_unexplained_middle<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:265"]
  T7["function:missing_regions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:96"]
  S7 -->|calls| T7
  S8["function:finds_unexplained_middle<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:265"]
  T8["function:emissions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:239"]
  S8 -->|calls| T8
  S9["function:finds_unexplained_suffix<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:279"]
  T9["function:band<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:224"]
  S9 -->|calls| T9
  S10["function:finds_unexplained_suffix<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:279"]
  T10["function:missing_regions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:96"]
  S10 -->|calls| T10
  S11["function:finds_unexplained_suffix<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:279"]
  T11["function:emissions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:239"]
  S11 -->|calls| T11
  S12["function:complete_latin_like_emissions_do_not_trigger<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:287"]
  T12["function:band<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:224"]
  S12 -->|calls| T12
  S13["function:complete_latin_like_emissions_do_not_trigger<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:287"]
  T13["function:emissions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:239"]
  S13 -->|calls| T13
  S14["function:complete_latin_like_emissions_do_not_trigger<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:287"]
  T14["function:missing_regions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:96"]
  S14 -->|calls| T14
  S15["function:complete_latin_like_emissions_do_not_trigger<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:287"]
  T15["function:coverage<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:146"]
  S15 -->|calls| T15
  S16["function:ignores_isolated_noise_and_single_horizontal_rule<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:300"]
  T16["function:missing_regions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:96"]
  S16 -->|calls| T16
  S17["function:caps_regions_and_preserves_spatial_order<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:312"]
  T17["function:band<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:224"]
  S17 -->|calls| T17
  S18["function:caps_regions_and_preserves_spatial_order<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:312"]
  T18["function:missing_regions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:96"]
  S18 -->|calls| T18
  S19["function:probe_retains_context_height_and_zero_padding<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:320"]
  T19["function:band<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:224"]
  S19 -->|calls| T19
  S20["function:probe_retains_context_height_and_zero_padding<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:320"]
  T20["function:crop_probe<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:180"]
  S20 -->|calls| T20
  S21["function:malformed_shapes_and_nonfinite_values_are_safe<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:340"]
  T21["function:missing_regions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:96"]
  S21 -->|calls| T21
  S22["function:malformed_shapes_and_nonfinite_values_are_safe<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:340"]
  T22["function:missing_regions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:96"]
  S22 -->|calls| T22
  S23["function:malformed_shapes_and_nonfinite_values_are_safe<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:340"]
  T23["function:crop_probe<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:180"]
  S23 -->|calls| T23
  S24["function:malformed_shapes_and_nonfinite_values_are_safe<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:340"]
  T24["function:coverage<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:146"]
  S24 -->|calls| T24
  S25["function:malformed_shapes_and_nonfinite_values_are_safe<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:340"]
  T25["function:missing_regions<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:96"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
