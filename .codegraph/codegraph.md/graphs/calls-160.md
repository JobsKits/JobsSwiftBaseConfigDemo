# `calls 符号关系 - 160`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["class:JobsMarkdownCatalog<br/>JobsByPods/JobsSwiftMarkdown@Pods/Core/JobsMarkdownCatalog.swift:30"]
  T1["method:ASIntegerMap::mapForUpdateWithOldCount:deleted:inserted:<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Source/Details/ASIntegerMap.mm:53"]
  S1 -->|calls| T1
  S2["method:JobsMarkdownCatalog::bundled<br/>JobsByPods/JobsSwiftMarkdown@Pods/Core/JobsMarkdownCatalog.swift:68"]
  T2["method:ASPhotosFrameworkImageRequestTests::urlForExampleImageRequest<br/>JobsByPods/ManualBySwiftPods@Pods/Texture/Tests/ASPhotosFrameworkImageRequestTests.mm:37"]
  S2 -->|calls| T2
  S3["method:JobsMarkdownCatalog::document<br/>JobsByPods/JobsSwiftMarkdown@Pods/Core/JobsMarkdownCatalog.swift:77"]
  T3["method:JobsTaskExecutionSequence::first<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:119"]
  S3 -->|calls| T3
  S4["method:JobsMarkdownCatalog::document<br/>JobsByPods/JobsSwiftMarkdown@Pods/Core/JobsMarkdownCatalog.swift:86"]
  T4["method:JobsTaskExecutionSequence::first<br/>JobsByPods/JobsSwiftTaskCenter@Pods/JobsTaskExecutionSequence.swift:119"]
  S4 -->|calls| T4
  S5["function:installMathRules<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:52"]
  T5["function:escapeHTML<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:34"]
  S5 -->|calls| T5
  S6["function:installMathRules<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:52"]
  T6["function:escapeHTML<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:34"]
  S6 -->|calls| T6
  S7["function:createMarkdownIt<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:118"]
  T7["function:escapeHTML<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:34"]
  S7 -->|calls| T7
  S8["function:createMarkdownIt<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:118"]
  T8["function:escapeHTML<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:34"]
  S8 -->|calls| T8
  S9["function:createMarkdownIt<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:118"]
  T9["function:escapeHTML<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:34"]
  S9 -->|calls| T9
  S10["function:createMarkdownIt<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:118"]
  T10["function:installMathRules<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:52"]
  S10 -->|calls| T10
  S11["function:installHeadingAnchors<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:187"]
  T11["function:slugify<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:172"]
  S11 -->|calls| T11
  S12["function:prepareHTML<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:299"]
  T12["function:sanitizedHTML<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:154"]
  S12 -->|calls| T12
  S13["function:render<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:395"]
  T13["function:stripFrontMatter<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:43"]
  S13 -->|calls| T13
  S14["function:render<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:395"]
  T14["function:installOfflineCSP<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:335"]
  S14 -->|calls| T14
  S15["function:render<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:395"]
  T15["function:createMarkdownIt<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:118"]
  S15 -->|calls| T15
  S16["function:render<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:395"]
  T16["function:prepareHTML<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:299"]
  S16 -->|calls| T16
  S17["function:render<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:395"]
  T17["function:installHeadingAnchors<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:187"]
  S17 -->|calls| T17
  S18["function:render<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:395"]
  T18["function:installTableOfContents<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:197"]
  S18 -->|calls| T18
  S19["function:render<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:395"]
  T19["function:installTaskLists<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:225"]
  S19 -->|calls| T19
  S20["function:render<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:395"]
  T20["function:installCallouts<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:242"]
  S20 -->|calls| T20
  S21["function:render<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:395"]
  T21["function:installCodeBlocks<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:268"]
  S21 -->|calls| T21
  S22["function:render<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:395"]
  T22["function:installResourceDiagnostics<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:324"]
  S22 -->|calls| T22
  S23["function:render<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:395"]
  T23["function:renderMath<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:344"]
  S23 -->|calls| T23
  S24["function:render<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:395"]
  T24["function:installLinkHandling<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:377"]
  S24 -->|calls| T24
  S25["function:render<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:395"]
  T25["function:renderMermaid<br/>JobsByPods/JobsSwiftMarkdown@Pods/Resource/jobs-markdown.js:362"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
