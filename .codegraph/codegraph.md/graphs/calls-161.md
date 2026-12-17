# `calls 符号关系 - 161`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["function:renderJSON<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:439"]
  T1["function:enqueueRender<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:431"]
  S1 -->|calls| T1
  S2["function:renderBase64<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:452"]
  T2["function:renderJSON<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:439"]
  S2 -->|calls| T2
  S3["function:renderBase64<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:452"]
  T3["function:decodeBase64UTF8<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:443"]
  S3 -->|calls| T3
  S4["function:refreshAppearance<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:456"]
  T4["function:enqueueRender<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:431"]
  S4 -->|calls| T4
  S5["method:JobsMarkdownPackager::initialize<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:273"]
  T5["method:JobsMarkdownPackager::normalized_pathname<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:310"]
  S5 -->|calls| T5
  S6["method:JobsMarkdownPackager::initialize<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:273"]
  T6["method:JobsMarkdownPackager::normalized_pathname<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:310"]
  S6 -->|calls| T6
  S7["method:JobsMarkdownPackager::initialize<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:273"]
  T7["method:JobsMarkdownPackager::utf8_string<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:295"]
  S7 -->|calls| T7
  S8["method:JobsMarkdownPackager::run<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:284"]
  T8["method:JobsMarkdownPackager::validate_paths!<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:316"]
  S8 -->|calls| T8
  S9["method:JobsMarkdownPackager::run<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:284"]
  T9["method:JobsMarkdownPackager::prepare_output<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:325"]
  S9 -->|calls| T9
  S10["method:JobsMarkdownPackager::run<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:284"]
  T10["method:JobsMarkdownPackager::package_document<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:350"]
  S10 -->|calls| T10
  S11["method:JobsMarkdownPackager::run<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:284"]
  T11["method:JobsMarkdownPackager::write_manifest<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:466"]
  S11 -->|calls| T11
  S12["method:JobsMarkdownPackager::normalized_pathname<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:310"]
  T12["method:JobsMarkdownPackager::utf8_string<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:295"]
  S12 -->|calls| T12
  S13["method:JobsMarkdownPackager::markdown_paths<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:331"]
  T13["method:JobsMarkdownPackager::utf8_string<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:295"]
  S13 -->|calls| T13
  S14["method:JobsMarkdownPackager::markdown_paths<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:331"]
  T14["method:JobsMarkdownPackager::excluded?<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:341"]
  S14 -->|calls| T14
  S15["method:JobsMarkdownPackager::markdown_paths<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:331"]
  T15["method:JobsMarkdownPackager::relative_path<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:480"]
  S15 -->|calls| T15
  S16["method:JobsMarkdownPackager::markdown_paths<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:331"]
  T16["method:JobsMarkdownPackager::relative_path<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:480"]
  S16 -->|calls| T16
  S17["method:JobsMarkdownPackager::package_document<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:350"]
  T17["method:JobsMarkdownPackager::relative_path<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:480"]
  S17 -->|calls| T17
  S18["method:JobsMarkdownPackager::package_document<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:350"]
  T18["method:JobsMarkdownPackager::read_text<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:367"]
  S18 -->|calls| T18
  S19["method:JobsMarkdownPackager::package_document<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:350"]
  T19["method:JobsMarkdownPackager::copy_file<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:460"]
  S19 -->|calls| T19
  S20["method:JobsMarkdownPackager::package_document<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:350"]
  T20["method:JobsMarkdownPackager::document_title<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:372"]
  S20 -->|calls| T20
  S21["method:JobsMarkdownPackager::package_document<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:350"]
  T21["method:JobsMarkdownPackager::referenced_local_paths<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:401"]
  S21 -->|calls| T21
  S22["method:JobsMarkdownPackager::package_document<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:350"]
  T22["method:JobsMarkdownPackager::package_resource<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:445"]
  S22 -->|calls| T22
  S23["method:JobsMarkdownPackager::document_title<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:372"]
  T23["method:JobsMarkdownPackager::clean_title<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:390"]
  S23 -->|calls| T23
  S24["method:JobsMarkdownPackager::document_title<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:372"]
  T24["method:JobsMarkdownPackager::clean_title<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:390"]
  S24 -->|calls| T24
  S25["method:JobsMarkdownPackager::referenced_local_paths<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:401"]
  T25["method:JobsMarkdownPackager::resolve_local_reference<br/>JobsByPods/JobsSwiftMarkdown@Pods/Support/JobsMarkdownPackager.rb:412"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
