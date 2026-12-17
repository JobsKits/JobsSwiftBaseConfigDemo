# `calls 符号关系 - 073`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:Ort::detail::SessionOptionsImpl::RegisterCustomOpsUsingFunction<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1585"]
  T1["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:44"]
  S1 -->|calls| T1
  S2["method:Ort::detail::SessionOptionsImpl::RegisterCustomOpsUsingFunction<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1585"]
  T2["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_api.h:189"]
  S2 -->|calls| T2
  S3["method:Ort::detail::SessionOptionsImpl::AddFreeDimensionOverride<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1591"]
  T3["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:44"]
  S3 -->|calls| T3
  S4["method:Ort::detail::SessionOptionsImpl::AddFreeDimensionOverride<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1591"]
  T4["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_api.h:189"]
  S4 -->|calls| T4
  S5["method:Ort::detail::SessionOptionsImpl::AddFreeDimensionOverrideByName<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1597"]
  T5["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:44"]
  S5 -->|calls| T5
  S6["method:Ort::detail::SessionOptionsImpl::AddFreeDimensionOverrideByName<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1597"]
  T6["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_api.h:189"]
  S6 -->|calls| T6
  S7["method:Ort::detail::ConstSessionImpl::GetInputCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1604"]
  T7["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:44"]
  S7 -->|calls| T7
  S8["method:Ort::detail::ConstSessionImpl::GetInputCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1604"]
  T8["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_api.h:189"]
  S8 -->|calls| T8
  S9["method:Ort::detail::ConstSessionImpl::GetOutputCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1611"]
  T9["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:44"]
  S9 -->|calls| T9
  S10["method:Ort::detail::ConstSessionImpl::GetOutputCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1611"]
  T10["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_api.h:189"]
  S10 -->|calls| T10
  S11["method:Ort::detail::ConstSessionImpl::GetOverridableInitializerCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1618"]
  T11["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:44"]
  S11 -->|calls| T11
  S12["method:Ort::detail::ConstSessionImpl::GetOverridableInitializerCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1618"]
  T12["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_api.h:189"]
  S12 -->|calls| T12
  S13["method:Ort::detail::ConstSessionImpl::GetInputNames<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1625"]
  T13["method:Ort::detail::ConstSessionImpl::GetInputCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1604"]
  S13 -->|calls| T13
  S14["method:Ort::detail::ConstSessionImpl::GetInputNames<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1625"]
  T14["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:44"]
  S14 -->|calls| T14
  S15["method:Ort::detail::ConstSessionImpl::GetInputNames<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1625"]
  T15["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_api.h:189"]
  S15 -->|calls| T15
  S16["method:Ort::detail::ConstSessionImpl::GetInputNames<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1625"]
  T16["method:Ort::detail::AllocatorImpl::Free<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:236"]
  S16 -->|calls| T16
  S17["method:Ort::detail::ConstSessionImpl::GetOutputNames<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1643"]
  T17["method:Ort::detail::ConstSessionImpl::GetOutputCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1611"]
  S17 -->|calls| T17
  S18["method:Ort::detail::ConstSessionImpl::GetOutputNames<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1643"]
  T18["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:44"]
  S18 -->|calls| T18
  S19["method:Ort::detail::ConstSessionImpl::GetOutputNames<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1643"]
  T19["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_api.h:189"]
  S19 -->|calls| T19
  S20["method:Ort::detail::ConstSessionImpl::GetOutputNames<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1643"]
  T20["method:Ort::detail::AllocatorImpl::Free<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:236"]
  S20 -->|calls| T20
  S21["method:Ort::detail::ConstSessionImpl::GetOverridableInitializerNames<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1661"]
  T21["method:Ort::detail::ConstSessionImpl::GetOverridableInitializerCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1618"]
  S21 -->|calls| T21
  S22["method:Ort::detail::ConstSessionImpl::GetOverridableInitializerNames<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1661"]
  T22["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:44"]
  S22 -->|calls| T22
  S23["method:Ort::detail::ConstSessionImpl::GetOverridableInitializerNames<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1661"]
  T23["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_api.h:189"]
  S23 -->|calls| T23
  S24["method:Ort::detail::ConstSessionImpl::GetMemoryInfoForInputs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1678"]
  T24["method:Ort::detail::ConstSessionImpl::GetInputCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1604"]
  S24 -->|calls| T24
  S25["method:Ort::detail::ConstSessionImpl::GetMemoryInfoForInputs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:1678"]
  T25["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_cxx_inline.h:44"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
