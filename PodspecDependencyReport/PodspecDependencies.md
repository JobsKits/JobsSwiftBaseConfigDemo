# Podspec 依赖分析报告
![Jobs出品，必属精品](https://picsum.photos/1500/400)
<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#jobs-toc-heading-1)
  - [使用静态兜底解析的文件](#jobs-toc-heading-2)
- [一、总览](#jobs-toc-heading-3)
- [二、0 下游依赖 Pod](#jobs-toc-heading-4)
- [三、已过滤的同 Pod 内部 subspec 依赖](#jobs-toc-heading-5)
- [四、Pod 间循环依赖检测](#jobs-toc-heading-6)
- [五、仓库内 Pod 相互依赖图 Mermaid](#jobs-toc-heading-7)
- [六、全部依赖图 Mermaid](#jobs-toc-heading-8)
- [七、外部依赖引用关系](#jobs-toc-heading-9)
- [八、明细](#jobs-toc-heading-10)
  - [1、BRPickerViewSwift](#jobs-toc-heading-11)
  - [2、Flutter](#jobs-toc-heading-12)
  - [3、FlutterPluginRegistrant](#jobs-toc-heading-13)
  - [4、JobsAdvancedMessageList](#jobs-toc-heading-14)
  - [5、JobsAppDoor](#jobs-toc-heading-15)
  - [6、JobsAppIconRibbon](#jobs-toc-heading-16)
  - [7、JobsAsyncMediaGrid](#jobs-toc-heading-17)
  - [8、JobsAsyncUIKit](#jobs-toc-heading-18)
  - [9、JobsAudioRecorder](#jobs-toc-heading-19)
  - [10、JobsAvatarHistory](#jobs-toc-heading-20)
  - [11、JobsAvatarInitials](#jobs-toc-heading-21)
  - [12、JobsBluetooth](#jobs-toc-heading-22)
  - [13、JobsBy3rdTools](#jobs-toc-heading-23)
  - [14、JobsByPDFKit](#jobs-toc-heading-24)
  - [15、JobsByPhotosUI](#jobs-toc-heading-25)
  - [16、JobsByQuartzCore](#jobs-toc-heading-26)
  - [17、JobsByUIKit](#jobs-toc-heading-27)
  - [18、JobsByWebKit](#jobs-toc-heading-28)
  - [19、JobsContactIndex](#jobs-toc-heading-29)
  - [20、JobsCountdownButton](#jobs-toc-heading-30)
  - [21、JobsCryptoKit](#jobs-toc-heading-31)
  - [22、JobsDebugPanel](#jobs-toc-heading-32)
  - [23、JobsEmptyView](#jobs-toc-heading-33)
  - [24、JobsFuseAnimation](#jobs-toc-heading-34)
  - [25、JobsGestureUnlock](#jobs-toc-heading-35)
  - [26、JobsGetWindow](#jobs-toc-heading-36)
  - [27、JobsIconfont](#jobs-toc-heading-37)
  - [28、JobsImageRotation](#jobs-toc-heading-38)
  - [29、JobsImageTools](#jobs-toc-heading-39)
  - [30、JobsInheritance](#jobs-toc-heading-40)
  - [31、JobsListCellContextMenu](#jobs-toc-heading-41)
  - [32、JobsListCellSwipeActions](#jobs-toc-heading-42)
  - [33、JobsLocalNotification](#jobs-toc-heading-43)
  - [34、JobsLuckyEnvelopeRain](#jobs-toc-heading-44)
  - [35、JobsMarqueeView](#jobs-toc-heading-45)
  - [36、JobsMediaGrid](#jobs-toc-heading-46)
  - [37、JobsMobileDB](#jobs-toc-heading-47)
  - [38、JobsNavBar](#jobs-toc-heading-48)
  - [39、JobsNetworking](#jobs-toc-heading-49)
  - [40、JobsPhotoSourceSheet](#jobs-toc-heading-50)
  - [41、JobsProgressBar](#jobs-toc-heading-51)
  - [42、JobsRustOCR](#jobs-toc-heading-52)
  - [43、JobsScale](#jobs-toc-heading-53)
  - [44、JobsScreenCapture](#jobs-toc-heading-54)
  - [45、JobsSwiftAppTools](#jobs-toc-heading-55)
  - [46、JobsSwiftBaseDefines](#jobs-toc-heading-56)
  - [47、JobsSwiftBaseTools](#jobs-toc-heading-57)
  - [48、JobsSwiftBlock](#jobs-toc-heading-58)
  - [49、JobsSwiftCalendar](#jobs-toc-heading-59)
  - [50、JobsSwiftComment](#jobs-toc-heading-60)
  - [51、JobsSwiftCountryCodeCtrl](#jobs-toc-heading-61)
  - [52、JobsSwiftDSL](#jobs-toc-heading-62)
  - [53、JobsSwiftDebugTools](#jobs-toc-heading-63)
  - [54、JobsSwiftDeviceGuard](#jobs-toc-heading-64)
  - [55、JobsSwiftExcel](#jobs-toc-heading-65)
  - [56、JobsSwiftFoundation](#jobs-toc-heading-66)
  - [57、JobsSwiftGraphicCaptcha](#jobs-toc-heading-67)
  - [58、JobsSwiftLinkageMenuView](#jobs-toc-heading-68)
  - [59、JobsSwiftMarkdown](#jobs-toc-heading-69)
  - [60、JobsSwiftMetalKit](#jobs-toc-heading-70)
  - [61、JobsSwiftNumberStepper](#jobs-toc-heading-71)
  - [62、JobsSwiftOpen](#jobs-toc-heading-72)
  - [63、JobsSwiftPatch](#jobs-toc-heading-73)
  - [64、JobsSwiftRefresher](#jobs-toc-heading-74)
  - [65、JobsSwiftSearcher](#jobs-toc-heading-75)
  - [66、JobsSwiftSplash](#jobs-toc-heading-76)
  - [67、JobsSwiftStandardLibrary](#jobs-toc-heading-77)
  - [68、JobsSwiftTaskCenter](#jobs-toc-heading-78)
  - [69、JobsSwiftTimer](#jobs-toc-heading-79)
  - [70、JobsSwiftTimerMgr](#jobs-toc-heading-80)
  - [71、JobsSwiftTools](#jobs-toc-heading-81)
  - [72、JobsSwiftUILabelScrolling](#jobs-toc-heading-82)
  - [73、JobsSwiftWebSocket](#jobs-toc-heading-83)
  - [74、JobsSwiftWorker](#jobs-toc-heading-84)
  - [75、JobsTextTools](#jobs-toc-heading-85)
  - [76、JobsToast](#jobs-toc-heading-86)
  - [77、JobsViewPush](#jobs-toc-heading-87)
  - [78、JobsVoicePlayback](#jobs-toc-heading-88)
  - [79、JobsWalletCard](#jobs-toc-heading-89)
  - [80、Jobsl10n](#jobs-toc-heading-90)
  - [81、Texture](#jobs-toc-heading-91)
  - [82、TextureSwiftSupport](#jobs-toc-heading-92)
- [九、生成的文件](#jobs-toc-heading-93)

</details>
<!-- jobs-toc:end -->

## <span id="jobs-toc-heading-1" data-jobs-toc="v2">🔥 <font id=前言>前言</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 当前总行数：1452（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

- 此文件由脚本自动运行分析得出
- 分析目录：`/Users/jobs/Documents/GitHub/JobsBaseConfig/JobsBaseConfig@JobsSwiftBaseConfigDemo`
- 生成时间：`2026-12-17 17:12:59`
- Podspec 数量：`82`
- 0 下游依赖 Pod 数量：`17`
- 全部依赖边数量：`294`
- 仓库内 Pod 依赖边数量：`215`
- Pod 间循环依赖数量：`0`
- 已过滤同 Pod 内部 subspec 依赖数量：`16`
- 外部依赖来源注释文件数量：`79`
- 已识别外部依赖来源链接数量：`63`
- DSL 执行式解析 Podspec 数量：`18`
- 静态兜底解析 Podspec 数量：`64`

> 更易读的动态关系图见：`PodspecDependencies_interactive.html`，其中默认保留 2D 关系图，并新增可拖动旋转的 3D 空间图。

#### <span id="jobs-toc-heading-2" data-jobs-toc="v2">使用静态兜底解析的文件</span><!-- jobs-toc:heading-end -->

这些文件无法通过 DSL 执行式解析完整展开，已自动回退到正则静态解析；若其中使用数组、lambda、helper 方法声明依赖，仍可能需要人工确认。

| Pod | Podspec | DSL 解析失败原因 |
|---|---|---|
| [**BRPickerViewSwift**](#BRPickerViewSwift) | `JobsByPods/BRPickerViewSwift@Pods/BRPickerViewSwift.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsAppDoor**](#JobsAppDoor) | `JobsByPods/JobsAppDoor@Pods/JobsAppDoor.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsAppIconRibbon**](#JobsAppIconRibbon) | `JobsByPods/JobsAppIconRibbon@Pods/JobsAppIconRibbon.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsAudioRecorder**](#JobsAudioRecorder) | `JobsByPods/JobsAudioRecorder@Pods/JobsAudioRecorder.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsBluetooth**](#JobsBluetooth) | `JobsByPods/JobsBluetooth@Pods/JobsBluetooth.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsBy3rdTools**](#JobsBy3rdTools) | `JobsByPods/JobsBy3rdTools@Pods/JobsBy3rdTools.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsByPDFKit**](#JobsByPDFKit) | `JobsByPods/JobsByPDFKit@Pods/JobsByPDFKit.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsByPhotosUI**](#JobsByPhotosUI) | `JobsByPods/JobsByPhotosUI@Pods/JobsByPhotosUI.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsByQuartzCore**](#JobsByQuartzCore) | `JobsByPods/JobsByQuartzCore@Pods/JobsByQuartzCore.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsByUIKit**](#JobsByUIKit) | `JobsByPods/JobsByUIKit@Pods/JobsByUIKit.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsByWebKit**](#JobsByWebKit) | `JobsByPods/JobsByWebKit@Pods/JobsByWebKit.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsCountdownButton**](#JobsCountdownButton) | `JobsByPods/JobsCountdownButton@Pods/JobsCountdownButton.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsCryptoKit**](#JobsCryptoKit) | `JobsByPods/JobsCryptoKit@Pods/JobsCryptoKit.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsDebugPanel**](#JobsDebugPanel) | `JobsByPods/JobsDebugPanel@Pods/JobsDebugPanel.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsEmptyView**](#JobsEmptyView) | `JobsByPods/JobsEmptyView@Pods/JobsEmptyView.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsFuseAnimation**](#JobsFuseAnimation) | `JobsByPods/JobsFuseAnimation@Pods/JobsFuseAnimation.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsGestureUnlock**](#JobsGestureUnlock) | `JobsByPods/JobsGestureUnlock@Pods/JobsGestureUnlock.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsGetWindow**](#JobsGetWindow) | `JobsByPods/JobsGetWindow@Pods/JobsGetWindow.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsIconfont**](#JobsIconfont) | `JobsByPods/JobsIconfont@Pods/JobsIconfont.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsImageRotation**](#JobsImageRotation) | `JobsByPods/JobsImageRotation@Pods/JobsImageRotation.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsImageTools**](#JobsImageTools) | `JobsByPods/JobsImageTools@Pods/JobsImageTools.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsInheritance**](#JobsInheritance) | `JobsByPods/JobsInheritance@Pods/JobsInheritance.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsLocalNotification**](#JobsLocalNotification) | `JobsByPods/JobsLocalNotification@Pods/JobsLocalNotification.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsLuckyEnvelopeRain**](#JobsLuckyEnvelopeRain) | `JobsByPods/JobsLuckyEnvelopeRain@Pods/JobsLuckyEnvelopeRain.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsMarqueeView**](#JobsMarqueeView) | `JobsByPods/JobsMarqueeView@Pods/JobsMarqueeView.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsNavBar**](#JobsNavBar) | `JobsByPods/JobsNavBar@Pods/JobsNavBar.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsNetworking**](#JobsNetworking) | `JobsByPods/JobsNetworking@Pods/JobsNetworking.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsProgressBar**](#JobsProgressBar) | `JobsByPods/JobsProgressBar@Pods/JobsProgressBar.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsScale**](#JobsScale) | `JobsByPods/JobsScale@Pods/JobsScale.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsScreenCapture**](#JobsScreenCapture) | `JobsByPods/JobsScreenCapture@Pods/JobsScreenCapture.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftAppTools**](#JobsSwiftAppTools) | `JobsByPods/JobsSwiftAppTools@Pods/JobsSwiftAppTools.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines) | `JobsByPods/JobsSwiftBaseDefines@Pods/JobsSwiftBaseDefines.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftBaseTools**](#JobsSwiftBaseTools) | `JobsByPods/JobsSwiftBaseTools@Pods/JobsSwiftBaseTools.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftBlock**](#JobsSwiftBlock) | `JobsByPods/JobsSwiftBlock@Pods/JobsSwiftBlock.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftCalendar**](#JobsSwiftCalendar) | `JobsByPods/JobsSwiftCalendar@Pods/JobsSwiftCalendar.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftComment**](#JobsSwiftComment) | `JobsByPods/JobsSwiftComment@Pods/JobsSwiftComment.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftCountryCodeCtrl**](#JobsSwiftCountryCodeCtrl) | `JobsByPods/JobsSwiftCountryCodeCtrl@Pods/JobsSwiftCountryCodeCtrl.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftDSL**](#JobsSwiftDSL) | `JobsByPods/JobsSwiftDSL@Pods/JobsSwiftDSL.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftDebugTools**](#JobsSwiftDebugTools) | `JobsByPods/JobsSwiftDebugTools@Pods/JobsSwiftDebugTools.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftExcel**](#JobsSwiftExcel) | `JobsByPods/JobsSwiftExcel@Pods/JobsSwiftExcel.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftFoundation**](#JobsSwiftFoundation) | `JobsByPods/JobsSwiftFoundation@Pods/JobsSwiftFoundation.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftGraphicCaptcha**](#JobsSwiftGraphicCaptcha) | `JobsByPods/JobsSwiftGraphicCaptcha@Pods/JobsSwiftGraphicCaptcha.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftLinkageMenuView**](#JobsSwiftLinkageMenuView) | `JobsByPods/JobsSwiftLinkageMenuView@Pods/JobsSwiftLinkageMenuView.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftMarkdown**](#JobsSwiftMarkdown) | `JobsByPods/JobsSwiftMarkdown@Pods/JobsSwiftMarkdown.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftMetalKit**](#JobsSwiftMetalKit) | `JobsByPods/MetalKit@Pods/JobsSwiftMetalKit.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftNumberStepper**](#JobsSwiftNumberStepper) | `JobsByPods/JobsSwiftNumberStepper@Pods/JobsSwiftNumberStepper.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftOpen**](#JobsSwiftOpen) | `JobsByPods/JobsSwiftOpen@Pods/JobsSwiftOpen.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftPatch**](#JobsSwiftPatch) | `JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftRefresher**](#JobsSwiftRefresher) | `JobsByPods/JobsSwiftRefresher@Pods/JobsSwiftRefresher.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftSearcher**](#JobsSwiftSearcher) | `JobsByPods/JobsSwiftSearcher@Pods/JobsSwiftSearcher.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftSplash**](#JobsSwiftSplash) | `JobsByPods/JobsSwiftSplash@Pods/JobsSwiftSplash.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftStandardLibrary**](#JobsSwiftStandardLibrary) | `JobsByPods/JobsSwiftStandardLibrary@Pods/JobsSwiftStandardLibrary.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftTaskCenter**](#JobsSwiftTaskCenter) | `JobsByPods/JobsSwiftTaskCenter@Pods/JobsSwiftTaskCenter.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftTimer**](#JobsSwiftTimer) | `JobsByPods/JobsSwiftTimer@Pods/JobsSwiftTimer.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftTimerMgr**](#JobsSwiftTimerMgr) | `JobsByPods/JobsSwiftTimerMgr@Pods/JobsSwiftTimerMgr.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftTools**](#JobsSwiftTools) | `JobsByPods/JobsSwiftTools@Pods/JobsSwiftTools.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftUILabelScrolling**](#JobsSwiftUILabelScrolling) | `JobsByPods/JobsSwiftUILabelScrolling@Pods/JobsSwiftUILabelScrolling.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftWebSocket**](#JobsSwiftWebSocket) | `JobsByPods/JobsSwiftWebSocket@Pods/JobsSwiftWebSocket.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsSwiftWorker**](#JobsSwiftWorker) | `JobsByPods/JobsSwiftWorker@Pods/JobsSwiftWorker.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsTextTools**](#JobsTextTools) | `JobsByPods/JobsTextTools@Pods/JobsTextTools.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsToast**](#JobsToast) | `JobsByPods/JobsToast@Pods/JobsToast.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsViewPush**](#JobsViewPush) | `JobsByPods/JobsViewPush@Pods/JobsViewPush.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**JobsWalletCard**](#JobsWalletCard) | `JobsByPods/JobsWalletCard@Pods/JobsWalletCard.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |
| [**Jobsl10n**](#Jobsl10n) | `JobsByPods/Jobsl10n@Pods/Jobsl10n.podspec` | can't convert PodspecDependencyFakeValue to Array (PodspecDependencyFakeValue#to_ary gives PodspecDependencyFakeValue) |

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">一、总览 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| Pod | Podspec | 下游依赖数量 | 下游依赖 | 上游依赖数量 | 上游依赖方 |
|---|---|---:|---|---:|---|
| [**BRPickerViewSwift**](#BRPickerViewSwift) | `JobsByPods/BRPickerViewSwift@Pods/BRPickerViewSwift.podspec` | 3 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftDSL](#JobsSwiftDSL), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**Flutter**](#Flutter) | `my_flutter/.ios/Flutter/Flutter.podspec` | 0 |  | 2 | [**FlutterPluginRegistrant**](#FlutterPluginRegistrant), [**JobsSwiftTools**](#JobsSwiftTools) |
| [**FlutterPluginRegistrant**](#FlutterPluginRegistrant) | `my_flutter/.ios/Flutter/FlutterPluginRegistrant/FlutterPluginRegistrant.podspec` | 1 | [Flutter](#Flutter) | 1 | [**JobsSwiftTools**](#JobsSwiftTools) |
| [**JobsAdvancedMessageList**](#JobsAdvancedMessageList) | `JobsByPods/JobsAdvancedMessageList@Pods/JobsAdvancedMessageList.podspec` | 2 | [JobsListCellContextMenu](#JobsListCellContextMenu), [JobsListCellSwipeActions](#JobsListCellSwipeActions) | 0 |  |
| [**JobsAppDoor**](#JobsAppDoor) | `JobsByPods/JobsAppDoor@Pods/JobsAppDoor.podspec` | 8 | [JobsByUIKit](#JobsByUIKit), [JobsCountdownButton](#JobsCountdownButton), [JobsInheritance](#JobsInheritance), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftCountryCodeCtrl](#JobsSwiftCountryCodeCtrl), [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftGraphicCaptcha](#JobsSwiftGraphicCaptcha), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsAppIconRibbon**](#JobsAppIconRibbon) | `JobsByPods/JobsAppIconRibbon@Pods/JobsAppIconRibbon.podspec` | 0 |  | 0 |  |
| [**JobsAsyncMediaGrid**](#JobsAsyncMediaGrid) | `JobsByPods/JobsAsyncMediaGrid@Pods/JobsAsyncMediaGrid.podspec` | 2 | [JobsAsyncUIKit](#JobsAsyncUIKit), [JobsMediaGrid](#JobsMediaGrid) | 0 |  |
| [**JobsAsyncUIKit**](#JobsAsyncUIKit) | `JobsByPods/JobsAsyncUIKit@Pods/JobsAsyncUIKit.podspec` | 0 |  | 1 | [**JobsAsyncMediaGrid**](#JobsAsyncMediaGrid) |
| [**JobsAudioRecorder**](#JobsAudioRecorder) | `JobsByPods/JobsAudioRecorder@Pods/JobsAudioRecorder.podspec` | 5 | [JobsByUIKit](#JobsByUIKit), [JobsFuseAnimation](#JobsFuseAnimation), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftTimer](#JobsSwiftTimer) | 0 |  |
| [**JobsAvatarHistory**](#JobsAvatarHistory) | `JobsByPods/JobsAvatarHistory@Pods/JobsAvatarHistory.podspec` | 6 | [BMPlayer](https://github.com/BrikerMan/BMPlayer), [JobsByUIKit](#JobsByUIKit), [JobsPhotoSourceSheet](#JobsPhotoSourceSheet), [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftTimer](#JobsSwiftTimer), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsAvatarInitials**](#JobsAvatarInitials) | `JobsByPods/JobsAvatarInitials@Pods/JobsAvatarInitials.podspec` | 0 |  | 1 | [**JobsContactIndex**](#JobsContactIndex) |
| [**JobsBluetooth**](#JobsBluetooth) | `JobsByPods/JobsBluetooth@Pods/JobsBluetooth.podspec` | 0 |  | 0 |  |
| [**JobsBy3rdTools**](#JobsBy3rdTools) | `JobsByPods/JobsBy3rdTools@Pods/JobsBy3rdTools.podspec` | 19 | [BMPlayer](https://github.com/BrikerMan/BMPlayer), [GKNavigationBarSwift](https://github.com/QuintGao/GKNavigationBarSwift), [JXSegmentedView](https://github.com/pujiaxin33/JXSegmentedView), [JobsByUIKit](#JobsByUIKit), [JobsInheritance](#JobsInheritance), [JobsScale](#JobsScale), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftBaseTools](#JobsSwiftBaseTools), [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftMetalKit](#JobsSwiftMetalKit), [JobsSwiftStandardLibrary](#JobsSwiftStandardLibrary), [JobsSwiftTools](#JobsSwiftTools), [JobsTextTools](#JobsTextTools), [Kingfisher](https://github.com/onevcat/Kingfisher), [MJRefresh](https://github.com/CoderMJLee/MJRefresh), [SDWebImage](https://github.com/SDWebImage/SDWebImage), [SnapKit](https://github.com/SnapKit/SnapKit), [SwiftEntryKit](https://github.com/huri000/SwiftEntryKit), YTKNetwork | 1 | [**JobsSwiftAppTools**](#JobsSwiftAppTools) |
| [**JobsByPDFKit**](#JobsByPDFKit) | `JobsByPods/JobsByPDFKit@Pods/JobsByPDFKit.podspec` | 1 | [JobsSwiftDSL](#JobsSwiftDSL) | 0 |  |
| [**JobsByPhotosUI**](#JobsByPhotosUI) | `JobsByPods/JobsByPhotosUI@Pods/JobsByPhotosUI.podspec` | 1 | [JobsSwiftDSL](#JobsSwiftDSL) | 1 | [**JobsSwiftTools**](#JobsSwiftTools) |
| [**JobsByQuartzCore**](#JobsByQuartzCore) | `JobsByPods/JobsByQuartzCore@Pods/JobsByQuartzCore.podspec` | 3 | [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftBlock](#JobsSwiftBlock), [JobsSwiftDSL](#JobsSwiftDSL) | 1 | [**JobsByUIKit**](#JobsByUIKit) |
| [**JobsByUIKit**](#JobsByUIKit) | `JobsByPods/JobsByUIKit@Pods/JobsByUIKit.podspec` | 23 | [ESPullToRefresh](https://github.com/eggswift/pull-to-refresh), [GKNavigationBarSwift](https://github.com/QuintGao/GKNavigationBarSwift), [JobsByQuartzCore](#JobsByQuartzCore), [JobsGetWindow](#JobsGetWindow), [JobsImageTools](#JobsImageTools), [JobsNavBar](#JobsNavBar), [JobsScale](#JobsScale), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftBlock](#JobsSwiftBlock), [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftTimer](#JobsSwiftTimer), [JobsTextTools](#JobsTextTools), [JobsViewPush](#JobsViewPush), [Jobsl10n](#Jobsl10n), [Kingfisher](https://github.com/onevcat/Kingfisher), [NSObject+Rx](https://github.com/RxSwiftCommunity/NSObject-Rx), [RxCocoa](https://github.com/ReactiveX/RxSwift), [RxRelay](https://cocoapods.org/pods/RxRelay), [RxSwift](https://github.com/ReactiveX/RxSwift), [SVGKit](https://github.com/SVGKit/SVGKit), [SkeletonView](https://github.com/Juanpe/SkeletonView), [SnapKit](https://github.com/SnapKit/SnapKit), [lottie-ios](https://github.com/airbnb/lottie-ios) | 34 | [**BRPickerViewSwift**](#BRPickerViewSwift), [**JobsAppDoor**](#JobsAppDoor), [**JobsAudioRecorder**](#JobsAudioRecorder), [**JobsAvatarHistory**](#JobsAvatarHistory), [**JobsBy3rdTools**](#JobsBy3rdTools), [**JobsByWebKit**](#JobsByWebKit), [**JobsCountdownButton**](#JobsCountdownButton), [**JobsDebugPanel**](#JobsDebugPanel), [**JobsEmptyView**](#JobsEmptyView), [**JobsFuseAnimation**](#JobsFuseAnimation), [**JobsGestureUnlock**](#JobsGestureUnlock), [**JobsInheritance**](#JobsInheritance), [**JobsLocalNotification**](#JobsLocalNotification), [**JobsLuckyEnvelopeRain**](#JobsLuckyEnvelopeRain), [**JobsMarqueeView**](#JobsMarqueeView), [**JobsProgressBar**](#JobsProgressBar), [**JobsSwiftAppTools**](#JobsSwiftAppTools), [**JobsSwiftBaseTools**](#JobsSwiftBaseTools), [**JobsSwiftComment**](#JobsSwiftComment), [**JobsSwiftCountryCodeCtrl**](#JobsSwiftCountryCodeCtrl), [**JobsSwiftDebugTools**](#JobsSwiftDebugTools), [**JobsSwiftExcel**](#JobsSwiftExcel), [**JobsSwiftFoundation**](#JobsSwiftFoundation), [**JobsSwiftLinkageMenuView**](#JobsSwiftLinkageMenuView), [**JobsSwiftNumberStepper**](#JobsSwiftNumberStepper), [**JobsSwiftOpen**](#JobsSwiftOpen), [**JobsSwiftRefresher**](#JobsSwiftRefresher), [**JobsSwiftSearcher**](#JobsSwiftSearcher), [**JobsSwiftSplash**](#JobsSwiftSplash), [**JobsSwiftTools**](#JobsSwiftTools), [**JobsSwiftWorker**](#JobsSwiftWorker), [**JobsToast**](#JobsToast), [**JobsVoicePlayback**](#JobsVoicePlayback), [**JobsWalletCard**](#JobsWalletCard) |
| [**JobsByWebKit**](#JobsByWebKit) | `JobsByPods/JobsByWebKit@Pods/JobsByWebKit.podspec` | 2 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftDSL](#JobsSwiftDSL) | 1 | [**JobsInheritance**](#JobsInheritance) |
| [**JobsContactIndex**](#JobsContactIndex) | `JobsByPods/JobsContactIndex@Pods/JobsContactIndex.podspec` | 1 | [JobsAvatarInitials](#JobsAvatarInitials) | 0 |  |
| [**JobsCountdownButton**](#JobsCountdownButton) | `JobsByPods/JobsCountdownButton@Pods/JobsCountdownButton.podspec` | 4 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftTimer](#JobsSwiftTimer) | 2 | [**JobsAppDoor**](#JobsAppDoor), [**JobsSwiftSplash**](#JobsSwiftSplash) |
| [**JobsCryptoKit**](#JobsCryptoKit) | `JobsByPods/JobsCryptoKit@Pods/JobsCryptoKit.podspec` | 0 |  | 0 |  |
| [**JobsDebugPanel**](#JobsDebugPanel) | `JobsByPods/JobsDebugPanel@Pods/JobsDebugPanel.podspec` | 5 | [JobsByUIKit](#JobsByUIKit), [JobsInheritance](#JobsInheritance), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsEmptyView**](#JobsEmptyView) | `JobsByPods/JobsEmptyView@Pods/JobsEmptyView.podspec` | 5 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftBlock](#JobsSwiftBlock), [JobsSwiftDSL](#JobsSwiftDSL), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsFuseAnimation**](#JobsFuseAnimation) | `JobsByPods/JobsFuseAnimation@Pods/JobsFuseAnimation.podspec` | 6 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftTimer](#JobsSwiftTimer), [SnapKit](https://github.com/SnapKit/SnapKit), [lottie-ios](https://github.com/airbnb/lottie-ios) | 2 | [**JobsAudioRecorder**](#JobsAudioRecorder), [**JobsSwiftRefresher**](#JobsSwiftRefresher) |
| [**JobsGestureUnlock**](#JobsGestureUnlock) | `JobsByPods/JobsGestureUnlock@Pods/JobsGestureUnlock.podspec` | 5 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftBlock](#JobsSwiftBlock), [JobsSwiftDSL](#JobsSwiftDSL), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsGetWindow**](#JobsGetWindow) | `JobsByPods/JobsGetWindow@Pods/JobsGetWindow.podspec` | 1 | [JobsSwiftBlock](#JobsSwiftBlock) | 4 | [**JobsByUIKit**](#JobsByUIKit), [**JobsScale**](#JobsScale), [**JobsSwiftBaseTools**](#JobsSwiftBaseTools), [**JobsSwiftDSL**](#JobsSwiftDSL) |
| [**JobsIconfont**](#JobsIconfont) | `JobsByPods/JobsIconfont@Pods/JobsIconfont.podspec` | 2 | [JobsImageTools](#JobsImageTools), [JobsSwiftDSL](#JobsSwiftDSL) | 0 |  |
| [**JobsImageRotation**](#JobsImageRotation) | `JobsByPods/JobsImageRotation@Pods/JobsImageRotation.podspec` | 2 | [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftTimer](#JobsSwiftTimer) | 0 |  |
| [**JobsImageTools**](#JobsImageTools) | `JobsByPods/JobsImageTools@Pods/JobsImageTools.podspec` | 5 | [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftBlock](#JobsSwiftBlock), [JobsSwiftDSL](#JobsSwiftDSL), [Kingfisher](https://github.com/onevcat/Kingfisher), [SDWebImage](https://github.com/SDWebImage/SDWebImage) | 2 | [**JobsByUIKit**](#JobsByUIKit), [**JobsIconfont**](#JobsIconfont) |
| [**JobsInheritance**](#JobsInheritance) | `JobsByPods/JobsInheritance@Pods/JobsInheritance.podspec` | 12 | [GKNavigationBarSwift](https://github.com/QuintGao/GKNavigationBarSwift), [JobsByUIKit](#JobsByUIKit), [JobsByWebKit](#JobsByWebKit), [JobsNavBar](#JobsNavBar), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftBlock](#JobsSwiftBlock), [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftDebugTools](#JobsSwiftDebugTools), [JobsSwiftFoundation](#JobsSwiftFoundation), [JobsSwiftStandardLibrary](#JobsSwiftStandardLibrary), [JobsToast](#JobsToast), [SnapKit](https://github.com/SnapKit/SnapKit) | 6 | [**JobsAppDoor**](#JobsAppDoor), [**JobsBy3rdTools**](#JobsBy3rdTools), [**JobsDebugPanel**](#JobsDebugPanel), [**JobsSwiftAppTools**](#JobsSwiftAppTools), [**JobsSwiftOpen**](#JobsSwiftOpen), [**JobsSwiftSplash**](#JobsSwiftSplash) |
| [**JobsListCellContextMenu**](#JobsListCellContextMenu) | `JobsByPods/JobsListCellContextMenu@Pods/JobsListCellContextMenu.podspec` | 0 |  | 1 | [**JobsAdvancedMessageList**](#JobsAdvancedMessageList) |
| [**JobsListCellSwipeActions**](#JobsListCellSwipeActions) | `JobsByPods/JobsListCellSwipeActions@Pods/JobsListCellSwipeActions.podspec` | 0 |  | 1 | [**JobsAdvancedMessageList**](#JobsAdvancedMessageList) |
| [**JobsLocalNotification**](#JobsLocalNotification) | `JobsByPods/JobsLocalNotification@Pods/JobsLocalNotification.podspec` | 2 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftTools](#JobsSwiftTools) | 0 |  |
| [**JobsLuckyEnvelopeRain**](#JobsLuckyEnvelopeRain) | `JobsByPods/JobsLuckyEnvelopeRain@Pods/JobsLuckyEnvelopeRain.podspec` | 5 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftTimer](#JobsSwiftTimer), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsMarqueeView**](#JobsMarqueeView) | `JobsByPods/JobsMarqueeView@Pods/JobsMarqueeView.podspec` | 6 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftTimer](#JobsSwiftTimer), [Kingfisher](https://github.com/onevcat/Kingfisher), [SDWebImage](https://github.com/SDWebImage/SDWebImage) | 0 |  |
| [**JobsMediaGrid**](#JobsMediaGrid) | `JobsByPods/JobsMediaGrid@Pods/JobsMediaGrid.podspec` | 3 | [JobsPhotoSourceSheet](#JobsPhotoSourceSheet), [JobsSwiftDSL](#JobsSwiftDSL), [SDWebImage](https://github.com/SDWebImage/SDWebImage) | 1 | [**JobsAsyncMediaGrid**](#JobsAsyncMediaGrid) |
| [**JobsMobileDB**](#JobsMobileDB) | `JobsByPods/JobsMobileDB@Pods/JobsMobileDB.podspec` | 0 |  | 0 |  |
| [**JobsNavBar**](#JobsNavBar) | `JobsByPods/JobsNavBar@Pods/JobsNavBar.podspec` | 5 | [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftBlock](#JobsSwiftBlock), [JobsSwiftDSL](#JobsSwiftDSL), [SnapKit](https://github.com/SnapKit/SnapKit), [SwiftMessages](https://github.com/SwiftKickMobile/SwiftMessages) | 2 | [**JobsByUIKit**](#JobsByUIKit), [**JobsInheritance**](#JobsInheritance) |
| [**JobsNetworking**](#JobsNetworking) | `JobsByPods/JobsNetworking@Pods/JobsNetworking.podspec` | 3 | [Alamofire](https://github.com/Alamofire/Alamofire), [JobsSwiftDSL](#JobsSwiftDSL), [PromiseKit](https://github.com/mxcl/PromiseKit) | 0 |  |
| [**JobsPhotoSourceSheet**](#JobsPhotoSourceSheet) | `JobsByPods/JobsPhotoSourceSheet@Pods/JobsPhotoSourceSheet.podspec` | 0 |  | 2 | [**JobsAvatarHistory**](#JobsAvatarHistory), [**JobsMediaGrid**](#JobsMediaGrid) |
| [**JobsProgressBar**](#JobsProgressBar) | `JobsByPods/JobsProgressBar@Pods/JobsProgressBar.podspec` | 5 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftTimer](#JobsSwiftTimer), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsRustOCR**](#JobsRustOCR) | `JobsByPods/JobsRustOCR@Pods/JobsRustOCR.podspec` | 0 |  | 0 |  |
| [**JobsScale**](#JobsScale) | `JobsByPods/JobsScale@Pods/JobsScale.podspec` | 2 | [JobsGetWindow](#JobsGetWindow), [JobsSwiftBlock](#JobsSwiftBlock) | 3 | [**JobsBy3rdTools**](#JobsBy3rdTools), [**JobsByUIKit**](#JobsByUIKit), [**JobsSwiftAppTools**](#JobsSwiftAppTools) |
| [**JobsScreenCapture**](#JobsScreenCapture) | `JobsByPods/JobsScreenCapture@Pods/JobsScreenCapture.podspec` | 3 | [JobsSwiftBlock](#JobsSwiftBlock), [JobsSwiftDSL](#JobsSwiftDSL), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsSwiftAppTools**](#JobsSwiftAppTools) | `JobsByPods/JobsSwiftAppTools@Pods/JobsSwiftAppTools.podspec` | 12 | [JobsBy3rdTools](#JobsBy3rdTools), [JobsByUIKit](#JobsByUIKit), [JobsInheritance](#JobsInheritance), [JobsScale](#JobsScale), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftBaseTools](#JobsSwiftBaseTools), [JobsSwiftBlock](#JobsSwiftBlock), [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftTools](#JobsSwiftTools), [JobsTextTools](#JobsTextTools), [SnapKit](https://github.com/SnapKit/SnapKit), [SwiftEntryKit](https://github.com/huri000/SwiftEntryKit) | 0 |  |
| [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines) | `JobsByPods/JobsSwiftBaseDefines@Pods/JobsSwiftBaseDefines.podspec` | 2 | [JobsSwiftBlock](#JobsSwiftBlock), [JobsTextTools](#JobsTextTools) | 37 | [**JobsAppDoor**](#JobsAppDoor), [**JobsAudioRecorder**](#JobsAudioRecorder), [**JobsBy3rdTools**](#JobsBy3rdTools), [**JobsByQuartzCore**](#JobsByQuartzCore), [**JobsByUIKit**](#JobsByUIKit), [**JobsCountdownButton**](#JobsCountdownButton), [**JobsDebugPanel**](#JobsDebugPanel), [**JobsEmptyView**](#JobsEmptyView), [**JobsFuseAnimation**](#JobsFuseAnimation), [**JobsGestureUnlock**](#JobsGestureUnlock), [**JobsImageTools**](#JobsImageTools), [**JobsInheritance**](#JobsInheritance), [**JobsLuckyEnvelopeRain**](#JobsLuckyEnvelopeRain), [**JobsMarqueeView**](#JobsMarqueeView), [**JobsNavBar**](#JobsNavBar), [**JobsProgressBar**](#JobsProgressBar), [**JobsSwiftAppTools**](#JobsSwiftAppTools), [**JobsSwiftBaseTools**](#JobsSwiftBaseTools), [**JobsSwiftCalendar**](#JobsSwiftCalendar), [**JobsSwiftComment**](#JobsSwiftComment), [**JobsSwiftCountryCodeCtrl**](#JobsSwiftCountryCodeCtrl), [**JobsSwiftDSL**](#JobsSwiftDSL), [**JobsSwiftDebugTools**](#JobsSwiftDebugTools), [**JobsSwiftExcel**](#JobsSwiftExcel), [**JobsSwiftGraphicCaptcha**](#JobsSwiftGraphicCaptcha), [**JobsSwiftLinkageMenuView**](#JobsSwiftLinkageMenuView), [**JobsSwiftMarkdown**](#JobsSwiftMarkdown), [**JobsSwiftNumberStepper**](#JobsSwiftNumberStepper), [**JobsSwiftRefresher**](#JobsSwiftRefresher), [**JobsSwiftSearcher**](#JobsSwiftSearcher), [**JobsSwiftSplash**](#JobsSwiftSplash), [**JobsSwiftStandardLibrary**](#JobsSwiftStandardLibrary), [**JobsSwiftTools**](#JobsSwiftTools), [**JobsSwiftWorker**](#JobsSwiftWorker), [**JobsToast**](#JobsToast), [**JobsViewPush**](#JobsViewPush), [**JobsWalletCard**](#JobsWalletCard) |
| [**JobsSwiftBaseTools**](#JobsSwiftBaseTools) | `JobsByPods/JobsSwiftBaseTools@Pods/JobsSwiftBaseTools.podspec` | 10 | [Alamofire](https://github.com/Alamofire/Alamofire), [JobsByUIKit](#JobsByUIKit), [JobsGetWindow](#JobsGetWindow), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftBlock](#JobsSwiftBlock), [JobsSwiftDSL](#JobsSwiftDSL), [NSObject+Rx](https://github.com/RxSwiftCommunity/NSObject-Rx), [RxCocoa](https://github.com/ReactiveX/RxSwift), [RxSwift](https://github.com/ReactiveX/RxSwift), [SnapKit](https://github.com/SnapKit/SnapKit) | 2 | [**JobsBy3rdTools**](#JobsBy3rdTools), [**JobsSwiftAppTools**](#JobsSwiftAppTools) |
| [**JobsSwiftBlock**](#JobsSwiftBlock) | `JobsByPods/JobsSwiftBlock@Pods/JobsSwiftBlock.podspec` | 3 | [Kingfisher](https://github.com/onevcat/Kingfisher), [Moya](https://github.com/Moya/Moya), [SnapKit](https://github.com/SnapKit/SnapKit) | 19 | [**JobsByQuartzCore**](#JobsByQuartzCore), [**JobsByUIKit**](#JobsByUIKit), [**JobsEmptyView**](#JobsEmptyView), [**JobsGestureUnlock**](#JobsGestureUnlock), [**JobsGetWindow**](#JobsGetWindow), [**JobsImageTools**](#JobsImageTools), [**JobsInheritance**](#JobsInheritance), [**JobsNavBar**](#JobsNavBar), [**JobsScale**](#JobsScale), [**JobsScreenCapture**](#JobsScreenCapture), [**JobsSwiftAppTools**](#JobsSwiftAppTools), [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines), [**JobsSwiftBaseTools**](#JobsSwiftBaseTools), [**JobsSwiftCountryCodeCtrl**](#JobsSwiftCountryCodeCtrl), [**JobsSwiftDSL**](#JobsSwiftDSL), [**JobsSwiftMetalKit**](#JobsSwiftMetalKit), [**JobsSwiftRefresher**](#JobsSwiftRefresher), [**JobsSwiftTools**](#JobsSwiftTools), [**JobsToast**](#JobsToast) |
| [**JobsSwiftCalendar**](#JobsSwiftCalendar) | `JobsByPods/JobsSwiftCalendar@Pods/JobsSwiftCalendar.podspec` | 2 | [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL) | 0 |  |
| [**JobsSwiftComment**](#JobsSwiftComment) | `JobsByPods/JobsSwiftComment@Pods/JobsSwiftComment.podspec` | 4 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsSwiftCountryCodeCtrl**](#JobsSwiftCountryCodeCtrl) | `JobsByPods/JobsSwiftCountryCodeCtrl@Pods/JobsSwiftCountryCodeCtrl.podspec` | 6 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftBlock](#JobsSwiftBlock), [JobsSwiftDSL](#JobsSwiftDSL), [Jobsl10n](#Jobsl10n), [SnapKit](https://github.com/SnapKit/SnapKit) | 1 | [**JobsAppDoor**](#JobsAppDoor) |
| [**JobsSwiftDSL**](#JobsSwiftDSL) | `JobsByPods/JobsSwiftDSL@Pods/JobsSwiftDSL.podspec` | 9 | [BMPlayer](https://github.com/BrikerMan/BMPlayer), [GKNavigationBarSwift](https://github.com/QuintGao/GKNavigationBarSwift), [JobsGetWindow](#JobsGetWindow), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftBlock](#JobsSwiftBlock), [JobsTextTools](#JobsTextTools), [RxCocoa](https://github.com/ReactiveX/RxSwift), [RxSwift](https://github.com/ReactiveX/RxSwift), [SnapKit](https://github.com/SnapKit/SnapKit) | 47 | [**BRPickerViewSwift**](#BRPickerViewSwift), [**JobsAppDoor**](#JobsAppDoor), [**JobsAudioRecorder**](#JobsAudioRecorder), [**JobsAvatarHistory**](#JobsAvatarHistory), [**JobsBy3rdTools**](#JobsBy3rdTools), [**JobsByPDFKit**](#JobsByPDFKit), [**JobsByPhotosUI**](#JobsByPhotosUI), [**JobsByQuartzCore**](#JobsByQuartzCore), [**JobsByUIKit**](#JobsByUIKit), [**JobsByWebKit**](#JobsByWebKit), [**JobsCountdownButton**](#JobsCountdownButton), [**JobsDebugPanel**](#JobsDebugPanel), [**JobsEmptyView**](#JobsEmptyView), [**JobsFuseAnimation**](#JobsFuseAnimation), [**JobsGestureUnlock**](#JobsGestureUnlock), [**JobsIconfont**](#JobsIconfont), [**JobsImageRotation**](#JobsImageRotation), [**JobsImageTools**](#JobsImageTools), [**JobsInheritance**](#JobsInheritance), [**JobsLuckyEnvelopeRain**](#JobsLuckyEnvelopeRain), [**JobsMarqueeView**](#JobsMarqueeView), [**JobsMediaGrid**](#JobsMediaGrid), [**JobsNavBar**](#JobsNavBar), [**JobsNetworking**](#JobsNetworking), [**JobsProgressBar**](#JobsProgressBar), [**JobsScreenCapture**](#JobsScreenCapture), [**JobsSwiftAppTools**](#JobsSwiftAppTools), [**JobsSwiftBaseTools**](#JobsSwiftBaseTools), [**JobsSwiftCalendar**](#JobsSwiftCalendar), [**JobsSwiftComment**](#JobsSwiftComment), [**JobsSwiftCountryCodeCtrl**](#JobsSwiftCountryCodeCtrl), [**JobsSwiftExcel**](#JobsSwiftExcel), [**JobsSwiftFoundation**](#JobsSwiftFoundation), [**JobsSwiftGraphicCaptcha**](#JobsSwiftGraphicCaptcha), [**JobsSwiftLinkageMenuView**](#JobsSwiftLinkageMenuView), [**JobsSwiftMarkdown**](#JobsSwiftMarkdown), [**JobsSwiftMetalKit**](#JobsSwiftMetalKit), [**JobsSwiftNumberStepper**](#JobsSwiftNumberStepper), [**JobsSwiftRefresher**](#JobsSwiftRefresher), [**JobsSwiftSearcher**](#JobsSwiftSearcher), [**JobsSwiftSplash**](#JobsSwiftSplash), [**JobsSwiftTools**](#JobsSwiftTools), [**JobsSwiftUILabelScrolling**](#JobsSwiftUILabelScrolling), [**JobsToast**](#JobsToast), [**JobsViewPush**](#JobsViewPush), [**JobsVoicePlayback**](#JobsVoicePlayback), [**JobsWalletCard**](#JobsWalletCard) |
| [**JobsSwiftDebugTools**](#JobsSwiftDebugTools) | `JobsByPods/JobsSwiftDebugTools@Pods/JobsSwiftDebugTools.podspec` | 3 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsToast](#JobsToast) | 1 | [**JobsInheritance**](#JobsInheritance) |
| [**JobsSwiftDeviceGuard**](#JobsSwiftDeviceGuard) | `JobsByPods/JobsSwiftDeviceGuard@Pods/JobsSwiftDeviceGuard.podspec` | 0 |  | 0 |  |
| [**JobsSwiftExcel**](#JobsSwiftExcel) | `JobsByPods/JobsSwiftExcel@Pods/JobsSwiftExcel.podspec` | 5 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftUILabelScrolling](#JobsSwiftUILabelScrolling), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsSwiftFoundation**](#JobsSwiftFoundation) | `JobsByPods/JobsSwiftFoundation@Pods/JobsSwiftFoundation.podspec` | 2 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftDSL](#JobsSwiftDSL) | 1 | [**JobsInheritance**](#JobsInheritance) |
| [**JobsSwiftGraphicCaptcha**](#JobsSwiftGraphicCaptcha) | `JobsByPods/JobsSwiftGraphicCaptcha@Pods/JobsSwiftGraphicCaptcha.podspec` | 2 | [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL) | 1 | [**JobsAppDoor**](#JobsAppDoor) |
| [**JobsSwiftLinkageMenuView**](#JobsSwiftLinkageMenuView) | `JobsByPods/JobsSwiftLinkageMenuView@Pods/JobsSwiftLinkageMenuView.podspec` | 3 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL) | 0 |  |
| [**JobsSwiftMarkdown**](#JobsSwiftMarkdown) | `JobsByPods/JobsSwiftMarkdown@Pods/JobsSwiftMarkdown.podspec` | 3 | [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsSwiftMetalKit**](#JobsSwiftMetalKit) | `JobsByPods/MetalKit@Pods/JobsSwiftMetalKit.podspec` | 2 | [JobsSwiftBlock](#JobsSwiftBlock), [JobsSwiftDSL](#JobsSwiftDSL) | 1 | [**JobsBy3rdTools**](#JobsBy3rdTools) |
| [**JobsSwiftNumberStepper**](#JobsSwiftNumberStepper) | `JobsByPods/JobsSwiftNumberStepper@Pods/JobsSwiftNumberStepper.podspec` | 4 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsSwiftOpen**](#JobsSwiftOpen) | `JobsByPods/JobsSwiftOpen@Pods/JobsSwiftOpen.podspec` | 4 | [GKNavigationBarSwift](https://github.com/QuintGao/GKNavigationBarSwift), [JobsByUIKit](#JobsByUIKit), [JobsInheritance](#JobsInheritance), [SnapKit](https://github.com/SnapKit/SnapKit) | 1 | [**JobsSwiftSplash**](#JobsSwiftSplash) |
| [**JobsSwiftPatch**](#JobsSwiftPatch) | `JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.podspec` | 0 |  | 0 |  |
| [**JobsSwiftRefresher**](#JobsSwiftRefresher) | `JobsByPods/JobsSwiftRefresher@Pods/JobsSwiftRefresher.podspec` | 8 | [JobsByUIKit](#JobsByUIKit), [JobsFuseAnimation](#JobsFuseAnimation), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftBlock](#JobsSwiftBlock), [JobsSwiftDSL](#JobsSwiftDSL), [SDWebImage](https://github.com/SDWebImage/SDWebImage), [SnapKit](https://github.com/SnapKit/SnapKit), [lottie-ios](https://github.com/airbnb/lottie-ios) | 1 | [**JobsSwiftWorker**](#JobsSwiftWorker) |
| [**JobsSwiftSearcher**](#JobsSwiftSearcher) | `JobsByPods/JobsSwiftSearcher@Pods/JobsSwiftSearcher.podspec` | 5 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL), [Jobsl10n](#Jobsl10n), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsSwiftSplash**](#JobsSwiftSplash) | `JobsByPods/JobsSwiftSplash@Pods/JobsSwiftSplash.podspec` | 7 | [JobsByUIKit](#JobsByUIKit), [JobsCountdownButton](#JobsCountdownButton), [JobsInheritance](#JobsInheritance), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftOpen](#JobsSwiftOpen), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsSwiftStandardLibrary**](#JobsSwiftStandardLibrary) | `JobsByPods/JobsSwiftStandardLibrary@Pods/JobsSwiftStandardLibrary.podspec` | 1 | [JobsSwiftBaseDefines](#JobsSwiftBaseDefines) | 2 | [**JobsBy3rdTools**](#JobsBy3rdTools), [**JobsInheritance**](#JobsInheritance) |
| [**JobsSwiftTaskCenter**](#JobsSwiftTaskCenter) | `JobsByPods/JobsSwiftTaskCenter@Pods/JobsSwiftTaskCenter.podspec` | 1 | [JobsSwiftTimer](#JobsSwiftTimer) | 1 | [**JobsSwiftWorker**](#JobsSwiftWorker) |
| [**JobsSwiftTimer**](#JobsSwiftTimer) | `JobsByPods/JobsSwiftTimer@Pods/JobsSwiftTimer.podspec` | 0 |  | 13 | [**JobsAudioRecorder**](#JobsAudioRecorder), [**JobsAvatarHistory**](#JobsAvatarHistory), [**JobsByUIKit**](#JobsByUIKit), [**JobsCountdownButton**](#JobsCountdownButton), [**JobsFuseAnimation**](#JobsFuseAnimation), [**JobsImageRotation**](#JobsImageRotation), [**JobsLuckyEnvelopeRain**](#JobsLuckyEnvelopeRain), [**JobsMarqueeView**](#JobsMarqueeView), [**JobsProgressBar**](#JobsProgressBar), [**JobsSwiftTaskCenter**](#JobsSwiftTaskCenter), [**JobsSwiftTimerMgr**](#JobsSwiftTimerMgr), [**JobsSwiftUILabelScrolling**](#JobsSwiftUILabelScrolling), [**JobsSwiftWorker**](#JobsSwiftWorker) |
| [**JobsSwiftTimerMgr**](#JobsSwiftTimerMgr) | `JobsByPods/JobsSwiftTimerMgr@Pods/JobsSwiftTimerMgr.podspec` | 1 | [JobsSwiftTimer](#JobsSwiftTimer) | 0 |  |
| [**JobsSwiftTools**](#JobsSwiftTools) | `JobsByPods/JobsSwiftTools@Pods/JobsSwiftTools.podspec` | 8 | [Flutter](#Flutter), [FlutterPluginRegistrant](#FlutterPluginRegistrant), [JobsByPhotosUI](#JobsByPhotosUI), [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftBlock](#JobsSwiftBlock), [JobsSwiftDSL](#JobsSwiftDSL), [JobsToast](#JobsToast) | 3 | [**JobsBy3rdTools**](#JobsBy3rdTools), [**JobsLocalNotification**](#JobsLocalNotification), [**JobsSwiftAppTools**](#JobsSwiftAppTools) |
| [**JobsSwiftUILabelScrolling**](#JobsSwiftUILabelScrolling) | `JobsByPods/JobsSwiftUILabelScrolling@Pods/JobsSwiftUILabelScrolling.podspec` | 2 | [JobsSwiftDSL](#JobsSwiftDSL), [JobsSwiftTimer](#JobsSwiftTimer) | 1 | [**JobsSwiftExcel**](#JobsSwiftExcel) |
| [**JobsSwiftWebSocket**](#JobsSwiftWebSocket) | `JobsByPods/JobsSwiftWebSocket@Pods/JobsSwiftWebSocket.podspec` | 0 |  | 0 |  |
| [**JobsSwiftWorker**](#JobsSwiftWorker) | `JobsByPods/JobsSwiftWorker@Pods/JobsSwiftWorker.podspec` | 7 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftRefresher](#JobsSwiftRefresher), [JobsSwiftTaskCenter](#JobsSwiftTaskCenter), [JobsSwiftTimer](#JobsSwiftTimer), [Jobsl10n](#Jobsl10n), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsTextTools**](#JobsTextTools) | `JobsByPods/JobsTextTools@Pods/JobsTextTools.podspec` | 0 |  | 5 | [**JobsBy3rdTools**](#JobsBy3rdTools), [**JobsByUIKit**](#JobsByUIKit), [**JobsSwiftAppTools**](#JobsSwiftAppTools), [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines), [**JobsSwiftDSL**](#JobsSwiftDSL) |
| [**JobsToast**](#JobsToast) | `JobsByPods/JobsToast@Pods/JobsToast.podspec` | 5 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftBlock](#JobsSwiftBlock), [JobsSwiftDSL](#JobsSwiftDSL), [SnapKit](https://github.com/SnapKit/SnapKit) | 3 | [**JobsInheritance**](#JobsInheritance), [**JobsSwiftDebugTools**](#JobsSwiftDebugTools), [**JobsSwiftTools**](#JobsSwiftTools) |
| [**JobsViewPush**](#JobsViewPush) | `JobsByPods/JobsViewPush@Pods/JobsViewPush.podspec` | 2 | [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL) | 1 | [**JobsByUIKit**](#JobsByUIKit) |
| [**JobsVoicePlayback**](#JobsVoicePlayback) | `JobsByPods/JobsVoicePlayback@Pods/JobsVoicePlayback.podspec` | 3 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftDSL](#JobsSwiftDSL), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**JobsWalletCard**](#JobsWalletCard) | `JobsByPods/JobsWalletCard@Pods/JobsWalletCard.podspec` | 4 | [JobsByUIKit](#JobsByUIKit), [JobsSwiftBaseDefines](#JobsSwiftBaseDefines), [JobsSwiftDSL](#JobsSwiftDSL), [SnapKit](https://github.com/SnapKit/SnapKit) | 0 |  |
| [**Jobsl10n**](#Jobsl10n) | `JobsByPods/Jobsl10n@Pods/Jobsl10n.podspec` | 0 |  | 4 | [**JobsByUIKit**](#JobsByUIKit), [**JobsSwiftCountryCodeCtrl**](#JobsSwiftCountryCodeCtrl), [**JobsSwiftSearcher**](#JobsSwiftSearcher), [**JobsSwiftWorker**](#JobsSwiftWorker) |
| [**Texture**](#Texture) | `JobsByPods/ManualBySwiftPods@Pods/Texture/Texture.podspec` | 4 | IGListDiffKit, IGListKit, PINRemoteImage, Yoga | 1 | [**TextureSwiftSupport**](#TextureSwiftSupport) |
| [**TextureSwiftSupport**](#TextureSwiftSupport) | `JobsByPods/ManualBySwiftPods@Pods/TextureSwiftSupport/TextureSwiftSupport.podspec` | 2 | Descriptors, [Texture](#Texture) | 0 |  |

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">二、0 下游依赖 Pod <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| Pod | Podspec |
|---|---|
| [**Flutter**](#Flutter) | `my_flutter/.ios/Flutter/Flutter.podspec` |
| [**JobsAppIconRibbon**](#JobsAppIconRibbon) | `JobsByPods/JobsAppIconRibbon@Pods/JobsAppIconRibbon.podspec` |
| [**JobsAsyncUIKit**](#JobsAsyncUIKit) | `JobsByPods/JobsAsyncUIKit@Pods/JobsAsyncUIKit.podspec` |
| [**JobsAvatarInitials**](#JobsAvatarInitials) | `JobsByPods/JobsAvatarInitials@Pods/JobsAvatarInitials.podspec` |
| [**JobsBluetooth**](#JobsBluetooth) | `JobsByPods/JobsBluetooth@Pods/JobsBluetooth.podspec` |
| [**JobsCryptoKit**](#JobsCryptoKit) | `JobsByPods/JobsCryptoKit@Pods/JobsCryptoKit.podspec` |
| [**JobsListCellContextMenu**](#JobsListCellContextMenu) | `JobsByPods/JobsListCellContextMenu@Pods/JobsListCellContextMenu.podspec` |
| [**JobsListCellSwipeActions**](#JobsListCellSwipeActions) | `JobsByPods/JobsListCellSwipeActions@Pods/JobsListCellSwipeActions.podspec` |
| [**JobsMobileDB**](#JobsMobileDB) | `JobsByPods/JobsMobileDB@Pods/JobsMobileDB.podspec` |
| [**JobsPhotoSourceSheet**](#JobsPhotoSourceSheet) | `JobsByPods/JobsPhotoSourceSheet@Pods/JobsPhotoSourceSheet.podspec` |
| [**JobsRustOCR**](#JobsRustOCR) | `JobsByPods/JobsRustOCR@Pods/JobsRustOCR.podspec` |
| [**JobsSwiftDeviceGuard**](#JobsSwiftDeviceGuard) | `JobsByPods/JobsSwiftDeviceGuard@Pods/JobsSwiftDeviceGuard.podspec` |
| [**JobsSwiftPatch**](#JobsSwiftPatch) | `JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.podspec` |
| [**JobsSwiftTimer**](#JobsSwiftTimer) | `JobsByPods/JobsSwiftTimer@Pods/JobsSwiftTimer.podspec` |
| [**JobsSwiftWebSocket**](#JobsSwiftWebSocket) | `JobsByPods/JobsSwiftWebSocket@Pods/JobsSwiftWebSocket.podspec` |
| [**JobsTextTools**](#JobsTextTools) | `JobsByPods/JobsTextTools@Pods/JobsTextTools.podspec` |
| [**Jobsl10n**](#Jobsl10n) | `JobsByPods/Jobsl10n@Pods/Jobsl10n.podspec` |

## <span id="jobs-toc-heading-5" data-jobs-toc="v2">三、已过滤的同 Pod 内部 subspec 依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

这些依赖只表达同一个 Pod 内部 subspec 的包含关系，不参与 Pod 与 Pod 之间的循环依赖判断。

| Pod | 声明位置 | 内部依赖 | 行号 |
|---|---|---|---:|
| [**JobsNetworking**](#JobsNetworking) | `JobsNetworking/AF4` | `JobsNetworking/Core` | `60` |
| [**JobsNetworking**](#JobsNetworking) | `JobsNetworking/AF5` | `JobsNetworking/Core` | `53` |
| [**JobsNetworking**](#JobsNetworking) | `JobsNetworking/Async` | `JobsNetworking/Core` | `66` |
| [**JobsNetworking**](#JobsNetworking) | `JobsNetworking/PromiseKit` | `JobsNetworking/Core` | `72` |
| [**JobsSwiftRefresher**](#JobsSwiftRefresher) | `JobsSwiftRefresher/Lottie` | `JobsSwiftRefresher/Core` | `46` |
| [**JobsSwiftRefresher**](#JobsSwiftRefresher) | `JobsSwiftRefresher/SDWebImage` | `JobsSwiftRefresher/Core` | `54` |
| [**JobsSwiftTools**](#JobsSwiftTools) | `JobsSwiftTools/Flutter` | `JobsSwiftTools/Core` | `37` |
| [**Texture**](#Texture) | `Texture/AssetsLibrary` | `Texture/Core` | `109` |
| [**Texture**](#Texture) | `Texture/IGListKit` | `Texture/Core` | `62` |
| [**Texture**](#Texture) | `Texture/MapKit` | `Texture/Core` | `93` |
| [**Texture**](#Texture) | `Texture/PINRemoteImage` | `Texture/Core` | `54` |
| [**Texture**](#Texture) | `Texture/Photos` | `Texture/Core` | `101` |
| [**Texture**](#Texture) | `Texture/TextNode2` | `Texture/Core` | `77` |
| [**Texture**](#Texture) | `Texture/Video` | `Texture/Core` | `85` |
| [**Texture**](#Texture) | `Texture/Yoga` | `Texture/Core` | `69` |
| [**TextureSwiftSupport**](#TextureSwiftSupport) | `TextureSwiftSupport/Components` | `TextureSwiftSupport/LayoutSpecBuilders` | `23` |

## <span id="jobs-toc-heading-6" data-jobs-toc="v2">四、Pod 间循环依赖检测 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

> 未发现仓库内 Pod 间循环依赖。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">五、仓库内 Pod 相互依赖图 Mermaid <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

只展示依赖目标也在本次扫描到的 `.podspec` 里存在的关系；同 Pod 内部 subspec 依赖已过滤，不计入 Pod 级依赖/循环分析；跨 Pod subspec 依赖显示为主 Pod 名；仓库内 Pod 匹配只采用精确名称，避免把 MJRefresh 误判为 MJRefreshExtra。

```mermaid
flowchart LR
  Nd4b3dbc3878b["BRPickerViewSwift"] --> N32038075ad22["JobsByUIKit"]
  Nd4b3dbc3878b["BRPickerViewSwift"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N14747c15d95a["FlutterPluginRegistrant"] --> Nc047b10eee76["Flutter"]
  N5239466b0966["JobsAdvancedMessageList"] --> N0550753bf0b9["JobsListCellContextMenu"]
  N5239466b0966["JobsAdvancedMessageList"] --> Nac7ac45c77ae["JobsListCellSwipeActions"]
  N4f58ddb65c39["JobsAppDoor"] --> N32038075ad22["JobsByUIKit"]
  N4f58ddb65c39["JobsAppDoor"] --> N8a2865d24b8e["JobsCountdownButton"]
  N4f58ddb65c39["JobsAppDoor"] --> N7a9c7bee01af["JobsInheritance"]
  N4f58ddb65c39["JobsAppDoor"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N4f58ddb65c39["JobsAppDoor"] --> N864e1073160b["JobsSwiftCountryCodeCtrl"]
  N4f58ddb65c39["JobsAppDoor"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N4f58ddb65c39["JobsAppDoor"] --> N4766a6f4cf01["JobsSwiftGraphicCaptcha"]
  N1a0f19bed20a["JobsAsyncMediaGrid"] --> N521744f3a155["JobsAsyncUIKit"]
  N1a0f19bed20a["JobsAsyncMediaGrid"] --> N204b11aca9e8["JobsMediaGrid"]
  N15f4e1ea4c23["JobsAudioRecorder"] --> N32038075ad22["JobsByUIKit"]
  N15f4e1ea4c23["JobsAudioRecorder"] --> N7ddf250cfc68["JobsFuseAnimation"]
  N15f4e1ea4c23["JobsAudioRecorder"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N15f4e1ea4c23["JobsAudioRecorder"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N15f4e1ea4c23["JobsAudioRecorder"] --> Nfd94adb51598["JobsSwiftTimer"]
  N18a82995da1c["JobsAvatarHistory"] --> N32038075ad22["JobsByUIKit"]
  N18a82995da1c["JobsAvatarHistory"] --> Na36cb6593af5["JobsPhotoSourceSheet"]
  N18a82995da1c["JobsAvatarHistory"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N18a82995da1c["JobsAvatarHistory"] --> Nfd94adb51598["JobsSwiftTimer"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N32038075ad22["JobsByUIKit"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N7a9c7bee01af["JobsInheritance"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> Nc605e6b5421d["JobsScale"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N5c1ec45910c6["JobsSwiftBaseTools"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N9ab5a04190d8["JobsSwiftMetalKit"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N8f1bbfe879cc["JobsSwiftStandardLibrary"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> Na568a595b2c6["JobsSwiftTools"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> Nfc90a51d0828["JobsTextTools"]
  Nf7efbfe37151["JobsByPDFKit"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nca216f1c5269["JobsByPhotosUI"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nc743e46b146a["JobsByQuartzCore"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nc743e46b146a["JobsByQuartzCore"] --> Nc7567108c45a["JobsSwiftBlock"]
  Nc743e46b146a["JobsByQuartzCore"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N32038075ad22["JobsByUIKit"] --> Nc743e46b146a["JobsByQuartzCore"]
  N32038075ad22["JobsByUIKit"] --> N10ee0e68a559["JobsGetWindow"]
  N32038075ad22["JobsByUIKit"] --> N6dbcbd6c076c["JobsImageTools"]
  N32038075ad22["JobsByUIKit"] --> Nd9dbfc611984["JobsNavBar"]
  N32038075ad22["JobsByUIKit"] --> Nc605e6b5421d["JobsScale"]
  N32038075ad22["JobsByUIKit"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N32038075ad22["JobsByUIKit"] --> Nc7567108c45a["JobsSwiftBlock"]
  N32038075ad22["JobsByUIKit"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N32038075ad22["JobsByUIKit"] --> Nfd94adb51598["JobsSwiftTimer"]
  N32038075ad22["JobsByUIKit"] --> Nfc90a51d0828["JobsTextTools"]
  N32038075ad22["JobsByUIKit"] --> Nc82869dc3347["JobsViewPush"]
  N32038075ad22["JobsByUIKit"] --> N9dff37c8d77e["Jobsl10n"]
  N1f955db97679["JobsByWebKit"] --> N32038075ad22["JobsByUIKit"]
  N1f955db97679["JobsByWebKit"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N77f454155699["JobsContactIndex"] --> N8e006365d0d5["JobsAvatarInitials"]
  N8a2865d24b8e["JobsCountdownButton"] --> N32038075ad22["JobsByUIKit"]
  N8a2865d24b8e["JobsCountdownButton"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N8a2865d24b8e["JobsCountdownButton"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N8a2865d24b8e["JobsCountdownButton"] --> Nfd94adb51598["JobsSwiftTimer"]
  Ndb169ebb8eb6["JobsDebugPanel"] --> N32038075ad22["JobsByUIKit"]
  Ndb169ebb8eb6["JobsDebugPanel"] --> N7a9c7bee01af["JobsInheritance"]
  Ndb169ebb8eb6["JobsDebugPanel"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Ndb169ebb8eb6["JobsDebugPanel"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nb2853a7530c8["JobsEmptyView"] --> N32038075ad22["JobsByUIKit"]
  Nb2853a7530c8["JobsEmptyView"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nb2853a7530c8["JobsEmptyView"] --> Nc7567108c45a["JobsSwiftBlock"]
  Nb2853a7530c8["JobsEmptyView"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N7ddf250cfc68["JobsFuseAnimation"] --> N32038075ad22["JobsByUIKit"]
  N7ddf250cfc68["JobsFuseAnimation"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N7ddf250cfc68["JobsFuseAnimation"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N7ddf250cfc68["JobsFuseAnimation"] --> Nfd94adb51598["JobsSwiftTimer"]
  N8ce46417a954["JobsGestureUnlock"] --> N32038075ad22["JobsByUIKit"]
  N8ce46417a954["JobsGestureUnlock"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N8ce46417a954["JobsGestureUnlock"] --> Nc7567108c45a["JobsSwiftBlock"]
  N8ce46417a954["JobsGestureUnlock"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N10ee0e68a559["JobsGetWindow"] --> Nc7567108c45a["JobsSwiftBlock"]
  Nfc0e914631da["JobsIconfont"] --> N6dbcbd6c076c["JobsImageTools"]
  Nfc0e914631da["JobsIconfont"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N01f9ce4ed41b["JobsImageRotation"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N01f9ce4ed41b["JobsImageRotation"] --> Nfd94adb51598["JobsSwiftTimer"]
  N6dbcbd6c076c["JobsImageTools"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N6dbcbd6c076c["JobsImageTools"] --> Nc7567108c45a["JobsSwiftBlock"]
  N6dbcbd6c076c["JobsImageTools"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N7a9c7bee01af["JobsInheritance"] --> N32038075ad22["JobsByUIKit"]
  N7a9c7bee01af["JobsInheritance"] --> N1f955db97679["JobsByWebKit"]
  N7a9c7bee01af["JobsInheritance"] --> Nd9dbfc611984["JobsNavBar"]
  N7a9c7bee01af["JobsInheritance"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N7a9c7bee01af["JobsInheritance"] --> Nc7567108c45a["JobsSwiftBlock"]
  N7a9c7bee01af["JobsInheritance"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N7a9c7bee01af["JobsInheritance"] --> N807eaeffe5a4["JobsSwiftDebugTools"]
  N7a9c7bee01af["JobsInheritance"] --> N37fa4b9e4579["JobsSwiftFoundation"]
  N7a9c7bee01af["JobsInheritance"] --> N8f1bbfe879cc["JobsSwiftStandardLibrary"]
  N7a9c7bee01af["JobsInheritance"] --> N9817f6c3f4e6["JobsToast"]
  N21756f8f29e8["JobsLocalNotification"] --> N32038075ad22["JobsByUIKit"]
  N21756f8f29e8["JobsLocalNotification"] --> Na568a595b2c6["JobsSwiftTools"]
  N899875e07d1b["JobsLuckyEnvelopeRain"] --> N32038075ad22["JobsByUIKit"]
  N899875e07d1b["JobsLuckyEnvelopeRain"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N899875e07d1b["JobsLuckyEnvelopeRain"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N899875e07d1b["JobsLuckyEnvelopeRain"] --> Nfd94adb51598["JobsSwiftTimer"]
  N9e7dc84491e8["JobsMarqueeView"] --> N32038075ad22["JobsByUIKit"]
  N9e7dc84491e8["JobsMarqueeView"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N9e7dc84491e8["JobsMarqueeView"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N9e7dc84491e8["JobsMarqueeView"] --> Nfd94adb51598["JobsSwiftTimer"]
  N204b11aca9e8["JobsMediaGrid"] --> Na36cb6593af5["JobsPhotoSourceSheet"]
  N204b11aca9e8["JobsMediaGrid"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nd9dbfc611984["JobsNavBar"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nd9dbfc611984["JobsNavBar"] --> Nc7567108c45a["JobsSwiftBlock"]
  Nd9dbfc611984["JobsNavBar"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nf3793743ec40["JobsNetworking"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Na62a2c62f899["JobsProgressBar"] --> N32038075ad22["JobsByUIKit"]
  Na62a2c62f899["JobsProgressBar"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Na62a2c62f899["JobsProgressBar"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Na62a2c62f899["JobsProgressBar"] --> Nfd94adb51598["JobsSwiftTimer"]
  Nc605e6b5421d["JobsScale"] --> N10ee0e68a559["JobsGetWindow"]
  Nc605e6b5421d["JobsScale"] --> Nc7567108c45a["JobsSwiftBlock"]
  Ncda689e68d60["JobsScreenCapture"] --> Nc7567108c45a["JobsSwiftBlock"]
  Ncda689e68d60["JobsScreenCapture"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N7203a303dc13["JobsSwiftAppTools"] --> Nfe1ff997a5d3["JobsBy3rdTools"]
  N7203a303dc13["JobsSwiftAppTools"] --> N32038075ad22["JobsByUIKit"]
  N7203a303dc13["JobsSwiftAppTools"] --> N7a9c7bee01af["JobsInheritance"]
  N7203a303dc13["JobsSwiftAppTools"] --> Nc605e6b5421d["JobsScale"]
  N7203a303dc13["JobsSwiftAppTools"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N7203a303dc13["JobsSwiftAppTools"] --> N5c1ec45910c6["JobsSwiftBaseTools"]
  N7203a303dc13["JobsSwiftAppTools"] --> Nc7567108c45a["JobsSwiftBlock"]
  N7203a303dc13["JobsSwiftAppTools"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N7203a303dc13["JobsSwiftAppTools"] --> Na568a595b2c6["JobsSwiftTools"]
  N7203a303dc13["JobsSwiftAppTools"] --> Nfc90a51d0828["JobsTextTools"]
  N8dbe54185e82["JobsSwiftBaseDefines"] --> Nc7567108c45a["JobsSwiftBlock"]
  N8dbe54185e82["JobsSwiftBaseDefines"] --> Nfc90a51d0828["JobsTextTools"]
  N5c1ec45910c6["JobsSwiftBaseTools"] --> N32038075ad22["JobsByUIKit"]
  N5c1ec45910c6["JobsSwiftBaseTools"] --> N10ee0e68a559["JobsGetWindow"]
  N5c1ec45910c6["JobsSwiftBaseTools"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N5c1ec45910c6["JobsSwiftBaseTools"] --> Nc7567108c45a["JobsSwiftBlock"]
  N5c1ec45910c6["JobsSwiftBaseTools"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N36e97db88904["JobsSwiftCalendar"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N36e97db88904["JobsSwiftCalendar"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Na86a709bdc2a["JobsSwiftComment"] --> N32038075ad22["JobsByUIKit"]
  Na86a709bdc2a["JobsSwiftComment"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Na86a709bdc2a["JobsSwiftComment"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N864e1073160b["JobsSwiftCountryCodeCtrl"] --> N32038075ad22["JobsByUIKit"]
  N864e1073160b["JobsSwiftCountryCodeCtrl"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N864e1073160b["JobsSwiftCountryCodeCtrl"] --> Nc7567108c45a["JobsSwiftBlock"]
  N864e1073160b["JobsSwiftCountryCodeCtrl"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N864e1073160b["JobsSwiftCountryCodeCtrl"] --> N9dff37c8d77e["Jobsl10n"]
  Nbd4d8031c54b["JobsSwiftDSL"] --> N10ee0e68a559["JobsGetWindow"]
  Nbd4d8031c54b["JobsSwiftDSL"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nbd4d8031c54b["JobsSwiftDSL"] --> Nc7567108c45a["JobsSwiftBlock"]
  Nbd4d8031c54b["JobsSwiftDSL"] --> Nfc90a51d0828["JobsTextTools"]
  N807eaeffe5a4["JobsSwiftDebugTools"] --> N32038075ad22["JobsByUIKit"]
  N807eaeffe5a4["JobsSwiftDebugTools"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N807eaeffe5a4["JobsSwiftDebugTools"] --> N9817f6c3f4e6["JobsToast"]
  Nd838a552f1e9["JobsSwiftExcel"] --> N32038075ad22["JobsByUIKit"]
  Nd838a552f1e9["JobsSwiftExcel"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nd838a552f1e9["JobsSwiftExcel"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nd838a552f1e9["JobsSwiftExcel"] --> N9c469352bb95["JobsSwiftUILabelScrolling"]
  N37fa4b9e4579["JobsSwiftFoundation"] --> N32038075ad22["JobsByUIKit"]
  N37fa4b9e4579["JobsSwiftFoundation"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N4766a6f4cf01["JobsSwiftGraphicCaptcha"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N4766a6f4cf01["JobsSwiftGraphicCaptcha"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Ncf7cf96d5c5b["JobsSwiftLinkageMenuView"] --> N32038075ad22["JobsByUIKit"]
  Ncf7cf96d5c5b["JobsSwiftLinkageMenuView"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Ncf7cf96d5c5b["JobsSwiftLinkageMenuView"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nf1b61f57c95b["JobsSwiftMarkdown"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nf1b61f57c95b["JobsSwiftMarkdown"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N9ab5a04190d8["JobsSwiftMetalKit"] --> Nc7567108c45a["JobsSwiftBlock"]
  N9ab5a04190d8["JobsSwiftMetalKit"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N85834c64f212["JobsSwiftNumberStepper"] --> N32038075ad22["JobsByUIKit"]
  N85834c64f212["JobsSwiftNumberStepper"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N85834c64f212["JobsSwiftNumberStepper"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Ndeefa3bde62f["JobsSwiftOpen"] --> N32038075ad22["JobsByUIKit"]
  Ndeefa3bde62f["JobsSwiftOpen"] --> N7a9c7bee01af["JobsInheritance"]
  N46b63f6b4fdf["JobsSwiftRefresher"] --> N32038075ad22["JobsByUIKit"]
  N46b63f6b4fdf["JobsSwiftRefresher"] --> N7ddf250cfc68["JobsFuseAnimation"]
  N46b63f6b4fdf["JobsSwiftRefresher"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N46b63f6b4fdf["JobsSwiftRefresher"] --> Nc7567108c45a["JobsSwiftBlock"]
  N46b63f6b4fdf["JobsSwiftRefresher"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Na7c17ffc696d["JobsSwiftSearcher"] --> N32038075ad22["JobsByUIKit"]
  Na7c17ffc696d["JobsSwiftSearcher"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Na7c17ffc696d["JobsSwiftSearcher"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Na7c17ffc696d["JobsSwiftSearcher"] --> N9dff37c8d77e["Jobsl10n"]
  Naca16b0b1541["JobsSwiftSplash"] --> N32038075ad22["JobsByUIKit"]
  Naca16b0b1541["JobsSwiftSplash"] --> N8a2865d24b8e["JobsCountdownButton"]
  Naca16b0b1541["JobsSwiftSplash"] --> N7a9c7bee01af["JobsInheritance"]
  Naca16b0b1541["JobsSwiftSplash"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Naca16b0b1541["JobsSwiftSplash"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Naca16b0b1541["JobsSwiftSplash"] --> Ndeefa3bde62f["JobsSwiftOpen"]
  N8f1bbfe879cc["JobsSwiftStandardLibrary"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Naf3906ede4aa["JobsSwiftTaskCenter"] --> Nfd94adb51598["JobsSwiftTimer"]
  N8c210a17ad9f["JobsSwiftTimerMgr"] --> Nfd94adb51598["JobsSwiftTimer"]
  Na568a595b2c6["JobsSwiftTools"] --> Nc047b10eee76["Flutter"]
  Na568a595b2c6["JobsSwiftTools"] --> N14747c15d95a["FlutterPluginRegistrant"]
  Na568a595b2c6["JobsSwiftTools"] --> Nca216f1c5269["JobsByPhotosUI"]
  Na568a595b2c6["JobsSwiftTools"] --> N32038075ad22["JobsByUIKit"]
  Na568a595b2c6["JobsSwiftTools"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Na568a595b2c6["JobsSwiftTools"] --> Nc7567108c45a["JobsSwiftBlock"]
  Na568a595b2c6["JobsSwiftTools"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Na568a595b2c6["JobsSwiftTools"] --> N9817f6c3f4e6["JobsToast"]
  N9c469352bb95["JobsSwiftUILabelScrolling"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N9c469352bb95["JobsSwiftUILabelScrolling"] --> Nfd94adb51598["JobsSwiftTimer"]
  N2f0325b518dd["JobsSwiftWorker"] --> N32038075ad22["JobsByUIKit"]
  N2f0325b518dd["JobsSwiftWorker"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N2f0325b518dd["JobsSwiftWorker"] --> N46b63f6b4fdf["JobsSwiftRefresher"]
  N2f0325b518dd["JobsSwiftWorker"] --> Naf3906ede4aa["JobsSwiftTaskCenter"]
  N2f0325b518dd["JobsSwiftWorker"] --> Nfd94adb51598["JobsSwiftTimer"]
  N2f0325b518dd["JobsSwiftWorker"] --> N9dff37c8d77e["Jobsl10n"]
  N9817f6c3f4e6["JobsToast"] --> N32038075ad22["JobsByUIKit"]
  N9817f6c3f4e6["JobsToast"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N9817f6c3f4e6["JobsToast"] --> Nc7567108c45a["JobsSwiftBlock"]
  N9817f6c3f4e6["JobsToast"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nc82869dc3347["JobsViewPush"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nc82869dc3347["JobsViewPush"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N6ea7e3397f11["JobsVoicePlayback"] --> N32038075ad22["JobsByUIKit"]
  N6ea7e3397f11["JobsVoicePlayback"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N94b8d909881b["JobsWalletCard"] --> N32038075ad22["JobsByUIKit"]
  N94b8d909881b["JobsWalletCard"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N94b8d909881b["JobsWalletCard"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N4b8597aa9c62["TextureSwiftSupport"] --> Na3e8ae43188a["Texture"]
```

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">六、全部依赖图 Mermaid <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

```mermaid
flowchart LR
  Nd4b3dbc3878b["BRPickerViewSwift"] --> N32038075ad22["JobsByUIKit"]
  Nd4b3dbc3878b["BRPickerViewSwift"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nd4b3dbc3878b["BRPickerViewSwift"] --> N1f6f7544eaea["SnapKit"]
  N14747c15d95a["FlutterPluginRegistrant"] --> Nc047b10eee76["Flutter"]
  N5239466b0966["JobsAdvancedMessageList"] --> N0550753bf0b9["JobsListCellContextMenu"]
  N5239466b0966["JobsAdvancedMessageList"] --> Nac7ac45c77ae["JobsListCellSwipeActions"]
  N4f58ddb65c39["JobsAppDoor"] --> N32038075ad22["JobsByUIKit"]
  N4f58ddb65c39["JobsAppDoor"] --> N8a2865d24b8e["JobsCountdownButton"]
  N4f58ddb65c39["JobsAppDoor"] --> N7a9c7bee01af["JobsInheritance"]
  N4f58ddb65c39["JobsAppDoor"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N4f58ddb65c39["JobsAppDoor"] --> N864e1073160b["JobsSwiftCountryCodeCtrl"]
  N4f58ddb65c39["JobsAppDoor"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N4f58ddb65c39["JobsAppDoor"] --> N4766a6f4cf01["JobsSwiftGraphicCaptcha"]
  N4f58ddb65c39["JobsAppDoor"] --> N1f6f7544eaea["SnapKit"]
  N1a0f19bed20a["JobsAsyncMediaGrid"] --> N521744f3a155["JobsAsyncUIKit"]
  N1a0f19bed20a["JobsAsyncMediaGrid"] --> N204b11aca9e8["JobsMediaGrid"]
  N15f4e1ea4c23["JobsAudioRecorder"] --> N32038075ad22["JobsByUIKit"]
  N15f4e1ea4c23["JobsAudioRecorder"] --> N7ddf250cfc68["JobsFuseAnimation"]
  N15f4e1ea4c23["JobsAudioRecorder"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N15f4e1ea4c23["JobsAudioRecorder"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N15f4e1ea4c23["JobsAudioRecorder"] --> Nfd94adb51598["JobsSwiftTimer"]
  N18a82995da1c["JobsAvatarHistory"] --> N4600deacaa5d["BMPlayer"]
  N18a82995da1c["JobsAvatarHistory"] --> N32038075ad22["JobsByUIKit"]
  N18a82995da1c["JobsAvatarHistory"] --> Na36cb6593af5["JobsPhotoSourceSheet"]
  N18a82995da1c["JobsAvatarHistory"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N18a82995da1c["JobsAvatarHistory"] --> Nfd94adb51598["JobsSwiftTimer"]
  N18a82995da1c["JobsAvatarHistory"] --> N1f6f7544eaea["SnapKit"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N4600deacaa5d["BMPlayer"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N83033e9c4a40["GKNavigationBarSwift"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> Ncdd860399dd5["JXSegmentedView"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N32038075ad22["JobsByUIKit"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N7a9c7bee01af["JobsInheritance"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> Nc605e6b5421d["JobsScale"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N5c1ec45910c6["JobsSwiftBaseTools"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N9ab5a04190d8["JobsSwiftMetalKit"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N8f1bbfe879cc["JobsSwiftStandardLibrary"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> Na568a595b2c6["JobsSwiftTools"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> Nfc90a51d0828["JobsTextTools"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> Naa66d7428d73["Kingfisher"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N0fbdcc518572["MJRefresh"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N1173b6117a2c["SDWebImage"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N1f6f7544eaea["SnapKit"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N3d7752c6a15e["SwiftEntryKit"]
  Nfe1ff997a5d3["JobsBy3rdTools"] --> N14727719233d["YTKNetwork"]
  Nf7efbfe37151["JobsByPDFKit"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nca216f1c5269["JobsByPhotosUI"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nc743e46b146a["JobsByQuartzCore"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nc743e46b146a["JobsByQuartzCore"] --> Nc7567108c45a["JobsSwiftBlock"]
  Nc743e46b146a["JobsByQuartzCore"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N32038075ad22["JobsByUIKit"] --> N7f51a56e8eb4["ESPullToRefresh"]
  N32038075ad22["JobsByUIKit"] --> N83033e9c4a40["GKNavigationBarSwift"]
  N32038075ad22["JobsByUIKit"] --> Nc743e46b146a["JobsByQuartzCore"]
  N32038075ad22["JobsByUIKit"] --> N10ee0e68a559["JobsGetWindow"]
  N32038075ad22["JobsByUIKit"] --> N6dbcbd6c076c["JobsImageTools"]
  N32038075ad22["JobsByUIKit"] --> Nd9dbfc611984["JobsNavBar"]
  N32038075ad22["JobsByUIKit"] --> Nc605e6b5421d["JobsScale"]
  N32038075ad22["JobsByUIKit"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N32038075ad22["JobsByUIKit"] --> Nc7567108c45a["JobsSwiftBlock"]
  N32038075ad22["JobsByUIKit"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N32038075ad22["JobsByUIKit"] --> Nfd94adb51598["JobsSwiftTimer"]
  N32038075ad22["JobsByUIKit"] --> Nfc90a51d0828["JobsTextTools"]
  N32038075ad22["JobsByUIKit"] --> Nc82869dc3347["JobsViewPush"]
  N32038075ad22["JobsByUIKit"] --> N9dff37c8d77e["Jobsl10n"]
  N32038075ad22["JobsByUIKit"] --> Naa66d7428d73["Kingfisher"]
  N32038075ad22["JobsByUIKit"] --> N5a1ee480a7b5["NSObject+Rx"]
  N32038075ad22["JobsByUIKit"] --> N3c1fed1bce1e["RxCocoa"]
  N32038075ad22["JobsByUIKit"] --> N924072f9470a["RxRelay"]
  N32038075ad22["JobsByUIKit"] --> N2ece58ac4857["RxSwift"]
  N32038075ad22["JobsByUIKit"] --> Nd490c163f52c["SVGKit"]
  N32038075ad22["JobsByUIKit"] --> Nccf54c6c215b["SkeletonView"]
  N32038075ad22["JobsByUIKit"] --> N1f6f7544eaea["SnapKit"]
  N32038075ad22["JobsByUIKit"] --> N71d0944e102a["lottie-ios"]
  N1f955db97679["JobsByWebKit"] --> N32038075ad22["JobsByUIKit"]
  N1f955db97679["JobsByWebKit"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N77f454155699["JobsContactIndex"] --> N8e006365d0d5["JobsAvatarInitials"]
  N8a2865d24b8e["JobsCountdownButton"] --> N32038075ad22["JobsByUIKit"]
  N8a2865d24b8e["JobsCountdownButton"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N8a2865d24b8e["JobsCountdownButton"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N8a2865d24b8e["JobsCountdownButton"] --> Nfd94adb51598["JobsSwiftTimer"]
  Ndb169ebb8eb6["JobsDebugPanel"] --> N32038075ad22["JobsByUIKit"]
  Ndb169ebb8eb6["JobsDebugPanel"] --> N7a9c7bee01af["JobsInheritance"]
  Ndb169ebb8eb6["JobsDebugPanel"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Ndb169ebb8eb6["JobsDebugPanel"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Ndb169ebb8eb6["JobsDebugPanel"] --> N1f6f7544eaea["SnapKit"]
  Nb2853a7530c8["JobsEmptyView"] --> N32038075ad22["JobsByUIKit"]
  Nb2853a7530c8["JobsEmptyView"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nb2853a7530c8["JobsEmptyView"] --> Nc7567108c45a["JobsSwiftBlock"]
  Nb2853a7530c8["JobsEmptyView"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nb2853a7530c8["JobsEmptyView"] --> N1f6f7544eaea["SnapKit"]
  N7ddf250cfc68["JobsFuseAnimation"] --> N32038075ad22["JobsByUIKit"]
  N7ddf250cfc68["JobsFuseAnimation"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N7ddf250cfc68["JobsFuseAnimation"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N7ddf250cfc68["JobsFuseAnimation"] --> Nfd94adb51598["JobsSwiftTimer"]
  N7ddf250cfc68["JobsFuseAnimation"] --> N1f6f7544eaea["SnapKit"]
  N7ddf250cfc68["JobsFuseAnimation"] --> N71d0944e102a["lottie-ios"]
  N8ce46417a954["JobsGestureUnlock"] --> N32038075ad22["JobsByUIKit"]
  N8ce46417a954["JobsGestureUnlock"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N8ce46417a954["JobsGestureUnlock"] --> Nc7567108c45a["JobsSwiftBlock"]
  N8ce46417a954["JobsGestureUnlock"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N8ce46417a954["JobsGestureUnlock"] --> N1f6f7544eaea["SnapKit"]
  N10ee0e68a559["JobsGetWindow"] --> Nc7567108c45a["JobsSwiftBlock"]
  Nfc0e914631da["JobsIconfont"] --> N6dbcbd6c076c["JobsImageTools"]
  Nfc0e914631da["JobsIconfont"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N01f9ce4ed41b["JobsImageRotation"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N01f9ce4ed41b["JobsImageRotation"] --> Nfd94adb51598["JobsSwiftTimer"]
  N6dbcbd6c076c["JobsImageTools"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N6dbcbd6c076c["JobsImageTools"] --> Nc7567108c45a["JobsSwiftBlock"]
  N6dbcbd6c076c["JobsImageTools"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N6dbcbd6c076c["JobsImageTools"] --> Naa66d7428d73["Kingfisher"]
  N6dbcbd6c076c["JobsImageTools"] --> N1173b6117a2c["SDWebImage"]
  N7a9c7bee01af["JobsInheritance"] --> N83033e9c4a40["GKNavigationBarSwift"]
  N7a9c7bee01af["JobsInheritance"] --> N32038075ad22["JobsByUIKit"]
  N7a9c7bee01af["JobsInheritance"] --> N1f955db97679["JobsByWebKit"]
  N7a9c7bee01af["JobsInheritance"] --> Nd9dbfc611984["JobsNavBar"]
  N7a9c7bee01af["JobsInheritance"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N7a9c7bee01af["JobsInheritance"] --> Nc7567108c45a["JobsSwiftBlock"]
  N7a9c7bee01af["JobsInheritance"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N7a9c7bee01af["JobsInheritance"] --> N807eaeffe5a4["JobsSwiftDebugTools"]
  N7a9c7bee01af["JobsInheritance"] --> N37fa4b9e4579["JobsSwiftFoundation"]
  N7a9c7bee01af["JobsInheritance"] --> N8f1bbfe879cc["JobsSwiftStandardLibrary"]
  N7a9c7bee01af["JobsInheritance"] --> N9817f6c3f4e6["JobsToast"]
  N7a9c7bee01af["JobsInheritance"] --> N1f6f7544eaea["SnapKit"]
  N21756f8f29e8["JobsLocalNotification"] --> N32038075ad22["JobsByUIKit"]
  N21756f8f29e8["JobsLocalNotification"] --> Na568a595b2c6["JobsSwiftTools"]
  N899875e07d1b["JobsLuckyEnvelopeRain"] --> N32038075ad22["JobsByUIKit"]
  N899875e07d1b["JobsLuckyEnvelopeRain"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N899875e07d1b["JobsLuckyEnvelopeRain"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N899875e07d1b["JobsLuckyEnvelopeRain"] --> Nfd94adb51598["JobsSwiftTimer"]
  N899875e07d1b["JobsLuckyEnvelopeRain"] --> N1f6f7544eaea["SnapKit"]
  N9e7dc84491e8["JobsMarqueeView"] --> N32038075ad22["JobsByUIKit"]
  N9e7dc84491e8["JobsMarqueeView"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N9e7dc84491e8["JobsMarqueeView"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N9e7dc84491e8["JobsMarqueeView"] --> Nfd94adb51598["JobsSwiftTimer"]
  N9e7dc84491e8["JobsMarqueeView"] --> Naa66d7428d73["Kingfisher"]
  N9e7dc84491e8["JobsMarqueeView"] --> N1173b6117a2c["SDWebImage"]
  N204b11aca9e8["JobsMediaGrid"] --> Na36cb6593af5["JobsPhotoSourceSheet"]
  N204b11aca9e8["JobsMediaGrid"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N204b11aca9e8["JobsMediaGrid"] --> N1173b6117a2c["SDWebImage"]
  Nd9dbfc611984["JobsNavBar"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nd9dbfc611984["JobsNavBar"] --> Nc7567108c45a["JobsSwiftBlock"]
  Nd9dbfc611984["JobsNavBar"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nd9dbfc611984["JobsNavBar"] --> N1f6f7544eaea["SnapKit"]
  Nd9dbfc611984["JobsNavBar"] --> N3ee0366c374e["SwiftMessages"]
  Nf3793743ec40["JobsNetworking"] --> Nda208d9cbd49["Alamofire"]
  Nf3793743ec40["JobsNetworking"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nf3793743ec40["JobsNetworking"] --> Naf18e27d86f8["PromiseKit"]
  Na62a2c62f899["JobsProgressBar"] --> N32038075ad22["JobsByUIKit"]
  Na62a2c62f899["JobsProgressBar"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Na62a2c62f899["JobsProgressBar"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Na62a2c62f899["JobsProgressBar"] --> Nfd94adb51598["JobsSwiftTimer"]
  Na62a2c62f899["JobsProgressBar"] --> N1f6f7544eaea["SnapKit"]
  Nc605e6b5421d["JobsScale"] --> N10ee0e68a559["JobsGetWindow"]
  Nc605e6b5421d["JobsScale"] --> Nc7567108c45a["JobsSwiftBlock"]
  Ncda689e68d60["JobsScreenCapture"] --> Nc7567108c45a["JobsSwiftBlock"]
  Ncda689e68d60["JobsScreenCapture"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Ncda689e68d60["JobsScreenCapture"] --> N1f6f7544eaea["SnapKit"]
  N7203a303dc13["JobsSwiftAppTools"] --> Nfe1ff997a5d3["JobsBy3rdTools"]
  N7203a303dc13["JobsSwiftAppTools"] --> N32038075ad22["JobsByUIKit"]
  N7203a303dc13["JobsSwiftAppTools"] --> N7a9c7bee01af["JobsInheritance"]
  N7203a303dc13["JobsSwiftAppTools"] --> Nc605e6b5421d["JobsScale"]
  N7203a303dc13["JobsSwiftAppTools"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N7203a303dc13["JobsSwiftAppTools"] --> N5c1ec45910c6["JobsSwiftBaseTools"]
  N7203a303dc13["JobsSwiftAppTools"] --> Nc7567108c45a["JobsSwiftBlock"]
  N7203a303dc13["JobsSwiftAppTools"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N7203a303dc13["JobsSwiftAppTools"] --> Na568a595b2c6["JobsSwiftTools"]
  N7203a303dc13["JobsSwiftAppTools"] --> Nfc90a51d0828["JobsTextTools"]
  N7203a303dc13["JobsSwiftAppTools"] --> N1f6f7544eaea["SnapKit"]
  N7203a303dc13["JobsSwiftAppTools"] --> N3d7752c6a15e["SwiftEntryKit"]
  N8dbe54185e82["JobsSwiftBaseDefines"] --> Nc7567108c45a["JobsSwiftBlock"]
  N8dbe54185e82["JobsSwiftBaseDefines"] --> Nfc90a51d0828["JobsTextTools"]
  N5c1ec45910c6["JobsSwiftBaseTools"] --> Nda208d9cbd49["Alamofire"]
  N5c1ec45910c6["JobsSwiftBaseTools"] --> N32038075ad22["JobsByUIKit"]
  N5c1ec45910c6["JobsSwiftBaseTools"] --> N10ee0e68a559["JobsGetWindow"]
  N5c1ec45910c6["JobsSwiftBaseTools"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N5c1ec45910c6["JobsSwiftBaseTools"] --> Nc7567108c45a["JobsSwiftBlock"]
  N5c1ec45910c6["JobsSwiftBaseTools"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N5c1ec45910c6["JobsSwiftBaseTools"] --> N5a1ee480a7b5["NSObject+Rx"]
  N5c1ec45910c6["JobsSwiftBaseTools"] --> N3c1fed1bce1e["RxCocoa"]
  N5c1ec45910c6["JobsSwiftBaseTools"] --> N2ece58ac4857["RxSwift"]
  N5c1ec45910c6["JobsSwiftBaseTools"] --> N1f6f7544eaea["SnapKit"]
  Nc7567108c45a["JobsSwiftBlock"] --> Naa66d7428d73["Kingfisher"]
  Nc7567108c45a["JobsSwiftBlock"] --> N8a7fbfbb0330["Moya"]
  Nc7567108c45a["JobsSwiftBlock"] --> N1f6f7544eaea["SnapKit"]
  N36e97db88904["JobsSwiftCalendar"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N36e97db88904["JobsSwiftCalendar"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Na86a709bdc2a["JobsSwiftComment"] --> N32038075ad22["JobsByUIKit"]
  Na86a709bdc2a["JobsSwiftComment"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Na86a709bdc2a["JobsSwiftComment"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Na86a709bdc2a["JobsSwiftComment"] --> N1f6f7544eaea["SnapKit"]
  N864e1073160b["JobsSwiftCountryCodeCtrl"] --> N32038075ad22["JobsByUIKit"]
  N864e1073160b["JobsSwiftCountryCodeCtrl"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N864e1073160b["JobsSwiftCountryCodeCtrl"] --> Nc7567108c45a["JobsSwiftBlock"]
  N864e1073160b["JobsSwiftCountryCodeCtrl"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N864e1073160b["JobsSwiftCountryCodeCtrl"] --> N9dff37c8d77e["Jobsl10n"]
  N864e1073160b["JobsSwiftCountryCodeCtrl"] --> N1f6f7544eaea["SnapKit"]
  Nbd4d8031c54b["JobsSwiftDSL"] --> N4600deacaa5d["BMPlayer"]
  Nbd4d8031c54b["JobsSwiftDSL"] --> N83033e9c4a40["GKNavigationBarSwift"]
  Nbd4d8031c54b["JobsSwiftDSL"] --> N10ee0e68a559["JobsGetWindow"]
  Nbd4d8031c54b["JobsSwiftDSL"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nbd4d8031c54b["JobsSwiftDSL"] --> Nc7567108c45a["JobsSwiftBlock"]
  Nbd4d8031c54b["JobsSwiftDSL"] --> Nfc90a51d0828["JobsTextTools"]
  Nbd4d8031c54b["JobsSwiftDSL"] --> N3c1fed1bce1e["RxCocoa"]
  Nbd4d8031c54b["JobsSwiftDSL"] --> N2ece58ac4857["RxSwift"]
  Nbd4d8031c54b["JobsSwiftDSL"] --> N1f6f7544eaea["SnapKit"]
  N807eaeffe5a4["JobsSwiftDebugTools"] --> N32038075ad22["JobsByUIKit"]
  N807eaeffe5a4["JobsSwiftDebugTools"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N807eaeffe5a4["JobsSwiftDebugTools"] --> N9817f6c3f4e6["JobsToast"]
  Nd838a552f1e9["JobsSwiftExcel"] --> N32038075ad22["JobsByUIKit"]
  Nd838a552f1e9["JobsSwiftExcel"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nd838a552f1e9["JobsSwiftExcel"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nd838a552f1e9["JobsSwiftExcel"] --> N9c469352bb95["JobsSwiftUILabelScrolling"]
  Nd838a552f1e9["JobsSwiftExcel"] --> N1f6f7544eaea["SnapKit"]
  N37fa4b9e4579["JobsSwiftFoundation"] --> N32038075ad22["JobsByUIKit"]
  N37fa4b9e4579["JobsSwiftFoundation"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N4766a6f4cf01["JobsSwiftGraphicCaptcha"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N4766a6f4cf01["JobsSwiftGraphicCaptcha"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Ncf7cf96d5c5b["JobsSwiftLinkageMenuView"] --> N32038075ad22["JobsByUIKit"]
  Ncf7cf96d5c5b["JobsSwiftLinkageMenuView"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Ncf7cf96d5c5b["JobsSwiftLinkageMenuView"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nf1b61f57c95b["JobsSwiftMarkdown"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nf1b61f57c95b["JobsSwiftMarkdown"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Nf1b61f57c95b["JobsSwiftMarkdown"] --> N1f6f7544eaea["SnapKit"]
  N9ab5a04190d8["JobsSwiftMetalKit"] --> Nc7567108c45a["JobsSwiftBlock"]
  N9ab5a04190d8["JobsSwiftMetalKit"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N85834c64f212["JobsSwiftNumberStepper"] --> N32038075ad22["JobsByUIKit"]
  N85834c64f212["JobsSwiftNumberStepper"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N85834c64f212["JobsSwiftNumberStepper"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N85834c64f212["JobsSwiftNumberStepper"] --> N1f6f7544eaea["SnapKit"]
  Ndeefa3bde62f["JobsSwiftOpen"] --> N83033e9c4a40["GKNavigationBarSwift"]
  Ndeefa3bde62f["JobsSwiftOpen"] --> N32038075ad22["JobsByUIKit"]
  Ndeefa3bde62f["JobsSwiftOpen"] --> N7a9c7bee01af["JobsInheritance"]
  Ndeefa3bde62f["JobsSwiftOpen"] --> N1f6f7544eaea["SnapKit"]
  N46b63f6b4fdf["JobsSwiftRefresher"] --> N32038075ad22["JobsByUIKit"]
  N46b63f6b4fdf["JobsSwiftRefresher"] --> N7ddf250cfc68["JobsFuseAnimation"]
  N46b63f6b4fdf["JobsSwiftRefresher"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N46b63f6b4fdf["JobsSwiftRefresher"] --> Nc7567108c45a["JobsSwiftBlock"]
  N46b63f6b4fdf["JobsSwiftRefresher"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N46b63f6b4fdf["JobsSwiftRefresher"] --> N1173b6117a2c["SDWebImage"]
  N46b63f6b4fdf["JobsSwiftRefresher"] --> N1f6f7544eaea["SnapKit"]
  N46b63f6b4fdf["JobsSwiftRefresher"] --> N71d0944e102a["lottie-ios"]
  Na7c17ffc696d["JobsSwiftSearcher"] --> N32038075ad22["JobsByUIKit"]
  Na7c17ffc696d["JobsSwiftSearcher"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Na7c17ffc696d["JobsSwiftSearcher"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Na7c17ffc696d["JobsSwiftSearcher"] --> N9dff37c8d77e["Jobsl10n"]
  Na7c17ffc696d["JobsSwiftSearcher"] --> N1f6f7544eaea["SnapKit"]
  Naca16b0b1541["JobsSwiftSplash"] --> N32038075ad22["JobsByUIKit"]
  Naca16b0b1541["JobsSwiftSplash"] --> N8a2865d24b8e["JobsCountdownButton"]
  Naca16b0b1541["JobsSwiftSplash"] --> N7a9c7bee01af["JobsInheritance"]
  Naca16b0b1541["JobsSwiftSplash"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Naca16b0b1541["JobsSwiftSplash"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Naca16b0b1541["JobsSwiftSplash"] --> Ndeefa3bde62f["JobsSwiftOpen"]
  Naca16b0b1541["JobsSwiftSplash"] --> N1f6f7544eaea["SnapKit"]
  N8f1bbfe879cc["JobsSwiftStandardLibrary"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Naf3906ede4aa["JobsSwiftTaskCenter"] --> Nfd94adb51598["JobsSwiftTimer"]
  N8c210a17ad9f["JobsSwiftTimerMgr"] --> Nfd94adb51598["JobsSwiftTimer"]
  Na568a595b2c6["JobsSwiftTools"] --> Nc047b10eee76["Flutter"]
  Na568a595b2c6["JobsSwiftTools"] --> N14747c15d95a["FlutterPluginRegistrant"]
  Na568a595b2c6["JobsSwiftTools"] --> Nca216f1c5269["JobsByPhotosUI"]
  Na568a595b2c6["JobsSwiftTools"] --> N32038075ad22["JobsByUIKit"]
  Na568a595b2c6["JobsSwiftTools"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Na568a595b2c6["JobsSwiftTools"] --> Nc7567108c45a["JobsSwiftBlock"]
  Na568a595b2c6["JobsSwiftTools"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  Na568a595b2c6["JobsSwiftTools"] --> N9817f6c3f4e6["JobsToast"]
  N9c469352bb95["JobsSwiftUILabelScrolling"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N9c469352bb95["JobsSwiftUILabelScrolling"] --> Nfd94adb51598["JobsSwiftTimer"]
  N2f0325b518dd["JobsSwiftWorker"] --> N32038075ad22["JobsByUIKit"]
  N2f0325b518dd["JobsSwiftWorker"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N2f0325b518dd["JobsSwiftWorker"] --> N46b63f6b4fdf["JobsSwiftRefresher"]
  N2f0325b518dd["JobsSwiftWorker"] --> Naf3906ede4aa["JobsSwiftTaskCenter"]
  N2f0325b518dd["JobsSwiftWorker"] --> Nfd94adb51598["JobsSwiftTimer"]
  N2f0325b518dd["JobsSwiftWorker"] --> N9dff37c8d77e["Jobsl10n"]
  N2f0325b518dd["JobsSwiftWorker"] --> N1f6f7544eaea["SnapKit"]
  N9817f6c3f4e6["JobsToast"] --> N32038075ad22["JobsByUIKit"]
  N9817f6c3f4e6["JobsToast"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N9817f6c3f4e6["JobsToast"] --> Nc7567108c45a["JobsSwiftBlock"]
  N9817f6c3f4e6["JobsToast"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N9817f6c3f4e6["JobsToast"] --> N1f6f7544eaea["SnapKit"]
  Nc82869dc3347["JobsViewPush"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  Nc82869dc3347["JobsViewPush"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N6ea7e3397f11["JobsVoicePlayback"] --> N32038075ad22["JobsByUIKit"]
  N6ea7e3397f11["JobsVoicePlayback"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N6ea7e3397f11["JobsVoicePlayback"] --> N1f6f7544eaea["SnapKit"]
  N94b8d909881b["JobsWalletCard"] --> N32038075ad22["JobsByUIKit"]
  N94b8d909881b["JobsWalletCard"] --> N8dbe54185e82["JobsSwiftBaseDefines"]
  N94b8d909881b["JobsWalletCard"] --> Nbd4d8031c54b["JobsSwiftDSL"]
  N94b8d909881b["JobsWalletCard"] --> N1f6f7544eaea["SnapKit"]
  Na3e8ae43188a["Texture"] --> N001d8e9e7a99["IGListDiffKit"]
  Na3e8ae43188a["Texture"] --> N678cc0cad0b3["IGListKit"]
  Na3e8ae43188a["Texture"] --> N356eef9f9fab["PINRemoteImage"]
  Na3e8ae43188a["Texture"] --> N8be1c94fdc10["Yoga"]
  N4b8597aa9c62["TextureSwiftSupport"] --> N4c9c79e39b53["Descriptors"]
  N4b8597aa9c62["TextureSwiftSupport"] --> Na3e8ae43188a["Texture"]
```

## <span id="jobs-toc-heading-9" data-jobs-toc="v2">七、外部依赖引用关系 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

这里统计本次扫描到的 `.podspec` 对外部 Pod 的引用；同 Pod 内部 subspec 依赖已过滤；跨 Pod subspec 依赖显示为主 Pod 名；仓库内 Pod 匹配只采用精确名称，避免把 MJRefresh 误判为 MJRefreshExtra。外部来源链接匹配规则已放宽为：完全匹配 → base 名匹配 → 字符串包含匹配。

| 外部依赖 | 被引用数量 | 引用方 | 引用声明 |
|---|---:|---|---|
| [Alamofire](https://github.com/Alamofire/Alamofire) | 2 | [**JobsNetworking**](#JobsNetworking), [**JobsSwiftBaseTools**](#JobsSwiftBaseTools) | [Alamofire](https://github.com/Alamofire/Alamofire) |
| [BMPlayer](https://github.com/BrikerMan/BMPlayer) | 3 | [**JobsAvatarHistory**](#JobsAvatarHistory), [**JobsBy3rdTools**](#JobsBy3rdTools), [**JobsSwiftDSL**](#JobsSwiftDSL) | [BMPlayer](https://github.com/BrikerMan/BMPlayer) |
| Descriptors | 1 | [**TextureSwiftSupport**](#TextureSwiftSupport) | Descriptors |
| [ESPullToRefresh](https://github.com/eggswift/pull-to-refresh) | 1 | [**JobsByUIKit**](#JobsByUIKit) | [ESPullToRefresh](https://github.com/eggswift/pull-to-refresh) |
| [GKNavigationBarSwift](https://github.com/QuintGao/GKNavigationBarSwift) | 5 | [**JobsBy3rdTools**](#JobsBy3rdTools), [**JobsByUIKit**](#JobsByUIKit), [**JobsInheritance**](#JobsInheritance), [**JobsSwiftDSL**](#JobsSwiftDSL), [**JobsSwiftOpen**](#JobsSwiftOpen) | [GKNavigationBarSwift](https://github.com/QuintGao/GKNavigationBarSwift) |
| IGListDiffKit | 1 | [**Texture**](#Texture) | IGListDiffKit |
| IGListKit | 1 | [**Texture**](#Texture) | IGListKit |
| [JXSegmentedView](https://github.com/pujiaxin33/JXSegmentedView) | 1 | [**JobsBy3rdTools**](#JobsBy3rdTools) | [JXSegmentedView](https://github.com/pujiaxin33/JXSegmentedView) |
| [Kingfisher](https://github.com/onevcat/Kingfisher) | 5 | [**JobsBy3rdTools**](#JobsBy3rdTools), [**JobsByUIKit**](#JobsByUIKit), [**JobsImageTools**](#JobsImageTools), [**JobsMarqueeView**](#JobsMarqueeView), [**JobsSwiftBlock**](#JobsSwiftBlock) | [Kingfisher](https://github.com/onevcat/Kingfisher) |
| [MJRefresh](https://github.com/CoderMJLee/MJRefresh) | 1 | [**JobsBy3rdTools**](#JobsBy3rdTools) | [MJRefresh](https://github.com/CoderMJLee/MJRefresh) |
| [Moya](https://github.com/Moya/Moya) | 1 | [**JobsSwiftBlock**](#JobsSwiftBlock) | [Moya](https://github.com/Moya/Moya) |
| [NSObject+Rx](https://github.com/RxSwiftCommunity/NSObject-Rx) | 2 | [**JobsByUIKit**](#JobsByUIKit), [**JobsSwiftBaseTools**](#JobsSwiftBaseTools) | [NSObject+Rx](https://github.com/RxSwiftCommunity/NSObject-Rx) |
| PINRemoteImage | 1 | [**Texture**](#Texture) | PINRemoteImage |
| [PromiseKit](https://github.com/mxcl/PromiseKit) | 1 | [**JobsNetworking**](#JobsNetworking) | [PromiseKit](https://github.com/mxcl/PromiseKit) |
| [RxCocoa](https://github.com/ReactiveX/RxSwift) | 3 | [**JobsByUIKit**](#JobsByUIKit), [**JobsSwiftBaseTools**](#JobsSwiftBaseTools), [**JobsSwiftDSL**](#JobsSwiftDSL) | [RxCocoa](https://github.com/ReactiveX/RxSwift) |
| [RxRelay](https://cocoapods.org/pods/RxRelay) | 1 | [**JobsByUIKit**](#JobsByUIKit) | [RxRelay](https://cocoapods.org/pods/RxRelay) |
| [RxSwift](https://github.com/ReactiveX/RxSwift) | 3 | [**JobsByUIKit**](#JobsByUIKit), [**JobsSwiftBaseTools**](#JobsSwiftBaseTools), [**JobsSwiftDSL**](#JobsSwiftDSL) | [RxSwift](https://github.com/ReactiveX/RxSwift) |
| [SDWebImage](https://github.com/SDWebImage/SDWebImage) | 5 | [**JobsBy3rdTools**](#JobsBy3rdTools), [**JobsImageTools**](#JobsImageTools), [**JobsMarqueeView**](#JobsMarqueeView), [**JobsMediaGrid**](#JobsMediaGrid), [**JobsSwiftRefresher**](#JobsSwiftRefresher) | [SDWebImage](https://github.com/SDWebImage/SDWebImage) |
| [SVGKit](https://github.com/SVGKit/SVGKit) | 1 | [**JobsByUIKit**](#JobsByUIKit) | [SVGKit](https://github.com/SVGKit/SVGKit) |
| [SkeletonView](https://github.com/Juanpe/SkeletonView) | 1 | [**JobsByUIKit**](#JobsByUIKit) | [SkeletonView](https://github.com/Juanpe/SkeletonView) |
| [SnapKit](https://github.com/SnapKit/SnapKit) | 31 | [**BRPickerViewSwift**](#BRPickerViewSwift), [**JobsAppDoor**](#JobsAppDoor), [**JobsAvatarHistory**](#JobsAvatarHistory), [**JobsBy3rdTools**](#JobsBy3rdTools), [**JobsByUIKit**](#JobsByUIKit), [**JobsDebugPanel**](#JobsDebugPanel), [**JobsEmptyView**](#JobsEmptyView), [**JobsFuseAnimation**](#JobsFuseAnimation), [**JobsGestureUnlock**](#JobsGestureUnlock), [**JobsInheritance**](#JobsInheritance), [**JobsLuckyEnvelopeRain**](#JobsLuckyEnvelopeRain), [**JobsNavBar**](#JobsNavBar), [**JobsProgressBar**](#JobsProgressBar), [**JobsScreenCapture**](#JobsScreenCapture), [**JobsSwiftAppTools**](#JobsSwiftAppTools), [**JobsSwiftBaseTools**](#JobsSwiftBaseTools), [**JobsSwiftBlock**](#JobsSwiftBlock), [**JobsSwiftComment**](#JobsSwiftComment), [**JobsSwiftCountryCodeCtrl**](#JobsSwiftCountryCodeCtrl), [**JobsSwiftDSL**](#JobsSwiftDSL), [**JobsSwiftExcel**](#JobsSwiftExcel), [**JobsSwiftMarkdown**](#JobsSwiftMarkdown), [**JobsSwiftNumberStepper**](#JobsSwiftNumberStepper), [**JobsSwiftOpen**](#JobsSwiftOpen), [**JobsSwiftRefresher**](#JobsSwiftRefresher), [**JobsSwiftSearcher**](#JobsSwiftSearcher), [**JobsSwiftSplash**](#JobsSwiftSplash), [**JobsSwiftWorker**](#JobsSwiftWorker), [**JobsToast**](#JobsToast), [**JobsVoicePlayback**](#JobsVoicePlayback), [**JobsWalletCard**](#JobsWalletCard) | [SnapKit](https://github.com/SnapKit/SnapKit) |
| [SwiftEntryKit](https://github.com/huri000/SwiftEntryKit) | 2 | [**JobsBy3rdTools**](#JobsBy3rdTools), [**JobsSwiftAppTools**](#JobsSwiftAppTools) | [SwiftEntryKit](https://github.com/huri000/SwiftEntryKit) |
| [SwiftMessages](https://github.com/SwiftKickMobile/SwiftMessages) | 1 | [**JobsNavBar**](#JobsNavBar) | [SwiftMessages](https://github.com/SwiftKickMobile/SwiftMessages) |
| YTKNetwork | 1 | [**JobsBy3rdTools**](#JobsBy3rdTools) | YTKNetwork |
| Yoga | 1 | [**Texture**](#Texture) | Yoga |
| [lottie-ios](https://github.com/airbnb/lottie-ios) | 3 | [**JobsByUIKit**](#JobsByUIKit), [**JobsFuseAnimation**](#JobsFuseAnimation), [**JobsSwiftRefresher**](#JobsSwiftRefresher) | [lottie-ios](https://github.com/airbnb/lottie-ios) |

## <span id="jobs-toc-heading-10" data-jobs-toc="v2">八、明细 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### <span id="jobs-toc-heading-11" data-jobs-toc="v2">1、<font id="BRPickerViewSwift">BRPickerViewSwift</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/BRPickerViewSwift@Pods/BRPickerViewSwift.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-12" data-jobs-toc="v2">2、<font id="Flutter">Flutter</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`my_flutter/.ios/Flutter/Flutter.podspec`

- **上游依赖**

  - [**FlutterPluginRegistrant**](#FlutterPluginRegistrant)
  - [**JobsSwiftTools**](#JobsSwiftTools)


### <span id="jobs-toc-heading-13" data-jobs-toc="v2">3、<font id="FlutterPluginRegistrant">FlutterPluginRegistrant</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`my_flutter/.ios/Flutter/FlutterPluginRegistrant/FlutterPluginRegistrant.podspec`

- **上游依赖**

  - [**JobsSwiftTools**](#JobsSwiftTools)

- **下游依赖**

  - [**Flutter**](#Flutter)


### <span id="jobs-toc-heading-14" data-jobs-toc="v2">4、<font id="JobsAdvancedMessageList">JobsAdvancedMessageList</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsAdvancedMessageList@Pods/JobsAdvancedMessageList.podspec`

- **下游依赖**

  - [**JobsListCellContextMenu**](#JobsListCellContextMenu)
  - [**JobsListCellSwipeActions**](#JobsListCellSwipeActions)


### <span id="jobs-toc-heading-15" data-jobs-toc="v2">5、<font id="JobsAppDoor">JobsAppDoor</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsAppDoor@Pods/JobsAppDoor.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsCountdownButton**](#JobsCountdownButton)
  - [**JobsInheritance**](#JobsInheritance)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftCountryCodeCtrl**](#JobsSwiftCountryCodeCtrl)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftGraphicCaptcha**](#JobsSwiftGraphicCaptcha)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-16" data-jobs-toc="v2">6、<font id="JobsAppIconRibbon">JobsAppIconRibbon</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsAppIconRibbon@Pods/JobsAppIconRibbon.podspec`


### <span id="jobs-toc-heading-17" data-jobs-toc="v2">7、<font id="JobsAsyncMediaGrid">JobsAsyncMediaGrid</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsAsyncMediaGrid@Pods/JobsAsyncMediaGrid.podspec`

- **下游依赖**

  - [**JobsAsyncUIKit**](#JobsAsyncUIKit)
  - [**JobsMediaGrid**](#JobsMediaGrid)


### <span id="jobs-toc-heading-18" data-jobs-toc="v2">8、<font id="JobsAsyncUIKit">JobsAsyncUIKit</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsAsyncUIKit@Pods/JobsAsyncUIKit.podspec`

- **上游依赖**

  - [**JobsAsyncMediaGrid**](#JobsAsyncMediaGrid)


### <span id="jobs-toc-heading-19" data-jobs-toc="v2">9、<font id="JobsAudioRecorder">JobsAudioRecorder</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsAudioRecorder@Pods/JobsAudioRecorder.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsFuseAnimation**](#JobsFuseAnimation)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftTimer**](#JobsSwiftTimer)


### <span id="jobs-toc-heading-20" data-jobs-toc="v2">10、<font id="JobsAvatarHistory">JobsAvatarHistory</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsAvatarHistory@Pods/JobsAvatarHistory.podspec`

- **下游依赖**

  - [**BMPlayer**](https://github.com/BrikerMan/BMPlayer)
  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsPhotoSourceSheet**](#JobsPhotoSourceSheet)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftTimer**](#JobsSwiftTimer)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-21" data-jobs-toc="v2">11、<font id="JobsAvatarInitials">JobsAvatarInitials</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsAvatarInitials@Pods/JobsAvatarInitials.podspec`

- **上游依赖**

  - [**JobsContactIndex**](#JobsContactIndex)


### <span id="jobs-toc-heading-22" data-jobs-toc="v2">12、<font id="JobsBluetooth">JobsBluetooth</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsBluetooth@Pods/JobsBluetooth.podspec`


### <span id="jobs-toc-heading-23" data-jobs-toc="v2">13、<font id="JobsBy3rdTools">JobsBy3rdTools</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsBy3rdTools@Pods/JobsBy3rdTools.podspec`

- **上游依赖**

  - [**JobsSwiftAppTools**](#JobsSwiftAppTools)

- **下游依赖**

  - [**BMPlayer**](https://github.com/BrikerMan/BMPlayer)
  - [**GKNavigationBarSwift**](https://github.com/QuintGao/GKNavigationBarSwift)
  - [**JXSegmentedView**](https://github.com/pujiaxin33/JXSegmentedView)
  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsInheritance**](#JobsInheritance)
  - [**JobsScale**](#JobsScale)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBaseTools**](#JobsSwiftBaseTools)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftMetalKit**](#JobsSwiftMetalKit)
  - [**JobsSwiftStandardLibrary**](#JobsSwiftStandardLibrary)
  - [**JobsSwiftTools**](#JobsSwiftTools)
  - [**JobsTextTools**](#JobsTextTools)
  - [**Kingfisher**](https://github.com/onevcat/Kingfisher)
  - [**MJRefresh**](https://github.com/CoderMJLee/MJRefresh)
  - [**SDWebImage**](https://github.com/SDWebImage/SDWebImage)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)
  - [**SwiftEntryKit**](https://github.com/huri000/SwiftEntryKit)
  - **YTKNetwork**


### <span id="jobs-toc-heading-24" data-jobs-toc="v2">14、<font id="JobsByPDFKit">JobsByPDFKit</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsByPDFKit@Pods/JobsByPDFKit.podspec`

- **下游依赖**

  - [**JobsSwiftDSL**](#JobsSwiftDSL)


### <span id="jobs-toc-heading-25" data-jobs-toc="v2">15、<font id="JobsByPhotosUI">JobsByPhotosUI</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsByPhotosUI@Pods/JobsByPhotosUI.podspec`

- **上游依赖**

  - [**JobsSwiftTools**](#JobsSwiftTools)

- **下游依赖**

  - [**JobsSwiftDSL**](#JobsSwiftDSL)


### <span id="jobs-toc-heading-26" data-jobs-toc="v2">16、<font id="JobsByQuartzCore">JobsByQuartzCore</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsByQuartzCore@Pods/JobsByQuartzCore.podspec`

- **上游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)

- **下游依赖**

  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)


### <span id="jobs-toc-heading-27" data-jobs-toc="v2">17、<font id="JobsByUIKit">JobsByUIKit</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsByUIKit@Pods/JobsByUIKit.podspec`

- **上游依赖**

  - [**BRPickerViewSwift**](#BRPickerViewSwift)
  - [**JobsAppDoor**](#JobsAppDoor)
  - [**JobsAudioRecorder**](#JobsAudioRecorder)
  - [**JobsAvatarHistory**](#JobsAvatarHistory)
  - [**JobsBy3rdTools**](#JobsBy3rdTools)
  - [**JobsByWebKit**](#JobsByWebKit)
  - [**JobsCountdownButton**](#JobsCountdownButton)
  - [**JobsDebugPanel**](#JobsDebugPanel)
  - [**JobsEmptyView**](#JobsEmptyView)
  - [**JobsFuseAnimation**](#JobsFuseAnimation)
  - [**JobsGestureUnlock**](#JobsGestureUnlock)
  - [**JobsInheritance**](#JobsInheritance)
  - [**JobsLocalNotification**](#JobsLocalNotification)
  - [**JobsLuckyEnvelopeRain**](#JobsLuckyEnvelopeRain)
  - [**JobsMarqueeView**](#JobsMarqueeView)
  - [**JobsProgressBar**](#JobsProgressBar)
  - [**JobsSwiftAppTools**](#JobsSwiftAppTools)
  - [**JobsSwiftBaseTools**](#JobsSwiftBaseTools)
  - [**JobsSwiftComment**](#JobsSwiftComment)
  - [**JobsSwiftCountryCodeCtrl**](#JobsSwiftCountryCodeCtrl)
  - [**JobsSwiftDebugTools**](#JobsSwiftDebugTools)
  - [**JobsSwiftExcel**](#JobsSwiftExcel)
  - [**JobsSwiftFoundation**](#JobsSwiftFoundation)
  - [**JobsSwiftLinkageMenuView**](#JobsSwiftLinkageMenuView)
  - [**JobsSwiftNumberStepper**](#JobsSwiftNumberStepper)
  - [**JobsSwiftOpen**](#JobsSwiftOpen)
  - [**JobsSwiftRefresher**](#JobsSwiftRefresher)
  - [**JobsSwiftSearcher**](#JobsSwiftSearcher)
  - [**JobsSwiftSplash**](#JobsSwiftSplash)
  - [**JobsSwiftTools**](#JobsSwiftTools)
  - [**JobsSwiftWorker**](#JobsSwiftWorker)
  - [**JobsToast**](#JobsToast)
  - [**JobsVoicePlayback**](#JobsVoicePlayback)
  - [**JobsWalletCard**](#JobsWalletCard)

- **下游依赖**

  - [**ESPullToRefresh**](https://github.com/eggswift/pull-to-refresh)
  - [**GKNavigationBarSwift**](https://github.com/QuintGao/GKNavigationBarSwift)
  - [**JobsByQuartzCore**](#JobsByQuartzCore)
  - [**JobsGetWindow**](#JobsGetWindow)
  - [**JobsImageTools**](#JobsImageTools)
  - [**JobsNavBar**](#JobsNavBar)
  - [**JobsScale**](#JobsScale)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftTimer**](#JobsSwiftTimer)
  - [**JobsTextTools**](#JobsTextTools)
  - [**JobsViewPush**](#JobsViewPush)
  - [**Jobsl10n**](#Jobsl10n)
  - [**Kingfisher**](https://github.com/onevcat/Kingfisher)
  - [**NSObject+Rx**](https://github.com/RxSwiftCommunity/NSObject-Rx)
  - [**RxCocoa**](https://github.com/ReactiveX/RxSwift)
  - [**RxRelay**](https://cocoapods.org/pods/RxRelay)
  - [**RxSwift**](https://github.com/ReactiveX/RxSwift)
  - [**SVGKit**](https://github.com/SVGKit/SVGKit)
  - [**SkeletonView**](https://github.com/Juanpe/SkeletonView)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)
  - [**lottie-ios**](https://github.com/airbnb/lottie-ios)


### <span id="jobs-toc-heading-28" data-jobs-toc="v2">18、<font id="JobsByWebKit">JobsByWebKit</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsByWebKit@Pods/JobsByWebKit.podspec`

- **上游依赖**

  - [**JobsInheritance**](#JobsInheritance)

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)


### <span id="jobs-toc-heading-29" data-jobs-toc="v2">19、<font id="JobsContactIndex">JobsContactIndex</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsContactIndex@Pods/JobsContactIndex.podspec`

- **下游依赖**

  - [**JobsAvatarInitials**](#JobsAvatarInitials)


### <span id="jobs-toc-heading-30" data-jobs-toc="v2">20、<font id="JobsCountdownButton">JobsCountdownButton</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsCountdownButton@Pods/JobsCountdownButton.podspec`

- **上游依赖**

  - [**JobsAppDoor**](#JobsAppDoor)
  - [**JobsSwiftSplash**](#JobsSwiftSplash)

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftTimer**](#JobsSwiftTimer)


### <span id="jobs-toc-heading-31" data-jobs-toc="v2">21、<font id="JobsCryptoKit">JobsCryptoKit</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsCryptoKit@Pods/JobsCryptoKit.podspec`


### <span id="jobs-toc-heading-32" data-jobs-toc="v2">22、<font id="JobsDebugPanel">JobsDebugPanel</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsDebugPanel@Pods/JobsDebugPanel.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsInheritance**](#JobsInheritance)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-33" data-jobs-toc="v2">23、<font id="JobsEmptyView">JobsEmptyView</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsEmptyView@Pods/JobsEmptyView.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-34" data-jobs-toc="v2">24、<font id="JobsFuseAnimation">JobsFuseAnimation</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsFuseAnimation@Pods/JobsFuseAnimation.podspec`

- **上游依赖**

  - [**JobsAudioRecorder**](#JobsAudioRecorder)
  - [**JobsSwiftRefresher**](#JobsSwiftRefresher)

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftTimer**](#JobsSwiftTimer)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)
  - [**lottie-ios**](https://github.com/airbnb/lottie-ios)


### <span id="jobs-toc-heading-35" data-jobs-toc="v2">25、<font id="JobsGestureUnlock">JobsGestureUnlock</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsGestureUnlock@Pods/JobsGestureUnlock.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-36" data-jobs-toc="v2">26、<font id="JobsGetWindow">JobsGetWindow</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsGetWindow@Pods/JobsGetWindow.podspec`

- **上游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsScale**](#JobsScale)
  - [**JobsSwiftBaseTools**](#JobsSwiftBaseTools)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)

- **下游依赖**

  - [**JobsSwiftBlock**](#JobsSwiftBlock)


### <span id="jobs-toc-heading-37" data-jobs-toc="v2">27、<font id="JobsIconfont">JobsIconfont</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsIconfont@Pods/JobsIconfont.podspec`

- **下游依赖**

  - [**JobsImageTools**](#JobsImageTools)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)


### <span id="jobs-toc-heading-38" data-jobs-toc="v2">28、<font id="JobsImageRotation">JobsImageRotation</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsImageRotation@Pods/JobsImageRotation.podspec`

- **下游依赖**

  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftTimer**](#JobsSwiftTimer)


### <span id="jobs-toc-heading-39" data-jobs-toc="v2">29、<font id="JobsImageTools">JobsImageTools</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsImageTools@Pods/JobsImageTools.podspec`

- **上游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsIconfont**](#JobsIconfont)

- **下游依赖**

  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**Kingfisher**](https://github.com/onevcat/Kingfisher)
  - [**SDWebImage**](https://github.com/SDWebImage/SDWebImage)


### <span id="jobs-toc-heading-40" data-jobs-toc="v2">30、<font id="JobsInheritance">JobsInheritance</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsInheritance@Pods/JobsInheritance.podspec`

- **上游依赖**

  - [**JobsAppDoor**](#JobsAppDoor)
  - [**JobsBy3rdTools**](#JobsBy3rdTools)
  - [**JobsDebugPanel**](#JobsDebugPanel)
  - [**JobsSwiftAppTools**](#JobsSwiftAppTools)
  - [**JobsSwiftOpen**](#JobsSwiftOpen)
  - [**JobsSwiftSplash**](#JobsSwiftSplash)

- **下游依赖**

  - [**GKNavigationBarSwift**](https://github.com/QuintGao/GKNavigationBarSwift)
  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsByWebKit**](#JobsByWebKit)
  - [**JobsNavBar**](#JobsNavBar)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftDebugTools**](#JobsSwiftDebugTools)
  - [**JobsSwiftFoundation**](#JobsSwiftFoundation)
  - [**JobsSwiftStandardLibrary**](#JobsSwiftStandardLibrary)
  - [**JobsToast**](#JobsToast)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-41" data-jobs-toc="v2">31、<font id="JobsListCellContextMenu">JobsListCellContextMenu</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsListCellContextMenu@Pods/JobsListCellContextMenu.podspec`

- **上游依赖**

  - [**JobsAdvancedMessageList**](#JobsAdvancedMessageList)


### <span id="jobs-toc-heading-42" data-jobs-toc="v2">32、<font id="JobsListCellSwipeActions">JobsListCellSwipeActions</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsListCellSwipeActions@Pods/JobsListCellSwipeActions.podspec`

- **上游依赖**

  - [**JobsAdvancedMessageList**](#JobsAdvancedMessageList)


### <span id="jobs-toc-heading-43" data-jobs-toc="v2">33、<font id="JobsLocalNotification">JobsLocalNotification</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsLocalNotification@Pods/JobsLocalNotification.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftTools**](#JobsSwiftTools)


### <span id="jobs-toc-heading-44" data-jobs-toc="v2">34、<font id="JobsLuckyEnvelopeRain">JobsLuckyEnvelopeRain</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsLuckyEnvelopeRain@Pods/JobsLuckyEnvelopeRain.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftTimer**](#JobsSwiftTimer)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-45" data-jobs-toc="v2">35、<font id="JobsMarqueeView">JobsMarqueeView</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsMarqueeView@Pods/JobsMarqueeView.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftTimer**](#JobsSwiftTimer)
  - [**Kingfisher**](https://github.com/onevcat/Kingfisher)
  - [**SDWebImage**](https://github.com/SDWebImage/SDWebImage)


### <span id="jobs-toc-heading-46" data-jobs-toc="v2">36、<font id="JobsMediaGrid">JobsMediaGrid</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsMediaGrid@Pods/JobsMediaGrid.podspec`

- **上游依赖**

  - [**JobsAsyncMediaGrid**](#JobsAsyncMediaGrid)

- **下游依赖**

  - [**JobsPhotoSourceSheet**](#JobsPhotoSourceSheet)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**SDWebImage**](https://github.com/SDWebImage/SDWebImage)


### <span id="jobs-toc-heading-47" data-jobs-toc="v2">37、<font id="JobsMobileDB">JobsMobileDB</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsMobileDB@Pods/JobsMobileDB.podspec`


### <span id="jobs-toc-heading-48" data-jobs-toc="v2">38、<font id="JobsNavBar">JobsNavBar</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsNavBar@Pods/JobsNavBar.podspec`

- **上游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsInheritance**](#JobsInheritance)

- **下游依赖**

  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)
  - [**SwiftMessages**](https://github.com/SwiftKickMobile/SwiftMessages)


### <span id="jobs-toc-heading-49" data-jobs-toc="v2">39、<font id="JobsNetworking">JobsNetworking</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsNetworking@Pods/JobsNetworking.podspec`

- **下游依赖**

  - [**Alamofire**](https://github.com/Alamofire/Alamofire)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**PromiseKit**](https://github.com/mxcl/PromiseKit)


### <span id="jobs-toc-heading-50" data-jobs-toc="v2">40、<font id="JobsPhotoSourceSheet">JobsPhotoSourceSheet</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsPhotoSourceSheet@Pods/JobsPhotoSourceSheet.podspec`

- **上游依赖**

  - [**JobsAvatarHistory**](#JobsAvatarHistory)
  - [**JobsMediaGrid**](#JobsMediaGrid)


### <span id="jobs-toc-heading-51" data-jobs-toc="v2">41、<font id="JobsProgressBar">JobsProgressBar</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsProgressBar@Pods/JobsProgressBar.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftTimer**](#JobsSwiftTimer)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-52" data-jobs-toc="v2">42、<font id="JobsRustOCR">JobsRustOCR</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsRustOCR@Pods/JobsRustOCR.podspec`


### <span id="jobs-toc-heading-53" data-jobs-toc="v2">43、<font id="JobsScale">JobsScale</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsScale@Pods/JobsScale.podspec`

- **上游依赖**

  - [**JobsBy3rdTools**](#JobsBy3rdTools)
  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftAppTools**](#JobsSwiftAppTools)

- **下游依赖**

  - [**JobsGetWindow**](#JobsGetWindow)
  - [**JobsSwiftBlock**](#JobsSwiftBlock)


### <span id="jobs-toc-heading-54" data-jobs-toc="v2">44、<font id="JobsScreenCapture">JobsScreenCapture</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsScreenCapture@Pods/JobsScreenCapture.podspec`

- **下游依赖**

  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-55" data-jobs-toc="v2">45、<font id="JobsSwiftAppTools">JobsSwiftAppTools</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftAppTools@Pods/JobsSwiftAppTools.podspec`

- **下游依赖**

  - [**JobsBy3rdTools**](#JobsBy3rdTools)
  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsInheritance**](#JobsInheritance)
  - [**JobsScale**](#JobsScale)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBaseTools**](#JobsSwiftBaseTools)
  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftTools**](#JobsSwiftTools)
  - [**JobsTextTools**](#JobsTextTools)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)
  - [**SwiftEntryKit**](https://github.com/huri000/SwiftEntryKit)


### <span id="jobs-toc-heading-56" data-jobs-toc="v2">46、<font id="JobsSwiftBaseDefines">JobsSwiftBaseDefines</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftBaseDefines@Pods/JobsSwiftBaseDefines.podspec`

- **上游依赖**

  - [**JobsAppDoor**](#JobsAppDoor)
  - [**JobsAudioRecorder**](#JobsAudioRecorder)
  - [**JobsBy3rdTools**](#JobsBy3rdTools)
  - [**JobsByQuartzCore**](#JobsByQuartzCore)
  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsCountdownButton**](#JobsCountdownButton)
  - [**JobsDebugPanel**](#JobsDebugPanel)
  - [**JobsEmptyView**](#JobsEmptyView)
  - [**JobsFuseAnimation**](#JobsFuseAnimation)
  - [**JobsGestureUnlock**](#JobsGestureUnlock)
  - [**JobsImageTools**](#JobsImageTools)
  - [**JobsInheritance**](#JobsInheritance)
  - [**JobsLuckyEnvelopeRain**](#JobsLuckyEnvelopeRain)
  - [**JobsMarqueeView**](#JobsMarqueeView)
  - [**JobsNavBar**](#JobsNavBar)
  - [**JobsProgressBar**](#JobsProgressBar)
  - [**JobsSwiftAppTools**](#JobsSwiftAppTools)
  - [**JobsSwiftBaseTools**](#JobsSwiftBaseTools)
  - [**JobsSwiftCalendar**](#JobsSwiftCalendar)
  - [**JobsSwiftComment**](#JobsSwiftComment)
  - [**JobsSwiftCountryCodeCtrl**](#JobsSwiftCountryCodeCtrl)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftDebugTools**](#JobsSwiftDebugTools)
  - [**JobsSwiftExcel**](#JobsSwiftExcel)
  - [**JobsSwiftGraphicCaptcha**](#JobsSwiftGraphicCaptcha)
  - [**JobsSwiftLinkageMenuView**](#JobsSwiftLinkageMenuView)
  - [**JobsSwiftMarkdown**](#JobsSwiftMarkdown)
  - [**JobsSwiftNumberStepper**](#JobsSwiftNumberStepper)
  - [**JobsSwiftRefresher**](#JobsSwiftRefresher)
  - [**JobsSwiftSearcher**](#JobsSwiftSearcher)
  - [**JobsSwiftSplash**](#JobsSwiftSplash)
  - [**JobsSwiftStandardLibrary**](#JobsSwiftStandardLibrary)
  - [**JobsSwiftTools**](#JobsSwiftTools)
  - [**JobsSwiftWorker**](#JobsSwiftWorker)
  - [**JobsToast**](#JobsToast)
  - [**JobsViewPush**](#JobsViewPush)
  - [**JobsWalletCard**](#JobsWalletCard)

- **下游依赖**

  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsTextTools**](#JobsTextTools)


### <span id="jobs-toc-heading-57" data-jobs-toc="v2">47、<font id="JobsSwiftBaseTools">JobsSwiftBaseTools</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftBaseTools@Pods/JobsSwiftBaseTools.podspec`

- **上游依赖**

  - [**JobsBy3rdTools**](#JobsBy3rdTools)
  - [**JobsSwiftAppTools**](#JobsSwiftAppTools)

- **下游依赖**

  - [**Alamofire**](https://github.com/Alamofire/Alamofire)
  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsGetWindow**](#JobsGetWindow)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**NSObject+Rx**](https://github.com/RxSwiftCommunity/NSObject-Rx)
  - [**RxCocoa**](https://github.com/ReactiveX/RxSwift)
  - [**RxSwift**](https://github.com/ReactiveX/RxSwift)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-58" data-jobs-toc="v2">48、<font id="JobsSwiftBlock">JobsSwiftBlock</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftBlock@Pods/JobsSwiftBlock.podspec`

- **上游依赖**

  - [**JobsByQuartzCore**](#JobsByQuartzCore)
  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsEmptyView**](#JobsEmptyView)
  - [**JobsGestureUnlock**](#JobsGestureUnlock)
  - [**JobsGetWindow**](#JobsGetWindow)
  - [**JobsImageTools**](#JobsImageTools)
  - [**JobsInheritance**](#JobsInheritance)
  - [**JobsNavBar**](#JobsNavBar)
  - [**JobsScale**](#JobsScale)
  - [**JobsScreenCapture**](#JobsScreenCapture)
  - [**JobsSwiftAppTools**](#JobsSwiftAppTools)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBaseTools**](#JobsSwiftBaseTools)
  - [**JobsSwiftCountryCodeCtrl**](#JobsSwiftCountryCodeCtrl)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftMetalKit**](#JobsSwiftMetalKit)
  - [**JobsSwiftRefresher**](#JobsSwiftRefresher)
  - [**JobsSwiftTools**](#JobsSwiftTools)
  - [**JobsToast**](#JobsToast)

- **下游依赖**

  - [**Kingfisher**](https://github.com/onevcat/Kingfisher)
  - [**Moya**](https://github.com/Moya/Moya)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-59" data-jobs-toc="v2">49、<font id="JobsSwiftCalendar">JobsSwiftCalendar</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftCalendar@Pods/JobsSwiftCalendar.podspec`

- **下游依赖**

  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)


### <span id="jobs-toc-heading-60" data-jobs-toc="v2">50、<font id="JobsSwiftComment">JobsSwiftComment</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftComment@Pods/JobsSwiftComment.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-61" data-jobs-toc="v2">51、<font id="JobsSwiftCountryCodeCtrl">JobsSwiftCountryCodeCtrl</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftCountryCodeCtrl@Pods/JobsSwiftCountryCodeCtrl.podspec`

- **上游依赖**

  - [**JobsAppDoor**](#JobsAppDoor)

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**Jobsl10n**](#Jobsl10n)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-62" data-jobs-toc="v2">52、<font id="JobsSwiftDSL">JobsSwiftDSL</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftDSL@Pods/JobsSwiftDSL.podspec`

- **上游依赖**

  - [**BRPickerViewSwift**](#BRPickerViewSwift)
  - [**JobsAppDoor**](#JobsAppDoor)
  - [**JobsAudioRecorder**](#JobsAudioRecorder)
  - [**JobsAvatarHistory**](#JobsAvatarHistory)
  - [**JobsBy3rdTools**](#JobsBy3rdTools)
  - [**JobsByPDFKit**](#JobsByPDFKit)
  - [**JobsByPhotosUI**](#JobsByPhotosUI)
  - [**JobsByQuartzCore**](#JobsByQuartzCore)
  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsByWebKit**](#JobsByWebKit)
  - [**JobsCountdownButton**](#JobsCountdownButton)
  - [**JobsDebugPanel**](#JobsDebugPanel)
  - [**JobsEmptyView**](#JobsEmptyView)
  - [**JobsFuseAnimation**](#JobsFuseAnimation)
  - [**JobsGestureUnlock**](#JobsGestureUnlock)
  - [**JobsIconfont**](#JobsIconfont)
  - [**JobsImageRotation**](#JobsImageRotation)
  - [**JobsImageTools**](#JobsImageTools)
  - [**JobsInheritance**](#JobsInheritance)
  - [**JobsLuckyEnvelopeRain**](#JobsLuckyEnvelopeRain)
  - [**JobsMarqueeView**](#JobsMarqueeView)
  - [**JobsMediaGrid**](#JobsMediaGrid)
  - [**JobsNavBar**](#JobsNavBar)
  - [**JobsNetworking**](#JobsNetworking)
  - [**JobsProgressBar**](#JobsProgressBar)
  - [**JobsScreenCapture**](#JobsScreenCapture)
  - [**JobsSwiftAppTools**](#JobsSwiftAppTools)
  - [**JobsSwiftBaseTools**](#JobsSwiftBaseTools)
  - [**JobsSwiftCalendar**](#JobsSwiftCalendar)
  - [**JobsSwiftComment**](#JobsSwiftComment)
  - [**JobsSwiftCountryCodeCtrl**](#JobsSwiftCountryCodeCtrl)
  - [**JobsSwiftExcel**](#JobsSwiftExcel)
  - [**JobsSwiftFoundation**](#JobsSwiftFoundation)
  - [**JobsSwiftGraphicCaptcha**](#JobsSwiftGraphicCaptcha)
  - [**JobsSwiftLinkageMenuView**](#JobsSwiftLinkageMenuView)
  - [**JobsSwiftMarkdown**](#JobsSwiftMarkdown)
  - [**JobsSwiftMetalKit**](#JobsSwiftMetalKit)
  - [**JobsSwiftNumberStepper**](#JobsSwiftNumberStepper)
  - [**JobsSwiftRefresher**](#JobsSwiftRefresher)
  - [**JobsSwiftSearcher**](#JobsSwiftSearcher)
  - [**JobsSwiftSplash**](#JobsSwiftSplash)
  - [**JobsSwiftTools**](#JobsSwiftTools)
  - [**JobsSwiftUILabelScrolling**](#JobsSwiftUILabelScrolling)
  - [**JobsToast**](#JobsToast)
  - [**JobsViewPush**](#JobsViewPush)
  - [**JobsVoicePlayback**](#JobsVoicePlayback)
  - [**JobsWalletCard**](#JobsWalletCard)

- **下游依赖**

  - [**BMPlayer**](https://github.com/BrikerMan/BMPlayer)
  - [**GKNavigationBarSwift**](https://github.com/QuintGao/GKNavigationBarSwift)
  - [**JobsGetWindow**](#JobsGetWindow)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsTextTools**](#JobsTextTools)
  - [**RxCocoa**](https://github.com/ReactiveX/RxSwift)
  - [**RxSwift**](https://github.com/ReactiveX/RxSwift)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-63" data-jobs-toc="v2">53、<font id="JobsSwiftDebugTools">JobsSwiftDebugTools</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftDebugTools@Pods/JobsSwiftDebugTools.podspec`

- **上游依赖**

  - [**JobsInheritance**](#JobsInheritance)

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsToast**](#JobsToast)


### <span id="jobs-toc-heading-64" data-jobs-toc="v2">54、<font id="JobsSwiftDeviceGuard">JobsSwiftDeviceGuard</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftDeviceGuard@Pods/JobsSwiftDeviceGuard.podspec`


### <span id="jobs-toc-heading-65" data-jobs-toc="v2">55、<font id="JobsSwiftExcel">JobsSwiftExcel</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftExcel@Pods/JobsSwiftExcel.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftUILabelScrolling**](#JobsSwiftUILabelScrolling)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-66" data-jobs-toc="v2">56、<font id="JobsSwiftFoundation">JobsSwiftFoundation</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftFoundation@Pods/JobsSwiftFoundation.podspec`

- **上游依赖**

  - [**JobsInheritance**](#JobsInheritance)

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)


### <span id="jobs-toc-heading-67" data-jobs-toc="v2">57、<font id="JobsSwiftGraphicCaptcha">JobsSwiftGraphicCaptcha</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftGraphicCaptcha@Pods/JobsSwiftGraphicCaptcha.podspec`

- **上游依赖**

  - [**JobsAppDoor**](#JobsAppDoor)

- **下游依赖**

  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)


### <span id="jobs-toc-heading-68" data-jobs-toc="v2">58、<font id="JobsSwiftLinkageMenuView">JobsSwiftLinkageMenuView</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftLinkageMenuView@Pods/JobsSwiftLinkageMenuView.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)


### <span id="jobs-toc-heading-69" data-jobs-toc="v2">59、<font id="JobsSwiftMarkdown">JobsSwiftMarkdown</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftMarkdown@Pods/JobsSwiftMarkdown.podspec`

- **下游依赖**

  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-70" data-jobs-toc="v2">60、<font id="JobsSwiftMetalKit">JobsSwiftMetalKit</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/MetalKit@Pods/JobsSwiftMetalKit.podspec`

- **上游依赖**

  - [**JobsBy3rdTools**](#JobsBy3rdTools)

- **下游依赖**

  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)


### <span id="jobs-toc-heading-71" data-jobs-toc="v2">61、<font id="JobsSwiftNumberStepper">JobsSwiftNumberStepper</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftNumberStepper@Pods/JobsSwiftNumberStepper.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-72" data-jobs-toc="v2">62、<font id="JobsSwiftOpen">JobsSwiftOpen</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftOpen@Pods/JobsSwiftOpen.podspec`

- **上游依赖**

  - [**JobsSwiftSplash**](#JobsSwiftSplash)

- **下游依赖**

  - [**GKNavigationBarSwift**](https://github.com/QuintGao/GKNavigationBarSwift)
  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsInheritance**](#JobsInheritance)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-73" data-jobs-toc="v2">63、<font id="JobsSwiftPatch">JobsSwiftPatch</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftPatch@Pods/JobsSwiftPatch.podspec`


### <span id="jobs-toc-heading-74" data-jobs-toc="v2">64、<font id="JobsSwiftRefresher">JobsSwiftRefresher</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftRefresher@Pods/JobsSwiftRefresher.podspec`

- **上游依赖**

  - [**JobsSwiftWorker**](#JobsSwiftWorker)

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsFuseAnimation**](#JobsFuseAnimation)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**SDWebImage**](https://github.com/SDWebImage/SDWebImage)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)
  - [**lottie-ios**](https://github.com/airbnb/lottie-ios)


### <span id="jobs-toc-heading-75" data-jobs-toc="v2">65、<font id="JobsSwiftSearcher">JobsSwiftSearcher</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftSearcher@Pods/JobsSwiftSearcher.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**Jobsl10n**](#Jobsl10n)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-76" data-jobs-toc="v2">66、<font id="JobsSwiftSplash">JobsSwiftSplash</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftSplash@Pods/JobsSwiftSplash.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsCountdownButton**](#JobsCountdownButton)
  - [**JobsInheritance**](#JobsInheritance)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftOpen**](#JobsSwiftOpen)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-77" data-jobs-toc="v2">67、<font id="JobsSwiftStandardLibrary">JobsSwiftStandardLibrary</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftStandardLibrary@Pods/JobsSwiftStandardLibrary.podspec`

- **上游依赖**

  - [**JobsBy3rdTools**](#JobsBy3rdTools)
  - [**JobsInheritance**](#JobsInheritance)

- **下游依赖**

  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)


### <span id="jobs-toc-heading-78" data-jobs-toc="v2">68、<font id="JobsSwiftTaskCenter">JobsSwiftTaskCenter</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftTaskCenter@Pods/JobsSwiftTaskCenter.podspec`

- **上游依赖**

  - [**JobsSwiftWorker**](#JobsSwiftWorker)

- **下游依赖**

  - [**JobsSwiftTimer**](#JobsSwiftTimer)


### <span id="jobs-toc-heading-79" data-jobs-toc="v2">69、<font id="JobsSwiftTimer">JobsSwiftTimer</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftTimer@Pods/JobsSwiftTimer.podspec`

- **上游依赖**

  - [**JobsAudioRecorder**](#JobsAudioRecorder)
  - [**JobsAvatarHistory**](#JobsAvatarHistory)
  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsCountdownButton**](#JobsCountdownButton)
  - [**JobsFuseAnimation**](#JobsFuseAnimation)
  - [**JobsImageRotation**](#JobsImageRotation)
  - [**JobsLuckyEnvelopeRain**](#JobsLuckyEnvelopeRain)
  - [**JobsMarqueeView**](#JobsMarqueeView)
  - [**JobsProgressBar**](#JobsProgressBar)
  - [**JobsSwiftTaskCenter**](#JobsSwiftTaskCenter)
  - [**JobsSwiftTimerMgr**](#JobsSwiftTimerMgr)
  - [**JobsSwiftUILabelScrolling**](#JobsSwiftUILabelScrolling)
  - [**JobsSwiftWorker**](#JobsSwiftWorker)


### <span id="jobs-toc-heading-80" data-jobs-toc="v2">70、<font id="JobsSwiftTimerMgr">JobsSwiftTimerMgr</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftTimerMgr@Pods/JobsSwiftTimerMgr.podspec`

- **下游依赖**

  - [**JobsSwiftTimer**](#JobsSwiftTimer)


### <span id="jobs-toc-heading-81" data-jobs-toc="v2">71、<font id="JobsSwiftTools">JobsSwiftTools</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftTools@Pods/JobsSwiftTools.podspec`

- **上游依赖**

  - [**JobsBy3rdTools**](#JobsBy3rdTools)
  - [**JobsLocalNotification**](#JobsLocalNotification)
  - [**JobsSwiftAppTools**](#JobsSwiftAppTools)

- **下游依赖**

  - [**Flutter**](#Flutter)
  - [**FlutterPluginRegistrant**](#FlutterPluginRegistrant)
  - [**JobsByPhotosUI**](#JobsByPhotosUI)
  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsToast**](#JobsToast)


### <span id="jobs-toc-heading-82" data-jobs-toc="v2">72、<font id="JobsSwiftUILabelScrolling">JobsSwiftUILabelScrolling</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftUILabelScrolling@Pods/JobsSwiftUILabelScrolling.podspec`

- **上游依赖**

  - [**JobsSwiftExcel**](#JobsSwiftExcel)

- **下游依赖**

  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**JobsSwiftTimer**](#JobsSwiftTimer)


### <span id="jobs-toc-heading-83" data-jobs-toc="v2">73、<font id="JobsSwiftWebSocket">JobsSwiftWebSocket</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftWebSocket@Pods/JobsSwiftWebSocket.podspec`


### <span id="jobs-toc-heading-84" data-jobs-toc="v2">74、<font id="JobsSwiftWorker">JobsSwiftWorker</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsSwiftWorker@Pods/JobsSwiftWorker.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftRefresher**](#JobsSwiftRefresher)
  - [**JobsSwiftTaskCenter**](#JobsSwiftTaskCenter)
  - [**JobsSwiftTimer**](#JobsSwiftTimer)
  - [**Jobsl10n**](#Jobsl10n)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-85" data-jobs-toc="v2">75、<font id="JobsTextTools">JobsTextTools</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsTextTools@Pods/JobsTextTools.podspec`

- **上游依赖**

  - [**JobsBy3rdTools**](#JobsBy3rdTools)
  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftAppTools**](#JobsSwiftAppTools)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)


### <span id="jobs-toc-heading-86" data-jobs-toc="v2">76、<font id="JobsToast">JobsToast</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsToast@Pods/JobsToast.podspec`

- **上游依赖**

  - [**JobsInheritance**](#JobsInheritance)
  - [**JobsSwiftDebugTools**](#JobsSwiftDebugTools)
  - [**JobsSwiftTools**](#JobsSwiftTools)

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftBlock**](#JobsSwiftBlock)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-87" data-jobs-toc="v2">77、<font id="JobsViewPush">JobsViewPush</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsViewPush@Pods/JobsViewPush.podspec`

- **上游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)

- **下游依赖**

  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)


### <span id="jobs-toc-heading-88" data-jobs-toc="v2">78、<font id="JobsVoicePlayback">JobsVoicePlayback</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsVoicePlayback@Pods/JobsVoicePlayback.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-89" data-jobs-toc="v2">79、<font id="JobsWalletCard">JobsWalletCard</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/JobsWalletCard@Pods/JobsWalletCard.podspec`

- **下游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftBaseDefines**](#JobsSwiftBaseDefines)
  - [**JobsSwiftDSL**](#JobsSwiftDSL)
  - [**SnapKit**](https://github.com/SnapKit/SnapKit)


### <span id="jobs-toc-heading-90" data-jobs-toc="v2">80、<font id="Jobsl10n">Jobsl10n</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/Jobsl10n@Pods/Jobsl10n.podspec`

- **上游依赖**

  - [**JobsByUIKit**](#JobsByUIKit)
  - [**JobsSwiftCountryCodeCtrl**](#JobsSwiftCountryCodeCtrl)
  - [**JobsSwiftSearcher**](#JobsSwiftSearcher)
  - [**JobsSwiftWorker**](#JobsSwiftWorker)


### <span id="jobs-toc-heading-91" data-jobs-toc="v2">81、<font id="Texture">Texture</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/ManualBySwiftPods@Pods/Texture/Texture.podspec`

- **上游依赖**

  - [**TextureSwiftSupport**](#TextureSwiftSupport)

- **下游依赖**

  - **IGListDiffKit**
  - **IGListKit**
  - **PINRemoteImage**
  - **Yoga**


### <span id="jobs-toc-heading-92" data-jobs-toc="v2">82、<font id="TextureSwiftSupport">TextureSwiftSupport</font> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

Podspec：`JobsByPods/ManualBySwiftPods@Pods/TextureSwiftSupport/TextureSwiftSupport.podspec`

- **下游依赖**

  - **Descriptors**
  - [**Texture**](#Texture)


## <span id="jobs-toc-heading-93" data-jobs-toc="v2">九、生成的文件 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- `PodspecDependencies_interactive.html`：可搜索、可拖拽、可缩放动态图，内置 `2D 关系图` / `3D 空间图` 切换
- `PodspecDependencies.md`：本报告
- `PodspecDependencies_all.mmd`：全部依赖 Mermaid 图源码
- `PodspecDependencies_internal.mmd`：仓库内 Pod 相互依赖 Mermaid 图源码
- `PodspecDependencies_all.dot`：全部依赖 Graphviz DOT 源码
- `PodspecDependencies_internal.dot`：仓库内 Pod 相互依赖 Graphviz DOT 源码

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
