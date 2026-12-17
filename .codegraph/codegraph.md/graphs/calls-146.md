# `calls 符号关系 - 146`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["function:item_start<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:363"]
  T1["function:decimal<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:47"]
  S1 -->|calls| T1
  S2["function:table_rows<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:392"]
  T2["function:median<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:31"]
  S2 -->|calls| T2
  S3["function:table_html<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:415"]
  T3["function:table_rows<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:392"]
  S3 -->|calls| T3
  S4["function:table_html<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:415"]
  T4["function:union_box<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:533"]
  S4 -->|calls| T4
  S5["function:table_html<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:415"]
  T5["function:table_html<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:415"]
  S5 -->|calls| T5
  S6["function:table_html<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:415"]
  T6["function:median<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:31"]
  S6 -->|calls| T6
  S7["function:table_html<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:415"]
  T7["function:median<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:31"]
  S7 -->|calls| T7
  S8["function:table_html<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:415"]
  T8["function:median<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:31"]
  S8 -->|calls| T8
  S9["function:table_html<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:415"]
  T9["function:median<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:31"]
  S9 -->|calls| T9
  S10["function:table_html<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:415"]
  T10["function:escape<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:386"]
  S10 -->|calls| T10
  S11["function:markdown_part<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:549"]
  T11["function:join_lines<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:339"]
  S11 -->|calls| T11
  S12["function:markdown_part<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:549"]
  T12["function:table_html<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:415"]
  S12 -->|calls| T12
  S13["function:markdown_part<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:549"]
  T13["function:item_start<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:363"]
  S13 -->|calls| T13
  S14["function:markdown_part<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:549"]
  T14["function:join_lines<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:339"]
  S14 -->|calls| T14
  S15["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T15["function:order_xycut<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:203"]
  S15 -->|calls| T15
  S16["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T16["function:cut_groups<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:177"]
  S16 -->|calls| T16
  S17["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T17["function:median<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:31"]
  S17 -->|calls| T17
  S18["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T18["method:Model::order<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/runtime.rs:133"]
  S18 -->|calls| T18
  S19["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T19["function:line_features<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:51"]
  S19 -->|calls| T19
  S20["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T20["function:valid_output<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:586"]
  S20 -->|calls| T20
  S21["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T21["function:valid_output<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:586"]
  S21 -->|calls| T21
  S22["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T22["function:valid_output<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:586"]
  S22 -->|calls| T22
  S23["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T23["function:cluster<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:208"]
  S23 -->|calls| T23
  S24["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T24["function:block_order<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:316"]
  S24 -->|calls| T24
  S25["function:arrange<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:596"]
  T25["function:class_of<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:300"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
