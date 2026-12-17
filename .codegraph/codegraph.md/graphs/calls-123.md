# `calls 符号关系 - 123`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetElementCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2108"]
  T1["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S1 -->|calls| T1
  S2["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetElementCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2108"]
  T2["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S2 -->|calls| T2
  S3["method:Ort::detail::TensorTypeAndShapeInfoImpl::HasShape<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2115"]
  T3["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S3 -->|calls| T3
  S4["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetDimensionsCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2120"]
  T4["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S4 -->|calls| T4
  S5["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetDimensionsCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2120"]
  T5["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S5 -->|calls| T5
  S6["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetDimensions<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2127"]
  T6["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S6 -->|calls| T6
  S7["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetDimensions<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2127"]
  T7["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S7 -->|calls| T7
  S8["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetSymbolicDimensions<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2132"]
  T8["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S8 -->|calls| T8
  S9["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetSymbolicDimensions<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2132"]
  T9["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S9 -->|calls| T9
  S10["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetSymbolicDimensions<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2137"]
  T10["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetDimensionsCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2120"]
  S10 -->|calls| T10
  S11["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetSymbolicDimensions<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2137"]
  T11["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S11 -->|calls| T11
  S12["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetSymbolicDimensions<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2137"]
  T12["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S12 -->|calls| T12
  S13["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetShape<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2148"]
  T13["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetDimensionsCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2120"]
  S13 -->|calls| T13
  S14["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetShape<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2148"]
  T14["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S14 -->|calls| T14
  S15["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetShape<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2148"]
  T15["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S15 -->|calls| T15
  S16["method:Ort::detail::TypeInfoImpl::GetTensorTypeAndShapeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2155"]
  T16["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S16 -->|calls| T16
  S17["method:Ort::detail::TypeInfoImpl::GetTensorTypeAndShapeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2155"]
  T17["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S17 -->|calls| T17
  S18["method:Ort::detail::TypeInfoImpl::GetSequenceTypeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2162"]
  T18["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S18 -->|calls| T18
  S19["method:Ort::detail::TypeInfoImpl::GetSequenceTypeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2162"]
  T19["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S19 -->|calls| T19
  S20["method:Ort::detail::TypeInfoImpl::GetMapTypeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2169"]
  T20["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S20 -->|calls| T20
  S21["method:Ort::detail::TypeInfoImpl::GetMapTypeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2169"]
  T21["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S21 -->|calls| T21
  S22["method:Ort::detail::TypeInfoImpl::GetONNXType<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2176"]
  T22["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S22 -->|calls| T22
  S23["method:Ort::detail::TypeInfoImpl::GetONNXType<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2176"]
  T23["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S23 -->|calls| T23
  S24["method:Ort::detail::SequenceTypeInfoImpl::GetSequenceElementType<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2183"]
  T24["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S24 -->|calls| T24
  S25["method:Ort::detail::SequenceTypeInfoImpl::GetSequenceElementType<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2183"]
  T25["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
