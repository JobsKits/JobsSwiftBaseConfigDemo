# `calls 符号关系 - 142`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:onnxruntime_float16::Float16Impl::operator<<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:200"]
  T1["method:onnxruntime_float16::Float16Impl::IsNegative<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:91"]
  S1 -->|calls| T1
  S2["method:onnxruntime_float16::Float16Impl::operator<<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:200"]
  T2["method:onnxruntime_float16::Float16Impl::IsNegative<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:91"]
  S2 -->|calls| T2
  S3["method:onnxruntime_float16::Float16Impl::operator<<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:200"]
  T3["method:onnxruntime_float16::Float16Impl::AreZero<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:186"]
  S3 -->|calls| T3
  S4["method:onnxruntime_float16::Float16Impl::ToFloatImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:295"]
  T4["method:onnxruntime_float16::Float16Impl::IsNegative<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:91"]
  S4 -->|calls| T4
  S5["method:onnxruntime_float16::BFloat16Impl::NegateImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:354"]
  T5["method:onnxruntime_float16::BFloat16Impl::IsNaN<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:388"]
  S5 -->|calls| T5
  S6["method:onnxruntime_float16::BFloat16Impl::IsNaN<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:388"]
  T6["method:onnxruntime_float16::BFloat16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:346"]
  S6 -->|calls| T6
  S7["method:onnxruntime_float16::BFloat16Impl::IsFinite<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:396"]
  T7["method:onnxruntime_float16::BFloat16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:346"]
  S7 -->|calls| T7
  S8["method:onnxruntime_float16::BFloat16Impl::IsInfinity<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:420"]
  T8["method:onnxruntime_float16::BFloat16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:346"]
  S8 -->|calls| T8
  S9["method:onnxruntime_float16::BFloat16Impl::IsNaNOrZero<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:428"]
  T9["method:onnxruntime_float16::BFloat16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:346"]
  S9 -->|calls| T9
  S10["method:onnxruntime_float16::BFloat16Impl::IsNormal<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:437"]
  T10["method:onnxruntime_float16::BFloat16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:346"]
  S10 -->|calls| T10
  S11["method:onnxruntime_float16::BFloat16Impl::IsSubnormal<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:448"]
  T11["method:onnxruntime_float16::BFloat16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:346"]
  S11 -->|calls| T11
  S12["method:onnxruntime_float16::BFloat16Impl::Abs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:459"]
  T12["method:onnxruntime_float16::BFloat16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:346"]
  S12 -->|calls| T12
  S13["method:onnxruntime_float16::BFloat16Impl::Negate<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:465"]
  T13["method:onnxruntime_float16::BFloat16Impl::NegateImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:354"]
  S13 -->|calls| T13
  S14["method:onnxruntime_float16::BFloat16Impl::ToFloatImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:516"]
  T14["method:onnxruntime_float16::BFloat16Impl::IsNaN<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_float16.h:388"]
  S14 -->|calls| T14
  S15["method:Ort::Custom::Tensor::Tensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:117"]
  T15["method:Ort::KernelContext::GetInputCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2634"]
  S15 -->|calls| T15
  S16["method:Ort::Custom::Tensor::Tensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:117"]
  T16["method:Ort::KernelContext::GetInput<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2646"]
  S16 -->|calls| T16
  S17["method:Ort::Custom::Tensor::Tensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:117"]
  T17["method:Ort::detail::ConstValueImpl::GetTensorTypeAndShapeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2299"]
  S17 -->|calls| T17
  S18["method:Ort::Custom::Tensor::Tensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:117"]
  T18["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetShape<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2148"]
  S18 -->|calls| T18
  S19["method:Ort::Custom::Tensor::Data<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:127"]
  T19["method:Ort::detail::ConstValueImpl::GetTensorRawData<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2285"]
  S19 -->|calls| T19
  S20["method:Ort::Custom::Tensor::Allocate<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:130"]
  T20["method:Ort::KernelContext::GetOutput<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2658"]
  S20 -->|calls| T20
  S21["method:Ort::Custom::Tensor::AsSpan<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:139"]
  T21["method:Ort::Custom::Span::Assign<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:102"]
  S21 -->|calls| T21
  S22["method:Ort::Custom::Tensor::AsSpan<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:139"]
  T22["method:Ort::Custom::Tensor::Data<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:127"]
  S22 -->|calls| T22
  S23["method:Ort::Custom::Tensor::AsScalar<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:147"]
  T23["method:Ort::Custom::Tensor::Data<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:127"]
  S23 -->|calls| T23
  S24["method:Ort::Custom::Tensor::DataRaw<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:154"]
  T24["method:Ort::Custom::Tensor::Data<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:127"]
  S24 -->|calls| T24
  S25["method:Ort::Custom::Tensor::SizeInBytes<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:158"]
  T25["method:Ort::Custom::TensorBase::NumberOfElement<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/macos-arm64_x86_64/Headers/onnxruntime_lite_custom_op.h:64"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
