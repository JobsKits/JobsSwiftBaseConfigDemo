# `calls 符号关系 - 141`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:Ort::KernelDefBuilder::AddInputOutputMutableAlias<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:3847"]
  T1["function:Ort::GetEpApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:257"]
  S1 -->|calls| T1
  S2["method:Ort::KernelDefBuilder::AddInputOutputMutableAliases<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:3852"]
  T2["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S2 -->|calls| T2
  S3["method:Ort::KernelDefBuilder::AddInputOutputMutableAliases<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:3852"]
  T3["function:Ort::GetEpApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:257"]
  S3 -->|calls| T3
  S4["method:Ort::KernelDefBuilder::Build<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:3863"]
  T4["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S4 -->|calls| T4
  S5["method:Ort::KernelDefBuilder::Build<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:3863"]
  T5["function:Ort::GetEpApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:257"]
  S5 -->|calls| T5
  S6["method:Ort::KernelDefBuilder::Build<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:3863"]
  T6["method:Ort::KernelDef::KernelDef<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:3450"]
  S6 -->|calls| T6
  S7["method:Ort::KernelRegistry::KernelRegistry<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:3869"]
  T7["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S7 -->|calls| T7
  S8["method:Ort::KernelRegistry::KernelRegistry<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:3869"]
  T8["function:Ort::GetEpApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:257"]
  S8 -->|calls| T8
  S9["method:Ort::KernelRegistry::AddKernel<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:3876"]
  T9["function:Ort::GetEpApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:257"]
  S9 -->|calls| T9
  S10["method:Ort::detail::SharedPrePackedWeightCacheImpl::StoreWeightData<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:3883"]
  T10["function:Ort::GetEpApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:257"]
  S10 -->|calls| T10
  S11["function:Ort::GetEnvConfigEntries<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:3890"]
  T11["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:44"]
  S11 -->|calls| T11
  S12["function:Ort::GetEnvConfigEntries<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_inline.h:3890"]
  T12["function:Ort::GetEpApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_cxx_api.h:257"]
  S12 -->|calls| T12
  S13["method:onnxruntime_float16::Float16Impl::NegateImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:66"]
  T13["method:onnxruntime_float16::Float16Impl::IsNaN<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:99"]
  S13 -->|calls| T13
  S14["method:onnxruntime_float16::Float16Impl::IsNaN<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:99"]
  T14["method:onnxruntime_float16::Float16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:58"]
  S14 -->|calls| T14
  S15["method:onnxruntime_float16::Float16Impl::IsFinite<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:107"]
  T15["method:onnxruntime_float16::Float16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:58"]
  S15 -->|calls| T15
  S16["method:onnxruntime_float16::Float16Impl::IsInfinity<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:131"]
  T16["method:onnxruntime_float16::Float16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:58"]
  S16 -->|calls| T16
  S17["method:onnxruntime_float16::Float16Impl::IsNaNOrZero<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:139"]
  T17["method:onnxruntime_float16::Float16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:58"]
  S17 -->|calls| T17
  S18["method:onnxruntime_float16::Float16Impl::IsNormal<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:148"]
  T18["method:onnxruntime_float16::Float16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:58"]
  S18 -->|calls| T18
  S19["method:onnxruntime_float16::Float16Impl::IsSubnormal<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:159"]
  T19["method:onnxruntime_float16::Float16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:58"]
  S19 -->|calls| T19
  S20["method:onnxruntime_float16::Float16Impl::Abs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:170"]
  T20["method:onnxruntime_float16::Float16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:58"]
  S20 -->|calls| T20
  S21["method:onnxruntime_float16::Float16Impl::Negate<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:176"]
  T21["method:onnxruntime_float16::Float16Impl::NegateImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:66"]
  S21 -->|calls| T21
  S22["method:onnxruntime_float16::Float16Impl::operator==<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:190"]
  T22["method:onnxruntime_float16::Float16Impl::IsNaN<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:99"]
  S22 -->|calls| T22
  S23["method:onnxruntime_float16::Float16Impl::operator==<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:190"]
  T23["method:onnxruntime_float16::Float16Impl::IsNaN<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:99"]
  S23 -->|calls| T23
  S24["method:onnxruntime_float16::Float16Impl::operator<<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:200"]
  T24["method:onnxruntime_float16::Float16Impl::IsNaN<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:99"]
  S24 -->|calls| T24
  S25["method:onnxruntime_float16::Float16Impl::operator<<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:200"]
  T25["method:onnxruntime_float16::Float16Impl::IsNaN<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:99"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
