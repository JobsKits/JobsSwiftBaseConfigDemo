# `calls 符号关系 - 003`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["function:install<br/>.jobs-markdown-toc/MarkdownToc.mjs:442"]
  T1["function:localValues<br/>.jobs-markdown-toc/MarkdownToc.mjs:337"]
  S1 -->|calls| T1
  S2["function:install<br/>.jobs-markdown-toc/MarkdownToc.mjs:442"]
  T2["function:statePath<br/>.jobs-markdown-toc/MarkdownToc.mjs:360"]
  S2 -->|calls| T2
  S3["function:install<br/>.jobs-markdown-toc/MarkdownToc.mjs:442"]
  T3["function:sourceUpdates<br/>.jobs-markdown-toc/MarkdownToc.mjs:364"]
  S3 -->|calls| T3
  S4["function:install<br/>.jobs-markdown-toc/MarkdownToc.mjs:442"]
  T4["function:expectedConfiguration<br/>.jobs-markdown-toc/MarkdownToc.mjs:354"]
  S4 -->|calls| T4
  S5["function:install<br/>.jobs-markdown-toc/MarkdownToc.mjs:442"]
  T5["function:replaceLocal<br/>.jobs-markdown-toc/MarkdownToc.mjs:344"]
  S5 -->|calls| T5
  S6["function:install<br/>.jobs-markdown-toc/MarkdownToc.mjs:442"]
  T6["function:replaceDocuments<br/>.jobs-markdown-toc/MarkdownToc.mjs:301"]
  S6 -->|calls| T6
  S7["function:install<br/>.jobs-markdown-toc/MarkdownToc.mjs:442"]
  T7["function:replaceLocal<br/>.jobs-markdown-toc/MarkdownToc.mjs:344"]
  S7 -->|calls| T7
  S8["function:install<br/>.jobs-markdown-toc/MarkdownToc.mjs:442"]
  T8["function:refreshSourceStats<br/>.jobs-markdown-toc/MarkdownToc.mjs:373"]
  S8 -->|calls| T8
  S9["function:uninstall<br/>.jobs-markdown-toc/MarkdownToc.mjs:477"]
  T9["function:requireRepository<br/>.jobs-markdown-toc/MarkdownToc.mjs:328"]
  S9 -->|calls| T9
  S10["function:uninstall<br/>.jobs-markdown-toc/MarkdownToc.mjs:477"]
  T10["function:statePath<br/>.jobs-markdown-toc/MarkdownToc.mjs:360"]
  S10 -->|calls| T10
  S11["function:uninstall<br/>.jobs-markdown-toc/MarkdownToc.mjs:477"]
  T11["function:localValues<br/>.jobs-markdown-toc/MarkdownToc.mjs:337"]
  S11 -->|calls| T11
  S12["function:uninstall<br/>.jobs-markdown-toc/MarkdownToc.mjs:477"]
  T12["function:managedFiles<br/>.jobs-markdown-toc/MarkdownToc.mjs:276"]
  S12 -->|calls| T12
  S13["function:uninstall<br/>.jobs-markdown-toc/MarkdownToc.mjs:477"]
  T13["function:readDocument<br/>.jobs-markdown-toc/MarkdownToc.mjs:289"]
  S13 -->|calls| T13
  S14["function:uninstall<br/>.jobs-markdown-toc/MarkdownToc.mjs:477"]
  T14["function:cleanMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:236"]
  S14 -->|calls| T14
  S15["function:uninstall<br/>.jobs-markdown-toc/MarkdownToc.mjs:477"]
  T15["function:replaceLocal<br/>.jobs-markdown-toc/MarkdownToc.mjs:344"]
  S15 -->|calls| T15
  S16["function:uninstall<br/>.jobs-markdown-toc/MarkdownToc.mjs:477"]
  T16["function:replaceDocuments<br/>.jobs-markdown-toc/MarkdownToc.mjs:301"]
  S16 -->|calls| T16
  S17["function:uninstall<br/>.jobs-markdown-toc/MarkdownToc.mjs:477"]
  T17["function:replaceLocal<br/>.jobs-markdown-toc/MarkdownToc.mjs:344"]
  S17 -->|calls| T17
  S18["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T18["function:cleanMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:236"]
  S18 -->|calls| T18
  S19["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T19["function:smudgeMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:232"]
  S19 -->|calls| T19
  S20["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T20["function:uninstall<br/>.jobs-markdown-toc/MarkdownToc.mjs:477"]
  S20 -->|calls| T20
  S21["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T21["function:requireRepository<br/>.jobs-markdown-toc/MarkdownToc.mjs:328"]
  S21 -->|calls| T21
  S22["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T22["function:managedFiles<br/>.jobs-markdown-toc/MarkdownToc.mjs:276"]
  S22 -->|calls| T22
  S23["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T23["function:checkMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:264"]
  S23 -->|calls| T23
  S24["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T24["function:git<br/>.jobs-markdown-toc/MarkdownToc.mjs:268"]
  S24 -->|calls| T24
  S25["function:main<br/>.jobs-markdown-toc/MarkdownToc.mjs:501"]
  T25["function:requireRepository<br/>.jobs-markdown-toc/MarkdownToc.mjs:328"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
