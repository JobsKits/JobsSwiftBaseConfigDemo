# `calls 符号关系 - 145`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:Ort::Custom::OrtLiteCustomStruct::OrtLiteCustomStruct<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:1005"]
  T1["method:Ort::Custom::OrtLiteCustomStruct::SetCompute<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:1029"]
  S1 -->|calls| T1
  S2["method:Ort::Custom::OrtLiteCustomStruct::OrtLiteCustomStruct<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:1005"]
  T2["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S2 -->|calls| T2
  S3["method:Ort::Custom::OrtLiteCustomStruct::OrtLiteCustomStruct<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:1005"]
  T3["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S3 -->|calls| T3
  S4["method:Ort::Custom::OrtLiteCustomStruct::OrtLiteCustomStruct<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:1005"]
  T4["method:Ort::Custom::OrtLiteCustomStruct::SetShapeInfer<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:1051"]
  S4 -->|calls| T4
  S5["method:Ort::Custom::OrtLiteCustomStruct::SetCompute<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:1029"]
  T5["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:641"]
  S5 -->|calls| T5
  S6["method:Ort::Custom::OrtLiteCustomStruct::SetCompute<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:1029"]
  T6["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:417"]
  S6 -->|calls| T6
  S7["method:Ort::Custom::OrtLiteCustomStruct::SetCompute<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:1040"]
  T7["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:641"]
  S7 -->|calls| T7
  S8["method:Ort::Custom::OrtLiteCustomStruct::SetCompute<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:1040"]
  T8["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:417"]
  S8 -->|calls| T8
  S9["method:Ort::Custom::OrtLiteCustomStruct::SetCompute<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:1040"]
  T9["method:Ort::detail::Base::release<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:725"]
  S9 -->|calls| T9
  S10["method:Ort::Custom::OrtLiteCustomStruct::SetShapeInfer<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:1051"]
  T10["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S10 -->|calls| T10
  S11["function:line_features<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:51"]
  T11["function:median<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:31"]
  S11 -->|calls| T11
  S12["function:line_features<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:51"]
  T12["function:digit<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:42"]
  S12 -->|calls| T12
  S13["function:top_down<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:147"]
  T13["function:median<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:31"]
  S13 -->|calls| T13
  S14["function:cut_groups<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:177"]
  T14["function:top_down<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:147"]
  S14 -->|calls| T14
  S15["function:cut_groups<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:177"]
  T15["function:best_cut<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:159"]
  S15 -->|calls| T15
  S16["function:cut_groups<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:177"]
  T16["function:best_cut<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:159"]
  S16 -->|calls| T16
  S17["function:cut_groups<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:177"]
  T17["function:order_xycut_subset<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:196"]
  S17 -->|calls| T17
  S18["function:cut_groups<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:177"]
  T18["function:top_down<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:147"]
  S18 -->|calls| T18
  S19["function:cut_groups<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:177"]
  T19["function:cut_groups<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:177"]
  S19 -->|calls| T19
  S20["function:cut_groups<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:177"]
  T20["function:cut_groups<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:177"]
  S20 -->|calls| T20
  S21["function:order_xycut_subset<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:196"]
  T21["function:cut_groups<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:177"]
  S21 -->|calls| T21
  S22["function:order_xycut<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:203"]
  T22["function:order_xycut_subset<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:196"]
  S22 -->|calls| T22
  S23["function:block_order<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:316"]
  T23["function:decode_order<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:107"]
  S23 -->|calls| T23
  S24["function:join_lines<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:339"]
  T24["function:is_cjk<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:335"]
  S24 -->|calls| T24
  S25["function:join_lines<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:339"]
  T25["function:is_cjk<br/>JobsByPods/JobsRustOCR@Pods/Source/JobsOCR/src/layout.rs:335"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
