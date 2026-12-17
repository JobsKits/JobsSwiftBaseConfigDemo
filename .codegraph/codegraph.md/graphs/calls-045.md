# `calls 符号关系 - 045`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:Ort::ShapeInferContext::GetAttrInt<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3202"]
  T1["method:Ort::Status::GetErrorCode<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:77"]
  S1 -->|calls| T1
  S2["method:Ort::ShapeInferContext::GetAttrInts<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3212"]
  T2["method:Ort::ShapeInferContext::GetAttrHdl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3262"]
  S2 -->|calls| T2
  S3["method:Ort::ShapeInferContext::GetAttrInts<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3212"]
  T3["method:Ort::detail::ConstOpAttrImpl::GetValueArray<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2821"]
  S3 -->|calls| T3
  S4["method:Ort::ShapeInferContext::GetAttrInts<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3212"]
  T4["method:Ort::Status::IsOK<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:81"]
  S4 -->|calls| T4
  S5["method:Ort::ShapeInferContext::GetAttrInts<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3212"]
  T5["method:Ort::Status::GetErrorMessage<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:72"]
  S5 -->|calls| T5
  S6["method:Ort::ShapeInferContext::GetAttrInts<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3212"]
  T6["method:Ort::Status::GetErrorCode<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:77"]
  S6 -->|calls| T6
  S7["method:Ort::ShapeInferContext::GetAttrFloat<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3222"]
  T7["method:Ort::ShapeInferContext::GetAttrHdl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3262"]
  S7 -->|calls| T7
  S8["method:Ort::ShapeInferContext::GetAttrFloat<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3222"]
  T8["method:Ort::detail::ConstOpAttrImpl::GetValue<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2815"]
  S8 -->|calls| T8
  S9["method:Ort::ShapeInferContext::GetAttrFloat<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3222"]
  T9["method:Ort::Status::IsOK<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:81"]
  S9 -->|calls| T9
  S10["method:Ort::ShapeInferContext::GetAttrFloat<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3222"]
  T10["method:Ort::Status::GetErrorMessage<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:72"]
  S10 -->|calls| T10
  S11["method:Ort::ShapeInferContext::GetAttrFloat<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3222"]
  T11["method:Ort::Status::GetErrorCode<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:77"]
  S11 -->|calls| T11
  S12["method:Ort::ShapeInferContext::GetAttrFloats<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3232"]
  T12["method:Ort::ShapeInferContext::GetAttrHdl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3262"]
  S12 -->|calls| T12
  S13["method:Ort::ShapeInferContext::GetAttrFloats<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3232"]
  T13["method:Ort::detail::ConstOpAttrImpl::GetValueArray<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2821"]
  S13 -->|calls| T13
  S14["method:Ort::ShapeInferContext::GetAttrFloats<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3232"]
  T14["method:Ort::Status::IsOK<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:81"]
  S14 -->|calls| T14
  S15["method:Ort::ShapeInferContext::GetAttrFloats<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3232"]
  T15["method:Ort::Status::GetErrorMessage<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:72"]
  S15 -->|calls| T15
  S16["method:Ort::ShapeInferContext::GetAttrFloats<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3232"]
  T16["method:Ort::Status::GetErrorCode<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:77"]
  S16 -->|calls| T16
  S17["method:Ort::ShapeInferContext::GetAttrString<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3242"]
  T17["method:Ort::ShapeInferContext::GetAttrHdl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3262"]
  S17 -->|calls| T17
  S18["method:Ort::ShapeInferContext::GetAttrString<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3242"]
  T18["method:Ort::detail::ConstOpAttrImpl::GetValue<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2815"]
  S18 -->|calls| T18
  S19["method:Ort::ShapeInferContext::GetAttrString<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3242"]
  T19["method:Ort::Status::IsOK<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:81"]
  S19 -->|calls| T19
  S20["method:Ort::ShapeInferContext::GetAttrString<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3242"]
  T20["method:Ort::Status::GetErrorMessage<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:72"]
  S20 -->|calls| T20
  S21["method:Ort::ShapeInferContext::GetAttrString<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3242"]
  T21["method:Ort::Status::GetErrorCode<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:77"]
  S21 -->|calls| T21
  S22["method:Ort::ShapeInferContext::GetAttrStrings<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3252"]
  T22["method:Ort::ShapeInferContext::GetAttrHdl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3262"]
  S22 -->|calls| T22
  S23["method:Ort::ShapeInferContext::GetAttrStrings<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3252"]
  T23["method:Ort::detail::ConstOpAttrImpl::GetValueArray<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2821"]
  S23 -->|calls| T23
  S24["method:Ort::ShapeInferContext::GetAttrStrings<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3252"]
  T24["method:Ort::Status::IsOK<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:81"]
  S24 -->|calls| T24
  S25["method:Ort::ShapeInferContext::GetAttrStrings<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:3252"]
  T25["method:Ort::Status::GetErrorMessage<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:72"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
