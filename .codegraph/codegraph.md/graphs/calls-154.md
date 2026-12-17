# `calls 符号关系 - 154`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["function:fixture<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:54"]
  T1["function:values_array<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:40"]
  S1 -->|calls| T1
  S2["function:fixture<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:54"]
  T2["function:key_array<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:32"]
  S2 -->|calls| T2
  S3["function:fixture<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:54"]
  T3["function:values_array<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:40"]
  S3 -->|calls| T3
  S4["function:npz_types_and_backoff_preserve_probabilities<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:108"]
  T4["method:NgramLM::logp_key<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:115"]
  S4 -->|calls| T4
  S5["function:npz_types_and_backoff_preserve_probabilities<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:108"]
  T5["method:NgramLM::logp_key<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:115"]
  S5 -->|calls| T5
  S6["function:npz_types_and_backoff_preserve_probabilities<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:108"]
  T6["method:NgramLM::logp_key<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:115"]
  S6 -->|calls| T6
  S7["function:npz_types_and_backoff_preserve_probabilities<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:108"]
  T7["method:NgramLM::logp_key<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:115"]
  S7 -->|calls| T7
  S8["function:seen_bigram_overrides_unigram_and_backoff<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:123"]
  T8["method:NgramLM::logp_key<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:115"]
  S8 -->|calls| T8
  S9["function:language_model_can_resolve_an_ambiguous_character<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:135"]
  T9["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  S9 -->|calls| T9
  S10["function:repeated_ctc_character_requires_a_blank_to_emit_twice<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:156"]
  T10["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  S10 -->|calls| T10
  S11["function:full_beam_agrees_with_exhaustive_ctc_alignment_sum<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:204"]
  T11["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  S11 -->|calls| T11
  S12["function:full_beam_agrees_with_exhaustive_ctc_alignment_sum<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:204"]
  T12["function:exhaustive_ctc<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:179"]
  S12 -->|calls| T12
  S13["function:invalid_tensors_and_archive_fail_without_panicking<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:240"]
  T13["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  S13 -->|calls| T13
  S14["function:invalid_tensors_and_archive_fail_without_panicking<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/lm_contract.rs:240"]
  T14["function:beam_search<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/lm.rs:206"]
  S14 -->|calls| T14
  S15["method:JobsCor::dynamic13<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:29"]
  T15["method:JobsCor::resolveUIColor<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:18"]
  S15 -->|calls| T15
  S16["method:JobsCor::dynamic15<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:41"]
  T16["method:JobsCor::resolveUIColor<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:18"]
  S16 -->|calls| T16
  S17["property:JobsCor::systemGray2<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:136"]
  T17["method:JobsCor::dynamic13<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:29"]
  S17 -->|calls| T17
  S18["property:JobsCor::systemGray3<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:140"]
  T18["method:JobsCor::dynamic13<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:29"]
  S18 -->|calls| T18
  S19["property:JobsCor::systemGray4<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:144"]
  T19["method:JobsCor::dynamic13<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:29"]
  S19 -->|calls| T19
  S20["property:JobsCor::systemGray5<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:148"]
  T20["method:JobsCor::dynamic13<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:29"]
  S20 -->|calls| T20
  S21["property:JobsCor::systemGray6<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:152"]
  T21["method:JobsCor::dynamic13<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:29"]
  S21 -->|calls| T21
  S22["property:JobsCor::link<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:173"]
  T22["method:JobsCor::dynamic13<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:29"]
  S22 -->|calls| T22
  S23["property:JobsCor::separator<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:181"]
  T23["method:JobsCor::dynamic13<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:29"]
  S23 -->|calls| T23
  S24["property:JobsCor::opaqueSeparator<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:186"]
  T24["method:JobsCor::dynamic13<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:29"]
  S24 -->|calls| T24
  S25["property:JobsCor::systemFill<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:217"]
  T25["method:JobsCor::dynamic13<br/>JobsByPods/JobsSwiftBaseDefines@Pods/JobsBaseCor.swift:29"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
