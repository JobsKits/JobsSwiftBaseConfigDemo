# `calls 符号关系 - 153`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["function:paragraph_join_preserves_cjk_and_rejoins_hyphenated_words<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:16"]
  T1["function:join_lines<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:339"]
  S1 -->|calls| T1
  S2["function:pairwise_search_reads_confident_precedence<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:26"]
  T2["function:decode_order<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:107"]
  S2 -->|calls| T2
  S3["function:average_linkage_does_not_join_groups_using_one_spurious_pair<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:32"]
  T3["function:cluster<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:208"]
  S3 -->|calls| T3
  S4["function:xycut_finishes_a_column_before_the_next_column<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:38"]
  T4["function:order_xycut<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:203"]
  S4 -->|calls| T4
  S5["function:text_features_include_wide_characters_and_empty_line_band<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:49"]
  T5["function:line_features<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:51"]
  S5 -->|calls| T5
  S6["function:digit_features_follow_python_digit_instead_of_general_numeric<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:62"]
  T6["function:line_features<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:51"]
  S6 -->|calls| T6
  S7["function:geometric_tables_escape_html_and_keep_header_rows<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:69"]
  T7["function:table_html<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:415"]
  S7 -->|calls| T7
  S8["function:empty_and_invalid_pages_are_explicit<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:82"]
  T8["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  S8 -->|calls| T8
  S9["function:empty_and_invalid_pages_are_explicit<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:82"]
  T9["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  S9 -->|calls| T9
  S10["function:empty_and_invalid_pages_are_explicit<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:82"]
  T10["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  S10 -->|calls| T10
  S11["function:large_pages_keep_every_line_without_quadratic_model_input<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:90"]
  T11["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  S11 -->|calls| T11
  S12["function:upstream_python_reference_matches_features_order_and_clustering<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:108"]
  T12["function:line_features<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:51"]
  S12 -->|calls| T12
  S13["function:upstream_python_reference_matches_features_order_and_clustering<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:108"]
  T13["function:order_xycut<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:203"]
  S13 -->|calls| T13
  S14["function:upstream_python_reference_matches_features_order_and_clustering<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:108"]
  T14["function:decode_order<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:107"]
  S14 -->|calls| T14
  S15["function:upstream_python_reference_matches_features_order_and_clustering<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:108"]
  T15["function:cluster<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:208"]
  S15 -->|calls| T15
  S16["function:key_array<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:32"]
  T16["function:npy<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:18"]
  S16 -->|calls| T16
  S17["function:values_array<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:40"]
  T17["function:npy<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:18"]
  S17 -->|calls| T17
  S18["function:fixture<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:54"]
  T18["function:npy<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:18"]
  S18 -->|calls| T18
  S19["function:fixture<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:54"]
  T19["function:npy<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:18"]
  S19 -->|calls| T19
  S20["function:fixture<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:54"]
  T20["function:npy<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:18"]
  S20 -->|calls| T20
  S21["function:fixture<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:54"]
  T21["function:key_array<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:32"]
  S21 -->|calls| T21
  S22["function:fixture<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:54"]
  T22["function:values_array<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:40"]
  S22 -->|calls| T22
  S23["function:fixture<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:54"]
  T23["function:key_array<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:32"]
  S23 -->|calls| T23
  S24["function:fixture<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:54"]
  T24["function:values_array<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:40"]
  S24 -->|calls| T24
  S25["function:fixture<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:54"]
  T25["function:key_array<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:32"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
