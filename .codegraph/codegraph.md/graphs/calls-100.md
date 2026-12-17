# `calls 符号关系 - 100`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:659"]
  T1["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:641"]
  S1 -->|calls| T1
  S2["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:666"]
  T2["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:641"]
  S2 -->|calls| T2
  S3["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:673"]
  T3["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:641"]
  S3 -->|calls| T3
  S4["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:680"]
  T4["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:641"]
  S4 -->|calls| T4
  S5["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:687"]
  T5["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:641"]
  S5 -->|calls| T5
  S6["method:Ort::Custom::OrtLiteCustomFunc::OrtLiteCustomFunc<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:891"]
  T6["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:641"]
  S6 -->|calls| T6
  S7["method:Ort::Custom::OrtLiteCustomFunc::OrtLiteCustomFunc<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:891"]
  T7["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:417"]
  S7 -->|calls| T7
  S8["method:Ort::Custom::OrtLiteCustomFunc::OrtLiteCustomFunc<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:891"]
  T8["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S8 -->|calls| T8
  S9["method:Ort::Custom::OrtLiteCustomFunc::OrtLiteCustomFunc<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:891"]
  T9["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S9 -->|calls| T9
  S10["method:Ort::Custom::OrtLiteCustomFunc::OrtLiteCustomFunc<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:891"]
  T10["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_api.h:189"]
  S10 -->|calls| T10
  S11["method:Ort::Custom::OrtLiteCustomFunc::OrtLiteCustomFunc<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:931"]
  T11["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:641"]
  S11 -->|calls| T11
  S12["method:Ort::Custom::OrtLiteCustomFunc::OrtLiteCustomFunc<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:931"]
  T12["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:417"]
  S12 -->|calls| T12
  S13["method:Ort::Custom::OrtLiteCustomFunc::OrtLiteCustomFunc<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:931"]
  T13["method:Ort::detail::Base::release<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:725"]
  S13 -->|calls| T13
  S14["method:Ort::Custom::OrtLiteCustomFunc::OrtLiteCustomFunc<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:931"]
  T14["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S14 -->|calls| T14
  S15["method:Ort::Custom::OrtLiteCustomFunc::OrtLiteCustomFunc<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:931"]
  T15["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S15 -->|calls| T15
  S16["method:Ort::Custom::OrtLiteCustomFunc::OrtLiteCustomFunc<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:931"]
  T16["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_api.h:189"]
  S16 -->|calls| T16
  S17["method:Ort::Custom::OrtLiteCustomStruct::OrtLiteCustomStruct<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:1005"]
  T17["method:Ort::Custom::OrtLiteCustomStruct::SetCompute<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:1029"]
  S17 -->|calls| T17
  S18["method:Ort::Custom::OrtLiteCustomStruct::OrtLiteCustomStruct<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:1005"]
  T18["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S18 -->|calls| T18
  S19["method:Ort::Custom::OrtLiteCustomStruct::OrtLiteCustomStruct<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:1005"]
  T19["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S19 -->|calls| T19
  S20["method:Ort::Custom::OrtLiteCustomStruct::OrtLiteCustomStruct<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:1005"]
  T20["method:Ort::Custom::OrtLiteCustomStruct::SetShapeInfer<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:1051"]
  S20 -->|calls| T20
  S21["method:Ort::Custom::OrtLiteCustomStruct::SetCompute<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:1029"]
  T21["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:641"]
  S21 -->|calls| T21
  S22["method:Ort::Custom::OrtLiteCustomStruct::SetCompute<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:1029"]
  T22["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:417"]
  S22 -->|calls| T22
  S23["method:Ort::Custom::OrtLiteCustomStruct::SetCompute<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:1040"]
  T23["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:641"]
  S23 -->|calls| T23
  S24["method:Ort::Custom::OrtLiteCustomStruct::SetCompute<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:1040"]
  T24["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:417"]
  S24 -->|calls| T24
  S25["method:Ort::Custom::OrtLiteCustomStruct::SetCompute<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:1040"]
  T25["method:Ort::detail::Base::release<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:725"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
