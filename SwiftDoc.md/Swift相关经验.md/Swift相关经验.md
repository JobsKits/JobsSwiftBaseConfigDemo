# <u>[**Swift**](https://www.swift.org/)</u>相关经验

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [前言](#%E5%89%8D%E8%A8%80)
- [一、Swift语法精讲](#swift-guide)
  - [1.1、语法与声明](#%E8%AF%AD%E6%B3%95)
    - [1.1.1、关键字与符号速查](#%E5%85%B3%E9%94%AE%E5%AD%97)
    - [1.1.2、可选值：有值或无值](#%E5%8F%AF%E9%80%89%E5%80%BC)
    - [1.1.3、where：追加条件](#where)
    - [1.1.4、访问控制：限制使用范围（6）](#%E8%AE%BF%E9%97%AE%E6%8E%A7%E5%88%B6)
  - [1.2、类型：先选值还是引用](#%E7%B1%BB%E5%9E%8B)
    - [1.2.1、结构体、类与枚举](#%E5%80%BC%E4%B8%8E%E5%BC%95%E7%94%A8)
    - [1.2.2、元组：临时组合多个值](#%E5%85%83%E7%BB%84)
    - [1.2.3、static 与 final](#static-final)
    - [1.2.4、Any 与 AnyObject](#Any-AnyObject)
    - [1.2.5、Objective-C 互操作](#OC%E4%BA%92%E6%93%8D%E4%BD%9C)
  - [1.3、内存：区分语义、布局与生命周期](#%E5%86%85%E5%AD%98)
    - [1.3.1、内存区域与执行上下文](#%E5%86%85%E5%AD%98%E5%8C%BA%E5%9F%9F)
    - [1.3.2、字节对齐：起始地址满足倍数要求](#%E5%AD%97%E8%8A%82%E5%AF%B9%E9%BD%90)
    - [1.3.3、Copy-on-Write：共享到写入前](#COW)
    - [1.3.4、ARC：管理强引用，不自动打破环](#ARC)
  - [1.4、函数与闭包：把行为作为值传递](#%E9%97%AD%E5%8C%85)
    - [1.4.1、函数类型与闭包简写](#%E5%87%BD%E6%95%B0%E7%B1%BB%E5%9E%8B)
    - [1.4.2、尾随闭包：把末尾闭包放到括号外](#%E5%B0%BE%E9%9A%8F%E9%97%AD%E5%8C%85)
    - [1.4.3、逃逸与捕获](#%E9%80%83%E9%80%B8%E4%B8%8E%E6%8D%95%E8%8E%B7)
    - [1.4.4、@autoclosure：把表达式延后求值](#%E8%87%AA%E5%8A%A8%E9%97%AD%E5%8C%85)
    - [1.4.5、mutating 修改值类型自身，inout 修改调用方传入的变量](#mutating-inout)
  - [1.5、集合操作专题：从循环到 map、joined 与 reduce](#%E9%9B%86%E5%90%88)
    - [1.5.1、数组、集合与字符串](#%E6%95%B0%E7%BB%84)
    - [1.5.2、map：每一项都换成一个新值](#map)
    - [1.5.3、compactMap：只收转换成功的值](#compactMap)
    - [1.5.4、filter：按条件保留原值](#filter)
    - [1.5.5、split：把一段文字拆成多段](#split)
    - [1.5.6、joined：把现成的片段接起来](#joined)
    - [1.5.7、flatMap：每一项变成一组，再展开一层](#flatMap)
    - [1.5.8、reduce：把一串值算成一个结果](#reduce)
    - [1.5.9、reduce(into:)：边遍历边更新结果](#reduce-into)
    - [1.5.10、forEach：逐个执行动作](#forEach)
    - [1.5.11、组合处理：从多行文本到词频表](#%E9%9B%86%E5%90%88%E9%93%BE)
    - [1.5.12、lazy：需要结果时再计算](#lazy-sequence)
    - [1.5.13、同步序列：每次计算下一个值](#%E5%90%8C%E6%AD%A5%E5%BA%8F%E5%88%97)
  - [1.6、泛型与协议：表达类型关系](#%E6%B3%9B%E5%9E%8B)
    - [1.6.1、泛型：类型参数化](#%E7%B1%BB%E5%9E%8B%E5%8F%82%E6%95%B0%E5%8C%96)
    - [1.6.2、协议：能力清单](#%E5%8D%8F%E8%AE%AE)
    - [1.6.3、associatedtype：协议中的类型占位](#%E5%85%B3%E8%81%94%E7%B1%BB%E5%9E%8B)
    - [1.6.4、some、any 与泛型](#some-any)
    - [1.6.5、协议扩展、组合与条件遵循](#%E5%8D%8F%E8%AE%AE%E6%89%A9%E5%B1%95)
    - [1.6.6、代理与隔离边界](#%E4%BB%A3%E7%90%86%E5%8D%8F%E8%AE%AE)
  - [1.7、属性、初始化与扩展](#%E5%B1%9E%E6%80%A7%E4%B8%8E%E5%88%9D%E5%A7%8B%E5%8C%96)
    - [1.7.1、属性：存储、计算与观察](#%E5%B1%9E%E6%80%A7)
    - [1.7.2、属性包装器：复用属性读写逻辑](#%E5%B1%9E%E6%80%A7%E5%8C%85%E8%A3%85%E5%99%A8)
    - [1.7.3、初始化：建立可用实例](#%E5%88%9D%E5%A7%8B%E5%8C%96)
    - [1.7.4、extension：补能力，不补实例存储](#extension)
    - [1.7.5、单例：统一入口，另管状态安全](#%E5%8D%95%E4%BE%8B)
  - [1.8、异步与 Task：管理工作及生命周期](#Task)
    - [1.8.1、async 可挂起，await 标出等待位置](#async-await)
    - [1.8.2、Task：从同步入口启动异步流程](#Task%E7%94%9F%E5%91%BD%E5%91%A8%E6%9C%9F)
    - [1.8.3、结构化并发：子任务不离开作用域](#%E7%BB%93%E6%9E%84%E5%8C%96%E5%B9%B6%E5%8F%91)
    - [1.8.4、取消与超时：主动检查，明确退出](#%E5%8F%96%E6%B6%88)
    - [1.8.5、Continuation：把一次回调接成异步返回](#Continuation)
    - [1.8.6、旧并发 API 的迁移方向](#%E5%B9%B6%E5%8F%91%E8%BF%81%E7%A7%BB)
  - [1.9、Actor：隔离共享可变状态](#Actor)
    - [1.9.1、声明、访问与返回快照](#Actor%E5%85%A5%E9%97%A8)
    - [1.9.2、可重入：等待期间，共享状态仍可变化](#Actor%E9%87%8D%E5%85%A5)
    - [1.9.3、合并请求：先登记 Task，再等待结果](#Actor%E5%8E%BB%E9%87%8D)
    - [1.9.4、Sendable：跨隔离域传值的安全契约](#Sendable)
    - [1.9.5、nonisolated：不进入所属 Actor 的隔离](#nonisolated)
    - [1.9.6、@MainActor：统一 UI 状态的隔离归属](#MainActor)
    - [1.9.7、Actor、类与锁的选型](#Actor%E9%80%89%E5%9E%8B)
  - [1.10、事件流与 Combine 专题](#%E4%BA%8B%E4%BB%B6%E6%B5%81)
    - [1.10.1、AsyncStream：把多次事件变成异步序列](#AsyncStream)
    - [1.10.2、Combine 专题：从接收通知到处理连续输入](#Combine)
      - [1.10.2.1、下游一次要几个值](#Combine%E9%9C%80%E6%B1%82)
      - [1.10.2.2、事件与状态，先看晚来的订阅者能收到什么](#Combine%E4%BA%8B%E4%BB%B6%E6%BA%90)
      - [1.10.2.3、操作符与调度：按想得到的结果选](#Combine%E6%93%8D%E4%BD%9C%E7%AC%A6)
      - [1.10.2.4、搜索实战：旧结果晚到、请求失败、清空输入](#Combine%E6%90%9C%E7%B4%A2)
      - [1.10.2.5、@Published 与属性写入顺序](#Published)
    - [1.10.3、异步接口选型](#%E4%BA%8B%E4%BB%B6%E6%B5%81%E9%80%89%E5%9E%8B)
  - [1.11、@ 标记、可用性与编译边界](#%E5%B1%9E%E6%80%A7%E6%A0%87%E8%AE%B0)
    - [1.11.1、@ 标记分类与跳转表](#%E6%A0%87%E8%AE%B0%E5%88%86%E7%B1%BB)
    - [1.11.2、@available 声明要求，#available 选择运行路径](#%E5%8F%AF%E7%94%A8%E6%80%A7)
    - [1.11.3、@main 与可执行目标的入口](#main)
    - [1.11.4、内联：用函数体替代调用](#%E5%86%85%E8%81%94)
    - [1.11.5、编译诊断和未知分支](#%E6%A0%87%E8%AE%B0%E9%80%9F%E6%9F%A5)
    - [1.11.6、从选择子到函数调用约定](#attr-objc)
    - [1.11.7、界面文件中的连接与设计属性](#attr-ib)
    - [1.11.8、任务上下文、隔离和旧接口](#attr-async)
    - [1.11.9、宏、包装器与结果构建器](#attr-macro)
    - [1.11.10、动态成员与可调用实例](#attr-dynamic)
    - [1.11.11、发布库时的承诺](#attr-library)
  - [1.12、网络与 JSON：请求、校验、解码分开](#%E7%BD%91%E7%BB%9C%E8%AF%B7%E6%B1%82)
    - [1.12.1、URLSession：先检查 HTTP，再解码业务](#URLSession)
    - [1.12.2、POST、下载与上传](#%E4%B8%8A%E4%BC%A0%E4%B8%8B%E8%BD%BD)
    - [1.12.3、Codable：按模型编解码](#Codable)
    - [1.12.4、从传输到模型，怎样定位失败的位置](#%E7%BD%91%E7%BB%9C%E5%BA%93)
  - [1.13、基础设施：网络分层、数据结构与锁](#%E5%9F%BA%E7%A1%80%E8%AE%BE%E6%96%BD)
    - [1.13.1、网络分层（7）：定位故障所在范围](#%E7%BD%91%E7%BB%9C%E5%88%86%E5%B1%82)
    - [1.13.2、数据结构（13）：按访问方式选](#%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84)
    - [1.13.3、锁（6）：保护完整临界区](#%E9%94%81)
  - [1.14、计时：唤醒刷新，不充当时间真值](#%E8%AE%A1%E6%97%B6)
    - [1.14.1、四种原生计时机制](#%E8%AE%A1%E6%97%B6%E5%86%85%E6%A0%B8)
    - [1.14.2、低频刷新与异步等待](#%E8%AE%A1%E6%97%B6%E7%A4%BA%E4%BE%8B)
    - [1.14.3、列表复用与停止时机](#timer-lifecycle)
- [二、FAQ（面试）](#FAQ)
  - [2.1、泛型解决什么问题？](#FAQ-%E6%B3%9B%E5%9E%8B)
  - [2.2、协议有什么用？](#FAQ-%E5%8D%8F%E8%AE%AE)
  - [2.3、some、any 与泛型怎样区分？](#FAQ-some-any)
  - [2.4、associatedtype 和枚举关联值有什么区别？](#FAQ-%E5%85%B3%E8%81%94%E7%B1%BB%E5%9E%8B)
  - [2.5、协议扩展的方法会被具体实现替换吗？](#FAQ-%E5%8D%8F%E8%AE%AE%E6%B4%BE%E5%8F%91)
  - [2.6、结构体与类的核心区别是什么？](#FAQ-%E5%80%BC%E7%B1%BB%E5%9E%8B)
  - [2.7、结构体一定在栈上吗？size 与 stride 有什么区别？](#FAQ-%E5%86%85%E5%AD%98)
  - [2.8、COW 就是深拷贝和线程安全吗？](#FAQ-COW)
  - [2.9、闭包为什么会形成循环引用？](#FAQ-ARC)
  - [2.10、@escaping 表示异步吗？](#FAQ-%E9%97%AD%E5%8C%85)
  - [2.11、mutating 和 inout 的区别是什么？](#FAQ-mutating)
  - [2.12、map、compactMap、flatMap 怎样选？](#FAQ-map)
  - [2.13、joined 一定返回数组吗？](#FAQ-joined)
  - [2.14、指定、便捷和 required 初始化器怎样配合？](#FAQ-%E5%88%9D%E5%A7%8B%E5%8C%96)
  - [2.15、extension 能增加存储属性吗？](#FAQ-%E6%89%A9%E5%B1%95)
  - [2.16、所有 @ 标记都是属性包装器吗？](#FAQ-%E5%8C%85%E8%A3%85%E5%99%A8)
  - [2.17、static let 单例线程安全吗？](#FAQ-%E5%8D%95%E4%BE%8B)
  - [2.18、public 与 open 有什么区别？](#FAQ-%E8%AE%BF%E9%97%AE%E6%8E%A7%E5%88%B6)
  - [2.19、async、await、Task 都代表后台线程吗？](#FAQ-Task)
  - [2.20、Task 创建在另一个 Task 内，就是结构化子任务吗？](#FAQ-%E7%BB%93%E6%9E%84%E5%8C%96)
  - [2.21、cancel 会立即停止任务吗？](#FAQ-%E5%8F%96%E6%B6%88)
  - [2.22、Continuation 最重要的约束是什么？](#FAQ-Continuation)
  - [2.23、Actor 比普通 class 多解决了什么？](#FAQ-Actor)
  - [2.24、用了 Actor，为什么还可能超发名额？](#FAQ-%E9%87%8D%E5%85%A5)
  - [2.25、把 class 改成 actor，就不会重复请求了吗？](#FAQ-%E5%8E%BB%E9%87%8D)
  - [2.26、Sendable 加了锁吗？不写会怎样？](#FAQ-Sendable)
  - [2.27、nonisolated、MainActor、Sendable 各管什么？](#FAQ-%E9%9A%94%E7%A6%BB)
  - [2.28、Actor 方法没写 async，为什么外部还要 await？](#FAQ-Actor-await)
  - [2.29、Actor 能继承、保证 FIFO 或自动加速吗？](#FAQ-Actor%E8%BE%B9%E7%95%8C)
  - [2.30、Actor 与锁怎样选择？](#FAQ-%E9%94%81)
  - [2.31、AsyncStream 与 Continuation 怎样区分？](#FAQ-%E6%B5%81)
  - [2.32、Combine 的订阅为什么刚建立就没了？](#FAQ-Combine)
  - [2.33、subscribe(on:) 与 receive(on:) 有什么区别？](#FAQ-%E8%B0%83%E5%BA%A6)
  - [2.34、@Published 发出新值时，属性已经改了吗？](#FAQ-Published)
  - [2.35、Combine 搜索怎样避免旧结果覆盖新结果？](#FAQ-%E6%90%9C%E7%B4%A2%E6%B5%81)
  - [2.36、@available 与条件编译有什么区别？](#FAQ-%E5%8F%AF%E7%94%A8%E6%80%A7)
  - [2.37、@inlinable 会强制内联吗？](#FAQ-%E5%86%85%E8%81%94)
  - [2.38、URLSession 没报错，就代表 HTTP 成功吗？](#FAQ-%E7%BD%91%E7%BB%9C)
  - [2.39、模型有默认值，JSON 缺字段就一定能解码吗？](#FAQ-%E8%A7%A3%E7%A0%81)
  - [2.40、哪个 Timer 最精确，能在后台一直跑吗？](#FAQ-%E8%AE%A1%E6%97%B6)
  - [2.41、链表插删一定比数组快吗？](#FAQ-%E6%95%B0%E6%8D%AE%E7%BB%93%E6%9E%84)
  - [2.42、HTTP 一定基于 TCP 吗？](#FAQ-%E7%BD%91%E7%BB%9C%E5%88%86%E5%B1%82)
  - [2.43、圆角卡片滚动卡顿，一定是离屏渲染吗？](#faq-offscreen)
  - [2.44、内存管理交给 ARC，为什么还会 OOM？怎样定位？](#faq-oom)

</details>
<!-- jobs-toc:end -->

---

## <span id="前言">前言</span>

> 从 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 转到 <u>[**Swift**](https://www.swift.org/)</u>，先抓住三个问题。这个变量存的是值还是引用？这段闭包由谁持有？等待结果期间，谁还可以改动状态？

| 从熟悉的写法出发 | 先读 | 再看 |
| --- | --- | --- |
| 对空对象发消息 | [可选值与解包](#可选值) | [解码时区分缺字段和类型错误](#Codable) |
| Block 和代理 | [函数类型](#函数类型) · [逃逸与捕获](#逃逸与捕获) | [代理的弱引用](#代理协议) · [ARC](#ARC) |
| 遍历 NSArray 拼字符串 | [集合操作选用表](#集合) | [逐项转换](#map) · [拼接与展开](#joined) |
| 回调、串行队列和通知 | [并发迁移](#并发迁移) · [<font color=red><b>Actor</b></font>](#Actor入门) | [<font color=red><b>Combine</b></font> 专题](#Combine) · [搜索结果乱序](#Combine搜索) |
| 读到陌生的 @ 标记 | [按作用和位置查表](#标记分类) | [属性包装器](#属性包装器) · [主线程隔离](#MainActor) |
| 列表滑动不流畅或进程退出 | [离屏渲染](#faq-offscreen) · [内存管理与 OOM](#faq-oom) | [<font color=red>F</font><font color=green>A</font><font color=blue>Q</font>（面试）](#FAQ) |

示例采用 <u>[**Swift**](https://www.swift.org/)</u> 6 语言模式，未标注声明的默认隔离设为 <font color=red><b>nonisolated</b></font>。涉及 <code><font color=red><b>Task</b></font>.sleep(<font color=red><b>for</b></font>:)</code> 等接口的示例以 [**iOS**](https://developer.apple.com/ios/) 16 或更高版本为例。需要前文类型或函数的示例会标明出处。视图、状态和布局另见 [SwiftUI 相关经验](../../../JobsBaseConfig@JobsSwiftUIBaseConfigDemo/SwiftUI相关经验.md/SwiftUI相关经验.md)。

## 一、<span id="swift-guide"><u>[**Swift**](https://www.swift.org/)</u>语法精讲</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

### 1.1、<span id="语法">语法与声明</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

读函数声明时，先看名字和参数，再看返回类型。遇到 <font color=red><b>async</b></font> 或 <font color=red><b>throws</b></font>，再判断调用方要不要等待或处理错误。

#### 1.1.1、<span id="关键字">关键字与符号速查</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 写法 | 含义 |
| --- | --- |
| <code><font color=red><b>let</b></font></code> / <code><font color=red><b>var</b></font></code> | 不可重新赋值 / 可以重新赋值 |
| <code><font color=red><b>func</b></font></code> / <code><font color=red><b>return</b></font></code> | 定义函数 / 返回结果 |
| <code><font color=red><b>struct</b></font></code> / <code><font color=red><b>class</b></font></code> / <code><font color=red><b>enum</b></font></code> / <code><font color=red><b>actor</b></font></code> | 结构体 / 类 / 枚举 / 隔离状态的引用类型 |
| <code><font color=red><b>protocol</b></font></code> / <code><font color=red><b>extension</b></font></code> | 约定能力 / 补充能力 |
| <code><font color=red><b>self</b></font></code> / <code><font color=red><b>Self</b></font></code> | 当前实例 / 当前类型关系中的自身类型 |
| <code>T.<font color=red><b>Type</b></font></code> / <code>T.<font color=red><b>self</b></font></code> | 类型值的类型 / 把类型本身作为值传递 |
| <code><font color=red><b>_</b></font></code> | 忽略值，或省略外部参数标签 |
| `->` / <code><font color=red><b>in</b></font></code> | 返回类型 / 分隔闭包参数与闭包体 |
| `$0` / `$1` | 闭包的第一个 / 第二个参数，不限于单参数闭包 |
| `\(表达式)` | 字符串插值：把结果放进字符串 |
| `\.name` | KeyPath：描述从根值访问 `name` 的路径 |
| <code><font color=red><b>is</b></font></code> / <code><font color=red><b>as</b></font>?</code> / <code><font color=red><b>as</b></font>!</code> | 检查类型 / 尝试转换 / 强制转换，失败崩溃 |
| `==` / `===` | 比较相等 / 判断两个类引用是否指向同一实例 |
| <font color=red><b>if</b></font> / <font color=red><b>guard</b></font> / <font color=red><b>else</b></font> | 条件成立时执行分支，或在不满足条件时提前退出 |
| <font color=red><b>switch</b></font> / <font color=red><b>case</b></font> / <font color=red><b>default</b></font> | 匹配模式，处理其余情况 |
| <font color=red><b>for</b></font> / <font color=red><b>in</b></font> / <font color=red><b>while</b></font> / <font color=red><b>repeat</b></font> | 遍历元素、先判断再循环、先执行再判断 |
| <font color=red><b>break</b></font> / <font color=red><b>continue</b></font> / <font color=red><b>defer</b></font> | 提前退出、跳过本轮、离开作用域时执行清理 |
| <font color=red><b>do</b></font> / <font color=red><b>try</b></font> / <font color=red><b>throws</b></font> / <font color=red><b>throw</b></font> / <font color=red><b>catch</b></font> | 划定处理范围、调用可抛错函数、声明可抛错、抛出错误、捕获错误 |
| <font color=red><b>async</b></font> / <font color=red><b>await</b></font> | 声明可挂起的函数、标出可能挂起的位置 |
| <font color=red><b>import</b></font> / <font color=red><b>typealias</b></font> | 引入模块、为已有类型取别名 |
| <font color=red><b>true</b></font> / <font color=red><b>false</b></font> | 布尔值，分别表示条件成立或不成立 |
| <font color=red><b>super</b></font> / <font color=red><b>override</b></font> | 访问父类的实现、明确声明重写 |
| <font color=red><b>init</b></font> / <font color=red><b>deinit</b></font> | 初始化实例、在实例销毁前清理 |
| <font color=red><b>prefix</b></font> / <font color=red><b>infix</b></font> / <font color=red><b>postfix</b></font> | 运算符在操作数之前、之间或之后。中缀运算符的结合方向可指定为 <font color=red><b>left</b></font> 或 <font color=red><b>right</b></font> |

[官方词法说明](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/lexicalstructure/) 区分保留字与只在特定上下文有意义的词。`map` 是方法，<code><font color=red><b>Combine</b></font></code> 是框架，<code><font color=red><b>@Published</b></font></code> 是属性包装器。

#### 1.1.2、<span id="可选值">可选值：有值或无值</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`Int?` 是 `Optional<Int>` 的简写；本质是枚举，包含 <code>.<font color=red><b>some</b></font>(值)</code> 和 <code>.<font color=red><b>none</b></font></code>。<code><font color=red><b>nil</b></font></code> 表示无值，不等于 `0`、空字符串或 `NSNull`。

```swift
let input: String? = "42"
let number = input.flatMap(Int.init) // 有字符串才尝试转 Int；失败仍为 nil。
let displayed = number ?? 0         // nil 才使用默认值 0。

func printNumber(_ number: Int?) {
    guard let number else {
        return // 没值提前结束；后面得到非可选 Int。
    }
    print(number)
}

if let number {                     // 只在这个分支内使用解包后的值。
    print(number + 1)               // 43
}
```

可选链 `object?.method()` 在对象为空时跳过调用；强制解包 `value!` 要有可证明的不为空前提。外部输入、网络字段和用户数据使用安全解包。

[组合处理](#集合链) · [Codable](#Codable) · [flatMap](#flatMap)

#### 1.1.3、<span id="where"><font color=red><b>where</b></font>：追加条件</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

运行时用在循环或模式匹配；编译期用在泛型约束。两者不能混为一类检查。

```swift
for number in 1...6 where number.isMultiple(of: 2) {
    print(number) // 2、4、6；只执行满足条件的循环体。
}

let point = (2, -2)
switch point {
/// 两个坐标互为相反数
case let (x, y) where x == -y:
    print("位于 y = -x 上")
/// 其它坐标
default:
    break
}

func equal<T>(
    _ lhs: T,
    _ rhs: T
) -> Bool where T: Equatable {
    lhs == rhs // 编译器已知 T 支持相等比较。
}
```

[泛型](#类型参数化)

#### 1.1.4、<span id="访问控制">访问控制：限制使用范围</span>（6） <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 关键字 | 范围 |
| --- | --- |
| <code><font color=red><b>private</b></font></code> | 当前声明及同文件内该类型的扩展 |
| <code><font color=red><b>fileprivate</b></font></code> | 当前源文件 |
| <code><font color=red><b>internal</b></font></code> | 当前模块，**默认级别** |
| <code><font color=red><b>package</b></font></code> | 同一个 <u>[**Swift**](https://www.swift.org/)</u> Package 内的模块，需配置包身份 |
| <code><font color=red><b>public</b></font></code> | 模块外可使用；不开放模块外继承或重写 |
| <code><font color=red><b>open</b></font></code> | 类与类成员可在模块外继承或重写 |

<code><font color=red><b>private</b></font>(<font color=red><b>set</b></font>)</code> 限制 setter，不影响已声明的读取范围。访问控制不负责线程安全。<code><font color=red><b>open</b></font></code> 与 <code><font color=red><b>public</b></font></code> 的区别存在于模块边界，不取决于库以源码还是二进制交付。

[面试题 2.18 · 跨模块访问](#FAQ-访问控制)

### 1.2、<span id="类型">类型：先选值还是引用</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

#### 1.2.1、<span id="值与引用">结构体、类与枚举</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**值类型表达内容；引用类型表达共同持有的实例。** 选择语义，再测性能。

| 能力 | <code><font color=red><b>struct</b></font></code> | <code><font color=red><b>class</b></font></code> |
| --- | --- | --- |
| 赋值 | 得到独立的外层值 | 复制引用，仍指向同一实例 |
| 身份 | 不用 `===` 判断 | 用 `===` 判断 |
| 继承 | 不支持 | 单继承 |
| 修改自身 | 方法通常需 <code><font color=red><b>mutating</b></font></code> | 修改实例属性不需 <code><font color=red><b>mutating</b></font></code> |
| <code><font color=red><b>let</b></font></code> | 不能修改值的存储属性 | 引用不能换，实例中的可变属性仍可改 |
| 生命周期 | 普通可复制值没有 <code><font color=red><b>deinit</b></font></code> | 类可在 <code><font color=red><b>deinit</b></font></code> 清理资源 |
| 共通能力 | 属性、方法、下标、初始化、泛型、协议、扩展 | 同左 |

```swift
struct Profile {

    var name: String
}

var original = Profile(name: "小林")
var copied = original
copied.name = "New"
print(original.name) // 小林：修改副本不影响原值。

final class ProfileBox {

    var name = "小林"
}

let first = ProfileBox()
let second = first
second.name = "New"
print(first.name)       // New：两个引用指向同一对象。
print(first === second) // true
```

<code><font color=red><b>enum</b></font></code> 表达有限状态；关联值保存当前状态的数据，原始值用于固定编码。避免用多个布尔值表达互斥状态。

```swift
enum LoadState {
    case idle
    case loading
    case loaded([String]) // 关联值：这一次加载得到的数据。
    case failed(String)
}

enum HTTPMethod: String {
    case get = "GET"     // 原始值：case 的固定编码。
    case post = "POST"
}
```

模型、参数、快照优先使用结构体；需要身份、继承、共享生命周期时使用类；需要共享可变状态隔离时评估 [<font color=red><b>Actor</b></font>](#Actor)。非可复制类型 `~Copyable` 有单独的所有权与析构规则，不套用普通结构体的复制结论。

[面试题 2.6 · 值与引用](#FAQ-值类型) · [ARC](#ARC) · [Copy-on-Write](#COW)

#### 1.2.2、<span id="元组">元组：临时组合多个值</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
func measure(_ text: String) -> (count: Int, isEmpty: Bool) {
    (text.count, text.isEmpty)
}

let result = measure("Swift")
print(result.count)   // 5；命名字段比 result.0 更明确。
print(result.isEmpty) // false
```

一次性返回多个值使用元组；跨多处复用、需要方法或协议遵循时定义结构体。元组比较受元素能力与工具链支持约束；不能仅因两个元组形状相同就认定支持所有比较协议。

#### 1.2.3、<span id="static-final"><font color=red><b>static</b></font> 与 <font color=red><b>final</b></font></span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

<code><font color=red><b>static</b></font></code> 表示成员属于类型；<code><font color=red><b>final</b></font></code> 禁止类继承或类成员重写；类中可重写的类型方法使用 <code><font color=red><b>class</b></font> <font color=red><b>func</b></font></code>。

```swift
class Formatter {

    static let separator = ","        // 类型属性，不需要创建实例。
    class func title() -> String {
        "默认" // 允许子类 override。
    }
    final func version() -> Int {
        1 // 子类不能重写。
    }
}

final class CSVFormatter: Formatter {  // 禁止继续继承这个类。

    override class func title() -> String {
        "CSV"
    }
}
```

| 语言 | <code><font color=red><b>static</b></font></code> | <code><font color=red><b>final</b></font></code> |
| --- | --- | --- |
| <u>[**Swift**](https://www.swift.org/)</u> | 类型成员 | 禁止继承 / 重写 |
| Java | 类成员 | 禁止继承 / 重写，或限制变量再次赋值 |
| C / C++ | 静态存储期或内部链接；C++ 也有类静态成员 | C 没有；C++ 可限制派生 / 虚函数重写 |

这些声明不等于指定栈、堆或常量池位置。

#### 1.2.4、<span id="Any-AnyObject"><font color=red><b>Any</b></font> 与 <font color=red><b>AnyObject</b></font></span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

<code><font color=red><b>Any</b></font></code> 可保存任意类型的值；<code><font color=red><b>AnyObject</b></font></code> 限定类实例。两者都不承诺具体成员，需要已知能力时优先使用具体类型、泛型或协议。

```swift
import Foundation
/// Swift 的 Array 本质上是泛型：Array<Element>，正常情况下，一个数组只能放同一种 Element 类型
let values: [Any] = [42, "小林", (x: 1, y: 2)]
for value in values {
    if let number = value as? Int { // 转换成功才使用 Int 的能力。
        print(number + 1)
    }
}

let boxed: AnyObject = 42 as NSNumber // 桥接成对象，不是 Int 变成类。
let optional: Int? = nil
let stored: Any = optional as Any    // 明确保存 Optional，而非先解包。
```

所有类满足 <font color=red><b>AnyObject</b></font>；协议继承 <font color=red><b>AnyObject</b></font> 后可用于弱引用。值类型桥接或装箱后成为对象表示，不代表原类型能遵循类专属协议。

#### 1.2.5、<span id="OC互操作">[**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 互操作</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 中的结构体是 C 聚合值；不能像 <u>[**Swift**](https://www.swift.org/)</u> 结构体一样声明方法、泛型或协议遵循。`CGPoint` 等 C 结构体可被 <u>[**Swift**](https://www.swift.org/)</u> 导入；任意自定义 <u>[**Swift**](https://www.swift.org/)</u> 结构体不能直接变成 <code><font color=red><b>@objc</b></font></code> 对象。

需要公开复杂行为时使用 `NSObject` 包装类；需要共享简单二进制数据时使用明确的 C 接口。`NSValue` 是对象包装，不会赋予 C 结构体 <u>[**Swift**](https://www.swift.org/)</u> 的类型能力。

[从选择子到函数调用约定](#attr-objc)

### 1.3、<span id="内存">内存：区分语义、布局与生命周期</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[面试题 2.44 · 内存管理与 OOM](#faq-oom)

#### 1.3.1、<span id="内存区域">内存区域与执行上下文</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 区域 | 用途 |
| --- | --- |
| 代码区 | 可执行机器指令 |
| 数据区 / BSS | 静态存储；传统映像中分别承载已初始化数据与零初始化数据 |
| 栈 | 调用记录、局部数据等；随调用推进分配与回收 |
| 堆 | 动态分配、生命周期可能跨越当前调用的数据 |

**值类型不等于栈，引用类型也不能作为物理分配位置的绝对判断。** 编译器可优化、消除复制或装箱；结构体字段也能持有堆对象。不同平台的段布局和增长方向不作为业务依据。

**上下文＝继续执行所需的信息。** 同步调用可能涉及参数、局部状态、返回地址和寄存器；闭包捕获的数据可比原函数活得更久；异步任务在挂起后仍需保存恢复位置与局部状态。

#### 1.3.2、<span id="字节对齐">字节对齐：起始地址满足倍数要求</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

对齐值为 `4`，起始地址需满足 `4` 的倍数。编译器为此可能在成员之间或末尾填充字节。

```swift
struct Packet {

    let count: UInt32
    let flag: UInt8
}

print(MemoryLayout<Packet>.size)      // 常见结果 5：有效布局长度，包含内部填充。
print(MemoryLayout<Packet>.alignment) // 常见结果 4：起始地址的对齐要求。
print(MemoryLayout<Packet>.stride)    // 常见结果 8：连续存放时相邻起点的间距。
```

`size` 不含末尾为了下一个元素补齐的字节；`stride` 包含尾部补齐。以上数值只代表对应构建的结果。`MemoryLayout` 不递归统计字符串缓冲区或引用指向对象的总内存，普通 <u>[**Swift**](https://www.swift.org/)</u> 布局也不自动成为 C ABI 合同。

[面试题 2.7 · 布局与存储位置](#FAQ-内存)

#### 1.3.3、<span id="COW">Copy-on-Write：共享到写入前</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

标准库 `Array`、`Dictionary`、`String` 等值类型可共享底层存储；写入时若需要保持其他值不变，再分离存储。自定义结构体不会仅因使用了 <code><font color=red><b>struct</b></font></code> 就自动实现所有引用字段的深拷贝。

```swift
var source = [1, 2]
var copy = source       // 语义上独立，物理缓冲区暂时可能共享。
copy.append(3)          // 修改 copy，source 必须保持原内容。
print(source)           // [1, 2]

final class Item {

    var count = 0
}
let list = [Item()]
let copiedList = list
copiedList[0].count = 9  // 修改的是共享 Item 对象，不是替换数组元素。
print(list[0].count)    // 9；数组复制不等于元素对象深拷贝。
```

**COW** 不保护多个任务对同一个数组变量的并发写入。跨域传递仍按 [<font color=red><b>Sendable</b></font>](#Sendable) 与隔离规则处理。

[面试题 2.8 · 深拷贝与并发](#FAQ-COW) · [结构体、类与枚举](#值与引用)

#### 1.3.4、<span id="ARC">ARC：管理强引用，不自动打破环</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

强引用保留对象；<code><font color=red><b>weak</b></font></code> 不保留对象，对象释放后变成 <code><font color=red><b>nil</b></font></code>；<code><font color=red><b>unowned</b></font></code> 不保留对象，访问时要求对象仍存活，否则可能崩溃。

```swift
final class EventOwner {

    var onFinish: (() -> Void)?
    var count = 0

    func bind() {
        onFinish = { [weak self] in // owner 持有闭包，闭包弱持有 owner。
            self?.count += 1       // owner 已释放就跳过，避免强引用环。
        }
    }
}
```

根据持有关系选择捕获方式；没有环时不机械添加弱引用。<code><font color=red><b>guard</b></font> <font color=red><b>let</b></font> <font color=red><b>self</b></font></code> 会在后续使用范围内建立强引用，跨长时间等待时要评估持有时长。内存中的强引用环与数据结构中的环不是同一个问题。

[面试题 2.9 · 循环引用](#FAQ-ARC) · [面试题 2.44 · 内存管理与 OOM](#faq-oom) · [结构体、类与枚举](#值与引用) · [逃逸与捕获](#逃逸与捕获) · [<font color=red><b>Combine</b></font> 专题](#Combine)

### 1.4、<span id="闭包">函数与闭包：把行为作为值传递</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

#### 1.4.1、<span id="函数类型">函数类型与闭包简写</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**闭包＝可携带上下文的代码块。** 可以保存、传参或返回；和 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) Block 用途相近，不是标准 C 的普通函数指针。

```swift
func add(
    _ lhs: Int,
    _ rhs: Int
) -> Int {
    lhs + rhs
}

var operation: (Int, Int) -> Int = add // 两个 Int 输入，一个 Int 输出。
print(operation(2,
                3))                 // 5
operation = {
    $0 * $1 // 换成相同签名的闭包。
}
print(operation(2,
                3))                 // 6

let full: (Int) -> String = { (value: Int) -> String in
    return "值：\(value)"              // 完整声明，in 后是执行体。
}
let named: (Int) -> String = { value in
    "值：\(value)"
}
let short: (Int) -> String = {
    "值：\($0)"
}
```

类型能推断时省类型，单表达式可省 <code><font color=red><b>return</b></font></code>，匿名参数可用 `$0`、`$1`。多行闭包仍可使用匿名参数；复杂转换优先命名，避免多层 `$0` 难以辨认。

| [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) Block | <u>[**Swift**](https://www.swift.org/)</u> 函数类型 |
| --- | --- |
| `void (^)(void)` | `() -> Void` |
| `void (^)(NSString *)` | `(String) -> Void` |
| `int (^)(int, int)` | `(Int, Int) -> Int` |

[map](#map)

#### 1.4.2、<span id="尾随闭包">尾随闭包：把末尾闭包放到括号外</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
func transformAndSort<T>(
    _ input: [T],
    using transform: (T) -> String,
    sorter: (String, String) -> Bool
) -> [String] {
    input.map(transform).sorted(by: sorter)
}

let result = transformAndSort([2, 1]) { number in
    "编号\(number)" // 每个 Int 转为 String。
} sorter: { left, right in
    left < right // 比较规则必须一致，不能用 <=。
}
print(result)                 // ["编号1", "编号2"]

let doubled = [1, 2].map {
    $0 * 2 // 最后一个闭包参数的尾随写法。
}
```

多个尾随闭包中，第一个可省标签，后续闭包保留标签。可读性优先于省字符数量。

#### 1.4.3、<span id="逃逸与捕获">逃逸与捕获</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

<code><font color=red><b>@escaping</b></font></code> 表示闭包参数可能在函数返回后继续存在；不等于异步、后台执行或一定发生循环引用。普通非可选闭包参数默认非逃逸。

```swift
final class CallbackStore {

    private var callback: (() -> Void)?

    func save(_ callback: @escaping () -> Void) {
        self.callback = callback // 保存到属性，生命周期超出 save 调用。
    }

    func fire() {
        let action = callback
        callback = nil // 先清空，防止回调里再次触发同一动作。
        action?()
    }
}

func makeCounter() -> () -> Int {
    var count = 0
    return {
        count += 1 // 捕获并保留 count；工厂返回后仍可修改。
        return count
    }
}

let counter = makeCounter()
print(counter()) // 1
print(counter()) // 2
```

`[value]` 显式按捕获时的值建立绑定；捕获的值若是类引用，仍指向同一对象。<u>[**Swift**](https://www.swift.org/)</u> 修改捕获变量不需要 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 的 `__block`；[**OC**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) Block 修改外部局部标量时通常需要 `__block`。

[面试题 2.10 · 逃逸闭包](#FAQ-闭包) · [ARC](#ARC) · [返回 @ 分类表](#标记分类)

#### 1.4.4、<span id="自动闭包"><font color=red><b>@autoclosure</b></font>：把表达式延后求值</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
func log(
    _ enabled: Bool,
    message: @autoclosure () -> String
) {
    guard enabled else {
        return
    }
    print(message()) // 到这里才计算传入的表达式。
}

log(false,
    message: "结果：\(Array(1...3))") // 不生成 message 字符串。
```

用于短路、断言、轻量日志；不隐藏网络和磁盘副作用。<code><font color=red><b>@autoclosure</b></font></code> 与 <code><font color=red><b>@escaping</b></font></code> 是不同维度。

[返回 @ 分类表](#标记分类)

#### 1.4.5、<span id="mutating-inout"><font color=red><b>mutating</b></font> 修改值类型自身，<font color=red><b>inout</b></font> 修改调用方传入的变量</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
struct Counter {

    var value = 0

    mutating func increment() {
        value += 1 // 修改值类型自身，需要 mutating。
    }
}
// inout 允许函数/方法/闭包内部修改外部变量的值，并在函数返回时写回原变量。
func increment(_ value: inout Int) {
    value += 1     // 修改调用方交来的变量。
}

var counter = Counter()
counter.increment()            // let counter 不能调用此 mutating 方法。
increment(&counter.value)      // & 表示传入可修改的存储位置。
print(counter.value)           // 2
```

<code><font color=red><b>inout</b></font></code> 按“读入、修改、写回”理解；实现可优化为直接访问，不等于允许任意保存裸指针。访问期间要满足独占规则，不把同一变量重叠传给多个可修改参数，也不让逃逸闭包保留它。

[面试题 2.11 · 修改与独占访问](#FAQ-mutating)

### 1.5、<span id="集合">集合操作专题：从循环到 map、joined 与 reduce</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

读惯了 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 的数组遍历，可以先看循环里往结果数组加了什么。每次都加一个新值，用 `map`。满足条件才加原值，用 `filter`。每次追加一整组，用 `flatMap`。

| 遍历时想做的事 | 选用 | 示例结果 |
| --- | --- | --- |
| 先选容器，确认顺序和索引 | [数组、集合与字符串](#数组) | 去重后排序得到 `[1, 3]` |
| 每个数都算平方 | [`map`](#map) | `[1, 2, 3] → [1, 4, 9]` |
| 转整数，只收成功项 | [`compactMap`](#compactMap) | `["1", "x", "0"] → [1, 0]` |
| 保留大于 1 的原值 | [`filter`](#filter) | `[1, 2, 3] → [2, 3]` |
| 按分隔符拆成几段 | [`split`](#split) | `"甲,,乙" → ["甲", "乙"]` |
| 把现成的几段接起来 | [`joined`](#joined) | `["甲", "乙"] → "甲 / 乙"` |
| 每项先变成一组，再合成一列 | [`flatMap`](#flatMap) | `[[1, 2], [3]] → [10, 20, 30]` |
| 从初值逐步累加 | [`reduce`](#reduce) | `[1, 2, 3] → 6` |
| 边遍历边更新结果字典 | [`reduce(into:)`](#reduce-into) | `["甲", "甲"] → ["甲": 2]` |
| 每项执行一次动作 | [`forEach`](#forEach) | 逐行打印 |
| 把几种操作串起来 | [拆词、拼接与统计](#集合链) | 多行可选文本 → 单词表 → 词频 |
| 只计算需要的部分 | [<code><font color=red><b>lazy</b></font></code>](#lazy-sequence) | 只取前两个平方数 |
| 每次生成下一个值 | [同步序列](#同步序列) | 依次得到 0、2、4、6 |

#### 1.5.1、<span id="数组">数组、集合与字符串</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`Array` 有序且允许重复，`Set` 去重但不保证遍历顺序，`Dictionary` 按键取值。

```swift
let values: [Int?] = [1, nil, 3]  // 第二项缺值，仍占一个位置
let numbers = Array(1...3)        // [1, 2, 3]，把序列收集成数组
let unique = Set([3, 1, 3])       // 只剩两个不同的值
let ordered = unique.sorted()     // [1, 3]，显式指定升序

let text = "A👨‍👩‍👧‍👦"
print(text.count)                 // 2 个 Character，家庭表情算一个字符
print(text[text.startIndex])      // A，String 使用自己的索引
let characters = Array(text)      // [Character]，要取字节可用 Array(text.utf8)
```

`NSArray` 需要用 `NSNull` 等对象占位，`[Int?]` 可以直接保存 <code><font color=red><b>nil</b></font></code>。数组下标越界会崩溃，取首尾元素优先用 `first`、`last`，任意下标先检查 `indices.contains(index)`。

`ArraySlice` 保留原数组的索引，首项下标可能大于 0。小切片也可能持有整块原缓冲区，长期保存时可用 `Array(slice)` 单独收集。频繁出队时，反复调用数组的 `removeFirst()` 会不断搬移剩余元素。

[返回集合选用表](#集合)

#### 1.5.2、<span id="map">map：每一项都换成一个新值</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`map` 按原顺序逐项转换，每个输入恰好占一个输出位置。

```swift
let numbers = [1, 2, 3]
let squares = numbers.map { number in
    number * number              // 依次收到 1、2、3，分别交回 1、4、9
}
print(squares)                   // [1, 4, 9]，原数组仍是 [1, 2, 3]
```

把上面的闭包放回熟悉的循环，就能看出 `map` 代写了哪几行。

```swift
var squaresByLoop: [Int] = []
for number in [1, 2, 3] {
    squaresByLoop.append(number * number)
}
print(squaresByLoop)             // [1, 4, 9]
```

闭包拿到的是当前元素。省略形参名时，`$0` 就是这里的 `number`。返回值类型决定新数组的元素类型，例如把每个数转成文字会得到 `[String]`。

[返回集合选用表](#集合) · [闭包参数简写](#函数类型) · [用 map 变换事件](#Combine) · [面试题 2.12 · 三种转换怎样选](#FAQ-map)

#### 1.5.3、<span id="compactMap">compactMap：只收转换成功的值</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`compactMap` 逐项转换，跳过返回 <code><font color=red><b>nil</b></font></code> 的项，把其余结果解开一层再收集。

```swift
let inputs = ["1", "x", "0"]
let attempted = inputs.map(Int.init)          // [Int?]，三个位置依次是 1、nil、0
let successful = inputs.compactMap(Int.init)  // [Int]，只留下 [1, 0]
print(successful)                             // [1, 0]
```

<code>Int.<font color=red><b>init</b></font></code> 在这里是一个接收 `String`、返回 `Int?` 的函数，遇到 `"x"` 时返回 <code><font color=red><b>nil</b></font></code>。数字 0 和空字符串本身都是有效值。若把空字符串交给整数转换，转换结果才是 <code><font color=red><b>nil</b></font></code>。需要把错误提示对回原来的行号时，用 `map` 保留位置。

[返回集合选用表](#集合)

#### 1.5.4、<span id="filter">filter：按条件保留原值</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`filter` 对每一项做判断，只留下闭包返回 <code><font color=red><b>true</b></font></code> 的原元素。

```swift
let selected = [1, 2, 3].filter { number in
    number > 1                  // 返回 Bool，决定当前数是否留下
}
print(selected)                 // [2, 3]，元素仍是 Int
```

只要第一个符合条件的元素，用 <code>first(<font color=red><b>where</b></font>:)</code>，找不到会得到 <code><font color=red><b>nil</b></font></code>。只关心有没有匹配项，用 <code>contains(<font color=red><b>where</b></font>:)</code>。这两种查找都能在首次命中时结束。

[返回集合选用表](#集合)

#### 1.5.5、<span id="split">split：把一段文字拆成多段</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`split` 遇到分隔符就切开字符串，默认略过空片段。

```swift
let line = "甲,,乙"
let parts = line.split(separator: ",")  // [Substring]，中间的空片段被略过
print(parts)                            // ["甲", "乙"]

let fields = line.split(separator: ",",
                        omittingEmptySubsequences: false)
print(fields)                           // ["甲", "", "乙"]，保留空字段的位置
```

从 [**OC**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 的 `componentsSeparatedByString:` 迁移时，要特别留意连续分隔符。第二列为空仍需保留时，选第二种写法。

[返回集合选用表](#集合) · [把片段接回去](#joined)

#### 1.5.6、<span id="joined">joined：把现成的片段接起来</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

对字符串数组调用 `joined(separator:)`，会在相邻两项之间插入分隔符，拼成一个字符串。

```swift
let names = ["甲", "乙"]
let title = names.joined(separator: " / ")  // String，对应 OC 的 componentsJoinedByString:
print(title)                               // 甲 / 乙
let compact: String = names.joined()       // 甲乙，默认分隔符为空字符串
```

对二维整数数组调用 `joined()`，会按顺序跨过每一页的边界，得到可以直接遍历的扁平视图。

```swift
let pages = [[1, 2], [], [3]]
let flattened = pages.joined()    // 此时还没有创建新的 [Int]
for number in flattened {
    print(number)                 // 逐行输出 1、2、3，空页不产生元素
}
let saved = Array(flattened)      // 需要独立的 [Int] 时再收集
print(saved)                      // [1, 2, 3]
```

同名方法有多种重载。判断返回类型时，先看接收者的元素类型，再看分隔符和期望的结果类型。

[返回集合选用表](#集合) · [拆分与空字段](#split) · [先转换再展开](#flatMap) · [面试题 2.13 · 返回类型](#FAQ-joined) · [宏、包装器与结果构建器](#attr-macro)

#### 1.5.7、<span id="flatMap">flatMap：每一项变成一组，再展开一层</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

数组的 `flatMap` 先让闭包为每一项返回一组结果，再依次把各组里的元素放入同一个数组。

```swift
let pages = [[1, 2], [3]]
let expanded = pages.flatMap { page in
    page.map { number in
        number * 10               // 每个数都乘 10
    }                             // 第一页变成 [10, 20]，第二页变成 [30]
}
print(expanded)                   // [10, 20, 30]，类型为 [Int]
```

把外层 `flatMap` 换成 `map`，结果就会保留分页，得到 `[[10, 20], [30]]`。如果每页内容已经符合要求，只需把各页接起来，直接用 `joined()`。这两种展开操作每次只消掉一层。

同样写成 `flatMap`，可选值有值才进行转换，发布者则把每个事件转成新的发布者再合并输出。先看点号左边的类型。

[返回集合选用表](#集合) · [直接拼接](#joined) · [可选值的 flatMap](#可选值) · [事件流的 flatMap](#Combine操作符)

#### 1.5.8、<span id="reduce">reduce：把一串值算成一个结果</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`reduce` 从给定初值开始，每轮把上次结果和当前元素交给闭包，闭包返回下一轮的累计值。

```swift
let total = [1, 2, 3].reduce(0) { subtotal, number in
    subtotal + number             // 0 + 1 → 1，1 + 2 → 3，3 + 3 → 6
}
print(total)                      // 6，类型为 Int
```

空数组直接返回初值。求和常用 0，求积常用 1。结果也可以是字典，逐项修改同一个结果时可用下面的写法。

[返回集合选用表](#集合) · [原位累积](#reduce-into)

#### 1.5.9、<span id="reduce-into">reduce(into:)：边遍历边更新结果</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`reduce(into:)` 把可修改的累计值传进闭包，适合建字典、分组或计数。

```swift
let counts = ["甲", "甲"].reduce(into: [String: Int]()) { result, word in
    result[word,
           default: 0] += 1       // 首次遇到这个词，从 0 开始计数
}
print(counts)                     // ["甲": 2]
```

这里的 `result` 是 <code><font color=red><b>inout</b></font></code> 参数，直接改它即可。闭包返回 `Void`，整个调用返回填好的 `[String: Int]`。

[返回集合选用表](#集合) · [对照逐轮返回结果的 reduce](#reduce)

#### 1.5.10、<span id="forEach">forEach：逐个执行动作</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`forEach` 让每个元素执行一次动作，适合逐项打印等无需收集返回值的场景。

```swift
[1, 2, 3].forEach { number in
    if number == 2 {
        return                    // 只结束这一次闭包调用，接下来仍会处理 3
    }
    print(number)                 // 逐行输出 1、3
}
```

需要用 <code><font color=red><b>break</b></font></code> 提前结束整次遍历，或用 <code><font color=red><b>continue</b></font></code> 跳过本轮后续语句时，使用 <code><font color=red><b>for</b></font></code> 循环。

[返回集合选用表](#集合)

#### 1.5.11、<span id="集合链">组合处理：从多行文本到词频表</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

先剔除缺失的行，再把每一行拆成词，最后用同一份单词表拼接摘要、统计出现次数。

```swift
let inputs: [String?] = ["hello world", nil, "swift is fun", "", "  ", "hello"]
let words = inputs.compactMap { line in
    line                          // 每项是 String?，原样交回给 compactMap
}                                 // [String]，只去 nil，空行仍在
    .flatMap { text in
        text.split(separator: " ") // 每行得到 [Substring]，空行或全空格行得到 []
    }                              // 展开一层，所有词合在同一个 [Substring] 中
    .map(String.init)              // [String]，长期保存时避免切片持有整行文本

let summary = words.joined(separator: ", ")
print(summary)                     // hello, world, swift, is, fun, hello

let counts = words.reduce(into: [String: Int]()) { result, word in
    result[word,
           default: 0] += 1
}
print(counts["hello"] ?? 0)        // 2
```

[返回集合选用表](#集合) · [可选值](#可选值)

#### 1.5.12、<span id="lazy-sequence"><font color=red><b>lazy</b></font>：需要结果时再计算</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

<code>.<font color=red><b>lazy</b></font></code> 可以把后续的 `map`、`filter` 等操作推迟到取元素时执行。

```swift
let squares = (1...100).lazy
    .map { number in
        number * number
    }
let firstTwo = Array(squares.prefix(2))  // 只收集前两个结果
print(firstTwo)                          // [1, 4]
```

惰性序列不会自动缓存每轮计算。重复遍历可能重复执行闭包，结果要多次复用时可以先收集成数组。性能收益取决于实际需要的元素数量和计算成本。

[返回集合选用表](#集合)

#### 1.5.13、<span id="同步序列">同步序列：每次计算下一个值</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`sequence(state:next:)` 保存一份状态，每次取值时计算下一个元素，直到闭包返回 <code><font color=red><b>nil</b></font></code>。

```swift
let evens = sequence(state: 0) { current -> Int? in
    guard current <= 6 else {
        return nil                 // 没有下一个元素，遍历结束
    }
    defer {
        current += 2               // 返回当前值前，推进下一轮的状态
    }
    return current
}
print(Array(evens))                // [0, 2, 4, 6]
```

自定义序列时，由 [**Sequence**](https://developer.apple.com/documentation/swift/sequence) 提供迭代器，迭代器按 `IteratorProtocol` 的约定用 `next()` 逐项产出元素。只知道一个类型遵循 `Sequence` 时，不能假设每次遍历都能从头重来，`Collection` 才提供可重复遍历的保证。

<u>[**Swift**](https://www.swift.org/)</u> 普通函数没有 [**Dart**](https://dart.dev) 的 `sync*`、<code><font color=red><b>async</b></font>*</code> 生成器语法。<code><font color=red><b>Task</b></font>.<font color=red><b>yield</b></font>()</code> 允许其他任务获得执行机会，<code>AsyncStream.Continuation.<font color=red><b>yield</b></font>(<font color=red><b>_</b></font>:)</code> 发送事件，底层协程访问器的 <code><font color=red><b>yield</b></font></code> 则交出访问权。

[返回集合选用表](#集合) · [异步序列与事件发送](#AsyncStream)

### 1.6、<span id="泛型">泛型与协议：表达类型关系</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

#### 1.6.1、<span id="类型参数化">泛型：类型参数化</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

把具体类型换成参数 `T`，同一份逻辑便能处理多种类型；重复出现的 `T` 表示同一个类型关系。

```swift
func echo<T>(_ value: T) -> T {
    value // 输入什么类型，就返回同一个 T 类型。
}

let number: Int = echo(42)
let name: String = echo("小林")

func same<T: Equatable>(
    _ lhs: T,
    _ rhs: T
) -> Bool {
    lhs == rhs // 约束 T 支持 ==，函数体才可以比较。
}
print(same(1,
           1)) // true；Int 与 String 不能在这里同时充当同一个 T。
```

| 约束 | 含义 |
| --- | --- |
| `T: P` | T 遵守协议 P |
| `T: BaseClass` | T 是指定类或其子类 |
| `T: A & B` | 同时具备两种能力 |
| <code><font color=red><b>where</b></font> T.Element: Hashable</code> | 元素支持哈希 |
| <code><font color=red><b>where</b></font> L.Value == R.Value</code> | 两个关联类型必须相同 |

泛型函数体只使用约束保证的能力；调用方知道 T 是具体类型，不表示函数体能无条件访问该类型独有的属性。

[面试题 2.1 · 泛型](#FAQ-泛型) · [<font color=red><b>where</b></font>](#where)

#### 1.6.2、<span id="协议">协议：能力清单</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

<code><font color=red><b>protocol</b></font></code> 列出必须提供的入口；具体类型实现入口；调用方只依赖清单。编译器检查声明的遵循关系，不根据“碰巧有同名方法”自动认定遵循。

```swift
protocol MessageChannel {

    var name: String { get }            // 要求能读，不规定如何存储。
    func send(_ text: String) -> String // 要求具备这个调用入口。
}

struct SMSChannel: MessageChannel {

    let name = "短信"                  // let 存储属性也满足 get 要求。
    let limit = 70
    func send(_ text: String) -> String {
        "短信：\(text)"
    }
}

struct MailChannel: MessageChannel {

    var name: String {
        "邮件" // 计算属性同样满足 get 要求。
    }
    func send(_ text: String) -> String {
        "邮件：\(text)"
    }
}

func notify(using channel: any MessageChannel) {
    print(channel.send("订单已完成"))  // 依赖协议，不依赖短信的内部实现。
}
notify(using: SMSChannel())             // 模拟发送，只打印，不联网。
```

协议可用于函数参数、服务属性、工厂返回值、容器元素、泛型约束和组合能力。类、结构体、枚举与 <font color=red><b>Actor</b></font> 都可遵循适用协议。

| 协议要求 | 实现规则 |
| --- | --- |
| <code><font color=red><b>var</b></font> name: String { <font color=red><b>get</b></font> }</code> | 至少可读，可用存储属性或计算属性；允许实现额外可写 |
| <code><font color=red><b>var</b></font> name: String { <font color=red><b>get</b></font> <font color=red><b>set</b></font> }</code> | 必须可读写，不能仅提供 <code><font color=red><b>let</b></font></code> |
| <code><font color=red><b>static</b></font> <font color=red><b>func</b></font> make() -&gt; <font color=red><b>Self</b></font></code> | 类型方法；类按是否可重写选择 <code><font color=red><b>static</b></font></code> 或 <code><font color=red><b>class</b></font></code> |
| <code><font color=red><b>mutating</b></font> <font color=red><b>func</b></font> advance()</code> | 允许值类型修改自身；类实现不写 <code><font color=red><b>mutating</b></font></code> |
| <code><font color=red><b>init</b></font>(text: String)</code> | 可按约定创建；非 <font color=red><b>final</b></font> 类通常以 <code><font color=red><b>required</b></font> <font color=red><b>init</b></font></code> 满足 |
| <code><font color=red><b>subscript</b></font>(index: Int) -&gt; String { <font color=red><b>get</b></font> }</code> | 提供下标入口；索引合法性仍由接口约定 |
| <code><font color=red><b>func</b></font> load() <font color=red><b>async</b></font> <font color=red><b>throws</b></font> -&gt; Value</code> | 调用方准备处理等待与错误 |

协议本体不分配存储，也不实现计算属性；它声明 getter / setter 要求。实现体写在具体类型或协议扩展中。

[面试题 2.2 · 协议](#FAQ-协议) · [<font color=red><b>some</b></font>、<font color=red><b>any</b></font> 与泛型](#some-any)

#### 1.6.3、<span id="关联类型"><font color=red><b>associatedtype</b></font>：协议中的类型占位</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

泛型由使用处确定类型参数；关联类型由遵循者确定。**同一个遵循关系里的同名关联类型必须一致。**

```swift
protocol Store<Value> {                 // 把 Value 列为主关联类型。

    associatedtype Value: Equatable    // 真正声明类型占位与约束。
    func load() -> Value
}

struct NameStore: Store {

    func load() -> String {
        "小林" // 推断 Value == String。
    }
}

struct DefaultNameStore: Store {

    typealias Value = String           // 也可显式声明，含义相同。
    func load() -> String {
        "小林"
    }
}

func valuesMatch<L: Store, R: Store>(
    _ lhs: L,
    _ rhs: R
) -> Bool
where L.Value == R.Value {              // 容器可以不同，读出的值必须同型。
    lhs.load() == rhs.load()
}

print(valuesMatch(NameStore(),
                  DefaultNameStore())) // true
let store: any Store<String> = NameStore()          // 隐藏存储器类型，固定输出 String。
print(store.load())                                // 小林
```

`Store<Value>` 不是让协议变成普通泛型结构体；它允许使用处约束指定关联类型。关联类型和枚举关联值分别描述类型和数据。前者约定类型，后者保存某次枚举实例的数据。

[面试题 2.4 · 关联类型](#FAQ-关联类型)

#### 1.6.4、<span id="some-any"><font color=red><b>some</b></font>、<font color=red><b>any</b></font> 与泛型</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 写法 | 类型由谁确定 | 适用场景 |
| --- | --- | --- |
| `<T: P>` | 调用方通过实参确定 | 需要命名并复用类型关系 |
| 参数 <code><font color=red><b>some</b></font> P</code> | 调用方确定，是隐式泛型参数 | 参数只有一处使用，不需要给类型命名 |
| 返回 <code><font color=red><b>some</b></font> P</code> | 实现方确定一个底层类型 | 隐藏实现名称，同时保留类型关系 |
| <code><font color=red><b>any</b></font> P</code> | 运行时保存某个遵循 P 的值 | 混合容器、可替换服务、不同类型的分支返回 |

沿用[MessageChannel、SMSChannel 和 MailChannel](#协议)，对比参数和返回值的类型关系。

```swift
func echoChannel<C: MessageChannel>(_ channel: C) -> C {
    channel                           // 输入输出保持同型。
}
let sms = echoChannel(SMSChannel())
print(sms.limit)                      // 返回类型仍是 SMSChannel。

func label(_ channel: some MessageChannel) -> String {
    channel.name                      // 参数 some 是泛型简写。
}

func defaultChannel() -> some MessageChannel {
    SMSChannel()                      // 这个声明固定返回一种底层类型。
}

var current: any MessageChannel = SMSChannel()
current = MailChannel()               // 静态类型没变，内部换成另一种实现。
let channels: [any MessageChannel] = [SMSChannel(), MailChannel()]
print(channels.map(\.name))           // ["短信", "邮件"]

if let sms = current as? SMSChannel {
    print(sms.limit)                  // 转换成功后才有具体类型的独有能力。
}
```

返回 <code><font color=red><b>some</b></font> P</code> 的普通函数不能在不同分支随意返回两个不相关类型。两个独立参数 <code><font color=red><b>some</b></font> P</code> 也不代表同型；需要同型就重复使用同一个 T。

<code><font color=red><b>any</b></font></code> 保留动态类型和协议能力，但不保留所有静态同型关系。因此两个独立的 <code><font color=red><b>any</b></font> Equatable</code> 不能直接用 `==` 比较。现代 <u>[**Swift**](https://www.swift.org/)</u> 能在部分泛型调用中临时打开存在类型；不代表 <code><font color=red><b>any</b></font> P</code> 在所有位置都等价于具体遵循者。

存在类型容器可能内联保存小值，也可能间接存储大值；不保证每次都分配堆对象。泛型也不保证永远静态派发或零分配，性能依据真实热点测量。

[面试题 2.3 · 类型关系](#FAQ-some-any)

#### 1.6.5、<span id="协议扩展">协议扩展、组合与条件遵循</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
protocol Describable {

    func summary() -> String          // 写进要求，允许通过协议入口多态替换。
}

extension Describable {

    func summary() -> String {
        "默认"
    }
    func hint() -> String {
        "扩展工具" // 只在扩展中，不是协议要求。
    }
}

struct Report: Describable {

    func summary() -> String {
        "报告"
    }
    func hint() -> String {
        "具体工具"
    }
}

let report = Report()
let abstract: any Describable = report
print(abstract.summary()) // 报告：走协议要求对应的实现。
print(abstract.hint())    // 扩展工具：扩展独有方法不形成同样的多态入口。
print(report.hint())      // 具体工具：具体类型直接调用。

struct Box<Value> {

    let value: Value
}
extension Box: Equatable where Value: Equatable {} // 条件遵循，可合成 ==。
print(Box(value: 1) == Box(value: 1))               // true
```

<code><font color=red><b>protocol</b></font> Downloadable: Named, Cancellable</code> 声明继承多份能力清单；`T: Named & Cancellable` 在当前使用处组合约束。协议继承不继承存储。

[面试题 2.5 · 默认实现派发](#FAQ-协议派发) · [<font color=red><b>extension</b></font>](#extension)

#### 1.6.6、<span id="代理协议">代理与隔离边界</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
protocol DownloadDelegate: AnyObject {  // 限制为引用类型，才能使用 weak。

    func didFinish()
}

final class Downloader {

    weak var delegate: (any DownloadDelegate)?
}

protocol CountReading: Sendable {

    func read() async -> Int            // 允许跨隔离域调用。
}

actor CountStore: CountReading {

    private var value = 0
    func read() -> Int {
        value // Actor 的同步隔离实现可满足异步要求。
    }
}
```

<font color=red><b>Actor</b></font> 的可变状态不能随意满足同步非隔离读取要求；应设计异步协议、全局 <font color=red><b>Actor</b></font> 协议，或确实不读隔离状态的 <code><font color=red><b>nonisolated</b></font></code> 实现。

需要被 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 调用时才使用 <code><font color=red><b>@objc</b></font></code> 协议；可选要求使用 <code><font color=red><b>@objc</b></font> <font color=red><b>optional</b></font></code>，调用时检查方法是否存在。关联类型、泛型方法和多数纯 <u>[**Swift**](https://www.swift.org/)</u> 类型能力不能直接桥接。纯 <u>[**Swift**](https://www.swift.org/)</u> 代码优先使用协议要求与默认实现。

[从选择子到函数调用约定](#attr-objc)

### 1.7、<span id="属性与初始化">属性、初始化与扩展</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

#### 1.7.1、<span id="属性">属性：存储、计算与观察</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 形式 | 职责 | 边界 |
| --- | --- | --- |
| 存储属性 | 保存值 | <code><font color=red><b>let</b></font></code> 固定，<code><font color=red><b>var</b></font></code> 可修改 |
| 计算属性 | 通过 getter / setter 访问 | 不因为声明了 getter 就自动缓存 |
| <code><font color=red><b>willSet</b></font></code> / <code><font color=red><b>didSet</b></font></code> | 在赋值前 / 后处理变化 | 不等于所有初始化赋值都会触发 |
| <code><font color=red><b>lazy</b></font> <font color=red><b>var</b></font></code> | 第一次访问时初始化 | 不保证并发首次访问只执行一次 |
| <code><font color=red><b>static</b></font> <font color=red><b>let</b></font></code> | 类型级按需初始化一次 | 只保证初始化，不保证实例后续可变状态安全 |

```swift
struct Rectangle {

    var width: Double
    var height: Double
    var area: Double {
        width * height // 每次访问计算，没有独立 area 存储。
    }
}
```

#### 1.7.2、<span id="属性包装器">属性包装器：复用属性读写逻辑</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

`wrappedValue` 是外部读写的值；`projectedValue` 是包装器额外提供的能力，通过 `$属性名` 访问；<code><font color=red><b>_</b></font>属性名</code> 是合成的底层包装器存储，通常只在类型内部使用。

```swift
@propertyWrapper
struct Clamped {

    private var value: Int
    private let range: ClosedRange<Int>

    var wrappedValue: Int {
        get {
            value
        }
        set {
            let lowerClamped = max(newValue,
                                   range.lowerBound)
            value = min(lowerClamped,
                        range.upperBound)
        }
    }
    var projectedValue: ClosedRange<Int> {
        range
    }

    init(
        wrappedValue: Int,
        _ range: ClosedRange<Int>
    ) {
        self.range = range
        let lowerClamped = max(wrappedValue,
                               range.lowerBound)
        self.value = min(lowerClamped,
                         range.upperBound)
    }
}

struct Volume {

    @Clamped(0...100) var value = 50 // 编译器经包装器读写 value。
}

var volume = Volume()
volume.value = 200                  // 调用 wrappedValue 的 setter。
print(volume.value)                // 100：已经限制在范围内。
print(volume.$value)               // 0...100：读取 projectedValue。
```

属性包装器不等于 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 关联对象；它使用编译器合成的存储与访问入口。<code><font color=red><b>@MainActor</b></font></code> 是隔离标记，<code><font color=red><b>@Observable</b></font></code> 是宏，不能把所有 `@` 都叫包装器。

[面试题 2.16 · 标记分类](#FAQ-包装器) · [<font color=red><b>@Published</b></font> 与属性写入顺序](#Published) · [宏、包装器与结果构建器](#attr-macro) · [返回 @ 分类表](#标记分类)

#### 1.7.3、<span id="初始化">初始化：建立可用实例</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

类可以有多个指定初始化器；每条路径都必须完成自身存储属性初始化，并在需要时调用父类指定初始化器，不要求所有路径最终汇入同一个指定初始化器。

```swift
class Person {

    let name: String

    required init(name: String) { // required 要求子类保持这条创建入口。
        self.name = name
    }

    convenience init() {         // 便捷入口向同类其他初始化器委托。
        self.init(name: "小林")   // 最终抵达本类的指定初始化器。
    }
}

final class Employee: Person {

    let identifier: Int

    init(
        name: String,
        identifier: Int
    ) {
        self.identifier = identifier // 先完成当前类新增存储。
        super.init(name: name)       // 再向父类指定初始化器委托。
    }

    required init(name: String) {
        self.identifier = 0
        super.init(name: name)
    }
}

struct PositiveNumber {

    let value: Int
    init?(_ value: Int) {             // 可失败初始化，返回 Optional<Self>。
        guard value > 0 else {
            return nil
        }
        self.value = value
    }
}
print(PositiveNumber(-1) == nil)      // true
```

非可选存储必须先有值，实例才能进入正常使用阶段。<code><font color=red><b>convenience</b></font></code> 仅用于类；结构体与枚举没有父类初始化链。结构体在主声明中新增自定义初始化器可能失去自动成员初始化器；放到扩展中可保留符合条件的自动入口。

[面试题 2.14 · 初始化委托](#FAQ-初始化)

#### 1.7.4、<span id="extension"><font color=red><b>extension</b></font>：补能力，不补实例存储</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
struct Score {

    let value: Int
}

extension Score {

    var passed: Bool {
        value >= 60 // 计算属性，不增加实例字段。
    }

    init(clamping value: Int) {
        let lowerClamped = max(value,
                               0)
        self.init(value: min(lowerClamped,
                             100))
    }
}

print(Score(clamping: 120).value) // 100
print(Score(value: 60).passed)    // true；原自动成员初始化器仍在。
```

扩展可添加方法、计算属性、下标、嵌套类型和协议遵循；不能增加实例存储属性或随意重写已有实现。类扩展可添加便捷初始化器，不添加指定初始化器。不要重声明标准库已有签名，再从内部调用同名初始化器造成递归。

[面试题 2.15 · 实例存储](#FAQ-扩展) · [协议扩展、组合与条件遵循](#协议扩展)

#### 1.7.5、<span id="单例">单例：统一入口，另管状态安全</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
@MainActor
final class AppSession {

    static let shared = AppSession() // 初始化一次，使用同一实例。
    private init() {}                // 外部不能直接创建。
    var displayName = ""             // 本例由 MainActor 保护后续读写。
}
```

<code><font color=red><b>static</b></font> <font color=red><b>let</b></font></code> 不会给实例自动加锁。跨任务业务状态使用 <font color=red><b>Actor</b></font> 或完整同步方案；测试需要替换实现时，优先注入依赖，避免所有业务硬编码 `.shared`。

[面试题 2.17 · 单例线程安全](#FAQ-单例)

### 1.8、<span id="Task">异步与 <font color=red><b>Task</b></font>：管理工作及生命周期</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

#### 1.8.1、<span id="async-await"><font color=red><b>async</b></font> 可挂起，<font color=red><b>await</b></font> 标出等待位置</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

同步调用执行完才返回；异步调用允许中途挂起。并发是交错推进，并行是同时执行；线程是执行资源，<font color=red><b>Task</b></font> 是运行时调度的工作单元。

```swift
func loadName() async throws -> String {
    try await Task.sleep(for: .milliseconds(10)) // 挂起任务，不阻塞线程。
    return "小林"                               // 模拟结果，不发网络请求。
}

func printName() async {
    do {
        let name = try await loadName() // await：可能挂起；try：可能抛错。
        print(name)                     // 结果回来以后继续。
    } catch {
        print(error)                    // 处理失败，包含取消造成的错误。
    }
}
```

<code><font color=red><b>await</b></font></code> 不保证每次都挂起，也不保证切线程；<code><font color=red><b>async</b></font></code> 不会自动把耗时同步代码搬离主 <font color=red><b>Actor</b></font>。[**并发语义**](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/concurrency/) 中的挂起恢复由运行时调度，代码应依赖隔离保证。

[面试题 2.19 · 异步与线程](#FAQ-Task) · [Continuation](#Continuation) · [<font color=red><b>Task</b></font>](#Task生命周期)

#### 1.8.2、<span id="Task生命周期"><font color=red><b>Task</b></font>：从同步入口启动异步流程</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

接上例的 [loadName()](#async-await)，这次要处理用户连续刷新和离开页面两种情况。

```swift
@MainActor
final class NameModel {

    private(set) var name = ""
    private(set) var errorMessage: String?
    private var loadingTask: Task<Void, Never>? // 保存句柄，便于明确取消。
    private var revision = 0                   // 区分新旧加载。

    func reload() {
        loadingTask?.cancel()                  // 请求旧任务退出。
        revision += 1
        let requestRevision = revision
        errorMessage = nil

        loadingTask = Task { [weak self] in     // 继承此处的 MainActor 隔离。
            do {
                let result = try await loadName()
                try Task.checkCancellation()   // 即使服务返回，也拒绝已取消结果。
                guard let self,
                      self.revision == requestRevision else {
                    return
                }
                self.name = result             // 仍在 MainActor 更新状态。
            } catch {
                guard !Task.isCancelled,
                      let self,
                      self.revision == requestRevision else {
                    return
                }
                self.errorMessage = String(describing: error)
            }
        }
    }

    func stop() {
        revision += 1                          // 使旧请求立即失去提交资格。
        loadingTask?.cancel()
        loadingTask = nil
    }
}
```

页面离开或业务结束时调用 `stop()`。丢弃 <font color=red><b>Task</b></font> 句柄不会自动取消任务；取消也不撤销已经完成的外部副作用。弱捕获放到等待之后再解包，避免为了等待而一直强持有模型。

<code><font color=red><b>Task</b></font> {}</code> 创建非结构化任务，通常继承创建点的 <font color=red><b>Actor</b></font>、优先级和 <font color=red><b>Task</b></font> Local；它不是父任务自动管理的结构化子任务。<code><font color=red><b>Task</b></font>.detached</code> 不继承创建处的 <font color=red><b>Actor</b></font> 隔离和任务局部值，只有确需独立边界时使用，并自行管理取消与结果。

[取消与超时](#取消) · [搜索实战](#Combine搜索)

#### 1.8.3、<span id="结构化并发">结构化并发：子任务不离开作用域</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

固定数量使用 <code><font color=red><b>async</b></font> <font color=red><b>let</b></font></code>；动态数量使用任务组。退出作用域前等待子任务结束；取消是请求，仍需子任务响应。

```swift
func loadPart(_ name: String) async throws -> String {
    try await Task.sleep(for: .milliseconds(10))
    return name
}

func loadDashboard() async throws -> [String] {
    async let profile = loadPart("资料") // 先启动，不在这里等结果。
    async let messages = loadPart("消息")
    return try await [profile, messages] // 一起等待；结果按表达式位置组织。
}
```

任务组按完成顺序交付结果；需要输入顺序时携带索引。以下限制同时在途任务数量，避免一次创建数万个任务：

```swift
func loadTitles(
    _ ids: [Int],
    limit: Int = 4
) async throws -> [String] {
    guard limit > 0,
          !ids.isEmpty else {
        return []
    }
    return try await withThrowingTaskGroup(of: (Int, String).self) { group in
        var next = 0
        var result = Array(repeating: "",
                           count: ids.count)

        let firstBatch = min(limit,
                             ids.count)
        for _ in 0..<firstBatch {
            let index = next
            let id = ids[index]
            group.addTask {
                try Task.checkCancellation()
                return (index, "标题\(id)") // 模拟异步任务的结果。
            }
            next += 1
        }

        while let (index, title) = try await group.next() {
            result[index] = title           // 完成顺序不固定，按原索引放回。
            if next < ids.count {
                let index = next
                let id = ids[index]
                group.addTask {
                    try Task.checkCancellation()
                    return (index, "标题\(id)")
                }
                next += 1                   // 完成一个，再补一个。
            }
        }
        return result
    }
}
```

子任务抛错后，错误要经过 `next()`、异步遍历等被观察；不能概括为“任一子任务抛错就立刻停止所有任务”。错误传播出任务组作用域时会取消剩余子任务并等待退出。

[面试题 2.20 · 结构化子任务](#FAQ-结构化) · [面试题 2.44 · 并发解码峰值](#faq-oom)

#### 1.8.4、<span id="取消">取消与超时：主动检查，明确退出</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- `cancel()` 设置取消请求；<code><font color=red><b>Task</b></font>.isCancelled</code> 读取状态，<code><font color=red><b>Task</b></font>.checkCancellation()</code> 抛出取消错误。
- 长 CPU 循环在合适粒度检查取消；使用 <code><font color=red><b>Task</b></font>.sleep</code> 等可取消等待，不用 `Thread.sleep` 阻塞并发线程。
- 以任务组竞速实现超时时，即使超时任务先完成，组退出仍需等待另一任务；不响应取消的工作无法保证立即停止。
- 网络超时、总业务截止时间与任务取消分开设计；处理重试时核对幂等性。

[面试题 2.21 · 取消语义](#FAQ-取消) · [<font color=red><b>Task</b></font>](#Task生命周期)

#### 1.8.5、<span id="Continuation">Continuation：把一次回调接成异步返回</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
func legacyLoad(_ completion: @escaping (Result<String, Error>) -> Void) {
    completion(.success("小林")) // 教学回调；真实旧 API 可能稍后调用。
}

func loadWithAsync() async throws -> String {
    try await withCheckedThrowingContinuation { continuation in
        legacyLoad { result in
            continuation.resume(with: result) // 成功返回值，失败抛出错误。
        }
    }
}
```

每条路径必须且只能恢复一次；遗漏会一直等待，重复恢复会触发错误。Continuation 不自动把 <font color=red><b>Task</b></font> 取消传给旧 API；需要专门接线。多次回调用 [AsyncStream](#AsyncStream)，不反复恢复同一个 Continuation。

[面试题 2.22 · 回调桥接](#FAQ-Continuation) · [<font color=red><b>async</b></font> 可挂起](#async-await)

#### 1.8.6、<span id="并发迁移">旧并发 API 的迁移方向</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 旧能力 | 对应方向 |
| --- | --- |
| completion Block | <code><font color=red><b>async</b></font> <font color=red><b>throws</b></font></code> |
| 固定多请求与 Dispatch Group | <code><font color=red><b>async</b></font> <font color=red><b>let</b></font></code> |
| 动态批量任务 | <font color=red><b>Task</b></font> Group，并限制并发数量 |
| 私有队列保护共享属性 | <font color=red><b>Actor</b></font>，保留业务状态机 |
| 主队列 UI 更新 | <code><font color=red><b>@MainActor</b></font></code> |
| 多次 delegate / notification | AsyncSequence、<font color=red><b>Combine</b></font> 或保留原接口 |
| Operation 依赖图、KVO、暂停恢复 | 按能力保留，不能只做语法替换 |
| 信号量等待异步回调 | 沿调用链改异步，避免阻塞桥接 |

### 1.9、<span id="Actor"><font color=red><b>Actor</b></font>：隔离共享可变状态</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[结构体、类与枚举](#值与引用)

#### 1.9.1、<span id="Actor入门">声明、访问与返回快照</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**<font color=red><b>Actor</b></font>＝自带隔离边界的引用类型。** 多个任务可以持有同一个 <font color=red><b>Actor</b></font>；同一实例的隔离代码不会同时读写其状态。它有属性、方法、初始化器、协议和 ARC 生命周期，**但不参与普通类继承**。

```swift
struct DownloadSnapshot: Sendable {

    let completed: Int             // 两个字段都可安全跨隔离域传递。
    let totalBytes: Int
}

actor DownloadLedger {

    nonisolated let name: String   // 固定且安全的元数据，不访问可变账本。
    private var ids: Set<String> = []
    private var totalBytes = 0

    init(name: String) {
        self.name = name
    }

    func record(
        id: String,
        bytes: Int
    ) {
        guard bytes >= 0,
              ids.insert(id).inserted else {
            return
        }
        totalBytes += bytes        // 去重与累计之间没有 await，整体提交。
    }

    func snapshot() -> DownloadSnapshot {
        DownloadSnapshot(completed: ids.count,
                         totalBytes: totalBytes)
    }
}

func useLedger() async {
    let ledger = DownloadLedger(name: "资源包") // 一个共享账本实例。
    print(ledger.name)                          // nonisolated 固定信息可同步读取。
    await ledger.record(id: "A",
                        bytes: 100)   // 外部跨隔离域调用，需要 await。
    let old = await ledger.snapshot()           // 一次取回相互一致的字段。
    await ledger.record(id: "B",
                        bytes: 200)
    let new = await ledger.snapshot()
    print(old.completed,
          old.totalBytes)        // 1 100；旧快照不会跟着变化。
    print(new.completed,
          new.totalBytes)        // 2 300
}
```

`record()` 没有声明 <code><font color=red><b>async</b></font></code>，外部仍需要 <code><font color=red><b>await</b></font></code>，因为调用要进入另一个隔离域。同一 <font color=red><b>Actor</b></font> 内部调用自己的同步方法不需要等待；同类型的另一个 <font color=red><b>Actor</b></font> 实例仍是另一个隔离域。

外部不能直接赋值隔离属性；修改通过方法完成。相关字段一次返回快照，避免两次 <code><font color=red><b>await</b></font></code> 取到不同时间点的数据。账本只做短状态操作，大文件处理放到合适的执行边界。

[面试题 2.23 · 隔离与线程](#FAQ-Actor) · [面试题 2.28 · 跨域等待](#FAQ-Actor-await) · [<font color=red><b>MainActor</b></font>](#MainActor)

#### 1.9.2、<span id="Actor重入">可重入：等待期间，共享状态仍可变化</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**<font color=red><b>Actor</b></font> 保护一次连续的隔离执行片段，不自动把跨等待的完整流程变成事务。**

```swift
actor CouponStore {

    private var remaining = 1

    func claim(
        verify: @Sendable () async throws -> Bool // 注入异步资格检查。
    ) async throws -> Bool {
        guard remaining > 0 else {
            return false // 提前拒绝，减少无效请求。
        }
        let allowed = try await verify()          // 等待期间，其他调用可改库存。
        try Task.checkCancellation()
        guard allowed,
              remaining > 0 else {
            return false // 恢复后重新确认。
        }
        remaining -= 1                            // 最终检查与扣减之间不再等待。
        return true
    }
}
```

去掉等待后的库存检查，会允许以下顺序：

| 步骤 | 调用 A | 调用 B | 库存 |
| --- | --- | --- | ---: |
| 1 | 检查通过，等待资格 | 尚未进入 | 1 |
| 2 | 仍在等待 | 检查通过，等待资格 | 1 |
| 3 | 仍在等待 | 恢复并扣减 | 0 |
| 4 | 恢复后直接扣减 | 已完成 | -1 |

过期的是“已经确认有库存”的判断，不一定是读取了旧数字。任务恢复从等待后继续，不会自动重跑前面的 <code><font color=red><b>guard</b></font></code>。这属于逻辑竞态，不需要两个隔离片段并行执行。

若业务要求先留名额，改为“检查并预留 → 等待 → 确认或补偿”；失败、取消、切账号时用请求 ID / 会话版本防止重复补偿。跨设备库存由服务端原子操作、事务和幂等控制；客户端 <font color=red><b>Actor</b></font> 只管本进程内该实例。

[面试题 2.24 · 可重入](#FAQ-重入)

#### 1.9.3、<span id="Actor去重">合并请求：先登记 <font color=red><b>Task</b></font>，再等待结果</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

仅保存最终缓存不足以阻止重复请求：第一次请求等待时，第二次仍可能读到空缓存。保存正在执行的任务，让同一 key 的调用共同等待。

```swift
actor NameRepository {

    private var cache: [Int: String] = [:]
    private var inFlight: [Int: Task<String, Error>] = [:]
    private let loader: @Sendable (Int) async throws -> String

    init(loader: @escaping @Sendable (Int) async throws -> String) {
        self.loader = loader
    }

    func name(id: Int) async throws -> String {
        if let value = cache[id] {
            return value
        }
        if let task = inFlight[id] {
            return try await task.value       // 已有请求，复用其结果。
        }

        let loader = self.loader
        let task = Task {
            try await loader(id)
        }
        inFlight[id] = task                   // 先登记；这一行之前没有挂起。
        defer {
            inFlight[id] = nil // 只有创建者负责成功 / 失败清理。
        }
        let value = try await task.value      // 等待时允许其他调用进来查表。
        cache[id] = value
        return value
    }
}

func useRepository() async throws {
    let repository = NameRepository { id in
        try await Task.sleep(for: .milliseconds(10))
        return "用户\(id)"                    // 模拟加载器。
    }
    async let first = repository.name(id: 1)
    async let second = repository.name(id: 1)
    print(try await [first, second])          // ["用户1", "用户1"]，共用一次加载。
}
```

本例由仓库持有共享请求。单个等待者取消不会自动取消共享 <font color=red><b>Task</b></font>，也不保证立即结束等待。生产接入需明确取消策略、缓存容量和失效策略；增加清空、强刷、登出功能时，加入请求 ID / 会话版本校验，防止旧请求写回缓存或清掉新任务。

[面试题 2.25 · 请求去重](#FAQ-去重) · [搜索实战](#Combine搜索)

#### 1.9.4、<span id="Sendable"><font color=red><b>Sendable</b></font>：跨隔离域传值的安全契约</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**<font color=red><b>Sendable</b></font> 承诺安全传递，不自动加锁、深拷贝或切线程。** 值类型需检查成员；普通类通常需不可变且满足更严格限制；<font color=red><b>Actor</b></font> 依靠隔离保护状态。

```swift
public struct Progress: Sendable { // 明确向使用者提供安全传递契约。

    public let completed: Int
    public let total: Int
}

func accept<T: Sendable>(_ value: T) {}

func checkContract() {
    accept(Progress(completed: 1,
                    total: 3))
}
```

在这个未标注 <font color=red><b>@frozen</b></font> 的公开结构体例子里，删掉 <code>: <font color=red><b>Sendable</b></font></code> 后不能满足 <code>T: <font color=red><b>Sendable</b></font></code>。某些内部结构体会自动推断遵循，删掉字面声明也可能仍通过。公开契约、隐式推断与某次跨域数据流检查要分开理解。

<code><font color=red><b>@Sendable</b></font></code> 用于函数 / 闭包类型，捕获也需满足并发安全。<code><font color=red><b>@unchecked</b></font> <font color=red><b>Sendable</b></font></code> 是由实现者承担安全证明的承诺，不能用于掩盖可变类的并发读写。现代隔离分析还允许某些非 <font color=red><b>Sendable</b></font> 值被单向转移，不代表它们可任意共享。

[面试题 2.26 · 传值安全](#FAQ-Sendable) · [锁（6）](#锁) · [Copy-on-Write](#COW) · [返回 @ 分类表](#标记分类)

#### 1.9.5、<span id="nonisolated"><font color=red><b>nonisolated</b></font>：不进入所属 <font color=red><b>Actor</b></font> 的隔离</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

适合固定标识、纯计算和不依赖隔离状态的同步协议实现；不能直接访问隔离可变属性。同步非隔离函数不会自动转到后台。

```swift
actor Meter {

    nonisolated let name = "下载"
    private var completed = 0

    nonisolated func label() -> String {
        "任务：\(name)"             // 只读取安全的非隔离数据。
        // 不能在这里读取 completed；改成隔离方法并由外部 await。
    }

    func completedCount() -> Int {
        completed
    }
}
```

<u>[**Swift**](https://www.swift.org/)</u> 6.2+ 开启 `NonisolatedNonsendingByDefault` 后，非隔离异步函数默认保留调用方 <font color=red><b>Actor</b></font>；旧配置的执行规则不同。明确要求离开调用方 <font color=red><b>Actor</b></font> 执行耗时异步函数时，使用支持版本中的 <code><font color=red><b>@concurrent</b></font></code>。这仍不承诺专属线程。[**异步函数隔离规则**](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0461-async-function-isolation.md)

[面试题 2.27 · 隔离标记](#FAQ-隔离) · [返回 @ 分类表](#标记分类)

#### 1.9.6、<span id="MainActor"><font color=red><b>@MainActor</b></font>：统一 UI 状态的隔离归属</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

沿用[DownloadSnapshot 和 DownloadLedger](#Actor入门)。先读一次完整快照，再提交到页面模型。

```swift
@MainActor
final class ProgressModel {

    private(set) var completed = 0

    func apply(_ snapshot: DownloadSnapshot) {
        completed = snapshot.completed // 页面状态只在 MainActor 修改。
    }
}

func refresh(
    _ model: ProgressModel,
    from ledger: DownloadLedger
) async {
    let snapshot = await ledger.snapshot() // 先从业务 Actor 取快照。
    await model.apply(snapshot)            // 再进入 UI 隔离域更新。
}
```

<code><font color=red><b>@MainActor</b></font></code> 在声明处规定归属；<code><font color=red><b>MainActor</b></font>.run</code> 在调用处进入该隔离域执行同步闭包，闭包内不能再写异步等待。已经在 <font color=red><b>MainActor</b></font> 内时直接更新，不重复切换。

<code><font color=red><b>MainActor</b></font>.assertIsolated()</code> 检查当前隔离，不切换执行器；调试断言不能替代正确的 API 隔离声明。

[面试题 2.27 · 隔离标记](#FAQ-隔离) · [任务上下文、隔离和旧接口](#attr-async) · [操作符与调度](#Combine操作符) · [返回 @ 分类表](#标记分类)

#### 1.9.7、<span id="Actor选型"><font color=red><b>Actor</b></font>、类与锁的选型</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 状态与接口 | 选择 |
| --- | --- |
| 不可变参数、独立快照 | 值类型 |
| UI 状态、页面模型 | <code><font color=red><b>@MainActor</b></font> <font color=red><b>class</b></font></code> |
| 多任务共用缓存、账本、刷新凭据、连接状态 | <font color=red><b>Actor</b></font>，另外设计去重与状态机 |
| 需要继承、[**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 互操作或共享身份 | 类，按需增加隔离 |
| 极短同步临界区、调用链必须保持同步 | 完整加锁的类 |

<font color=red><b>Actor</b></font> 不保证先进先出，不代表一实例一线程，也不自动提高速度。频繁跨域调用或把无关业务放进同一 <font color=red><b>Actor</b></font>，可能形成串行瓶颈。只转发网络、没有共享可变状态的服务不必强行改 <font color=red><b>Actor</b></font>。

[面试题 2.29 · 继承与执行顺序](#FAQ-Actor边界) · [锁（6）](#锁)

### 1.10、<span id="事件流">事件流与 <font color=red><b>Combine</b></font> 专题</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

从回调迁移时，先分清只等一个结果、连续消费多个值、同时组合多个来源这三种需求。见[接口选型](#事件流选型)。

#### 1.10.1、<span id="AsyncStream">AsyncStream：把多次事件变成异步序列</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
func consumeEvents() async {
    let stream = AsyncStream<Int>(bufferingPolicy: .bufferingNewest(2)) { continuation in
        continuation.yield(1) // 发送一个值；这是方法调用，不是生成器关键字。
        continuation.yield(2)
        continuation.finish() // 明确结束；消费完缓冲后循环退出。
    }

    for await value in stream { // 等待下一次事件，无需阻塞线程。
        print(value)            // 1、2
    }
}
```

真实回调源要在 `onTermination` 取消订阅或释放资源；无限来源必须选择缓冲上限。<code><font color=red><b>yield</b></font></code> 不会因消费者慢而自动等待，缓冲策略可能丢值，需按需检查返回结果。可能失败的流使用 `AsyncThrowingStream`。

[面试题 2.31 · 一次结果与事件流](#FAQ-流) · [异步接口选型](#事件流选型) · [同步序列](#同步序列) · [Continuation](#Continuation)

#### 1.10.2、<span id="Combine"><font color=red><b>Combine</b></font> 专题：从接收通知到处理连续输入</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[**<font color=red><b>Combine</b></font>**](https://developer.apple.com/documentation/combine) 是 [**Apple**](https://www.apple.com/) 提供的事件处理框架。把搜索框每次变化的文字当成一个值，先去空白、筛选、去重，再把结果交给同一个回调。整条处理规则只写一次，后续输入沿用这套规则。

熟悉 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 的通知监听时，可以把 `sink` 理解成注册一个接收回调，把返回的 `AnyCancellable` 理解成用来取消监听的凭证。先看一条不用界面的完整订阅。

```swift
import Combine
import Foundation

func combineDemo() {
    let input = PassthroughSubject<String, Never>() // 输入是字符串，Never 表示不会以错误结束。
    var subscriptions = Set<AnyCancellable>()

    input.map { text in
        text.trimmingCharacters(in: .whitespacesAndNewlines)
    }
        .filter { text in
            !text.isEmpty
        }
        .removeDuplicates() // 只比较通过筛选后相邻的两个值。
        .map { term in
            "搜索词：\(term)"
        }
        .sink { completion in
            print(completion)
        } receiveValue: { value in
            print(value)
        }
        .store(in: &subscriptions)

    input.send(" Swift ") // 搜索词：Swift
    input.send(" ")       // 空串被 filter 拦下。
    input.send("Swift")   // 上一个通过筛选的值仍是 Swift，去重。
    input.send("Actor")   // 搜索词：Actor
    input.send("Swift")   // 搜索词：Swift，与上一个值不同。
    input.send(completion: .finished) // finished
    input.send("新词")                // 已经结束，不再交付。
    withExtendedLifetime(subscriptions) {}
}
combineDemo()
```

[数组的 map](#map) 会遍历已有元素并返回数组。这里的 `map` 返回另一个发布者，等输入到达才逐个转换。把 `filter` 移到 `removeDuplicates` 之后再试一次，空串就能隔开两个相同的词，前两次 `Swift` 都会输出。

| 读代码时先找 | 这段代码里对应什么 | 负责什么 |
| --- | --- | --- |
| [发布者 Publisher](https://developer.apple.com/documentation/combine/publisher) | `input` | 用 `Output` 声明值类型，用 `Failure` 声明错误类型 |
| 操作符 Operator | `map`、`filter`、`removeDuplicates` | 接收上一步的值，按规则决定下一步收到什么 |
| 订阅者 Subscriber | `sink` 创建的接收端 | 接收零到多个值，最多再收到一次正常结束或失败 |
| 订阅关系 Subscription | 由上游交给订阅者 | 订阅者可以请求更多值，也可以取消 |
| [取消凭证 AnyCancellable](https://developer.apple.com/documentation/combine/anycancellable) | `sink` 的返回值 | 可以取消订阅，释放时也会调用 `cancel()` |

**完成与取消的方向不同。** 上游发送 `.finished` 或 `.failure(error)`，这条流就结束了。下游主动调用 `cancel()` 表示不再接收，取消本身不会触发完成回调。若多个页面都在观察同一个事件源，取消其中一个订阅不会替其他页面取消。

页面通常用实例属性保存凭证。若页面持有集合，集合里的订阅又通过闭包强持有页面，页面就无法释放。只需在页面存活时更新内容的回调可用 <code>[<font color=red><b>weak</b></font> <font color=red><b>self</b></font>]</code>，并按业务需要显式取消。调用 `removeAll()` 只移除集合里的强引用，另有持有者时凭证仍然存在。

[回看 ARC 与循环引用](#ARC) · [面试：订阅刚建立就消失](#FAQ-Combine)

[异步接口选型](#事件流选型) · [下游一次要几个值](#Combine需求) · [事件与状态](#Combine事件源) · [操作符与调度](#Combine操作符) · [搜索实战](#Combine搜索) · [<font color=red><b>@Published</b></font> 与属性写入顺序](#Published)

##### 1.10.2.1、<span id="Combine需求">下游一次要几个值</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

下游用 `Subscribers.Demand` 告诉上游还能接收多少个值，这就是背压。普通 `sink` 会请求 `.unlimited`。把它换成只申请一个值的订阅者，就能观察到需求耗尽的效果。

```swift
import Combine

final class OneAtATime: Subscriber {

    private var ticket: (any Subscription)?

    func receive(subscription: any Subscription) {
        ticket = subscription
        requestOne() // 订阅建立时先要一个值。
    }

    func receive(_ input: Int) -> Subscribers.Demand {
        print(input)
        return .none // 不自动追加需求。
    }

    func requestOne() {
        ticket?.request(.max(1))
    }

    func receive(completion: Subscribers.Completion<Never>) {
        ticket = nil
    }
}

let numbers = PassthroughSubject<Int, Never>()
let reader = OneAtATime()
numbers.subscribe(reader)
numbers.send(1)     // 输出 1，剩余需求为 0。
numbers.send(2)     // 这种 Subject 不缓存，2 被丢弃。
reader.requestOne() // 从现在起可再收一个值。
numbers.send(3)     // 输出 3，之前的 2 不会补发。
numbers.send(completion: .finished)
```

`.max(1)` 每次**增加**一个名额。返回 <code>.<font color=red><b>none</b></font></code> 意味着不追加，已有名额仍然有效。即使订阅者能控制交付数量，外部输入仍可能不断发生。必须保留每个值时，要另行设计缓冲上限和溢出处理。

[<font color=red><b>Combine</b></font> 专题](#Combine)

##### 1.10.2.2、<span id="Combine事件源">事件与状态，先看晚来的订阅者能收到什么</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 需求 | 选择 | 先发送 A，再订阅，最后发送 B |
| --- | --- | --- |
| 只关心接下来发生的点击 | [PassthroughSubject](https://developer.apple.com/documentation/combine/passthroughsubject) | 只收到 B，无订阅者或需求为零时会丢值 |
| 希望订阅时立刻知道当前筛选条件 | [CurrentValueSubject](https://developer.apple.com/documentation/combine/currentvaluesubject) | 先收到当前值 A，再收到 B |

```swift
import Combine

let taps = PassthroughSubject<String, Never>()
let selection = CurrentValueSubject<String, Never>("全部")
taps.send("A")
selection.send("A") // 当前值从“全部”变成 A。

let tapToken = taps.sink { value in
    print("点击 \(value)")
}
let stateToken = selection.sink { value in
    print("筛选 \(value)") // 订阅时立即打印“筛选 A”。
}
taps.send("B")      // 点击 B
selection.send("B") // 筛选 B
tapToken.cancel()
stateToken.cancel()
```

**冷与热要看工作何时启动、是否共享。** 通知、手势、滚动、蓝牙回调和长连接消息常来自一直运行的共享事件源，通常称为热流。用 [Deferred](https://developer.apple.com/documentation/combine/deferred) 在每次订阅时重新创建请求、查询或读取任务，通常称为冷流。即使是同一个网络接口，两次独立订阅也可能发出两次请求。让多个同时在线的订阅者复用同一个 [share()](<https://developer.apple.com/documentation/combine/publisher/share()>) 返回值，可以共享上游工作，晚来的订阅者仍收不到过去的结果。

[<font color=red><b>Combine</b></font> 专题](#Combine)

##### 1.10.2.3、<span id="Combine操作符">操作符与调度：按想得到的结果选</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 目标 | 操作符 | 关键区别 |
| --- | --- | --- |
| 转换、丢弃空值、按条件保留 | `map`、`compactMap`、`filter` | 每次处理一个事件，`compactMap` 会去掉转换得到的 <code><font color=red><b>nil</b></font></code> |
| 去除连续重复 | `removeDuplicates()` | 输入 A、A、B、A，输出 A、B、A |
| 等停顿再处理 | `debounce` | 搜索框连输时每个新值重新开始等待 |
| 持续输入时限制频率 | `throttle` | 滚动中仍可按间隔更新，用 `latest` 选择保留首值或末值 |
| 任意一项变化都重新计算 | `combineLatest` | 两边都至少发过一次，此后取各自最新值 |
| 每个值只配对一次 | `zip` | 第一个配第一个，较快的一侧等待另一侧 |
| 合并多个请求的结果 | `flatMap` | 可以有多个同时活跃的内层订阅，输出按到达顺序交付 |
| 只接收最近一次请求的结果 | `map` 加 `switchToLatest()` | 收到新的发布者时取消上一个内层订阅 |
| 失败后接续 | <code><font color=red><b>catch</b></font></code>、`replaceError(with:)` | 前者改订阅备用发布者，后者发一个替代值并正常结束 |
| 隐藏长链的具体类型 | `eraseToAnyPublisher()` | 保留 `Output` 与 `Failure`，便于声明返回类型 |

用同一组输入看两种配对规则。先输入名称 A、B，再选择数量 1、2。若页面展示当前选择，用最新的名称 B。若要把两列数据按行配对，用第一个名称 A 配第一个数量 1。两条订阅各自的输出顺序确定，同一次发送触发的两行打印谁先谁后没有保证。

```swift
import Combine

let names = PassthroughSubject<String, Never>()
let counts = PassthroughSubject<Int, Never>()
let latest = names.combineLatest(counts)
    .sink { pair in
        print("最新 \(pair)")
    }
let paired = names.zip(counts)
    .sink { pair in
        print("配对 \(pair)")
    }

names.send("A")
names.send("B") // 数量还没来，两条订阅都没有输出。
counts.send(1)  // 最新 ("B", 1)，配对 ("A", 1)
counts.send(2)  // 最新 ("B", 2)，配对 ("B", 2)
latest.cancel()
paired.cancel()
```

[数组的 flatMap](#flatMap) 把转换后的子序列按原顺序展开一层。这里展开的是发布者。批量加载所有图片时可以用 `flatMap(maxPublishers: .max(3))` 限制同时订阅的数量，图片仍可能乱序返回。搜索只关心最新输入时，改用 [switchToLatest()](<https://developer.apple.com/documentation/combine/publisher/switchtolatest()-453ht>)。

- [subscribe(on:)](<https://developer.apple.com/documentation/combine/publisher/subscribe(on:options:)>) 安排上游的订阅、请求和取消。通知由哪个线程发出，仍要看事件源。
- [receive(on:)](<https://developer.apple.com/documentation/combine/publisher/receive(on:options:)>) 安排后续的值和完成事件。若要在工作队列解码，再回主队列刷新，可把解码步骤放在两次 `receive(on:)` 之间。只在末尾切到主队列不会改变前面解码的位置。

运行时交付到主队列和编译器检查的 [<font color=red><b>@MainActor</b></font> 隔离](#MainActor) 分属两个层次。给每个值另开一个 <code><font color=red><b>Task</b></font></code> 还可能改变最终写入顺序。

[面试：两种调度的区别](#FAQ-调度) · [<font color=red><b>Combine</b></font> 专题](#Combine) · [搜索实战](#Combine搜索)

##### 1.10.2.4、<span id="Combine搜索">搜索实战：旧结果晚到、请求失败、清空输入</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

每个关键词对应一次请求。外层一直监听输入，内层只处理当前请求。用两个手动发送结果的发布者模拟网络，按自己指定的顺序送回结果，能直接看到哪一次被取消。

```swift
import Combine
import Foundation

func searchResults(
    from input: AnyPublisher<String, Never>,
    request: @escaping (String) -> AnyPublisher<String, URLError>
) -> AnyPublisher<String, Never> {
    return input.map { text in
        text.trimmingCharacters(in: .whitespacesAndNewlines)
    }
        .removeDuplicates()
        .map { term -> AnyPublisher<String, Never> in
            guard !term.isEmpty else {
                return Just("清空列表").eraseToAnyPublisher()
            }
            return request(term).catch { _ in
                Just("请求失败") // 只结束本次请求，下一次输入仍可触发搜索。
            }
                .eraseToAnyPublisher()
        }
        .switchToLatest() // 收到新发布者时立即退订旧发布者。
        .eraseToAnyPublisher()
}

let input = PassthroughSubject<String, Never>()
let first = PassthroughSubject<String, URLError>()
let second = PassthroughSubject<String, URLError>()
let results = searchResults(from: input.eraseToAnyPublisher()) { term in
    if term == "a" {
        return first.eraseToAnyPublisher()
    }
    return second.eraseToAnyPublisher()
}
let token = results.sink { text in
    print(text)
}

input.send("a")
input.send("apple")
first.send("旧结果") // 订阅已经切走，无输出。
second.send(completion: .failure(URLError(.timedOut))) // 请求失败
input.send("") // 清空列表，证明输入流还在工作。
input.send("a")
first.send("新结果") // 新结果
token.cancel()
```

- **空串也要参与切换。** 若照搬第一个例子的 `filter`，删除全部文字时就没有新发布者，旧请求仍可能更新页面。这里用 `Just` 发一次清空指令再结束。
- **在单次请求里处理错误。** 若先让错误传到外层，再用 <code><font color=red><b>catch</b></font></code> 换成一次性的 `Just`，备用值发完后整个订阅就结束了。这里的 `removeDuplicates()` 还会忽略相邻的同词重试，需要重试按钮时应让按钮事件也能触发请求。
- **防抖位置决定取消时机。** 先用 `debounce` 等输入停顿再切换，等待期间旧请求仍可返回，清空操作也会延后。要求一改词就取消时，让每个新词立刻产生内层发布者，把等待移进内层，只推迟真正发起请求的动作。
- **取消有边界。** 已经交给下游的结果或服务器已经执行的操作无法靠退订撤回。结果还需异步处理时，在写入页面状态前核对请求序号，避免第一次 A 的结果覆盖后来再次输入的 A。

实际接入搜索时，下面两种放置方式按需求选一种。第一种可以把处理过的输入传给 `searchResults`，第二种用 <code>delayedRequest(<font color=red><b>for</b></font>: term, fetch: request)</code> 替换上例的 `request(term)`。

```swift
import Combine
import Foundation

// 方式一：外层防抖。新词暂时不会传给 switchToLatest。
func searchTerms(from input: AnyPublisher<String, Never>) -> AnyPublisher<String, Never> {
    return input.debounce(for: .milliseconds(300),
                          scheduler: DispatchQueue.main)
        .eraseToAnyPublisher()
}

// 方式二：内层延迟。新词立即参与切换，旧订阅连同尚未开始的请求一起取消。
func delayedRequest(
    for term: String,
    fetch: @escaping (String) -> AnyPublisher<String, URLError>
) -> AnyPublisher<String, URLError> {
    return Just(term).delay(for: .milliseconds(300),
                            scheduler: DispatchQueue.main)
        .flatMap { keyword in
            fetch(keyword) // 只有等到这里才真正创建请求。
        }
        .receive(on: DispatchQueue.main)
        .eraseToAnyPublisher()
}
```

[面试：搜索结果乱序](#FAQ-搜索流) · [合并请求](#Actor去重) · [<font color=red><b>Task</b></font>](#Task生命周期) · [<font color=red><b>Combine</b></font> 专题](#Combine) · [操作符与调度](#Combine操作符)

##### 1.10.2.5、<span id="Published"><font color=red><b>@Published</b></font> 与属性写入顺序</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[<font color=red><b>Published</b></font>](https://developer.apple.com/documentation/combine/published) 用于类的属性。`query` 是属性值，`$query` 是它投影出来的发布者。直接同步订阅时，第一次先拿到当前值，赋新值时在 <code><font color=red><b>willSet</b></font></code> 阶段就能拿到即将写入的值。

```swift
import Combine

final class QueryModel: ObservableObject {

    @Published var query = "A"
}

func observeQuery() {
    let model = QueryModel()
    let subscription = model.$query.sink { newValue in
        print("收到 \(newValue)，读到 \(model.query)")
    }
    // 刚订阅时输出“收到 A，读到 A”。
    model.query = "B"  // 同步回调输出“收到 B，读到 A”。
    print(model.query) // 赋值结束后输出 B。
    subscription.cancel()
}
observeQuery()
```

处理本次变化用参数 `newValue`。若中间加了异步调度，回调真正执行时属性还可能已经变化多次。`ObservableObject` 和 <code><font color=red><b>@Published</b></font></code> 本身不提供线程安全保证。

[返回 @ 标记分类](#标记分类) · [面试：属性更新时机](#FAQ-Published) · [属性包装器](#属性包装器) · [<font color=red><b>Combine</b></font> 专题](#Combine)

#### 1.10.3、<span id="事件流选型">异步接口选型</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

一次请求返回一次结果，用 <code><font color=red><b>async</b></font> <font color=red><b>throws</b></font></code>；连续数据按顺序处理，用 `AsyncSequence`；既有项目需要多源组合、调度和操作符链，使用 <font color=red><b>Combine</b></font>。不要只为语法统一，在三者之间反复包装。

[AsyncStream](#AsyncStream) · [<font color=red><b>Combine</b></font> 专题](#Combine) · [事件流与 <font color=red><b>Combine</b></font> 专题](#事件流)

### 1.11、<span id="属性标记">@ 标记、可用性与编译边界</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

#### 1.11.1、<span id="标记分类">@ 标记分类与跳转表</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 出现位置 | 点标记看用法 | 先判断什么 |
| --- | --- | --- |
| 闭包参数 | [<font color=red><b>@escaping</b></font>](#逃逸与捕获) · [<font color=red><b>@autoclosure</b></font>](#自动闭包) | 函数返回后还能不能用，实参何时求值 |
| 函数类型与协议遵循 | [<font color=red><b>@Sendable</b></font>](#Sendable) · [<font color=red><b>@unchecked</b></font> <font color=red><b>Sendable</b></font>](#锁) | 捕获能否安全传递，由谁证明共享状态安全 |
| 全局隔离与异步执行 | [<font color=red><b>@MainActor</b></font>](#MainActor) · [<font color=red><b>@globalActor</b></font>](#attr-async) · [<font color=red><b>@concurrent</b></font>](#nonisolated) · [<font color=red><b>@isolated</b></font>(<font color=red><b>any</b></font>)](#attr-async) | 状态归谁管理，调用时是否跨隔离域 |
| 任务上下文与迁移 | [<font color=red><b>@TaskLocal</b></font>](#attr-async) · [<font color=red><b>@preconcurrency</b></font>](#attr-async) | 任务继承哪些值，旧接口如何参与并发检查 |
| 包装器的声明和应用 | [<font color=red><b>@propertyWrapper</b></font>](#属性包装器) · [<font color=red><b>@Clamped</b></font>](#属性包装器) · [<font color=red><b>@Published</b></font>](#Published) | 谁接管属性读写，投影值能做什么 |
| 宏与结果构建 | [<font color=red><b>@Observable</b></font>](#attr-macro) · [<font color=red><b>@Model</b></font>](#attr-macro) · [<font color=red><b>@attached</b></font>](#attr-macro) · [<font color=red><b>@freestanding</b></font>](#attr-macro) · [<font color=red><b>@resultBuilder</b></font>](#attr-macro) · [<font color=red><b>@LineBuilder</b></font>](#attr-macro) | 编译时生成成员，还是按规则组合多条表达式 |
| 版本和兼容性 | [<font color=red><b>@available</b></font>](#可用性) · [<font color=red><b>@backDeployed</b></font>](#attr-library) | 调用方需要怎样的系统条件 |
| 程序入口 | [<font color=red><b>@main</b></font>](#main) · [<font color=red><b>@UIApplicationMain</b></font>](#main) · [<font color=red><b>@NSApplicationMain</b></font>](#main) | 从哪个类型启动，哪些是旧入口 |
| 模块与库演进 | [<font color=red><b>@inlinable</b></font>](#内联) · [<font color=red><b>@usableFromInline</b></font>](#内联) · [<font color=red><b>@frozen</b></font>](#内联) · [<font color=red><b>@export</b></font>](#attr-library) · [<font color=red><b>@retroactive</b></font>](#attr-library) | 客户端能看到什么，库的修改受到哪些限制 |
| [**OC**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 互操作 | [<font color=red><b>@objc</b></font>](#attr-objc) · [<font color=red><b>@nonobjc</b></font>](#attr-objc) · [<font color=red><b>@objcMembers</b></font>](#attr-objc) · [<font color=red><b>@NSManaged</b></font>](#attr-objc) · [<font color=red><b>@NSCopying</b></font>](#attr-objc) · [<font color=red><b>@convention</b></font>](#attr-objc) | 成员对谁可见，存储或调用约定由谁提供 |
| 界面与编辑器 | [<font color=red><b>@IBAction</b></font>](#attr-ib) · [<font color=red><b>@IBOutlet</b></font>](#attr-ib) · [<font color=red><b>@IBSegueAction</b></font>](#attr-ib) · [<font color=red><b>@IBDesignable</b></font>](#attr-ib) · [<font color=red><b>@IBInspectable</b></font>](#attr-ib) · [<font color=red><b>@GKInspectable</b></font>](#attr-ib) | 连接事件、对象、构造入口或设计属性 |
| 动态语法 | [<font color=red><b>@dynamicMemberLookup</b></font>](#attr-dynamic) · [<font color=red><b>@dynamicCallable</b></font>](#attr-dynamic) | 成员查找或调用会转给哪段代码 |
| 诊断与分支 | [<font color=red><b>@discardableResult</b></font>](#标记速查) · [<font color=red><b>@unknown</b></font> <font color=red><b>default</b></font>](#标记速查) · [<font color=red><b>@requires_stored_property_inits</b></font>](#标记速查) · [<font color=red><b>@warn_unqualified_access</b></font>](#标记速查) | 编译器允许忽略什么，还能提醒什么 |
| 测试模块 | [<font color=red><b>@testable</b></font>](#attr-macro) · [<font color=red><b>@Test</b></font>](#attr-macro) · [<font color=red><b>@Suite</b></font>](#attr-macro) | 开放模块内部访问，或声明用例和套件 |

同一个 `@` 可以引入[语言属性](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/attributes/)、框架提供的宏、全局 <font color=red><b>Actor</b></font> 或自定义包装器。读到 <code><font color=red><b>@Clamped</b></font>(0...100) <font color=red><b>var</b></font> value = 50</code>，先找到 `Clamped` 的定义，再顺着 `wrappedValue` 看赋值为什么被限幅。

[面试题 2.16 · 区分不同的 @ 标记](#FAQ-包装器)

#### 1.11.2、<span id="可用性"><font color=red><b>@available</b></font> 声明要求，<font color=red><b>#available</b></font> 选择运行路径</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
@available(iOS 17.0, *)              // 声明最低平台要求。
func useModernFeature() {
    print("现代路径")
}

func startFeature() {
    if #available(iOS 17.0, *) {     // 运行设备满足条件才进入。
        useModernFeature()
    } else {
        print("兼容路径")
    }
    if #unavailable(iOS 17.0) {      // 表达旧系统路径。
        print("旧系统准备")
    }
}
```

<code><font color=red><b>#if</b></font></code> 是条件编译；<code><font color=red><b>#available</b></font></code> / <code><font color=red><b>#unavailable</b></font></code> 是可用性条件。可用性检查不能让编译器识别一个根本不认识的新语法。<code><font color=red><b>@available</b></font></code> 还能描述弃用、移除、重命名与 `noasync` 等限制。

[面试题 2.36 · 版本判断](#FAQ-可用性) · [返回 @ 分类表](#标记分类)

#### 1.11.3、<span id="main"><font color=red><b>@main</b></font> 与可执行目标的入口</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
@main
struct ExampleApp {

    static func main() async {
        print("程序开始") // 框架 App 也可通过协议扩展提供 main。
    }
}
```

可执行 Target 保留一个入口；不要同时使用 `main.swift` 顶层入口和另一个 <code><font color=red><b>@main</b></font></code>。旧 <code><font color=red><b>@UIApplicationMain</b></font></code> / <code><font color=red><b>@NSApplicationMain</b></font></code> 在 <u>[**Swift**](https://www.swift.org/)</u> 6 模式下不再使用，改为 <code><font color=red><b>@main</b></font></code>。

[返回 @ 分类表](#标记分类)

#### 1.11.4、<span id="内联">内联：用函数体替代调用</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

减少调用成本，也可能增加代码体积；实际是否内联由编译器决定。C 宏是预处理文本替换，函数内联是经过类型检查后的优化；宏展开后的代码同样可能被优化。

| 标记 | 承诺与代价 |
| --- | --- |
| <code><font color=red><b>@inlinable</b></font></code> | 向客户端编译器公开函数实现，允许跨模块优化，不强制内联 |
| <code><font color=red><b>@usableFromInline</b></font></code> | 让 <font color=red><b>internal</b></font> 声明可被 <font color=red><b>@inlinable</b></font> 代码引用；源码仍非公开，但加入 ABI |
| <code><font color=red><b>@frozen</b></font></code> | 对库演进场景承诺公开布局 / 枚举 <font color=red><b>case</b></font> 集合，限制后续变更 |

```swift
@usableFromInline
internal func normalize(_ value: Int) -> Int {
    max(0,
        value)
}

@inlinable
public func normalized(_ value: Int) -> Int {
    normalize(value) // 引用的内部声明必须满足跨模块实现公开的约束。
}
```

业务 App 内不要为了“可能更快”随意扩大 ABI 承诺；<code><font color=red><b>@frozen</b></font></code> 不等于 C 布局兼容。

[面试题 2.37 · 内联与 ABI](#FAQ-内联) · [发布库时的承诺](#attr-library) · [返回 @ 分类表](#标记分类)

#### 1.11.5、<span id="标记速查">编译诊断和未知分支</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 标记 | 读法和边界 |
| --- | --- |
| <font color=red><b>@discardableResult</b></font> | 允许调用方忽略返回值，函数照常执行。适用于既能取回结果、也常单独执行的操作 |
| <font color=red><b>@unknown</b></font> <font color=red><b>default</b></font> | 匹配其余枚举情况。漏写已知 <font color=red><b>case</b></font> 时编译器仍能给出诊断，常用于可能新增成员的外部非冻结枚举 |
| <font color=red><b>@requires_stored_property_inits</b></font> | 要求类的存储属性在声明处就有初始值 |
| <font color=red><b>@warn_unqualified_access</b></font> | 提醒调用方加上限定名称，避免全局函数和成员同名时误读 |

[返回 @ 分类表](#标记分类)

#### 1.11.6、<span id="attr-objc">从选择子到函数调用约定</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

<code><font color=red><b>@objc</b></font></code> 让兼容的成员能被 [**Objective-C**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 运行时识别。下面的选择子带一个冒号，因为方法有一个参数。

```swift
import Foundation

final class Receiver: NSObject {

    @objc func accept(_ message: NSString) {
        print(message)
    }
}

let action = #selector(Receiver.accept(_:))
print(NSStringFromSelector(action)) // accept:
```

- <code><font color=red><b>@objcMembers</b></font></code> 会把推断扩展到符合条件的成员。只需公开一个入口时，单独写 <font color=red><b>@objc</b></font> 更清楚。<code><font color=red><b>@nonobjc</b></font></code> 可阻止特定成员暴露给 [**OC**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html)。
- <code><font color=red><b>@NSManaged</b></font></code> 表示实现由运行时提供，常见于 [**Core Data**](https://developer.apple.com/documentation/coredata) 管理对象。<code><font color=red><b>@NSCopying</b></font></code> 让适用的类存储属性在赋值时复制传入对象，类似 [**OC**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 的 `copy` 属性语义。
- <code><font color=red><b>@convention</b></font>(c)</code> 使用 C 函数指针约定，不能带捕获上下文。<code><font color=red><b>@convention</b></font>(block)</code> 对应 [**OC**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) Block，<code><font color=red><b>@convention</b></font>(swift)</code> 使用原生函数约定。函数参数长得相似，底层调用约定仍可能不同。

[Objective-C 互操作](#OC互操作) · [代理与隔离边界](#代理协议) · [返回 @ 分类表](#标记分类)

#### 1.11.7、<span id="attr-ib">界面文件中的连接与设计属性</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 标记 | 阅读旧界面代码时看哪里 |
| --- | --- |
| <font color=red><b>@IBOutlet</b></font> / <font color=red><b>@IBAction</b></font> | 前者连对象，例如标签属性。后者连动作，例如按钮点击后调用的方法 |
| <font color=red><b>@IBSegueAction</b></font> | 在 Storyboard 转场时参与创建目标控制器，可在构造时传入依赖 |
| <font color=red><b>@IBDesignable</b></font> / <font color=red><b>@IBInspectable</b></font> | 设计期视图预览和属性面板。实际预览能力取决于编辑器版本 |
| <font color=red><b>@GKInspectable</b></font> | 向 [**GameplayKit**](https://developer.apple.com/documentation/gameplaykit) 相关编辑器暴露属性 |

[返回 @ 分类表](#标记分类)

#### 1.11.8、<span id="attr-async">任务上下文、隔离和旧接口</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

<code><font color=red><b>@TaskLocal</b></font></code> 让调用链在一段作用域内共享上下文。这里的请求号只在 `withValue` 包住的范围内生效，返回后恢复外层值。

```swift
enum Trace {

    @TaskLocal static var requestID = "未分配"
}

Trace.$requestID.withValue("A") {
    print(Trace.requestID) // A
}
print(Trace.requestID)     // 未分配
```

- <code><font color=red><b>@globalActor</b></font></code> 声明一个由 `shared` 实例提供的全局隔离域。把 <code><font color=red><b>@MainActor</b></font></code> 写在类型上是在使用已有的全局隔离域。
- <code><font color=red><b>@isolated</b></font>(<font color=red><b>any</b></font>)</code> 让函数值携带动态隔离信息。调用者不能假定它属于自己当前的隔离域。
- <code><font color=red><b>@preconcurrency</b></font></code> 用于并发迁移。例如在导入旧模块时调整部分诊断强度。底层数据仍然需要同步，编译器少报一条诊断不代表共享写入变安全。

[<font color=red><b>MainActor</b></font>](#MainActor) · [返回 @ 分类表](#标记分类)

#### 1.11.9、<span id="attr-macro">宏、包装器与结果构建器</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

看同样写在类型上方的两个标记。<code><font color=red><b>@propertyWrapper</b></font></code> 让一个类型可用作包装器，而 [<font color=red><b>@Observable</b></font>](<https://developer.apple.com/documentation/observation/observable()>) 是附着宏，能为类型生成观察所需的代码。<code><font color=red><b>@Model</b></font></code> 则为 [**SwiftData**](https://developer.apple.com/documentation/swiftdata) 模型生成持久化相关能力。

| 读到的声明 | 它做了什么 |
| --- | --- |
| <font color=red><b>@attached</b></font> / <font color=red><b>@freestanding</b></font> | 声明宏角色。前者依附在声明上，后者可以作为独立表达式或声明展开 |
| <font color=red><b>@resultBuilder</b></font> | 指定如何把一组语句的结果组合起来。遇到分支还需要相应的构建方法 |
| <font color=red><b>@testable</b></font> <font color=red><b>import</b></font> | 导入启用了测试支持的模块，让内部声明可被测试模块访问，仍遵守 <font color=red><b>private</b></font> 边界 |
| <font color=red><b>@Test</b></font> / <font color=red><b>@Suite</b></font> | [**Swift Testing**](https://developer.apple.com/documentation/testing) 用宏描述测试函数与套件 |

下面只实现 `buildBlock`，用它把两条字符串表达式合成一行。

```swift
@resultBuilder
enum LineBuilder {

    static func buildBlock(_ parts: String...) -> String {
        return parts.joined(separator: " / ")
    }
}

func line(@LineBuilder content: () -> String) -> String {
    return content()
}

let text = line {
    "甲"
    "乙"
}
print(text) // 甲 / 乙
```

[属性包装器](#属性包装器) · [joined](#joined) · [返回 @ 分类表](#标记分类)

#### 1.11.10、<span id="attr-dynamic">动态成员与可调用实例</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

<code><font color=red><b>@dynamicMemberLookup</b></font></code> 允许编译器把未直接解析到的成员交给 <code><font color=red><b>subscript</b></font>(dynamicMember:)</code>。字符串版本写错名字也可能通过编译，适合字段本来就不固定的场景。

```swift
@dynamicMemberLookup
struct Fields {

    let data: [String: String]

    subscript(dynamicMember key: String) -> String? {
        return data[key]
    }
}

let fields = Fields(data: ["city": "成都"])
print(fields.city ?? "未知") // 读取 data["city"]
print(fields.ctiy ?? "未知") // 拼错也能编译，这里得到“未知”
```

<code><font color=red><b>@dynamicCallable</b></font></code> 把调用语法交给 `dynamicallyCall`。如果参数和返回类型本来就明确，直接声明 `callAsFunction` 即可获得 `instance(...)` 写法。

[返回 @ 分类表](#标记分类)

#### 1.11.11、<span id="attr-library">发布库时的承诺</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

- <code><font color=red><b>@backDeployed</b></font></code> 允许符合条件的函数在指定旧平台上使用随客户端发出的实现。函数用到的新系统能力仍需自己处理可用性。
- <code><font color=red><b>@retroactive</b></font></code> 显式承认给外部类型添加外部协议遵循的风险。上游以后也加上该遵循时，冲突依然存在。
- 支持 [SE-0497](https://github.com/swiftlang/swift-evolution/blob/main/proposals/0497-definition-visibility.md) 的工具链用 <code><font color=red><b>@export</b></font>(interface)</code> 提供可调用符号，用 <code><font color=red><b>@export</b></font>(implementation)</code> 提供实现供客户端生成代码。它们控制编译器如何获得定义，源码访问权限另由 <font color=red><b>public</b></font> 等修饰符决定。
- 名称以下划线开头的编译器内部属性可能发生变化，不宜依赖它们设计公开接口。

[内联](#内联) · [返回 @ 分类表](#标记分类)

### 1.12、<span id="网络请求">网络与 JSON：请求、校验、解码分开</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

#### 1.12.1、<span id="URLSession">URLSession：先检查 HTTP，再解码业务</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
import Foundation

struct Post: Decodable,
             Sendable {
    let id: Int
    let title: String
}

enum APIError: Error {
    case invalidResponse
    case httpStatus(Int)
}

func fetchPost(from url: URL) async throws -> Post {
    var request = URLRequest(url: url)       // URLSession 接收 URL / URLRequest，不接收 String。
    request.httpMethod = "GET"
    request.timeoutInterval = 15            // 请求超时策略，不等于整个业务的硬截止时间。

    let (data, response) = try await URLSession.shared.data(for: request)
    guard let http = response as? HTTPURLResponse else {
        throw APIError.invalidResponse
    }
    guard (200..<300).contains(http.statusCode) else {
        throw APIError.httpStatus(http.statusCode) // HTTP 失败不一定是传输错误。
    }
    return try JSONDecoder().decode(Post.self,
                                    from: data)
}
```

异步 API 返回结果，无需 `resume()`；completion 形式的 `dataTask` 需启动任务。分别处理传输失败、HTTP 状态失败、业务失败和解码失败；认证信息由安全凭据层注入，不在示例或日志中写真实密钥。

[面试题 2.38 · HTTP 状态](#FAQ-网络) · [从传输到模型](#网络库) · [网络分层（7）](#网络分层)

#### 1.12.2、<span id="上传下载">POST、下载与上传</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

```swift
import Foundation

struct CreatePost: Encodable {

    let title: String
}

func makeCreateRequest(
    url: URL,
    title: String
) throws -> URLRequest {
    var request = URLRequest(url: url)
    request.httpMethod = "POST"
    request.setValue("application/json",
                     forHTTPHeaderField: "Content-Type")
    request.httpBody = try JSONEncoder().encode(CreatePost(title: title))
    return request
}
```

下载 API 通常返回临时文件 URL，需按其生命周期要求移动到目标位置；completion 下载回调结束前应处理临时文件。上传使用 `uploadTask(with:from:)` / <code>upload(<font color=red><b>for</b></font>:from:)</code> 等明确提供数据或文件的入口，不套用 dataTask 的签名。

长后台传输使用适合的后台 URLSession 配置与系统回调恢复流程；普通 <font color=red><b>Task</b></font> 或后台队列不授予 App 常驻后台权限。

#### 1.12.3、<span id="Codable">Codable：按模型编解码</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

<code>Codable = Encodable &amp; <font color=red><b>Decodable</b></font></code>。只读响应用 <code><font color=red><b>Decodable</b></font></code>，只发请求用 `Encodable`；需要双向转换再用组合协议。

```swift
import Foundation

struct Article: Decodable {

    let identifier: Int
    let title: String
    let subtitle: String?

    enum CodingKeys: String,
                     CodingKey {
        case identifier = "id"       // 服务端键与本地属性名映射。
        case title
        case subtitle
    }

    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        identifier = try container.decode(Int.self,
                                          forKey: .identifier)
        title = try container.decode(String.self,
                                     forKey: .title)
        subtitle = try container.decodeIfPresent(String.self,
                                                 forKey: .subtitle)
        // decodeIfPresent 接受缺失或 null；类型不匹配仍抛错。
    }
}

let data = Data(#"{"id":1,"title":"Swift"}"#.utf8)
let article = try JSONDecoder().decode(Article.self,
                                       from: data)
print(article.title)                 // Swift
print(article.subtitle as Any)       // nil
```

自动合成解码器不会把普通存储属性的默认值一概当作缺字段兜底。需要默认值时在自定义解码中写明；日期、snake_case 和数字字符串按服务端契约显式配置，不用 <code><font color=red><b>try</b></font>?</code> 把协议错误全部吞成空值。

[面试题 2.39 · 字段缺失](#FAQ-解码) · [从传输到模型](#网络库) · [可选值](#可选值)

#### 1.12.4、<span id="网络库">从传输到模型，怎样定位失败的位置</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 收到的现象 | 先看哪个原生接口 | 处理方式 |
| --- | --- | --- |
| 无网络、超时或取消 | `URLSession` 抛出的错误 | 区分取消和传输故障。重试前确认操作可安全重复 |
| 收到 401 或 500 | `HTTPURLResponse.statusCode` | 先处理 HTTP 状态，按接口约定解析错误体 |
| 收到 200，但响应体表示失败 | <code><font color=red><b>Decodable</b></font></code> 定义的业务状态 | 按业务协议处理，不能只看 HTTP 成功 |
| 收到 204 | `HTTPURLResponse` 与响应契约 | 接口约定无正文时直接成功，跳过模型解码 |
| 字段类型变化或层级不符 | `DecodingError` 的上下文与 `codingPath` | 定位出错的字段路径，区分缺失、空值和类型不匹配 |

例如 `{"id":"1"}` 中的 `id` 是字符串。若模型要求整数，`decodeIfPresent` 也会抛出类型错误。只有明确允许这两种表示时，才在解码入口分别处理它们。

[URLSession](#URLSession) · [Codable](#Codable)

### 1.13、<span id="基础设施">基础设施：网络分层、数据结构与锁</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

#### 1.13.1、<span id="网络分层">网络分层（7）：定位故障所在范围</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| OSI 层 | 职责 | 常见对象 |
| --- | --- | --- |
| 应用层 | 应用通信语义 | HTTP、DNS、SMTP |
| 表示层 | 编码、序列化、加解密等表示问题 | 教学分层职责，不强行映射某个独立进程 |
| 会话层 | 会话建立与管理 | 教学分层职责 |
| 传输层 | 端到端传输 | TCP、UDP |
| 网络层 | 寻址与路由 | IP |
| 数据链路层 | 链路内帧传递 | Ethernet、Wi-Fi 链路 |
| 物理层 | 信号传输 | 电、光、无线信号 |

TCP/IP 常合并为应用、传输、网际、链路四层；OSI 是参考模型，不要求真实协议严格一层一个。HTTPS 包含 HTTP 与 TLS；HTTP/3 基于 QUIC / UDP，不能概括成所有 HTTP 都走 TCP。

排查按“域名解析 → 建连 → TLS → HTTP 状态 → 业务响应 → 解码”逐步定位，避免把所有失败都记录成“网络错误”。

[面试题 2.42 · 传输协议](#FAQ-网络分层) · [URLSession](#URLSession)

#### 1.13.2、<span id="数据结构">数据结构（13）：按访问方式选</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 结构 | 核心特征 | 常见用途与边界 |
| --- | --- | --- |
| 数组 | 有序、按索引访问快 | 中部插删通常需移动元素 |
| 栈 | 后进先出 | 回退、解析；数组 append / popLast 可模拟 |
| 队列 | 先进先出 | 调度；高频出队使用合适的环形缓冲 / 双端队列 |
| 单向链表 | 每节点指向 next | 已知前驱时插删快；查找位置仍需遍历 |
| 双向链表 | 同时保存前后链接 | 已知节点便于拆接；强引用方向需避免 ARC 环 |
| 哈希表 | 按键映射 | Dictionary / Set；平均访问快，非无条件最坏 O(1) |
| 二叉搜索树 | 有序查找 | 未平衡时可退化 |
| AVL / 红黑树 | 维护平衡的搜索树 | 有序集合与映射 |
| 堆结构 | 维持最大 / 最小元素在顶端 | 优先队列；与堆内存不是同一概念 |
| B 树 / B+ 树 | 多路搜索 | 外部存储与索引 |
| Trie | 按前缀组织 | 前缀查询 |
| 后缀树 | 组织字符串后缀 | 子串匹配；不是 Trie 的中文名称 |
| 图 | 顶点与边 | 依赖、路由、关系网络 |

链表头节点可以直接保存数据；哨兵节点是可选设计。单向、双向链表都可有意构成环。快慢指针可检测链表环，比较节点身份，不比较节点内容。

[面试题 2.41 · 链表与数组](#FAQ-数据结构)

#### 1.13.3、<span id="锁">锁（6）：保护完整临界区</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 机制 | 行为 | 注意点 |
| --- | --- | --- |
| 互斥锁 | 同时只允许一个持有者进入 | 检查与修改一起保护，所有读写入口一致 |
| 自旋 | 忙等，不停重试 | 耗 CPU，业务层不自行写自旋等待 |
| 读写锁 | 多读互斥写 | 写入公平性、饥饿与实际负载需评估 |
| 条件变量 | 配合互斥锁等待条件 | 唤醒后用循环重查条件 |
| 信号量 | 按计数控制资源许可 | 不是对象隔离，禁止阻塞等待 <font color=red><b>async</b></font> 结果 |
| GCD barrier | 自建并发队列上隔开前后工作 | 不对全局并发队列提供同样的独占保证 |

```swift
import Foundation

final class LockedCounter: @unchecked Sendable {

    private let mutex = NSLock()
    private var value = 0

    func increment() -> Int { // 同步接口，整个读改写都被同一把锁保护。
        mutex.lock()
        defer {
            mutex.unlock()
        }
        value += 1
        return value
    }

    func snapshot() -> Int {  // 读也加锁，不能只锁 setter。
        mutex.lock()
        defer {
            mutex.unlock()
        }
        return value
    }
}
```

这里的 <font color=red><b>@unchecked</b></font> <font color=red><b>Sendable</b></font> 承诺依赖私有状态的全部入口都加锁。临界区保持短小，不调用未知外部回调，不在持锁期间跨 <code><font color=red><b>await</b></font></code>。普通互斥锁不递归，同线程重入也可能死锁。

[面试题 2.30 · 隔离与锁](#FAQ-锁) · [<font color=red><b>Sendable</b></font>](#Sendable) · [<font color=red><b>Actor</b></font>、类与锁的选型](#Actor选型) · [返回 @ 分类表](#标记分类)

### 1.14、<span id="计时">计时：唤醒刷新，不充当时间真值</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

[面试题 2.40 · 精度与后台执行](#FAQ-计时) · [面试题 2.43 · 离屏渲染](#faq-offscreen)

#### 1.14.1、<span id="计时内核">四种原生计时机制</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

| 内核 | 调度方式 | 适合场景 |
| --- | --- | --- |
| [**Timer / NSTimer**](https://developer.apple.com/documentation/foundation/timer) | RunLoop + Mode | 低频 UI 更新、轮播 |
| [**DispatchSourceTimer**](https://developer.apple.com/documentation/dispatch/dispatchsourcetimer) | 指定 Dispatch Queue | 工作队列心跳、维护 |
| [**CADisplayLink**](https://developer.apple.com/documentation/quartzcore/cadisplaylink) | RunLoop，配合屏幕刷新 | 逐帧视觉更新 |
| [**CFRunLoopTimer**](https://developer.apple.com/documentation/corefoundation/cfrunlooptimer) | 底层 RunLoop 接口 | C / CF 互操作、特殊 Mode |

Timer 不是实时机制。RunLoop 忙或 Mode 不匹配会延迟；重复 Timer 错过多个周期通常只补一次通知。需要滚动期间继续处理时评估 `.common`，并设置合理 `tolerance` 节省唤醒。

GCD Timer 不依赖 RunLoop，但队列阻塞同样延迟；`deadline` 与 `wallDeadline` 分别面向单调时间和墙上时间语义，`leeway` 提供调度余量。正确配平激活、挂起、恢复和取消。

DisplayLink 首选帧率是请求，实际受设备和系统策略影响；根据 `timestamp` / `targetTimestamp` 或单调时钟计算进度，不按帧次数累加。CFRunLoopTimer 与 Timer 可桥接，不天然更精确。

[面试题 2.43 · 离屏渲染](#faq-offscreen) · [列表复用与停止时机](#timer-lifecycle)

#### 1.14.2、<span id="计时示例">低频刷新与异步等待</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

倒计时只保存截止时刻。回调晚到时，用当前时刻重新计算剩余时长，避免每次减一造成累计误差。

```swift
import Foundation

@MainActor
final class Countdown {

    private var timer: Timer?
    private let endAt: Date

    init(endAt: Date) {
        self.endAt = endAt
    }

    func start() {
        stop()
        let deadline = endAt
        let timer = Timer(timeInterval: 1,
                          repeats: true) { timer in
            let remaining = max(0,
                                deadline.timeIntervalSinceNow) // 每次从截止时间重算。
            print(remaining)
            if remaining == 0 {
                timer.invalidate()
            }
        }
        timer.tolerance = 0.1
        RunLoop.main.add(timer,
                         forMode: .common)
        self.timer = timer
    }

    func stop() {
        timer?.invalidate() // 业务退出时主动停止，别只把引用设空。
        timer = nil
    }
}
```

绝对业务截止时间使用 `Date`，需考虑系统时间调整或服务端时钟校准；测量实际经过时间使用单调时钟。App 返回前台后重算，不靠补 tick 恢复倒计时。

一次等待使用 <code><font color=red><b>Task</b></font>.sleep</code> 或 `DispatchQueue.asyncAfter`；它们不是完整重复计时器管理方案。App 被挂起后，普通计时器不能保证继续每秒回调；后台任务与后台传输受系统资格和调度策略限制。

[列表复用与停止时机](#timer-lifecycle)

#### 1.14.3、<span id="timer-lifecycle">列表复用与停止时机</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

列表里的每一行保存自己的截止时刻和稳定标识，页面可用一个 `Timer` 刷新可见行。列表重排后按标识找回数据，避免旧回调更新复用后的单元格。页面不再需要刷新时调用 `stop()`。运行循环仍可能持有活动计时器，只清空属性不足以停止回调。

[四种原生计时机制](#计时内核) · [低频刷新与异步等待](#计时示例)

## 二、<span id="FAQ"><font color=red>F</font><font color=green>A</font><font color=blue>Q</font>（面试）</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

每道题先给短答，再拆解容易答错的地方。题末能回到对应示例。

[泛型与协议](#FAQ-泛型) · [内存与闭包](#FAQ-ARC) · [集合](#FAQ-map) · [并发](#FAQ-Task) · [<font color=red><b>Combine</b></font>](#FAQ-Combine) · [网络](#FAQ-网络) · [离屏渲染](#faq-offscreen) · [内存管理与 OOM](#faq-oom)

[返回前言](#前言)

### 2.1、<span id="FAQ-泛型">泛型解决什么问题？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　泛型就是类型参数化。例如 `echo<T>` 接收一个 `T` 并返回同一个类型。编译器据此检查输入和输出的关系，一份实现就能适用于多种类型。

**理解**　比如交换两个值，不管是 `Int` 还是 `String`，动作都一样。泛型相当于先写一个“类型占位符”，编译器在使用时知道它最终是什么，所以输入、输出之间的类型关系还在。泛型约束则是在说：“这个类型虽然没定，但它至少得会比较、会打印，或者遵守某个协议。”

**追问 · 为什么不用 <font color=red><b>Any</b></font>？**

**回答**　<font color=red><b>Any</b></font> 只是一个什么都能装的箱子，拿出来时通常还得自己判断和转换类型；泛型从编译阶段就知道类型关系，写错了能更早发现。

[返回泛型](#类型参数化) · [返回面试索引](#FAQ)

### 2.2、<span id="FAQ-协议">协议有什么用？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　协议就是一份“能力合同”。我不关心你具体是哪一个类或结构体，只要你把合同里的能力实现了，我就能按这份合同使用你。

**理解**　例如支付页面只依赖“能发起支付”的协议，真实环境接支付宝，测试环境接一个假服务，页面都不用改。协议负责规定“必须会什么”，具体类型负责决定“到底怎么做”。

**追问 · 协议里的 <font color=red><b>get</b></font> <font color=red><b>set</b></font> 是存储属性吗？**

**回答**　不是。它只要求这个值能读、能写，至于实现方用存储属性还是计算属性来完成，协议不管，也不会替它分配内存。

[返回协议](#协议) · [返回面试索引](#FAQ)

### 2.3、<span id="FAQ-some-any"><font color=red><b>some</b></font>、<font color=red><b>any</b></font> 与泛型怎样区分？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　泛型和 <font color=red><b>some</b></font> 都会保留具体类型关系；<font color=red><b>any</b></font> 更像把不同实现装进同一种协议盒子里。参数位置的 <font color=red><b>some</b></font> 可以看成没起名字的泛型，返回值的 <font color=red><b>some</b></font> 则是“我不告诉你具体类型，但我每次返回的底层类型是固定的”。

**理解**　泛型像“这次订单里的商品类型先定成 `T`，后面都按同一个 `T` 走”；<font color=red><b>some</b></font> 像“具体型号我藏起来，但其实一直是同一款”；<font color=red><b>any</b></font> 像“只要是充电设备都能放进这个箱子”，箱子里的真实型号可以不同。

**追问 · <font color=red><b>any</b></font> 一定会在堆上分配吗？**

**回答**　不一定。它怎么存跟值的大小、协议约束和编译器优化有关，不能只看到 <font color=red><b>any</b></font> 就断定一定有堆分配。

[返回 <font color=red><b>some</b></font>、<font color=red><b>any</b></font> 与泛型](#some-any) · [返回面试索引](#FAQ)

### 2.4、<span id="FAQ-关联类型"><font color=red><b>associatedtype</b></font> 和枚举关联值有什么区别？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　<font color=red><b>associatedtype</b></font> 占的是“类型的位置”，枚举关联值装的是“这一次的实际数据”。一个是在定义规则，一个是在保存值。

**理解**　协议说“我的元素类型先叫 `Element`，谁遵守我，谁来决定它到底是 `String` 还是 `Int`”，这就是 <font color=red><b>associatedtype</b></font>。枚举的 `.success(data)` 里那个 `data`，则是某一次成功结果真正带回来的数据。

[返回 <font color=red><b>associatedtype</b></font>](#关联类型) · [返回面试索引](#FAQ)

### 2.5、<span id="FAQ-协议派发">协议扩展的方法会被具体实现替换吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　要看这个方法有没有写进协议要求。写进协议的，具体类型可以提供自己的实现；只写在协议扩展里的同名方法，通过协议类型调用时，不会得到同样的动态替换效果。

**看输出**　把 `Report` 当作 <code><font color=red><b>any</b></font> Describable</code> 调用。`summary()` 是协议要求，打印“报告”。`hint()` 只在扩展里声明，打印“扩展工具”。用具体类型直接调用 `hint()` 才打印“具体工具”。

[返回协议扩展、组合与条件遵循](#协议扩展) · [返回面试索引](#FAQ)

### 2.6、<span id="FAQ-值类型">结构体与类的核心区别是什么？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　结构体主要是值语义，赋值时得到一份新的外层值；类主要是引用语义，赋值时只是多了一个引用，大家仍指向同一个对象。只关心“内容是什么”时优先考虑结构体，需要“这是同一个对象”或共享生命周期时用类。

**理解**　结构体像复制一张表格，副本改了通常不影响原表；类像把同一间房子的钥匙又配了一把，两把钥匙打开的还是同一间房。

**追问 · 结构体里面放了一个 <font color=red><b>class</b></font> 呢？**

**回答**　复制结构体时，外层结构体还是两份，但里面保存的对象引用会被复制，所以两个结构体里的那个属性仍可能指向同一个对象。

[返回结构体、类与枚举](#值与引用) · [返回面试索引](#FAQ)

### 2.7、<span id="FAQ-内存">结构体一定在栈上吗？size 与 stride 有什么区别？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　结构体不等于一定放栈上，类也不等于一句话就能概括成只放堆上，具体位置要看编译器、是否逃逸和使用上下文。`size` 是这个值本身占到哪里，`stride` 是数组里下一个同类值从哪里开始，`alignment` 是它要求按多少字节对齐。

**看布局**　若 `Packet` 的 `size` 为 5，`alignment` 为 4，从偏移 0 开始的元素会占用前 5 字节。下一个合法起点是偏移 8，中间的 3 个字节是尾部填充。所以遍历连续存储时看 `stride`。

[返回字节对齐](#字节对齐) · [返回面试索引](#FAQ)

### 2.8、<span id="FAQ-COW">COW 就是深拷贝和线程安全吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　都不是。COW 是“只读时先共用，谁要改谁再复制”，目的是少做没必要的拷贝，同时保持值语义；它不会自动把内部引用对象深拷贝，也不会自动解决并发安全。

**理解**　两个人先共看同一份文件，谁都不改就不用复印；其中一个人要写字时，系统再给他复印一份。这叫写时复制。但文件里如果还夹着同一个对象的引用，那个对象仍可能共享；两条线程同时改同一份变量，也还是要自己做隔离或同步。

[返回 Copy-on-Write](#COW) · [返回面试索引](#FAQ)

### 2.9、<span id="FAQ-ARC">闭包为什么会形成循环引用？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　当对象强持有一个闭包，而闭包里又强引用这个对象时，两边互相拽住，引用计数都降不到零，就形成循环引用。解决方法要看真实持有关系，可以弱捕获，也可以在任务结束后清掉闭包或取消订阅。

**理解**　就像甲抓着乙，乙又抓着甲，外面的人都走了，他俩还是不松手。重点不是“见到闭包就写 <font color=red><b>weak</b></font>”，而是先画清楚谁持有谁。

**追问 · <font color=red><b>weak</b></font> 和 <font color=red><b>unowned</b></font> 怎么选？**

**回答**　对象可能先释放，就用 <font color=red><b>weak</b></font>，它释放后会变成 <font color=red><b>nil</b></font>；只有能保证每次访问时对象一定还活着，才考虑 <font color=red><b>unowned</b></font>，否则会出问题。

[返回 ARC](#ARC) · [继续看内存峰值](#faq-oom) · [返回面试索引](#FAQ)

### 2.10、<span id="FAQ-闭包"><font color=red><b>@escaping</b></font> 表示异步吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　<font color=red><b>@escaping</b></font> 允许闭包在函数返回后继续存在。它可以马上同步执行，也可以以后执行，至于在哪个线程跑是另一回事。

**理解**　它描述的是“闭包能活多久”，不是“闭包在哪跑”。

**追问 · 多行闭包还能用 `$0` 吗？**

**回答**　可以，匿名参数跟闭包是不是多行没有关系；只是逻辑复杂以后，给参数起名字通常更好读。

[返回逃逸与捕获](#逃逸与捕获) · [返回面试索引](#FAQ)

### 2.11、<span id="FAQ-mutating"><font color=red><b>mutating</b></font> 和 <font color=red><b>inout</b></font> 的区别是什么？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　<font color=red><b>mutating</b></font> 是写在值类型的方法上，表示这个方法会改 <code><font color=red><b>self</b></font></code>；<font color=red><b>inout</b></font> 是写在函数参数上，表示函数能改调用方传进来的那个变量。

**理解**　一个是在说“我这个结构体方法会改自己”，另一个是在说“把你的变量临时交给我，我会直接改它”。所以 <font color=red><b>let</b></font> 定义的结构体不能调用 <font color=red><b>mutating</b></font> 方法；<font color=red><b>inout</b></font> 还要遵守独占访问，修改期间不能又从别处同时访问同一份存储。

[返回 <font color=red><b>mutating</b></font> 与 <font color=red><b>inout</b></font>](#mutating-inout) · [返回面试索引](#FAQ)

### 2.12、<span id="FAQ-map">map、compactMap、flatMap 怎样选？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　`map` 是逐个变换；`compactMap` 是逐个变换后顺便删掉 <font color=red><b>nil</b></font>；序列的 `flatMap` 是逐个变换后再摊平一层。只想按条件保留原元素，就用 `filter`。

**看输入和输出**　`[1, 2]` 变成 `["1", "2"]` 用 `map`；`["1", "x"]` 转整数并扔掉失败项用 `compactMap`；`[[1, 2], [3]]` 变成 `[1, 2, 3]` 用 `flatMap`。

**追问 · 空字符串会被 `compactMap` 删掉吗？**

**回答**　不会。空字符串还是一个真实的 `String`，只有转换闭包返回 <font color=red><b>nil</b></font> 的元素才会被删掉。

[返回 map](#map) · [返回面试索引](#FAQ)

### 2.13、<span id="FAQ-joined">joined 一定返回数组吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　不一定。`[[Int]]` 调用 `joined()` 通常得到按顺序遍历的扁平视图，`Array(...)` 才把元素收进数组。`[String]` 调用字符串重载时，即使省略分隔符也能得到 `String`，例如 <code><font color=red><b>let</b></font> text: String = ["甲", "乙"].joined()</code> 的结果是 `"甲乙"`。

**追问 · 怎么判断用的是哪种重载？**　看接收者的元素类型、分隔符和结果类型。需要把两页整数传给参数是 `[Int]` 的函数时，显式收集成数组。只做一次遍历时可以直接使用扁平视图。

[返回 joined](#joined) · [返回面试索引](#FAQ)

### 2.14、<span id="FAQ-初始化">指定、便捷和 <font color=red><b>required</b></font> 初始化器怎样配合？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　指定初始化器是真正把本类属性初始化完整的主入口；便捷初始化器只是提供方便写法，最后必须绕回本类的指定初始化器；<font color=red><b>required</b></font> 表示子类也必须保留这条创建能力。

**看调用链**　`Person()` 经由便捷初始化器调用 <code><font color=red><b>self</b></font>.<font color=red><b>init</b></font>(name:)</code>。子类 `Employee` 先为自己的编号赋值，再把姓名交给 <code><font color=red><b>super</b></font>.<font color=red><b>init</b></font>(name:)</code>。如果父类声明了 <font color=red><b>required</b></font>，子类必须实现或继承该入口。

**追问 · 多个指定初始化器最终必须汇入同一个吗？**

**回答**　不用。只要每条初始化路径都正确完成本类属性初始化，并按规则调用父类指定初始化器就可以。

[返回初始化](#初始化) · [返回面试索引](#FAQ)

### 2.15、<span id="FAQ-扩展"><font color=red><b>extension</b></font> 能增加存储属性吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　不能给已有类型增加实例存储属性，因为这会改变类型原来的内存布局；但可以增加计算属性、方法、下标和协议遵循。

**理解**　扩展可以给现有房子增加“使用说明”和“操作入口”，但不能凭空在房子的实体结构里再塞一间需要占空间的新房间。计算属性不自己存值，所以可以加。

[返回 <font color=red><b>extension</b></font>](#extension) · [返回面试索引](#FAQ)

### 2.16、<span id="FAQ-包装器">所有 @ 标记都是属性包装器吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　`@` 可以引入多种机制。<font color=red><b>@propertyWrapper</b></font> 定义包装器，<font color=red><b>@MainActor</b></font> 规定隔离，<font color=red><b>@Observable</b></font> 是宏，<font color=red><b>@available</b></font> 管 API 可用性。

**看声明位置**　给闭包参数加 <font color=red><b>@escaping</b></font> 是说明它可以逃逸。给属性加 <font color=red><b>@Published</b></font> 则会合成包装器存储，并提供发布者。

**追问 · `$value` 是什么？**

**回答**　它是属性包装器提供的 `projectedValue`。至于里面放绑定、发布器还是别的能力，要看这个包装器自己怎么定义。

[返回属性包装器](#属性包装器) · [返回 @ 分类表](#标记分类) · [返回面试索引](#FAQ)

### 2.17、<span id="FAQ-单例"><font color=red><b>static</b></font> <font color=red><b>let</b></font> 单例线程安全吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　它只保证这个单例的初始化是一次性的、并发下不会创建出好几份；不保证单例里面的可变属性以后被多线程同时读写时也安全。

**理解**　“店只开一家”是安全的，不等于“店里所有人同时改账本”也是安全的。UI 状态可以放到 <font color=red><b>MainActor</b></font>，跨线程共享的业务状态则需要 <font color=red><b>Actor</b></font>、锁或其它完整同步方案。

[返回单例](#单例) · [返回面试索引](#FAQ)

### 2.18、<span id="FAQ-访问控制"><font color=red><b>public</b></font> 与 <font color=red><b>open</b></font> 有什么区别？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　<font color=red><b>public</b></font> 允许模块外使用；<font color=red><b>open</b></font> 在能使用的基础上，还允许模块外继承这个类、重写它的可重写成员。<font color=red><b>open</b></font> 的权限更大。

**理解**　<font color=red><b>public</b></font> 像“外部顾客可以进店买东西”，<font color=red><b>open</b></font> 像“外部的人还能按你的店型开分店、改经营方式”。这里看的是模块边界，不是源码能不能看到。

[返回访问控制](#访问控制) · [返回面试索引](#FAQ)

### 2.19、<span id="FAQ-Task"><font color=red><b>async</b></font>、<font color=red><b>await</b></font>、<font color=red><b>Task</b></font> 都代表后台线程吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　都不等于后台线程。<font color=red><b>async</b></font> 表示函数允许暂停，<font color=red><b>await</b></font> 标出可能暂停的位置，<font color=red><b>Task</b></font> 是一份异步工作的载体；它最终在哪执行，要看 <font color=red><b>Actor</b></font> 隔离和系统调度。

**理解**　异步的重点是“等结果时先让出执行权”，不是“自动换一条后台线程”。例如在 <font color=red><b>MainActor</b></font> 里创建普通 <font color=red><b>Task</b></font>，任务仍可能继承这个隔离环境，在主 <font color=red><b>Actor</b></font> 上执行。

[返回 <font color=red><b>async</b></font> 与 <font color=red><b>await</b></font>](#async-await) · [返回面试索引](#FAQ)

### 2.20、<span id="FAQ-结构化"><font color=red><b>Task</b></font> 创建在另一个 <font color=red><b>Task</b></font> 内，就是结构化子任务吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　不是。哪怕把 <font color=red><b>Task</b></font> 写在另一个 <font color=red><b>Task</b></font> 里面，它仍是非结构化任务。真正的结构化子任务通常来自 <font color=red><b>async</b></font> <font color=red><b>let</b></font> 或任务组，它们的生命周期被父作用域管住。

**理解**　代码缩进在里面，不代表生命周期就自动属于外层。结构化并发像“孩子必须在全家离开前回来”；普通 <font color=red><b>Task</b></font> 更像单独派出去的人，句柄谁保存、何时取消、结果谁收，都要业务自己管。

[返回结构化并发](#结构化并发) · [返回面试索引](#FAQ)

### 2.21、<span id="FAQ-取消">cancel 会立即停止任务吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　不会。<u>[**Swift**](https://www.swift.org/)</u> 的取消是合作式的：外面发出“请停止”的信号，任务自己或它调用的 API 要检查这个信号并及时退出，不是系统直接把任务强杀。

**理解**　取消像按下停车铃，不是瞬间把车从路上抹掉。如果任务从来不看取消状态，它可能继续跑；已经发出去的请求、已经写入的数据，也不会因为 `cancel()` 自动回滚。

[返回取消与超时](#取消) · [返回面试索引](#FAQ)

### 2.22、<span id="FAQ-Continuation">Continuation 最重要的约束是什么？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　每条执行路径都必须恢复一次，而且只能恢复一次。漏掉一次，等待方可能永远等下去；恢复两次，会触发错误。它只适合桥接一次性结果，多次回调应该用流。

**追问 · 取消时如何处理？**　若取消处理和正常回调都能恢复等待方，需让它们共用一个受同步保护的完成状态。只有先取得恢复权的一方调用 `resume`，另一方直接退出。取消任务还需按旧 API 的能力显式停止工作。

[返回 Continuation](#Continuation) · [返回面试索引](#FAQ)

### 2.23、<span id="FAQ-Actor"><font color=red><b>Actor</b></font> 比普通 <font color=red><b>class</b></font> 多解决了什么？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　<font color=red><b>Actor</b></font> 给共享可变状态加了一道语言级隔离边界，编译器会帮我检查哪些访问需要跨域等待、哪些值能安全传过去。普通 <font color=red><b>class</b></font> 也能用锁保护，但是否每个入口都锁对了，只能靠开发者自己保证。

**理解**　<font color=red><b>Actor</b></font> 更像“同一个账本一次只让一个人按规则进来处理”，重点是保护账本，不是给账本永久配一条线程。

**追问 · <font color=red><b>Actor</b></font> 是不是一条专属线程？**

**回答**　不是。<font color=red><b>Actor</b></font> 管的是隔离，<font color=red><b>Task</b></font> 管的是一份工作，线程只是系统拿来执行工作的资源，这三个概念不能画等号。

[返回声明、访问与返回快照](#Actor入门) · [返回面试索引](#FAQ)

### 2.24、<span id="FAQ-重入">用了 <font color=red><b>Actor</b></font>，为什么还可能超发名额？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　因为 <font color=red><b>Actor</b></font> 方法在 <font color=red><b>await</b></font> 处实际挂起时会让出隔离域，等待期间别的调用可以进来改状态。所以等待前查到“还有一个名额”，恢复后这个结论可能已经过期。

**理解**　查库存时还有一件，等待网络期间另一个请求买走了最后一件。恢复后若直接扣库存，就会超卖。通常要在恢复后重新检查，并把最终检查和扣减放在同一段没有 <font color=red><b>await</b></font> 的代码里。

**追问 · 这算数据竞争吗？**

**回答**　不一定有两条线程同时读写同一块内存，所以可以没有底层数据竞争；但业务步骤交错后结果错了，这属于逻辑竞态。

[返回可重入](#Actor重入) · [返回面试索引](#FAQ)

### 2.25、<span id="FAQ-去重">把 <font color=red><b>class</b></font> 改成 <font color=red><b>actor</b></font>，就不会重复请求了吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　不会。<font color=red><b>Actor</b></font> 只能保证访问隔离，不能自动理解“相同参数的网络请求应该合并”。第一个请求在等待网络时，缓存还没有结果，第二个调用照样可能再发一次。

**理解**　<font color=red><b>Actor</b></font> 只是把进门秩序管好了，不会替你制定“同一桌只下一次单”的业务规则。要去重，应该在发请求前按 key 记录正在执行的 <font color=red><b>Task</b></font>，后来的调用复用它，并处理失败清理、缓存过期和主动失效。

[返回合并请求](#Actor去重) · [返回面试索引](#FAQ)

### 2.26、<span id="FAQ-Sendable"><font color=red><b>Sendable</b></font> 加了锁吗？不写会怎样？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　没有。<font color=red><b>Sendable</b></font> 是一份“这个值可以安全跨并发隔离域传递”的类型承诺，编译器会检查这份承诺是否站得住，但它不会偷偷给对象加锁。

**理解**　它像货物上的“可以安全运输”标签。标签本身不会给箱子加钢板；你得先把里面的东西设计安全，标签才有意义。有些值类型编译器能自动判断，有些场景需要显式声明。

**追问 · <font color=red><b>@unchecked</b></font> <font color=red><b>Sendable</b></font> 能解决报错吗？**

**回答**　它只能让编译器相信我，不能让不安全的代码变安全。只有我已经用锁、不可变设计等方式完整证明安全，只是编译器看不出来时才用。

[返回 <font color=red><b>Sendable</b></font>](#Sendable) · [返回面试索引](#FAQ)

### 2.27、<span id="FAQ-隔离"><font color=red><b>nonisolated</b></font>、<font color=red><b>MainActor</b></font>、<font color=red><b>Sendable</b></font> 各管什么？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　<font color=red><b>nonisolated</b></font> 管“这个成员不需要进入所属 <font color=red><b>Actor</b></font>”；<font color=red><b>MainActor</b></font> 管“这段代码和状态归主 <font color=red><b>Actor</b></font> 隔离”；<font color=red><b>Sendable</b></font> 管“这个值能不能安全跨隔离域传递”。三者解决的不是同一个问题。

**对照示例**　下载账本的名称能同步读取，因为它是安全的固定值。页面模型在主 <font color=red><b>Actor</b></font> 上修改。跨域传递的是满足 <font color=red><b>Sendable</b></font> 的进度快照。

[返回 <font color=red><b>nonisolated</b></font>](#nonisolated) · [返回主线程隔离](#MainActor) · [返回面试索引](#FAQ)

### 2.28、<span id="FAQ-Actor-await"><font color=red><b>Actor</b></font> 方法没写 <font color=red><b>async</b></font>，为什么外部还要 <font color=red><b>await</b></font>？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　因为方法体虽然没有主动挂起，但外部调用者要跨进这个 <font color=red><b>Actor</b></font> 的隔离域；如果 <font color=red><b>Actor</b></font> 正在处理别的工作，调用点就可能需要等，所以外部仍要写 <font color=red><b>await</b></font>。

**理解**　屋里的办事流程可能只要一分钟，但你从屋外进去之前仍可能要排队。已经在同一个 <font color=red><b>Actor</b></font> 里面调用自己的同步方法，就不需要再跨这道门。

[返回声明、访问与返回快照](#Actor入门) · [返回面试索引](#FAQ)

### 2.29、<span id="FAQ-Actor边界"><font color=red><b>Actor</b></font> 能继承、保证 FIFO 或自动加速吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　都不能这么保证。<font color=red><b>Actor</b></font> 不走普通类继承，不承诺任务严格按到达顺序执行，也不是性能加速器。它主要解决隔离正确性，可以遵循协议，复用通常靠组合。

**理解**　<font color=red><b>Actor</b></font> 像一个有门禁的办事窗口：门禁能避免大家同时冲进去改同一份资料，但不代表永远严格按你心里的顺序叫号，更不代表办事一定更快。跨 <font color=red><b>Actor</b></font> 太频繁，反而可能有成本。

[返回 <font color=red><b>Actor</b></font>、类与锁的选型](#Actor选型) · [返回面试索引](#FAQ)

### 2.30、<span id="FAQ-锁"><font color=red><b>Actor</b></font> 与锁怎样选择？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　异步业务里的一组共享状态，我会优先评估 <font color=red><b>Actor</b></font>；只是保护一小段同步临界区，或者接口必须保持同步时，可以用锁。两者不是谁绝对高级，要看调用模型。

**理解**　<font color=red><b>Actor</b></font> 适合管理“一整个异步状态对象”，锁适合守住“一小段同步代码”。锁住以后不要跨 <font color=red><b>await</b></font>；<font color=red><b>Actor</b></font> 方法跨过 <font color=red><b>await</b></font> 也会发生重入，所以整个方法并不会自动变成一笔不可插队的事务。

[返回锁（6）](#锁) · [返回面试索引](#FAQ)

### 2.31、<span id="FAQ-流">AsyncStream 与 Continuation 怎样区分？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　Continuation 用来把一次回调桥接成一次异步结果；AsyncStream 用来接一连串事件。一个像“等这一次结果”，一个像“持续订阅消息”。

**理解**　把拍照的一次回调接成异步返回，用 Continuation；持续监听定位、通知或进度，用 AsyncStream。使用流还要考虑什么时候结束、缓冲多少、消费者取消后怎么清理；<code><font color=red><b>yield</b></font></code> 发出一个值，也不代表生产者会自动停下来等慢消费者。

[返回 AsyncStream](#AsyncStream) · [返回面试索引](#FAQ)

### 2.32、<span id="FAQ-Combine"><font color=red><b>Combine</b></font> 的订阅为什么刚建立就没了？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　最常见的原因是没有把 `AnyCancellable` 保存下来。它一释放，订阅就跟着取消，所以看起来像刚订阅就没反应了。

**理解**　`sink` 返回的 `AnyCancellable` 就像订阅凭证，凭证被扔掉，相当于退订。应该把它存在明确的拥有者里，业务结束时再取消；同时还要检查订阅闭包有没有反过来强持有这个拥有者，形成循环引用。

[返回 <font color=red><b>Combine</b></font> 专题](#Combine) · [返回面试索引](#FAQ)

### 2.33、<span id="FAQ-调度">subscribe(on:) 与 receive(on:) 有什么区别？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　`subscribe(on:)` 主要影响上游从哪里开始订阅、发起请求和取消；`receive(on:)` 影响它后面的下游从哪里接收值和完成事件。它们作用的方向不一样。

**理解**　如果耗时计算写在 `receive(on:)` 前面，把 `receive` 放到主队列并不会把前面的计算自动搬到别处；而调度到主队列，也不等于声明了 <font color=red><b>MainActor</b></font> 的类型隔离契约。

[返回操作符与调度](#Combine操作符) · [返回面试索引](#FAQ)

### 2.34、<span id="FAQ-Published"><font color=red><b>@Published</b></font> 发出新值时，属性已经改了吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　不一定。<font color=red><b>@Published</b></font> 会在属性真正写入前发出新值，所以订阅闭包拿到的参数已经是新值，但此时重新读取原属性，仍可能读到旧值。

**理解**　把属性从 3 改成 10 时，同步接收闭包的参数已经是 10，此时再读属性却可能仍是 3。若先切到另一个调度器，回调执行时属性甚至可能已经变成下一个值。按事件处理时使用回调参数。

[返回 <font color=red><b>@Published</b></font> 与属性写入顺序](#Published) · [返回面试索引](#FAQ)

### 2.35、<span id="FAQ-搜索流"><font color=red><b>Combine</b></font> 搜索怎样避免旧结果覆盖新结果？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　把每个输入变成一个发布者，用 `switchToLatest()` 切换到最新订阅。先防抖再切换，会留出旧结果返回的窗口。要求输入一变就停掉旧搜索时，先切换，把延迟放进新发布者内部。空串也参与切换，失败在单次请求内处理。

**追问 · A → B → A 怎样区分两次 A？**　给每次请求分配不同序号，在写入页面状态前核对当前序号。只比关键词会把第一次 A 的迟到结果当成最后一次。取消也无法撤回服务端已执行的动作。

[返回搜索实战](#Combine搜索) · [返回面试索引](#FAQ)

### 2.36、<span id="FAQ-可用性"><font color=red><b>@available</b></font> 与条件编译有什么区别？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　<code><font color=red><b>@available</b></font></code> 是声明这个 API 需要什么系统版本；<code><font color=red><b>#available</b></font></code> 和 <code><font color=red><b>#unavailable</b></font></code> 是 App 运行时根据系统版本走不同分支；<code><font color=red><b>#if</b></font></code> 是编译阶段就决定这段代码要不要参与编译。

**理解**　一个是在 API 门口贴“最低版本”，一个是在运行时查“这台设备能不能走这条路”，一个是在打包前就决定“这段代码根本放不放进去”。所以运行时版本判断救不了旧编译器不认识的新语法。

[返回 <font color=red><b>@available</b></font> 声明要求](#可用性) · [返回面试索引](#FAQ)

### 2.37、<span id="FAQ-内联"><font color=red><b>@inlinable</b></font> 会强制内联吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　不会。<font color=red><b>@inlinable</b></font> 只是把函数实现暴露给客户端编译器，让它有机会做跨模块优化，最后内不内联仍由优化器决定。

**追问 · 对库演进有什么影响？**　<code><font color=red><b>@usableFromInline</b></font></code> 让符合条件的内部声明成为 ABI 的一部分。<code><font color=red><b>@frozen</b></font></code> 承诺公开结构体的布局或枚举成员集合保持稳定。这些承诺都会限制库后续可以做的修改。

[返回内联](#内联) · [返回面试索引](#FAQ)

### 2.38、<span id="FAQ-网络">URLSession 没报错，就代表 HTTP 成功吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　不代表。`URLSession` 没有传输错误，只能说明没有报告传输层失败；服务器返回 `404`、`500` 时，网络层照样可能没有 `error`。还要继续检查 `HTTPURLResponse` 和状态码。

**理解**　快递员把包裹送到了，不代表包裹里的业务结果一定正确。工程里最好把取消错误、传输错误、HTTP 状态错误、业务错误和解码错误分开，不然最后只剩一句“请求失败”，很难排查。

[返回 URLSession](#URLSession) · [返回面试索引](#FAQ)

### 2.39、<span id="FAQ-解码">模型有默认值，JSON 缺字段就一定能解码吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　不一定。属性写了默认值，不代表自动合成的 <font color=red><b>Decodable</b></font> 会在字段缺失时统一使用它。需要稳定兜底，就要明确写自己的解码策略。

**理解**　模型里的 <code><font color=red><b>var</b></font> name = ""</code> 只是 <u>[**Swift**](https://www.swift.org/)</u> 初始化时的默认值，JSON 解码有自己的一套规则。`decodeIfPresent` 可以接受字段不存在或值为 `null`，但如果服务端把本该是整数的字段传成了对象，类型不对仍然会报错。

[返回 Codable](#Codable) · [返回面试索引](#FAQ)

### 2.40、<span id="FAQ-计时">哪个 Timer 最精确，能在后台一直跑吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　没有一种普通 Timer 能保证硬实时，也不能保证 App 被系统挂起后还每秒回调。选择重点不是单纯比谁“最准”，而是看它跟屏幕刷新、RunLoop 还是工作队列配合。

**理解**　做动画跟屏幕帧走，用 `CADisplayLink`；工作队列定时任务可以看 `DispatchSourceTimer`；普通 UI 计时可以用 RunLoop Timer。真正的倒计时不要把 tick 次数当真相，而要保存截止时间，App 回到前台后重新计算还剩多少。

[返回计时](#计时) · [继续看离屏渲染](#faq-offscreen) · [返回面试索引](#FAQ)

### 2.41、<span id="FAQ-数据结构">链表插删一定比数组快吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　不一定。链表插删快的前提是我已经拿到了目标节点或前驱；如果还要从头找位置，查找本身仍可能是线性的。数组虽然中间搬移有成本，但连续内存和随机访问通常更友好。

**理解**　链表像一列用绳子串起来的人：你已经站在目标旁边，插一个人很方便；但如果先要从队头数到第十万个人，照样慢。数组还享有更好的内存局部性，所以不能只背复杂度表，要按真实访问方式选。

[返回数据结构（13）](#数据结构) · [返回面试索引](#FAQ)

### 2.42、<span id="FAQ-网络分层">HTTP 一定基于 TCP 吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　不一定。HTTP/1.1 和 HTTP/2 常见于 TCP 之上，HTTP/3 使用的是基于 UDP 的 QUIC。HTTP 规定的是请求、响应这些应用层语义，不应该和某一种传输协议绑死。

**理解**　HTTP 像货物交接规则，TCP 或 QUIC 像运输方式。规则可以延续，但底下的运输工具能换。OSI 更像帮助理解网络职责的参考模型，真实协议实现不一定严格一层只对应一个东西。

[返回网络分层（7）](#网络分层) · [返回面试索引](#FAQ)

### 2.43、<span id="faq-offscreen">圆角卡片滚动卡顿，一定是离屏渲染吗？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　在 [**Core Animation**](https://developer.apple.com/documentation/quartzcore) 合成图层时，如果 GPU 得先把一组图层画进中间纹理，再把结果合成到目标画面，就多了一次离屏绘制。额外的像素读写可能让这一帧赶不上显示时机。单看 `cornerRadius` 无法判定是否离屏，检测到离屏也要看它是否拖慢了这一帧。

**为什么同一张卡片的阴影和圆角容易冲突？**

假设卡片里有一张填满边界的照片。圆角需要裁掉边界外的照片，阴影却要画到边界外。把两件事交给同一层，打开裁剪就可能把阴影一起切掉。把照片放在内层，外层专门投影，两个要求就能同时满足。

| 图层效果 | 渲染器可能多做的事 | 可以改变什么 |
| --- | --- | --- |
| 动态阴影 | 先合成内容，从透明度分布推导阴影轮廓 | 轮廓已知时提供 [**shadowPath**](https://developer.apple.com/documentation/quartzcore/calayer/shadowpath)。镂空图标要保留真实轮廓，不能直接套矩形 |
| 圆角和蒙版 | 子图层需要一起裁剪时，可能先合成整组内容 | 简单圆角优先用 `cornerRadius`。只画圆角背景且内容不会越界时，可省掉裁剪 |
| 背景模糊 | 先取得背后图像，再做模糊并合成 | 缩小效果区域，减少重复叠加，保留设计必需的效果 |

**示例 · 一张有阴影的圆角照片**

把 `photo` 作为 `card` 的子视图，四边贴齐。布局完成后调用 `styleCard`，尺寸变化时重新计算路径。

```swift
import UIKit

@MainActor
func styleCard(
    _ card: UIView,
    photo: UIImageView
) {
    let radius: CGFloat = 12
    photo.contentMode = .scaleAspectFill
    photo.layer.cornerRadius = radius
    photo.clipsToBounds = true    // 只裁照片，留下圆角内的部分。

    card.clipsToBounds = false    // 外层给阴影留出空间。
    card.layer.shadowOpacity = 0.2
    card.layer.shadowRadius = 6
    let outline = UIBezierPath(roundedRect: card.bounds,
                               cornerRadius: radius)
    card.layer.shadowPath = outline.cgPath
}
```

路径使用图层自身坐标系里的 `bounds`。指定路径只省去推断阴影轮廓的工作，照片裁剪仍要单独评估。若阴影仍被截断，继续检查祖先视图的裁剪范围。

**追问 · 开启光栅化就能更快吗？**　[**shouldRasterize**](https://developer.apple.com/documentation/quartzcore/calayer/shouldrasterize) 会把图层内容先绘成位图。内容稳定、反复移动且位图能复用时才可能划算，需按显示比例设置 `rasterizationScale`。频繁换图会使位图反复重建，还会占用存储空间。把绘图放到后台队列也无法消除 GPU 的合成步骤，CPU 预绘位图和 GPU 离屏合成是两个不同环节。

**怎样证明优化有效？**　在同一台真机上用相同数据滚动同一段列表。用 [**Instruments**](https://developer.apple.com/videos/play/tech-talks/10857/) 的 Animation Hitches 找到延迟帧。若时间耗在应用提交之前，先查主线程布局和图片解码。若耗在渲染阶段，再用 [**Xcode**](https://developer.apple.com/xcode) 的视图调试器查看具体图层的离屏次数和原因。只改阴影路径后重测，对比卡顿时长、离屏次数和视觉效果。

[返回屏幕刷新与 CADisplayLink](#计时内核) · [下一题，图片解码为何引发 OOM](#faq-oom) · [返回原生计时](#计时) · [返回面试题 2.40 · 计时精度](#FAQ-计时) · [返回面试索引](#FAQ)

### 2.44、<span id="faq-oom">内存管理交给 ARC，为什么还会 OOM？怎样定位？</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

**面试短答**　ARC 根据强引用管理对象生命周期。OOM（Out of Memory）要看进程同时占用了多少内存，以及系统还能提供多少。即使每个对象最终都能释放，同时解码多张大图也可能在释放前就触及进程上限。排查时先确认退出原因，再区分持续增长和瞬时峰值。

**先看谁还在持有对象。**　在 <u>[**Swift**](https://www.swift.org/)</u> 中，页面持有回调，回调又强捕获页面，就会形成环。按所有权关系改用 <font color=red><b>weak</b></font> 捕获，或在任务结束时移除回调。<font color=red><b>unowned</b></font> 要求访问时对象仍然存活。即使页面的 <font color=red><b>deinit</b></font> 已执行，单例缓存仍可能持有全部照片。

**再看进程的内存占用。**　系统衡量的内存足迹（footprint）主要涉及已写入的脏页、压缩内存等。可从文件重新读取的干净页更容易回收。堆对象数量、虚拟地址空间大小、压缩图片的文件大小，都不能直接当作内存足迹。[**内存计量与位图开销**](https://developer.apple.com/videos/play/wwdc2018/416/)

**一个容易忽略的峰值 · 列表里只显示小图，为什么会占几百 MiB？**

以一张 4,000 × 3,000 像素的照片为例。按每像素 4 字节估算，完整解码需要约 45.8 MiB，八张同时存在约 366 MiB，还没计入临时缓冲区。缩小 `UIImageView` 的尺寸不保证解码时只生成小图。

若要等比放进 120 × 90 点的区域，屏幕倍率为 3，目标只需 360 × 270 像素。同样估算，一张约 0.37 MiB。可让 [**Image I/O**](https://developer.apple.com/documentation/imageio/kcgimagesourcethumbnailmaxpixelsize) 从本地文件直接生成缩略图，避免先在应用中保留完整原图再缩放。

```swift
import ImageIO
import Foundation

func thumbnail(
    at fileURL: URL,
    maxPixelSize: Int
) -> CGImage? {
    let input = [kCGImageSourceShouldCache: false] as CFDictionary
    guard maxPixelSize > 0,
          let source = CGImageSourceCreateWithURL(fileURL as CFURL,
                                                  input) else {
        return nil
    }

    let options: [CFString: Any] = [
        kCGImageSourceCreateThumbnailFromImageAlways: true,
        kCGImageSourceCreateThumbnailWithTransform: true, // 按原图方向旋转。
        kCGImageSourceThumbnailMaxPixelSize: maxPixelSize, // 最长边，单位为像素。
        kCGImageSourceShouldCacheImmediately: true         // 在这里解码缩略图。
    ]
    return CGImageSourceCreateThumbnailAtIndex(source,
                                               0,
                                               options as CFDictionary)
}
```

上例传入 `maxPixelSize` 的值为 `360`。函数同步读文件并解码，应在有并发上限的后台队列执行，回到主线程前后注意检查列表项是否已复用。实际位图可用 `bytesPerRow × height` 估算，行对齐、像素格式和解码器的临时分配都会影响峰值。

**追问 · 怎样确认一次闪退与内存有关？**

- 查找 [**Jetsam 事件报告**](https://developer.apple.com/documentation/xcode/identifying-high-memory-use-with-jetsam-event-reports)，在 `processes` 中找到带 `reason` 的条目，核对进程名和构建标识。`largestProcess` 指占用最大的进程，不能据此认定它被终止。报告通常没有线程调用栈。
- `per-process-limit` 表示该进程越过系统施加的上限。若为 `vm-pageshortage`，系统当时可用内存紧张，需要回收后台进程的内存。后者不能单独证明被终止的应用存在泄漏。不同设备和扩展进程的上限可能不同。
- 用报告里的 `rpages × pageSize` 估算该时刻的字节数。例如 `32,768 × 16,384` 字节等于 512 MiB。这是一次采样值，不能当作所有设备的退出阈值。

**追问 · 用什么工具找到具体代码？**

| 真机上重复打开、滚动、退出相册 | 先查什么 | 如何处理 |
| --- | --- | --- |
| 每轮退出后仍多一个页面实例 | 用 [**Memory Graph**](https://developer.apple.com/documentation/xcode/gathering-information-about-memory-use) 沿强引用反查闭包、订阅和定时器 | 在所属生命周期解除持有，再看存活实例数 |
| 页面已释放，图片数量仍不断增加 | 在 Allocations 中按操作前后标记代次，检查仍存活的分配及调用栈 | 按解码后的字节数限制缓存，淘汰不再展示的图片 |
| 平时能回落，快速滚动时突然冲高 | 放大峰值区间，结合 VM Tracker 检查位图缓冲区和并发任务 | 降采样、限制并发、取消已移出屏幕的预取，复测峰值 |

**从 [**OC**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/ProgrammingWithObjectiveC/Introduction/Introduction.html) 迁移时还要注意两点。**　同步循环中若有大量自动释放的临时对象，可按批次使用 [**autoreleasepool**](https://developer.apple.com/library/archive/documentation/Cocoa/Conceptual/MemoryMgmt/Articles/mmAutoreleasePools.html)。数组仍强持有的结果不会随池排空而释放。[**低内存警告**](https://developer.apple.com/documentation/xcode/responding-to-low-memory-warnings) 也可能来不及送达。平时先限制内存预算，收到警告时再停止不必要的预取、释放容易重建的资源。

[返回 ARC 与闭包捕获](#ARC) · [上一题，离屏渲染与位图缓存](#faq-offscreen) · [返回内存布局](#内存) · [返回有界任务组](#结构化并发) · [返回面试题 2.9 · 循环引用](#FAQ-ARC) · [返回面试索引](#FAQ)

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
