# `calls 符号关系 - 152`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["function:malformed_shapes_and_nonfinite_values_are_safe<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:340"]
  T1["function:coverage<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:146"]
  S1 -->|calls| T1
  S2["function:cjk_character_test_includes_extensions_kana_and_hangul<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:358"]
  T2["function:is_cjk<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:206"]
  S2 -->|calls| T2
  S3["function:cjk_character_test_includes_extensions_kana_and_hangul<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:358"]
  T3["function:is_cjk<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/routing.rs:206"]
  S3 -->|calls| T3
  S4["method:GenerateMixedScriptFixtures::main<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/Fixtures/MixedScript/GenerateMixedScriptFixtures.swift:78"]
  T4["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S4 -->|calls| T4
  S5["method:GenerateMixedScriptFixtures::render<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/Fixtures/MixedScript/GenerateMixedScriptFixtures.swift:151"]
  T5["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S5 -->|calls| T5
  S6["method:GenerateMixedScriptFixtures::render<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/Fixtures/MixedScript/GenerateMixedScriptFixtures.swift:151"]
  T6["method:ASCollectionView::sizeForElement:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/ASCollectionView.mm:679"]
  S6 -->|calls| T6
  S7["method:GenerateMixedScriptFixtures::render<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/Fixtures/MixedScript/GenerateMixedScriptFixtures.swift:151"]
  T7["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S7 -->|calls| T7
  S8["method:GenerateMixedScriptFixtures::render<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/Fixtures/MixedScript/GenerateMixedScriptFixtures.swift:151"]
  T8["method:ASHighlightOverlayLayer::drawInContext:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASHighlightOverlayLayer.mm:70"]
  S8 -->|calls| T8
  S9["method:GenerateMixedScriptFixtures::render<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/Fixtures/MixedScript/GenerateMixedScriptFixtures.swift:151"]
  T9["method:GenerateMixedScriptFixtures::inkBounds<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/Fixtures/MixedScript/GenerateMixedScriptFixtures.swift:237"]
  S9 -->|calls| T9
  S10["method:GenerateMixedScriptFixtures::render<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/Fixtures/MixedScript/GenerateMixedScriptFixtures.swift:151"]
  T10["method:_ASDisplayLayer::setBounds:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayLayer.mm:62"]
  S10 -->|calls| T10
  S11["method:GenerateMixedScriptFixtures::render<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/Fixtures/MixedScript/GenerateMixedScriptFixtures.swift:151"]
  T11["method:_ASDisplayLayer::setBounds:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayLayer.mm:62"]
  S11 -->|calls| T11
  S12["method:GenerateMixedScriptFixtures::render<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/Fixtures/MixedScript/GenerateMixedScriptFixtures.swift:151"]
  T12["method:_ASDisplayLayer::setBounds:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayLayer.mm:62"]
  S12 -->|calls| T12
  S13["method:GenerateMixedScriptFixtures::render<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/Fixtures/MixedScript/GenerateMixedScriptFixtures.swift:151"]
  T13["method:_ASDisplayLayer::setBounds:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/_ASDisplayLayer.mm:62"]
  S13 -->|calls| T13
  S14["method:GenerateMixedScriptFixtures::render<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/Fixtures/MixedScript/GenerateMixedScriptFixtures.swift:151"]
  T14["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S14 -->|calls| T14
  S15["method:GenerateMixedScriptFixtures::digest<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/Fixtures/MixedScript/GenerateMixedScriptFixtures.swift:264"]
  T15["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S15 -->|calls| T15
  S16["method:GenerateMixedScriptFixtures::failure<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/Fixtures/MixedScript/GenerateMixedScriptFixtures.swift:270"]
  T16["type_alias:NSError<br/>Unity/xcode_effectTest/Classes/Unity/UnityForwardDecls.h:34"]
  S16 -->|calls| T16
  S17["function:padded_rgba_rows_do_not_become_pixels<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/core_contract.rs:5"]
  T17["method:Gray::rgba<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:11"]
  S17 -->|calls| T17
  S18["function:invalid_buffers_are_rejected<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/core_contract.rs:17"]
  T18["method:Gray::rgba<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:11"]
  S18 -->|calls| T18
  S19["function:invalid_buffers_are_rejected<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/core_contract.rs:17"]
  T19["method:Gray::rgba<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:11"]
  S19 -->|calls| T19
  S20["function:invalid_buffers_are_rejected<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/core_contract.rs:17"]
  T20["method:Gray::rgba<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:11"]
  S20 -->|calls| T20
  S21["function:single_glyph_has_model_safe_padding<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/core_contract.rs:24"]
  T21["method:Gray::crop_line<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:176"]
  S21 -->|calls| T21
  S22["function:four_quarter_turns_preserve_pixels<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/core_contract.rs:55"]
  T22["method:Gray::rotate_quarters<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:103"]
  S22 -->|calls| T22
  S23["function:four_quarter_turns_preserve_pixels<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/core_contract.rs:55"]
  T23["method:Gray::rotate_quarters<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/pixels.rs:103"]
  S23 -->|calls| T23
  S24["function:paragraph_join_preserves_cjk_and_rejoins_hyphenated_words<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:16"]
  T24["function:join_lines<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:339"]
  S24 -->|calls| T24
  S25["function:paragraph_join_preserves_cjk_and_rejoins_hyphenated_words<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/tests/layout_contract.rs:16"]
  T25["function:join_lines<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:339"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
