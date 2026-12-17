# `calls 符号关系 - 016`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["function:Ort::detail::binding_utils::GetOutputNamesHelper<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:395"]
  T1["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:189"]
  S1 -->|calls| T1
  S2["function:Ort::detail::binding_utils::GetOutputValuesHelper<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:422"]
  T2["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S2 -->|calls| T2
  S3["function:Ort::detail::binding_utils::GetOutputValuesHelper<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:422"]
  T3["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:189"]
  S3 -->|calls| T3
  S4["method:Ort::IoBinding::IoBinding<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:444"]
  T4["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S4 -->|calls| T4
  S5["method:Ort::IoBinding::IoBinding<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:444"]
  T5["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:189"]
  S5 -->|calls| T5
  S6["method:Ort::ArenaCfg::ArenaCfg<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:448"]
  T6["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S6 -->|calls| T6
  S7["method:Ort::ArenaCfg::ArenaCfg<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:448"]
  T7["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:189"]
  S7 -->|calls| T7
  S8["method:Ort::ArenaCfg::ArenaCfg<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:452"]
  T8["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S8 -->|calls| T8
  S9["method:Ort::ArenaCfg::ArenaCfg<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:452"]
  T9["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:189"]
  S9 -->|calls| T9
  S10["method:Ort::ThreadingOptions::ThreadingOptions<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:464"]
  T10["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S10 -->|calls| T10
  S11["method:Ort::ThreadingOptions::ThreadingOptions<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:464"]
  T11["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:189"]
  S11 -->|calls| T11
  S12["method:Ort::ThreadingOptions::SetGlobalIntraOpNumThreads<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:468"]
  T12["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S12 -->|calls| T12
  S13["method:Ort::ThreadingOptions::SetGlobalIntraOpNumThreads<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:468"]
  T13["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:189"]
  S13 -->|calls| T13
  S14["method:Ort::ThreadingOptions::SetGlobalInterOpNumThreads<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:473"]
  T14["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S14 -->|calls| T14
  S15["method:Ort::ThreadingOptions::SetGlobalInterOpNumThreads<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:473"]
  T15["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:189"]
  S15 -->|calls| T15
  S16["method:Ort::ThreadingOptions::SetGlobalSpinControl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:478"]
  T16["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S16 -->|calls| T16
  S17["method:Ort::ThreadingOptions::SetGlobalSpinControl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:478"]
  T17["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:189"]
  S17 -->|calls| T17
  S18["method:Ort::ThreadingOptions::SetGlobalDenormalAsZero<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:483"]
  T18["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S18 -->|calls| T18
  S19["method:Ort::ThreadingOptions::SetGlobalDenormalAsZero<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:483"]
  T19["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:189"]
  S19 -->|calls| T19
  S20["method:Ort::ThreadingOptions::SetGlobalCustomCreateThreadFn<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:488"]
  T20["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S20 -->|calls| T20
  S21["method:Ort::ThreadingOptions::SetGlobalCustomCreateThreadFn<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:488"]
  T21["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:189"]
  S21 -->|calls| T21
  S22["method:Ort::ThreadingOptions::SetGlobalCustomThreadCreationOptions<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:493"]
  T22["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S22 -->|calls| T22
  S23["method:Ort::ThreadingOptions::SetGlobalCustomThreadCreationOptions<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:493"]
  T23["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:189"]
  S23 -->|calls| T23
  S24["method:Ort::ThreadingOptions::SetGlobalCustomJoinThreadFn<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:498"]
  T24["function:Ort::ThrowOnError<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:44"]
  S24 -->|calls| T24
  S25["method:Ort::ThreadingOptions::SetGlobalCustomJoinThreadFn<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:498"]
  T25["function:Ort::GetApi<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_api.h:189"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
