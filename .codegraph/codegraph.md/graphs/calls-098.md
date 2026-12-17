# `calls 符号关系 - 098`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["method:onnxruntime_float16::BFloat16Impl::IsNormal<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_float16.h:437"]
  T1["method:onnxruntime_float16::BFloat16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_float16.h:346"]
  S1 -->|calls| T1
  S2["method:onnxruntime_float16::BFloat16Impl::IsSubnormal<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_float16.h:448"]
  T2["method:onnxruntime_float16::BFloat16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_float16.h:346"]
  S2 -->|calls| T2
  S3["method:onnxruntime_float16::BFloat16Impl::Abs<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_float16.h:459"]
  T3["method:onnxruntime_float16::BFloat16Impl::AbsImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_float16.h:346"]
  S3 -->|calls| T3
  S4["method:onnxruntime_float16::BFloat16Impl::Negate<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_float16.h:465"]
  T4["method:onnxruntime_float16::BFloat16Impl::NegateImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_float16.h:354"]
  S4 -->|calls| T4
  S5["method:onnxruntime_float16::BFloat16Impl::ToFloatImpl<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_float16.h:516"]
  T5["method:onnxruntime_float16::BFloat16Impl::IsNaN<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_float16.h:388"]
  S5 -->|calls| T5
  S6["method:Ort::Custom::Tensor::Tensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:117"]
  T6["method:Ort::KernelContext::GetInputCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2634"]
  S6 -->|calls| T6
  S7["method:Ort::Custom::Tensor::Tensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:117"]
  T7["method:Ort::KernelContext::GetInput<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2646"]
  S7 -->|calls| T7
  S8["method:Ort::Custom::Tensor::Tensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:117"]
  T8["method:Ort::detail::ConstValueImpl::GetTensorTypeAndShapeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2299"]
  S8 -->|calls| T8
  S9["method:Ort::Custom::Tensor::Tensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:117"]
  T9["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetShape<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2148"]
  S9 -->|calls| T9
  S10["method:Ort::Custom::Tensor::Data<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:127"]
  T10["method:Ort::detail::ConstValueImpl::GetTensorRawData<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2285"]
  S10 -->|calls| T10
  S11["method:Ort::Custom::Tensor::Allocate<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:130"]
  T11["method:Ort::KernelContext::GetOutput<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2658"]
  S11 -->|calls| T11
  S12["method:Ort::Custom::Tensor::AsSpan<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:139"]
  T12["method:Ort::Custom::Span::Assign<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:102"]
  S12 -->|calls| T12
  S13["method:Ort::Custom::Tensor::AsSpan<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:139"]
  T13["method:Ort::Custom::Tensor::Data<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:127"]
  S13 -->|calls| T13
  S14["method:Ort::Custom::Tensor::AsScalar<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:147"]
  T14["method:Ort::Custom::Tensor::Data<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:127"]
  S14 -->|calls| T14
  S15["method:Ort::Custom::Tensor::DataRaw<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:154"]
  T15["method:Ort::Custom::Tensor::Data<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:127"]
  S15 -->|calls| T15
  S16["method:Ort::Custom::Tensor::SizeInBytes<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:158"]
  T16["method:Ort::Custom::TensorBase::NumberOfElement<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:64"]
  S16 -->|calls| T16
  S17["method:Ort::Custom::<anonymous>::Tensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:173"]
  T17["method:Ort::KernelContext::GetInputCount<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2634"]
  S17 -->|calls| T17
  S18["method:Ort::Custom::<anonymous>::Tensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:173"]
  T18["method:Ort::KernelContext::GetInput<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2646"]
  S18 -->|calls| T18
  S19["method:Ort::Custom::<anonymous>::Tensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:173"]
  T19["method:Ort::detail::ConstValueImpl::GetTensorTypeAndShapeInfo<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2299"]
  S19 -->|calls| T19
  S20["method:Ort::Custom::<anonymous>::Tensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:173"]
  T20["method:Ort::detail::TensorTypeAndShapeInfoImpl::GetShape<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2148"]
  S20 -->|calls| T20
  S21["method:Ort::Custom::<anonymous>::Tensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:173"]
  T21["method:Ort::detail::ConstValueImpl::GetStringTensorDataLength<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2256"]
  S21 -->|calls| T21
  S22["method:Ort::Custom::<anonymous>::Tensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:173"]
  T22["method:Ort::Custom::TensorBase::NumberOfElement<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:64"]
  S22 -->|calls| T22
  S23["method:Ort::Custom::<anonymous>::Tensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:173"]
  T23["method:Ort::detail::ConstValueImpl::GetStringTensorContent<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2329"]
  S23 -->|calls| T23
  S24["method:Ort::Custom::<anonymous>::SetStringOutput<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:217"]
  T24["method:Ort::KernelContext::GetOutput<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2652"]
  S24 -->|calls| T24
  S25["method:Ort::Custom::<anonymous>::SetStringOutput<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64_x86_64-simulator/Headers/onnxruntime_lite_custom_op.h:217"]
  T25["method:Ort::detail::ValueImpl::FillStringTensor<br/>JobsByPods/JobsRustOCR@Pods/Frameworks/JobsOCRCore.xcframework/ios-arm64/Headers/onnxruntime_cxx_inline.h:2388"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
