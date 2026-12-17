# `calls 符号关系 - 001`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

这张图只展示一个分片，避免所有关系塞进一张图导致看不清。

```mermaid
flowchart LR
  S1["function:scan<br/>.jobs-markdown-toc/MarkdownToc.mjs:25"]
  T1["function:linesOf<br/>.jobs-markdown-toc/MarkdownToc.mjs:17"]
  S1 -->|calls| T1
  S2["function:sourceForm<br/>.jobs-markdown-toc/MarkdownToc.mjs:110"]
  T2["function:scan<br/>.jobs-markdown-toc/MarkdownToc.mjs:25"]
  S2 -->|calls| T2
  S3["function:sourceForm<br/>.jobs-markdown-toc/MarkdownToc.mjs:110"]
  T3["function:applyEdits<br/>.jobs-markdown-toc/MarkdownToc.mjs:146"]
  S3 -->|calls| T3
  S4["function:stripLinks<br/>.jobs-markdown-toc/MarkdownToc.mjs:151"]
  T4["function:stripLinks<br/>.jobs-markdown-toc/MarkdownToc.mjs:151"]
  S4 -->|calls| T4
  S5["function:inlineText<br/>.jobs-markdown-toc/MarkdownToc.mjs:191"]
  T5["function:decodeEntities<br/>.jobs-markdown-toc/MarkdownToc.mjs:182"]
  S5 -->|calls| T5
  S6["function:inlineText<br/>.jobs-markdown-toc/MarkdownToc.mjs:191"]
  T6["function:stripLinks<br/>.jobs-markdown-toc/MarkdownToc.mjs:151"]
  S6 -->|calls| T6
  S7["function:inlineText<br/>.jobs-markdown-toc/MarkdownToc.mjs:191"]
  T7["function:inlineText::protect<br/>.jobs-markdown-toc/MarkdownToc.mjs:193"]
  S7 -->|calls| T7
  S8["function:inlineText<br/>.jobs-markdown-toc/MarkdownToc.mjs:191"]
  T8["function:inlineText::protect<br/>.jobs-markdown-toc/MarkdownToc.mjs:193"]
  S8 -->|calls| T8
  S9["function:headingEntries<br/>.jobs-markdown-toc/MarkdownToc.mjs:204"]
  T9["function:scan<br/>.jobs-markdown-toc/MarkdownToc.mjs:25"]
  S9 -->|calls| T9
  S10["function:headingEntries<br/>.jobs-markdown-toc/MarkdownToc.mjs:204"]
  T10["function:inlineText<br/>.jobs-markdown-toc/MarkdownToc.mjs:191"]
  S10 -->|calls| T10
  S11["function:headingEntries<br/>.jobs-markdown-toc/MarkdownToc.mjs:204"]
  T11["function:decodeEntities<br/>.jobs-markdown-toc/MarkdownToc.mjs:182"]
  S11 -->|calls| T11
  S12["function:headingEntries<br/>.jobs-markdown-toc/MarkdownToc.mjs:204"]
  T12["function:decodeEntities<br/>.jobs-markdown-toc/MarkdownToc.mjs:182"]
  S12 -->|calls| T12
  S13["function:headingEntries<br/>.jobs-markdown-toc/MarkdownToc.mjs:204"]
  T13["function:inlineText<br/>.jobs-markdown-toc/MarkdownToc.mjs:191"]
  S13 -->|calls| T13
  S14["function:smudgeMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:232"]
  T14["function:sourceForm<br/>.jobs-markdown-toc/MarkdownToc.mjs:110"]
  S14 -->|calls| T14
  S15["function:cleanMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:236"]
  T15["function:sourceForm<br/>.jobs-markdown-toc/MarkdownToc.mjs:110"]
  S15 -->|calls| T15
  S16["function:cleanMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:236"]
  T16["function:scan<br/>.jobs-markdown-toc/MarkdownToc.mjs:25"]
  S16 -->|calls| T16
  S17["function:cleanMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:236"]
  T17["function:headingEntries<br/>.jobs-markdown-toc/MarkdownToc.mjs:204"]
  S17 -->|calls| T17
  S18["function:cleanMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:236"]
  T18["function:applyEdits<br/>.jobs-markdown-toc/MarkdownToc.mjs:146"]
  S18 -->|calls| T18
  S19["function:inspectMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:259"]
  T19["function:scan<br/>.jobs-markdown-toc/MarkdownToc.mjs:25"]
  S19 -->|calls| T19
  S20["function:inspectMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:259"]
  T20["function:sourceForm<br/>.jobs-markdown-toc/MarkdownToc.mjs:110"]
  S20 -->|calls| T20
  S21["function:checkMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:264"]
  T21["function:scan<br/>.jobs-markdown-toc/MarkdownToc.mjs:25"]
  S21 -->|calls| T21
  S22["function:checkMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:264"]
  T22["function:cleanMarkdown<br/>.jobs-markdown-toc/MarkdownToc.mjs:236"]
  S22 -->|calls| T22
  S23["function:requireRepository<br/>.jobs-markdown-toc/MarkdownToc.mjs:328"]
  T23["function:git<br/>.jobs-markdown-toc/MarkdownToc.mjs:268"]
  S23 -->|calls| T23
  S24["function:replaceLocal<br/>.jobs-markdown-toc/MarkdownToc.mjs:344"]
  T24["function:git<br/>.jobs-markdown-toc/MarkdownToc.mjs:268"]
  S24 -->|calls| T24
  S25["function:expectedConfiguration<br/>.jobs-markdown-toc/MarkdownToc.mjs:354"]
  T25["function:shellQuote<br/>.jobs-markdown-toc/MarkdownToc.mjs:350"]
  S25 -->|calls| T25
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
