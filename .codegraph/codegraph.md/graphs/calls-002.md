# `calls 符号关系 - 002`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["function:expectedConfiguration<br/>.jobs-markdown-toc/MarkdownToc.mjs:354"]
  T1["function:shellQuote<br/>.jobs-markdown-toc/MarkdownToc.mjs:350"]
  S1 -->|calls| T1
  S2["function:expectedConfiguration<br/>.jobs-markdown-toc/MarkdownToc.mjs:354"]
  T2["function:shellQuote<br/>.jobs-markdown-toc/MarkdownToc.mjs:350"]
  S2 -->|calls| T2
  S3["function:statePath<br/>.jobs-markdown-toc/MarkdownToc.mjs:360"]
  T3["function:git<br/>.jobs-markdown-toc/MarkdownToc.mjs:268"]
  S3 -->|calls| T3
  S4["function:sourceUpdates<br/>.jobs-markdown-toc/MarkdownToc.mjs:364"]
  T4["function:readDocument<br/>.jobs-markdown-toc/MarkdownToc.mjs:289"]
  S4 -->|calls| T4
  S5["function:sourceUpdates<br/>.jobs-markdown-toc/MarkdownToc.mjs:364"]
  T5["function:smudgeMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:232"]
  S5 -->|calls| T5
  S6["function:sourceUpdates<br/>.jobs-markdown-toc/MarkdownToc.mjs:364"]
  T6["function:checkMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:264"]
  S6 -->|calls| T6
  S7["function:sourceUpdates<br/>.jobs-markdown-toc/MarkdownToc.mjs:364"]
  T7["function:cleanMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:236"]
  S7 -->|calls| T7
  S8["function:refreshSourceStats<br/>.jobs-markdown-toc/MarkdownToc.mjs:373"]
  T8["function:git<br/>.jobs-markdown-toc/MarkdownToc.mjs:268"]
  S8 -->|calls| T8
  S9["function:refreshSourceStats<br/>.jobs-markdown-toc/MarkdownToc.mjs:373"]
  T9["function:git<br/>.jobs-markdown-toc/MarkdownToc.mjs:268"]
  S9 -->|calls| T9
  S10["function:refreshSourceStats<br/>.jobs-markdown-toc/MarkdownToc.mjs:373"]
  T10["function:git<br/>.jobs-markdown-toc/MarkdownToc.mjs:268"]
  S10 -->|calls| T10
  S11["function:refreshSourceStats<br/>.jobs-markdown-toc/MarkdownToc.mjs:373"]
  T11["function:git<br/>.jobs-markdown-toc/MarkdownToc.mjs:268"]
  S11 -->|calls| T11
  S12["function:refreshSourceStats<br/>.jobs-markdown-toc/MarkdownToc.mjs:373"]
  T12["function:readDocument<br/>.jobs-markdown-toc/MarkdownToc.mjs:289"]
  S12 -->|calls| T12
  S13["function:refreshSourceStats<br/>.jobs-markdown-toc/MarkdownToc.mjs:373"]
  T13["function:git<br/>.jobs-markdown-toc/MarkdownToc.mjs:268"]
  S13 -->|calls| T13
  S14["function:refreshSourceStats<br/>.jobs-markdown-toc/MarkdownToc.mjs:373"]
  T14["function:git<br/>.jobs-markdown-toc/MarkdownToc.mjs:268"]
  S14 -->|calls| T14
  S15["function:refreshSourceStats<br/>.jobs-markdown-toc/MarkdownToc.mjs:373"]
  T15["function:git<br/>.jobs-markdown-toc/MarkdownToc.mjs:268"]
  S15 -->|calls| T15
  S16["function:refreshSourceStats<br/>.jobs-markdown-toc/MarkdownToc.mjs:373"]
  T16["function:git<br/>.jobs-markdown-toc/MarkdownToc.mjs:268"]
  S16 -->|calls| T16
  S17["function:refreshSourceStats<br/>.jobs-markdown-toc/MarkdownToc.mjs:373"]
  T17["function:readDocument<br/>.jobs-markdown-toc/MarkdownToc.mjs:289"]
  S17 -->|calls| T17
  S18["function:restore<br/>.jobs-markdown-toc/MarkdownToc.mjs:432"]
  T18["function:requireRepository<br/>.jobs-markdown-toc/MarkdownToc.mjs:328"]
  S18 -->|calls| T18
  S19["function:restore<br/>.jobs-markdown-toc/MarkdownToc.mjs:432"]
  T19["function:sourceUpdates<br/>.jobs-markdown-toc/MarkdownToc.mjs:364"]
  S19 -->|calls| T19
  S20["function:restore<br/>.jobs-markdown-toc/MarkdownToc.mjs:432"]
  T20["function:managedFiles<br/>.jobs-markdown-toc/MarkdownToc.mjs:276"]
  S20 -->|calls| T20
  S21["function:restore<br/>.jobs-markdown-toc/MarkdownToc.mjs:432"]
  T21["function:replaceDocuments<br/>.jobs-markdown-toc/MarkdownToc.mjs:301"]
  S21 -->|calls| T21
  S22["function:restore<br/>.jobs-markdown-toc/MarkdownToc.mjs:432"]
  T22["function:refreshSourceStats<br/>.jobs-markdown-toc/MarkdownToc.mjs:373"]
  S22 -->|calls| T22
  S23["function:install<br/>.jobs-markdown-toc/MarkdownToc.mjs:442"]
  T23["function:requireRepository<br/>.jobs-markdown-toc/MarkdownToc.mjs:328"]
  S23 -->|calls| T23
  S24["function:install<br/>.jobs-markdown-toc/MarkdownToc.mjs:442"]
  T24["function:managedFiles<br/>.jobs-markdown-toc/MarkdownToc.mjs:276"]
  S24 -->|calls| T24
  S25["function:install<br/>.jobs-markdown-toc/MarkdownToc.mjs:442"]
  T25["function:git<br/>.jobs-markdown-toc/MarkdownToc.mjs:268"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
