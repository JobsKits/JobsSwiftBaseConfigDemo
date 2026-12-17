# `calls 符号关系 - 122`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:Ort::ModelMetadata::GetCustomMetadataMapKeysAllocated<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2014"]
  T1["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S1 -->|calls| T1
  S2["method:Ort::ModelMetadata::GetCustomMetadataMapKeysAllocated<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2014"]
  T2["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S2 -->|calls| T2
  S3["method:Ort::ModelMetadata::GetCustomMetadataMapKeysAllocated<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2014"]
  T3["type_alias:Ort::AllocatedStringPtr<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:805"]
  S3 -->|calls| T3
  S4["method:Ort::ModelMetadata::GetVersion<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2039"]
  T4["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S4 -->|calls| T4
  S5["method:Ort::ModelMetadata::GetVersion<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2039"]
  T5["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S5 -->|calls| T5
  S6["method:Ort::TensorTypeAndShapeInfo::TensorTypeAndShapeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2045"]
  T6["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S6 -->|calls| T6
  S7["method:Ort::TensorTypeAndShapeInfo::TensorTypeAndShapeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2045"]
  T7["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S7 -->|calls| T7
  S8["method:Ort::TensorTypeAndShapeInfo::TensorTypeAndShapeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2045"]
  T8["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S8 -->|calls| T8
  S9["method:Ort::TensorTypeAndShapeInfo::TensorTypeAndShapeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2045"]
  T9["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S9 -->|calls| T9
  S10["method:Ort::TensorTypeAndShapeInfo::TensorTypeAndShapeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2045"]
  T10["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S10 -->|calls| T10
  S11["method:Ort::TensorTypeAndShapeInfo::TensorTypeAndShapeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2045"]
  T11["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S11 -->|calls| T11
  S12["method:Ort::TensorTypeAndShapeInfo::TensorTypeAndShapeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2045"]
  T12["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S12 -->|calls| T12
  S13["method:Ort::TensorTypeAndShapeInfo::TensorTypeAndShapeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2045"]
  T13["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S13 -->|calls| T13
  S14["method:Ort::TypeInfo::CreateTensorInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2063"]
  T14["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S14 -->|calls| T14
  S15["method:Ort::TypeInfo::CreateTensorInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2063"]
  T15["function:Ort::GetModelEditorApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:215"]
  S15 -->|calls| T15
  S16["method:Ort::TypeInfo::CreateSparseTensorInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2070"]
  T16["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S16 -->|calls| T16
  S17["method:Ort::TypeInfo::CreateSparseTensorInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2070"]
  T17["function:Ort::GetModelEditorApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:215"]
  S17 -->|calls| T17
  S18["method:Ort::TypeInfo::CreateSequenceTypeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2077"]
  T18["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S18 -->|calls| T18
  S19["method:Ort::TypeInfo::CreateSequenceTypeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2077"]
  T19["function:Ort::GetModelEditorApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:215"]
  S19 -->|calls| T19
  S20["method:Ort::TypeInfo::CreateMapTypeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2084"]
  T20["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S20 -->|calls| T20
  S21["method:Ort::TypeInfo::CreateMapTypeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2084"]
  T21["function:Ort::GetModelEditorApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:215"]
  S21 -->|calls| T21
  S22["method:Ort::TypeInfo::CreateOptionalTypeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2091"]
  T22["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S22 -->|calls| T22
  S23["method:Ort::TypeInfo::CreateOptionalTypeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2091"]
  T23["function:Ort::GetModelEditorApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:215"]
  S23 -->|calls| T23
  S24["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetElementType<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2101"]
  T24["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S24 -->|calls| T24
  S25["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetElementType<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:2101"]
  T25["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:189"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
