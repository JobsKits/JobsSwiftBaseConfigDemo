# `calls 符号关系 - 055`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:Ort::Custom::TensorArray::TensorArray<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:314"]
  T1["method:Ort::KernelContext::GetInputCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2634"]
  S1 -->|calls| T1
  S2["method:Ort::Custom::TensorArray::TensorArray<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:314"]
  T2["method:Ort::KernelContext::GetInput<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2646"]
  S2 -->|calls| T2
  S3["method:Ort::Custom::TensorArray::TensorArray<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:314"]
  T3["method:Ort::detail::ConstValueImpl::GetTensorTypeAndShapeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2299"]
  S3 -->|calls| T3
  S4["method:Ort::Custom::TensorArray::TensorArray<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:314"]
  T4["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetElementType<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2101"]
  S4 -->|calls| T4
  S5["method:Ort::Custom::TensorArray::AllocateOutput<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:372"]
  T5["method:Ort::KernelContext::GetOrtKernelContext<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:2840"]
  S5 -->|calls| T5
  S6["method:Ort::Custom::TensorArray::AllocateOutput<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:372"]
  T6["method:Ort::Custom::Tensor::Allocate<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:130"]
  S6 -->|calls| T6
  S7["method:Ort::Custom::TensorArray::AllocateStringTensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:380"]
  T7["method:Ort::KernelContext::GetOrtKernelContext<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:2840"]
  S7 -->|calls| T7
  S8["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:423"]
  T8["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:417"]
  S8 -->|calls| T8
  S9["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:431"]
  T9["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:417"]
  S9 -->|calls| T9
  S10["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:440"]
  T10["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:417"]
  S10 -->|calls| T10
  S11["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:451"]
  T11["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:417"]
  S11 -->|calls| T11
  S12["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:460"]
  T12["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:417"]
  S12 -->|calls| T12
  S13["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:469"]
  T13["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:417"]
  S13 -->|calls| T13
  S14["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:478"]
  T14["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:417"]
  S14 -->|calls| T14
  S15["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:646"]
  T15["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:641"]
  S15 -->|calls| T15
  S16["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:652"]
  T16["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:641"]
  S16 -->|calls| T16
  S17["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:659"]
  T17["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:641"]
  S17 -->|calls| T17
  S18["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:666"]
  T18["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:641"]
  S18 -->|calls| T18
  S19["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:673"]
  T19["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:641"]
  S19 -->|calls| T19
  S20["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:680"]
  T20["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:641"]
  S20 -->|calls| T20
  S21["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:687"]
  T21["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:641"]
  S21 -->|calls| T21
  S22["method:Ort::Custom::OrtLiteCustomFunc::OrtLiteCustomFunc<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:891"]
  T22["method:Ort::Custom::OrtLiteCustomOp::ParseArgs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:641"]
  S22 -->|calls| T22
  S23["method:Ort::Custom::OrtLiteCustomFunc::OrtLiteCustomFunc<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:891"]
  T23["method:Ort::Custom::OrtLiteCustomOp::CreateTuple<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:417"]
  S23 -->|calls| T23
  S24["method:Ort::Custom::OrtLiteCustomFunc::OrtLiteCustomFunc<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:891"]
  T24["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S24 -->|calls| T24
  S25["method:Ort::Custom::OrtLiteCustomFunc::OrtLiteCustomFunc<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_lite_custom_op.h:891"]
  T25["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
