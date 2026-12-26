// Each note pairs the use case with two behaviors and a concrete host integration path.
const categories = {
  core: ['基础扩展', 'Foundations'],
  system: ['系统能力', 'System services'],
  app: ['应用架构', 'App architecture'],
  ui: ['界面控件', 'Controls'],
  lists: ['列表与消息', 'Lists & messaging'],
  media: ['图像与音视频', 'Media'],
  data: ['网络与数据', 'Networking & data'],
  time: ['任务与计时', 'Tasks & timers'],
  tools: ['构建与调试', 'Build & diagnostics'],
  manual: ['手工托管', 'Vendored'],
}

function note(key, zh, en) {
  function localize(str, i) {
    const [summary, first, second, usage, ...extra] = str.split('|')
    if (!summary || !first || !second || !usage || extra.length)
      throw Error('Incomplete guide for ' + summary)
    return { category: categories[key][i], summary, features: [first, second], usage }
  }
  return { ...localize(zh, 0), en: localize(en, 1) }
}

export default {
  BRPickerViewSwift: note(
    'ui',
    '用同一套弹层处理文字、日期与地区选择。|BRStringPicker 展示自定义选项，日期可用系统或自绘滚轮。|地区树允许只选到省，结果中的下级字段可以为空。|从所在控制器展示 BRSystemDatePicker，接收异步选择结果。级联场景先将地区数据解码成 BRAreaNode，再逐级读取选中值。',
    'Present string, date or region pickers in a shared sheet.|BRStringPicker handles custom choices. Dates can use native or custom wheels.|The region tree permits a province without a city or district.|Present BRSystemDatePicker from the host controller and await the result. Decode cascading region data into BRAreaNode and handle optional levels.',
  ),
  JobsAdvancedMessageList: note(
    'lists',
    '将系统消息放进支持置顶和批量选择的列表。|同一 ID 只保留首次出现的消息，置顶项排在前面。|表格和集合布局可各自替换单元格、侧滑动作与长按菜单。|用稳定 ID 创建 JobsAdvancedMessageItem，设置标题、摘要和 byTap 回调。交给 JobsAdvancedMessageListViewController，刷新时沿用原 ID 以保留选择。',
    'Build a pinnable inbox with bulk selection.|Pinned messages lead. Only the first occurrence of each ID is kept.|Table and collection layouts accept custom cells, swipe actions and menus.|Create JobsAdvancedMessageItem values with stable IDs, titles and byTap callbacks. Pass them to JobsAdvancedMessageListViewController and reuse IDs when refreshing.',
  ),
  JobsAppDoor: note(
    'app',
    '复用登录、注册与找回密码的表单和转场。|JobsAppDoorVC 使用单面板切换，Style2 使用独立弹簧卡片。|配置可组合区号、图形验证码与倒计时，表单值独立传递。|从 JobsAppDoorVC(configuration: .fullConfig) 开始，按业务裁剪字段。把提交、验证码请求与登录成功后的路由交给宿主。',
    'Reuse authentication forms and transitions.|JobsAppDoorVC slides a single panel. Style2 animates independent cards.|Combine country codes, captchas and countdowns in a form configuration.|Start with JobsAppDoorVC(configuration: .fullConfig). Choose fields, then connect submission, challenge requests and post-login navigation to host services.',
  ),
  JobsAppIconRibbon: note(
    'tools',
    '构建时给桌面图标加上可辨认的环境绶带。|Podspec 在编译前调用 Shell，再由 Swift 绘制派生图标集。|按构建配置区分 Debug 和 Release，原图标作为输入保留。|编辑工程根目录 JobsAppIconRibbon.config 的 SOURCE_APPICONSET，核对各配置的 ASSETCATALOG_COMPILER_APPICON_NAME 与派生图标集同名。无须 Swift import。',
    'Stamp environment ribbons on app icons at build time.|The Podspec invokes a shell phase before compilation and Swift draws derived assets.|Debug and Release get distinct sets while the source icon stays intact.|Set SOURCE_APPICONSET in JobsAppIconRibbon.config and match ASSETCATALOG_COMPILER_APPICON_NAME to each generated set. No Swift import is needed.',
  ),
  JobsAsyncMediaGrid: note(
    'media',
    '让可编辑九宫格在后台准备媒体缩略图。|复用 JobsMediaGrid 的三列布局、编辑状态与末尾添加入口。|照片、动图首帧和视频海报交给异步渲染视图准备。|同时导入 JobsMediaGrid，在 JobsAsyncMediaGridView 上依次调用 byPresenter、byEditing 和 byItems。已有编辑页可以保留原媒体模型。',
    'Prepare media grid thumbnails off the main thread.|Reuse the three-column editor and add tile from JobsMediaGrid.|Render photos, first GIF frames and video posters through an asynchronous view.|Import JobsMediaGrid too. Set byPresenter, byEditing and byItems on JobsAsyncMediaGridView, keeping your existing media models.',
  ),
  JobsAsyncUIKit: note(
    'ui',
    '在原生 UIView 中异步准备文字和图片。|渲染视图支持占位色和动态字体，宿主继续使用原生布局约束。|图片加载合并重复请求，限制响应体大小并支持取消与缓存。|调用 JobsAsyncUIKitControls.renderView()，设置 byPlaceholderColor 和 byContent，再挂到容器并约束尺寸。已缩放的字体应关闭自动缩放。',
    'Prepare text and images asynchronously inside UIKit views.|Set placeholder colors and Dynamic Type while retaining normal constraints.|Image requests share work, enforce byte limits and support cancellation and caching.|Create JobsAsyncUIKitControls.renderView(), set byPlaceholderColor and byContent, and constrain the view. Disable automatic scaling when passing pre-scaled fonts.',
  ),
  JobsAudioRecorder: note(
    'media',
    '从按住说话到长录音，统一录制、保存和试听。|短录音松开保存，移出取消。默认不足 3 秒会清理临时文件。|长录音由共享引擎管理，录音仓库和播放器分别负责归档与试听。|在宿主提供麦克风用途说明。给 JobsAudioRecordButton 配置 minimumValidDuration、取消和过短回调。需要后台录音时再配置后台音频模式。',
    'Record, store and preview short or long audio clips.|Release to save or slide away to cancel. Clips under three seconds are discarded by default.|A shared engine handles long recordings, with separate storage and playback.|Provide the microphone purpose string. Configure minimumValidDuration and cancellation callbacks on JobsAudioRecordButton. Enable background audio only when needed.',
  ),
  JobsAvatarHistory: note(
    'lists',
    '用下拉展开的表头浏览头像历史。|当前头像排在首位，重复标识会合并，重排后尽量保留选中项。|收起时可以编辑，展开后长按删除，历史列表由宿主确认更新。|创建 JobsAvatarHistoryHeader，调用 setContent(currentID:historyIDs:videoIDs:)。通过 configureAvatar 加载图像，在 onRequestDelete 成功后回填新列表。',
    'Browse avatar history by pulling down the list header.|The current avatar comes first. Stable IDs prevent duplicates and preserve selection.|Edit while collapsed or request deletion with a long press after expanding.|Create JobsAvatarHistoryHeader, call setContent(currentID:historyIDs:videoIDs:) and load content in configureAvatar. Refresh after the host confirms onRequestDelete.',
  ),
  JobsAvatarInitials: note(
    'lists',
    '为缺少照片的联系人生成文字头像。|保留首个完整字符，支持组合 Emoji、汉字和旗帜，空名称显示 #。|用归一化后的完整昵称从十种底色中稳定选色。|给标签传入 JobsAvatarInitials.text(for:) 和 backgroundColor(for:) 的结果。姓名变化时同时更新文字与颜色，尺寸与圆角留给宿主。',
    'Provide consistent initials for contacts without photos.|Keep one complete character, including emoji sequences, and show # for empty names.|Choose one of ten colors from the normalized full name.|Use JobsAvatarInitials.text(for:) and backgroundColor(for:) on the label. Update both when the name changes and size the avatar in your view.',
  ),
  JobsBluetooth: note(
    'system',
    '用设备配置和命令模型组织 BLE 中心端通信。|从扫描、连接、服务发现到特征读写和通知订阅共用一套接口。|命令可以设置优先级、超时、重试与应答匹配，支持模拟设备。|在 JobsBluetoothProfile 指定服务与特征，再用 JobsBluetoothCommand 发送载荷并匹配回复。可先用 Mock 验证状态，再配置蓝牙权限做真机联调。',
    'Drive BLE central communication through profiles and commands.|Scan, connect, discover services, read and write characteristics, and subscribe to notifications.|Commands specify priority, timeout, retries and response matching.|Define services in JobsBluetoothProfile, then send JobsBluetoothCommand payloads. Exercise the state machine with mocks before testing permissions and hardware.',
  ),
  JobsBy3rdTools: note(
    'core',
    '给多个第三方界面库提供一致的调用入口。|按上游库组织弹层、播放器、刷新、分段控件和图片适配。|仪表盘等扩展会校正越界进度并保持链式调用的对象身份。|先按使用场景确认上游依赖。配置 FTDashboardView 可用 byProgress，新增通用 byXxx 调用时显式导入 JobsSwiftDSL。',
    'Adapt third-party controls to shared Swift conventions.|Adapters cover overlays, playback, refresh controls, tabs and image loading.|Dashboard progress is bounded while preserving the original object in a chain.|Check the upstream dependency for your feature. Use byProgress on FTDashboardView and import JobsSwiftDSL for general byXxx calls.',
  ),
  JobsByPDFKit: note(
    'core',
    '保留既有 PDFKit 视图的链式配置入口。|可组合单页显示、翻页方向和页间分隔。|通过 JobsSwiftDSL 共享实现，未加载文档时也可配置视图。|导入 PDFKit，创建 PDFView 后设置 byDisplayMode 与 byDisplayDirection。随后绑定 PDFDocument，文档加载错误由页面处理。',
    'Keep fluent configuration available to existing PDFKit views.|Choose page mode, navigation direction and page breaks.|Shared JobsSwiftDSL methods work even before a document loads.|Import PDFKit and configure PDFView with byDisplayMode and byDisplayDirection. Assign a PDFDocument and handle loading errors in the host.',
  ),
  JobsByPhotosUI: note(
    'core',
    '为系统照片选择器保留 Swift 配置扩展。|选择上限会校正负值，配置保留值类型语义。|可以指定资源表示方式，结果交由系统选择器返回。|在支持 PHPicker 的系统导入 PhotosUI，用 bySelectionLimit 返回的新配置创建 PHPickerViewController，设置代理并异步读取选择结果。',
    'Retain configuration extensions for the system photo picker.|Negative selection limits are clamped and configuration values keep copy semantics.|Choose the asset representation and receive results from the system picker.|Import PhotosUI on supported systems. Build PHPickerViewController from the value returned by bySelectionLimit, set its delegate and read results asynchronously.',
  ),
  JobsByQuartzCore: note(
    'core',
    '把既有图层与动画扩展接到统一的 Swift DSL。|同一 CALayer 可连续配置透明度和圆角。|底层使用 JobsSwiftDSL 实现，旧导入入口继续可用。|导入 QuartzCore，先对目标图层应用样式，再把动画添加到该图层。主题变化时重新解析依赖动态颜色的 CGColor。',
    'Connect existing layer and animation extensions to the shared DSL.|Chain opacity and corner radius on one CALayer.|The compatibility import exposes JobsSwiftDSL implementations.|Import QuartzCore, style the target layer, then attach animations. Resolve dynamic CGColor values again when appearance changes.',
  ),
  JobsByUIKit: note(
    'core',
    '集中提供 UIKit 控件工厂、事件与图片处理扩展。|重新导出 JobsSwiftDSL，控件创建和 byXxx 可以写在同一条链上。|支持按列表切换自动空态，图片裁剪可以限制像素尺寸。|创建视图后绑定事件并交给父容器布局。需要独立管理空态的列表可调用 byEmptyAutoDisabled(true)，只用 DSL 时可直接导入 JobsSwiftDSL。',
    'Create UIKit controls, attach events and process images.|Re-exported JobsSwiftDSL lets a factory chain straight into byXxx methods.|Opt out of automatic empty views per list and bound cropped image size.|Attach handlers and constrain the view in its parent. Set byEmptyAutoDisabled(true) when managing placeholders yourself. For DSL only, import JobsSwiftDSL directly.',
  ),
  JobsByWebKit: note(
    'core',
    '保留 WKWebView 配置的兼容导入路径。|通过 JobsSwiftDSL 调整增量渲染、用户代理与媒体策略。|桥接层只转出扩展，网页视图的生命周期由宿主管理。|导入 WebKit，先配置 WKWebViewConfiguration 再创建网页视图。宿主设置导航代理并在销毁时清理注册的脚本消息处理器。',
    'Preserve the older import path for WKWebView configuration.|Adjust incremental rendering, user agent and media behavior through JobsSwiftDSL.|The bridge exposes extensions while the host owns the view lifecycle.|Import WebKit and configure WKWebViewConfiguration before creating the view. Set navigation delegates and remove registered message handlers during teardown.',
  ),
  JobsCallKit: note(
    'system',
    '用 JobsCallCenter 把 VoIP 邀请交给系统来电界面，协调 CallKit、PushKit 和音频会话。|按 UUID 跟踪接听、静音和挂断，识别重复邀请与过期来电。|可模拟远端先挂断，真实锁屏接听、令牌更新和推送需在真机核验。|在主线程持有 JobsCallCenter，先注册回调，再用 reportIncoming(_:completion:) 上报来电。结束时向 end(_:reason:) 传入相同 UUID。接收真实 VoIP 推送还需配置签名、推送能力和 Voice over IP 后台模式，在启动时调用 startVoIP()。',
    'Use JobsCallCenter to present system calls and coordinate CallKit, PushKit and the audio session.|Track answer, mute and end events by UUID, rejecting duplicate or expired invitations.|Simulate a remote hangup locally. Verify lock-screen calls, token changes and live pushes on a device.|Keep JobsCallCenter on the main thread. Register callbacks before reportIncoming(_:completion:) and reuse the UUID for end(_:reason:). For live VoIP pushes, configure signing, push notifications and the Voice over IP background mode, then call startVoIP() at launch.',
  ),
  JobsContactIndex: note(
    'lists',
    '给通讯录加上按字母和拼音跳转的侧边索引。|索引显示实际可用分组，支持触觉反馈和 VoiceOver 调节。|姓名可以按拼音首字母分组，重音字符归并到基础字母。|用 JobsContactIndexView.updateAvailable 同步分组，在选中回调中滚动列表，手动滚动时调用 showSelection。也可直接使用 JobsIndexedContactsViewController。',
    'Navigate contacts by alphabet or pinyin.|The side index follows available sections, with haptics and VoiceOver adjustment.|Section keys transliterate Chinese names and fold accents.|Update JobsContactIndexView with updateAvailable. Scroll on selection and call showSelection while scrolling manually, or embed JobsIndexedContactsViewController.',
  ),
  JobsCountdownButton: note(
    'ui',
    '为发送验证码等操作绑定按钮计时状态。|初次渲染、计时间隔和结束回调由配置控制。|默认倒计时期间限制重复点击，可自定义每次刷新文案。|在 UIButton 上用 byCountdown 配置 JobsCountdownBtnConfig。可按点击自动启动 byCountdownOnTapAuto，也可等业务请求成功再启动。',
    'Bind timed states to controls such as a resend button.|Configure initial rendering, tick interval and completion.|Repeated taps are disabled by default. A renderer can customize each tick.|Configure JobsCountdownBtnConfig using UIButton.byCountdown. Use byCountdownOnTapAuto or wait for the request to succeed before starting.',
  ),
  JobsCryptoKit: note(
    'data',
    '为本地数据提供带版本标识的认证加密封装。|按系统能力支持 AES 和 ChaChaPoly 等接口，解密会检查数据完整性。|随机数与密钥派生接口会校验输入，调用方接收明确错误。|将安全存储中取出的密钥交给 JobsAES，加密与解密均处理抛错路径。由宿主管理密钥生命周期，避免在源码或日志保留密钥。',
    'Wrap authenticated encryption in a versioned data format.|AES and ChaChaPoly options depend on system availability. Decryption checks integrity.|Randomness and derivation APIs report invalid parameters.|Pass keys from secure storage to JobsAES and handle errors in both directions. Keep key lifecycle in the host and keys out of source and logs.',
  ),
  JobsDebugPanel: note(
    'tools',
    '让开发包在应用内切换环境并执行调试动作。|环境模型校验地址，切换回调可更新网络层后续的相对路径请求。|独占页面可临时抑制悬浮入口，保留用户原先的隐藏状态。|保留 Debug 构建限制，在条件编译块内注册 JobsDebugEnvironment 与 JobsDebugAction。成对调用 byFloatingEntrySuppressed 隐藏和恢复入口。',
    'Switch environments and run utilities inside a debug build.|Validated environment URLs can redirect subsequent relative requests.|Temporarily suppress the floating button without changing the saved preference.|Keep the Debug restriction. Register JobsDebugEnvironment and JobsDebugAction in conditional code. Pair byFloatingEntrySuppressed calls on entry and exit.',
  ),
  JobsEmptyView: note(
    'ui',
    '为无内容或加载失败的列表提供重试视图。|支持从界面点击或辅助功能触发重试。|切换数据源时可替换回调，旧回调不会重复执行。|创建 JobsEmptyView，调用 byOnTapRetry 绑定本次刷新逻辑。数据恢复后由列表隐藏占位视图，复用时重绑当前请求。',
    'Show a retry view for an empty list or a failed load.|Retry through taps or accessibility activation.|Updating the callback replaces the previous handler.|Create JobsEmptyView and attach the current refresh operation with byOnTapRetry. Hide it after data arrives and rebind it on reuse.',
  ),
  JobsFuseAnimation: note(
    'ui',
    '把按压进度和下拉刷新动画做成可替换的视图。|按住时显示导火索进度，气泡配置可控制发射频率、漂移和距离。|同一动画协议可承接系统指示器、序列帧、GIF 与 Lottie。|按压交互配对调用 byFusePressStart 与 byFusePressStop。下拉场景将 JobsRefreshAnimatorProtocol 实例注入刷新器，由刷新器发送进度与状态。',
    'Plug interchangeable animations into long presses and pull-to-refresh.|Press effects show progress. Bubble settings tune emission, drift and distance.|The same contract covers system indicators, frame sequences, GIF and Lottie.|Pair byFusePressStart with byFusePressStop. For refresh, inject a JobsRefreshAnimatorProtocol view and let the refresher drive progress and state.',
  ),
  JobsGestureUnlock: note(
    'ui',
    '提供滑动确认与网格手势两种输入界面。|SlideToUnlockView 承接滑动动作，GestureUnlockView 记录经过的节点。|网格配置会修正无效尺寸，图案通过节点顺序表达。|用 GestureUnlockConfiguration 配置网格并实现 GestureUnlockViewDelegate。将采集结果交给宿主处理验证、错误提示和重试限制。',
    'Offer slide confirmation and pattern entry.|SlideToUnlockView tracks a slide. GestureUnlockView collects ordered nodes.|Grid settings normalize invalid dimensions and patterns retain node order.|Set up GestureUnlockConfiguration and implement GestureUnlockViewDelegate. The host handles verification, feedback and retry limits.',
  ),
  JobsGetWindow: note(
    'system',
    '按当前场景定位窗口、顶部页面与安全区。|兼容不同系统版本的 keyWindow 和方向读取。|可从显式导航根查找最上层控制器，也能按指定视图读取安全区。|优先从业务视图的 windowScene 获取 keyWindowCompat。场景尚未连接时延后展示，避免拿到另一窗口的方向或边距。',
    'Find the window, top controller and safe area in the active scene.|Bridge key-window and orientation APIs across iOS versions.|Traverse from an explicit root or read insets from the specified view.|Get keyWindowCompat from the presenting window scene. Defer presentation while disconnected to avoid borrowing orientation or insets from another scene.',
  ),
  JobsIconfont: note(
    'media',
    '把字体图标与图片资源映射成语义化名称。|标签支持字号和颜色，图片视图支持观察加载事件。|加载令牌可取消，图片缓存可按需清理。|通过 byJobsIconfont 给 UILabel 或 UIImageView 选择图标。滚动列表复用时取消旧任务，必要时调用 JobsIconfont.shared.clearImageCache()。',
    'Address icon fonts and images by semantic name.|Labels take a size and color. Image views report loading events.|Cancel loading tokens or clear cached images when needed.|Call byJobsIconfont on a UILabel or UIImageView. Cancel stale work on reuse and use JobsIconfont.shared.clearImageCache() when appropriate.',
  ),
  JobsImageRotation: note(
    'media',
    '让图片、图标或任意视图按指定方向旋转。|旋转过程中可改变方向和计时间隔，暂停状态保留。|停止可恢复原始变换，也提供只演示分针旋转的时钟视图。|创建并持有 JobsImageRotator，传入 targetView，再调用 start。页面隐藏时 pause，恢复时 resume，结束时选择 stop(reset:) 的复位策略。',
    'Rotate an image, icon or arbitrary view.|Change direction or tick interval without losing the paused state.|Restore the original transform on stop or display a clock with a moving minute hand.|Retain a JobsImageRotator for the targetView and call start. Pause and resume with visibility, then choose the reset behavior in stop(reset:).',
  ),
  JobsImageTools: note(
    'media',
    '统一协调图片来源、缓存刷新与视频缩略图。|按控件记录的加载器区分 Kingfisher 和 SDWebImage，清缓存后可按来源重载。|视频取帧支持取消，结果回到主线程。|使用 JobsImageSource 解析地址，保存 JobsImageLoader.videoThumbnail 返回的令牌。单元格复用时取消请求，回填前核对当前 URL。',
    'Coordinate image sources, cache refresh and video thumbnails.|Track whether each view uses Kingfisher or SDWebImage and reload from the recorded source.|Video frame extraction supports cancellation and completes on the main thread.|Parse addresses with JobsImageSource. Retain the JobsImageLoader.videoThumbnail token, cancel on reuse and check the URL before applying a result.',
  ),
  JobsInheritance: note(
    'app',
    '让页面和控件继承统一的导航与生命周期约定。|BaseVC 在页面出现时补齐导航标题和返回按钮，保留页面设置的背景色。|按导航栈深度恢复系统侧滑返回，保留系统导航演示的独立逻辑。|业务页面继承 BaseVC，调用父类生命周期方法，跳转时传入标题。需要特定导航样式时检查页面出现阶段的默认处理。',
    'Share navigation and lifecycle conventions across pages and controls.|BaseVC supplies missing titles and back controls while preserving page backgrounds.|The system back gesture follows stack depth and the native navigation demo retains its own behavior.|Subclass BaseVC, call superclass lifecycle methods and pass a title on navigation. Check appearance defaults when customizing the navigation bar.',
  ),
  JobsListCellContextMenu: note(
    'lists',
    '给表格与集合单元格添加系统长按菜单。|每行可以独立开关或返回自定义 UIMenu。|deleteAndPin 组合删除和置顶操作，置顶后切换为取消置顶。|在原生菜单代理中返回 jobsContextMenu(enabled:makeMenu:)。禁用长按又要避免松手误点时，给对应行配置 suppressLongPress(in:)。',
    'Add native context menus to table and collection cells.|Enable each row independently or build a custom UIMenu.|deleteAndPin combines deletion with pin or unpin actions.|Return jobsContextMenu(enabled:makeMenu:) from the menu delegate. Use suppressLongPress(in:) when releasing a held touch should never open the row.',
  ),
  JobsListCellSwipeActions: note(
    'lists',
    '为可复用单元格配置侧滑操作。|动作支持文本与图标，超出宽度后可以横向滚动。|删除按钮保留辅助功能名称，传空动作数组可以暂停侧滑。|调用 jobsInstallSwipeView，行内容放入 foreground，用 byActions 提供按钮。在 onOpen 关闭上一行，复用时调用 close(animated: false)。',
    'Add swipe actions to reusable list cells.|Action buttons accept titles and symbols, and overflow scrolls horizontally.|Delete retains its accessibility label. An empty list of actions disables swiping.|Install with jobsInstallSwipeView, place content in foreground and set byActions. Close the previous row in onOpen and call close(animated: false) on reuse.',
  ),
  JobsLocalNotification: note(
    'system',
    '把提醒模型提交给本地通知中心。|提交前检查标识和间隔，重复通知至少间隔 60 秒。|同标识替换已有请求，提交结果异步回到主队列。|先由宿主申请授权。给 JobsLocalNotificationModel 设置唯一标识、标题和触发间隔，调用 JobsMakeLocalNotification().triggerLocalNotification，前台展示由代理决定。',
    'Submit a reminder model to the local notification center.|Validate identifiers and time intervals. Repeating reminders need at least 60 seconds.|Reusing an ID replaces its request. Completion arrives on the main queue.|Request authorization in the host. Set an ID, title and interval on JobsLocalNotificationModel and call JobsMakeLocalNotification().triggerLocalNotification. Handle foreground display in the delegate.',
  ),
  JobsLuckyEnvelopeRain: note(
    'ui',
    '用可点击的下落动画实现红包雨。|配置生成间隔、尺寸与同时展示数量，限制异常输入造成的分配。|可以暂停、恢复或停止并清理屏幕中的红包。|用 RedPacketRainConfig 创建 RedPacketRainView，绑定 onPacketTap 后调用 start。页面消失时调用 stop(clear:)，奖品结果由业务系统确认。',
    'Animate a shower of tappable envelopes.|Configure spawn interval, size and concurrent count with bounds on invalid inputs.|Pause, resume, or stop and clear active envelopes.|Initialize RedPacketRainView from RedPacketRainConfig, bind onPacketTap and start. Call stop(clear:) on disappearance and let the host determine rewards.',
  ),
  JobsMarqueeView: note(
    'ui',
    '将多条公告或卡片排成可滚动的展示区域。|滚动方向、自动或手动模式与内容尺寸可以独立配置。|铺满模式可手动分页，空数据时不会启动自动计时。|设置 JobsMarqueeView 的 byDirection、byScrollMode 与 byItemSizeMode，再提供内容并 start。离屏时 pause 或 stop，重新可见时恢复。',
    'Scroll notices or cards through a shared viewport.|Configure direction, automatic or manual scrolling and item sizing separately.|Full-size items support manual paging. Empty data never starts a timer.|Set byDirection, byScrollMode and byItemSizeMode on JobsMarqueeView, supply content and start. Pause or stop when the view leaves the screen.',
  ),
  JobsMediaGrid: note(
    'media',
    '编辑照片、动图与视频组成的三列九宫格。|最多九项，删除后自动补位，末尾空位用于添加。|按稳定标识保留顺序，区分外部赋值与用户编辑。|给 JobsMediaGridView 注入 byPresenter、byEditing 与 byItems。用 height(for:) 按可用宽度确定高度，将用户修改写回宿主模型。',
    'Edit photos, animated images and videos in three columns.|Up to nine items compact after deletion, leaving an add tile at the end.|Stable IDs preserve order and distinguish user edits from external updates.|Configure JobsMediaGridView with byPresenter, byEditing and byItems. Size it with height(for:) and persist user edits in the host.',
  ),
  JobsMobileDB: note(
    'data',
    '在本地文件中离线写入并重开核对数据。|用迁移和命名语句定义数据结构，写入步骤绑定参数。|重复提交相同写入标识可以取回已有回执。|使用本地 Pod 提供的 JobsMobileDBKit。调用 JobsMobileDB.open(file:configuration:)，通过 call 提交写入，关闭后用同一配置重开并查询。无需重复链接静态库。',
    'Persist offline writes and verify data after reopening.|Define migrations and named statements with bound values.|Resubmitting the same write ID retrieves the recorded receipt.|Import JobsMobileDBKit from the local Pod. Use JobsMobileDB.open(file:configuration:), submit writes through call, then close and reopen to read. Avoid linking the library twice.',
  ),
  JobsNavBar: note(
    'ui',
    '在页面内布置带加载状态的自定义导航栏。|样式控制左右操作区、标题和底部分隔线。|支持显示加载标题，后续可从网页等外部来源更新。|将 JobsNavBar 放入安全区布局，先用 showLoadingTitle 设置初始标题，数据就绪后调用 jobsNavBarRefresh。页面跳转仍由导航控制器负责。',
    'Lay out an in-page navigation bar with a loading state.|Style left and right actions, the title and hairline.|Show a loading title and refresh it from a web page or another provider.|Constrain JobsNavBar to the safe area, set showLoadingTitle and call jobsNavBarRefresh when data arrives. Keep routing with the navigation controller.',
  ),
  JobsNetworking: note(
    'data',
    '组织请求、缓存、重试以及文件上传下载。|JobsDefaultAgent 准备参数、执行策略并解码结果，HTTPClient 负责传输。|可组合异步、批量和工作流调用，Debug 支持切换后续相对请求的环境。|用 JobsRequest 描述请求并交给 Agent。此宿主同时启用 Async 与 AF5，移植时按目标系统选择适配层。保留取消令牌，分别处理缓存事件与最终结果。',
    'Coordinate requests, caching, retries and file transfers.|JobsDefaultAgent prepares parameters, applies policies and decodes results. HTTPClient handles transport.|Compose asynchronous or batch work and switch subsequent relative requests in Debug.|Describe a JobsRequest and submit it to an agent. This host uses Async and AF5. Choose adapters for your target, retain cancellation tokens and distinguish cache events from final results.',
  ),
  JobsPhotoSourceSheet: note(
    'media',
    '从底部选择拍摄或打开相册。|拍摄项支持照片或视频提示，操作文字由宿主本地化。|点击遮罩、取消按钮或执行辅助功能退出均可收起。|在已入窗的控制器调用 JobsPhotoSourceSheet.present。面板关闭后在选择回调中处理授权、打开相机或相册并保存媒体。',
    'Offer camera and library choices in a bottom sheet.|Add a photo or video subtitle and localized action titles.|Dismiss via backdrop, cancel button or accessibility escape.|Call JobsPhotoSourceSheet.present from a visible controller. Once dismissed, handle permission, presentation and storage in the selection callbacks.',
  ),
  JobsProgressBar: note(
    'ui',
    '显示可拖动、带数值气泡的进度条。|填充方向和数字正倒序可以分别配置。|进度限制在 0 到 1，箭头气泡跟随进度头移动。|创建 JobsProgressBar，选择方向与拖动策略。外部状态通过 byProgress(_:animated:) 更新，用户拖动时再同步业务数值。',
    'Display draggable progress with a moving value bubble.|Choose fill direction separately from ascending or descending values.|Progress stays between 0 and 1 and the bubble follows the thumb.|Create JobsProgressBar, choose direction and drag behavior, and update with byProgress(_:animated:). Sync user scrubbing back to your model.',
  ),
  JobsRustOCR: note(
    'media',
    '通过本地桥接调用 Rust 文字识别核心。|支持图像或编码数据输入，解码时处理 EXIF 方向并限制尺寸。|后台识别可协作取消，公开接口可读取核心版本与样本。|先确认 Podspec 和 XCFramework 的 Info.plist 齐全，宿主据此决定是否声明该 Pod。导入后用 JobsRustOCR.coreVersion() 核对版本，再调用 recognize 并处理错误。',
    'Run text recognition through a local Rust bridge.|Pass images or encoded data. Decoding normalizes EXIF orientation and bounds dimensions.|Cancel work cooperatively and inspect the linked version and bundled sample.|Check the Podspec and XCFramework Info.plist before enabling this conditional Pod. Verify JobsRustOCR.coreVersion(), call recognize and handle errors.',
  ),
  JobsScale: note(
    'ui',
    '按设计稿与当前容器尺寸换算布局和字号。|宽高分别计算，字体支持连续比例和宽度分档。|可指定局部容器，避免把整块屏幕宽度用于分屏页面。|启动时用 JobsScale.setup 注册设计宽高，布局阶段传入实际容器。旋转或分屏变化后重新计算依赖尺寸的约束。',
    'Scale layouts and typography from design dimensions to the current container.|Width and height scale separately. Fonts support continuous or stepped scaling.|A supplied view keeps split-screen layouts independent of full-screen dimensions.|Register design dimensions with JobsScale.setup. Supply the actual container and recalculate affected constraints after rotation or resizing.',
  ),
  JobsScreenCapture: note(
    'system',
    '为指定视图截图，监听系统截屏并承载敏感内容。|截图器拒绝空尺寸，写入相册需添加权限。|观察器监听截屏完成，保护视图的实际效果依赖系统版本。|将内容放入 JobsScreenshotProtectionView.contentView。需要主动截图时在布局完成后调用 JobsScreenshotCapturer.capture，离开页面停止监听并在真机核验效果。',
    'Capture a view, observe screenshots and host sensitive content.|The capturer rejects empty bounds and requires permission to save to Photos.|The observer reports completed screenshots. Protection behavior varies by system version.|Place content in JobsScreenshotProtectionView.contentView. Call JobsScreenshotCapturer.capture after layout, stop observing on exit and verify behavior on hardware.',
  ),
  JobsSwiftAppTools: note(
    'app',
    '将启动分类、通用提示和列表注册组合为应用层工具。|区分首次安装、当天首次启动和普通启动。|标记操作会写入持久化状态，单纯查询和重置有不同用途。|在统一启动入口调用 LaunchChecker.markAndClassifyThisLaunch 并分发结果。页面复用该结果，避免重复标记改变判断。',
    'Combine launch classification, common prompts and list registration.|Distinguish first install, first launch today and regular launches.|Marking persists state. Queries and resets serve distinct purposes.|Call LaunchChecker.markAndClassifyThisLaunch once at startup and distribute the result to pages to avoid changing it through repeated writes.',
  ),
  JobsSwiftBaseDefines: note(
    'core',
    '共享界面语义色、字体工厂与主题标识。|JobsCor 按当前外观提供颜色，JobsFont 包装系统与等宽数字字体。|主题标识支持自定义值和旧偏好迁移，缺少资源时保留现有样式。|控件配置时选用 JobsCor 和 JobsFont。外观切换后重新生成已经解析为 CGColor 的图层颜色，并核对旧主题偏好。',
    'Share semantic colors, font factories and theme identifiers.|JobsCor resolves appearance colors. JobsFont provides system and monospaced-digit fonts.|Custom theme IDs support migration while missing resources preserve the current style.|Use JobsCor and JobsFont when configuring controls. Re-resolve layer CGColor values after an appearance change and check migrated preferences.',
  ),
  JobsSwiftBaseTools: note(
    'core',
    '封装容错解码、弱引用和页面常用行为。|SafeCodable 对字段类型偏差提供可控回退，拒绝越界窄化。|还提供导航防重、键盘观察和输入策略等独立工具。|希望容忍类型波动的字段可用 SafeCodable<T>，为异常输入配置默认值和报告出口。关键业务字段继续使用严格校验。',
    'Handle forgiving decoding, weak references and common page behavior.|SafeCodable provides controlled fallbacks for varying field types and rejects out-of-range conversions.|Separate helpers address duplicate navigation, keyboard observation and input rules.|Use SafeCodable<T> on tolerant fields and set defaults and error reporting. Keep critical fields strictly validated.',
  ),
  JobsSwiftBlock: note(
    'core',
    '共享强类型回调与保留原类型的对象工厂。|NSObject 子类可以用 jobsMake 创建并配置实例。|通过键替换、移除和调用回调，支持释放旧闭包时重新访问存储。|创建控件时使用 jobsMake，编解码器用 make。用 jobsBy 绑定具名回调，jobsCall 按约定签名取结果，移除不用的捕获。',
    'Share typed callbacks and factories that preserve concrete types.|Create and configure NSObject subclasses with jobsMake.|Keyed callbacks support replacement, removal and reentry during release.|Use jobsMake for controls and make for encoders or decoders. Register named closures with jobsBy, invoke via jobsCall and release obsolete captures.',
  ),
  JobsSwiftCalendar: note(
    'ui',
    '提供可切换月历与周历的日期选择视图。|支持主动翻页、选中和取消，同一天重复选择不会重复记录。|容器变化可触发布局失效及下一轮主线程刷新。|创建 JobsSwiftCalendar，配置选择模式，用 setCurrentPage 定位月份、selectDate 设置初始日期。容器改变后按需调用 jobsReloadDataSafely。',
    'Select dates in month and week layouts.|Page programmatically and select or clear dates without duplicating selections.|Bounds changes can invalidate layout and schedule a main-thread reload.|Create JobsSwiftCalendar, set selection behavior, navigate with setCurrentPage and initialize with selectDate. Use jobsReloadDataSafely after resizing if needed.',
  ),
  JobsSwiftComment: note(
    'lists',
    '将评论、嵌套回复和加载动作装配为讨论区。|模型包含消息标识、回复层级及设备和位置等展示信息。|可选择不同回复样式，展开更多回复或上下拉分页。|将接口数据转为 JobsSwiftCommentModel，用 JobsSwiftCommentConfig 绑定回复、刷新和加载回调，再交给 JobsSwiftCommentView 渲染。',
    'Compose discussions from comments, nested replies and loading actions.|Models capture message IDs, reply hierarchy and optional device and location labels.|Choose a thread style, expand replies and paginate in either direction.|Map server results into JobsSwiftCommentModel. Bind reply and paging callbacks through JobsSwiftCommentConfig and render with JobsSwiftCommentView.',
  ),
  JobsSwiftCountryCodeCtrl: note(
    'ui',
    '从随包资源选择国家或地区及电话区号。|按分组加载国家数据，非法分区安全返回空结果。|选择结果可供注册或手机登录表单回填。|展示 JobsSwiftCountryCodeCtrl，在返回时读取可选的 selectedCountry，再更新区号输入控件。打包时保留 Pod 的国家资源。',
    'Pick a country or region and its dialing code from bundled resources.|Records load in sections and invalid sections return empty results.|The selection can populate a registration or phone login form.|Present JobsSwiftCountryCodeCtrl, read the optional selectedCountry on return and update the dialing field. Keep the Pod resources in the target.',
  ),
  JobsSwiftDSL: note(
    'core',
    '让不同 Apple 框架的配置操作沿同一对象连续书写。|覆盖 UIKit、图层、网页、相册、传感器和第三方适配。|返回具体子类以继续配置，值类型返回更新后的副本。|导入 JobsSwiftDSL，从 UILabel.jobsMake 创建实例，再串联 byText、byNumberOfLines 与辅助功能配置。值类型链需要接收返回值。',
    'Configure objects across Apple frameworks in fluent Swift chains.|Extensions cover UIKit, layers, web views, photo pickers, motion and third-party adapters.|Reference chains retain the concrete subclass. Value types return an updated copy.|Import JobsSwiftDSL and follow UILabel.jobsMake with byText, byNumberOfLines and accessibility settings. Store the result for value types.',
  ),
  JobsSwiftDebugTools: note(
    'tools',
    '观察页面释放情况，帮助排查退出后的生命周期。|安装控制器释放观察，调试时可显示 deinit 提示。|临时抑制与持久化开关分离，退出独占页面可恢复原偏好。|在调试入口检查释放观察的安装逻辑。通过 VCDebugDeallocDebug.showsDeinitTips 控制偏好，临时页面成对设置 temporarilySuppressesDeinitTips。',
    'Observe view controller release during development.|The installed observer can show deinit notifications.|Temporary suppression is independent of the persistent preference.|Check observer installation at debug startup. Set VCDebugDeallocDebug.showsDeinitTips for the preference and balance temporarilySuppressesDeinitTips on temporary screens.',
  ),
  JobsSwiftDeviceGuard: note(
    'system',
    '汇总设备运行环境信号，向宿主返回风险报告。|按独立证据类别计数，同类信号不会重复抬高判断。|区分不可用与正常结果，组件不自行弹窗或退出应用。|用 JobsDeviceGuardConfiguration 设置检查项，再调用 JobsDeviceGuard.inspect 或 inspectAsync。宿主解释报告，并为不可用结果保留明确策略。',
    'Summarize runtime environment signals in a device report.|Independent evidence categories count once, even with repeated signals.|Unavailable checks remain distinct from clean results. The library leaves presentation to the host.|Choose checks in JobsDeviceGuardConfiguration and call JobsDeviceGuard.inspect or inspectAsync. Define a host policy for each result, including unavailable checks.',
  ),
  JobsSwiftExcel: note(
    'ui',
    '用双向滚动的表格视图展示多列结构化数据。|行模型保持空单元格与多语言文本的原始顺序。|可冻结从首列到指定列的区域，滚动时保持边界贴合。|创建 JobsSwiftExcelColumn 和 JobsSwiftExcelRow，调用 JobsSwiftExcelView.configure。freezeThroughColumn 使用从零开始的列号，传 nil 关闭冻结。',
    'Display structured rows in a two-axis spreadsheet view.|Rows preserve empty cells and multilingual text in order.|Freeze a leading range of columns while scrolling the other cells.|Build JobsSwiftExcelColumn and JobsSwiftExcelRow values and call JobsSwiftExcelView.configure. Set freezeThroughColumn to a zero-based index or nil to disable freezing.',
  ),
  JobsSwiftFoundation: note(
    'core',
    '补齐 Foundation 中常用的精度和类型转换操作。|Decimal 可指定保留位数和舍入规则，支持银行家舍入。|UserDefaults 的 UInt32 读取要求整数可精确表示，越界返回空值。|在金额处理前统一 Decimal.rounded(scale:mode:) 的舍入策略。读取计数偏好时处理 uint32(forKey:) 返回的可选值。',
    'Add precision and conversion helpers to Foundation.|Decimal supports configurable scale and rounding including half-to-even.|Reading UInt32 from UserDefaults returns nil for values outside its exact range.|Choose one Decimal.rounded(scale:mode:) policy for amounts and handle the optional result of uint32(forKey:) for saved counts.',
  ),
  JobsSwiftGraphicCaptcha: note(
    'ui',
    '绘制本地图形验证码并校验输入。|字符池可组合数字、大小写字母、简体和繁体汉字。|支持自定义长度、空白处理和大小写策略。|用 JobsSwiftGraphicCaptchaConfig 选择字符池，生成后交给视图绘制，以 JobsSwiftGraphicCaptchaGenerator.validate 校验。线上认证由服务端管理挑战与时效。',
    'Draw a local graphic captcha and validate input.|Combine digits, upper- and lowercase letters and simplified or traditional Chinese characters.|Configure length, whitespace handling and case sensitivity.|Choose an alphabet in JobsSwiftGraphicCaptchaConfig, render the challenge and validate via JobsSwiftGraphicCaptchaGenerator.validate. Manage production challenge expiry on the server.',
  ),
  JobsSwiftLinkageMenuView: note(
    'ui',
    '让分栏菜单选择与内容区保持联动。|菜单高度可按索引单设，也可使用数组与默认值回退。|窄屏可指定最小宽度，多行标题按动态字号增高。|先设置 JobsSwiftLinkageMenuViewConfig，再调用 reload 提供菜单数据。用 selectMenu 变更选中项，主题改变时调用 refreshAppearance。',
    'Keep a split menu and its content in sync.|Per-index heights override the array and default settings.|Set a minimum width on narrow screens and grow rows for multiline Dynamic Type.|Configure JobsSwiftLinkageMenuViewConfig, provide items with reload, select a section with selectMenu and update theme colors with refreshAppearance.',
  ),
  JobsSwiftMarkdown: note(
    'ui',
    '在应用内阅读带目录和锚点的 Markdown 文档。|从资源目录加载文档，支持标题跳转及字体缩放。|离线模式通过内容规则和资源清理限制远程请求。|读取 JobsMarkdownCatalog.bundled()，先检查文档列表，再把选中项交给 JobsMarkdownView.load。对离线内容关闭 allowsRemoteContent。',
    'Read Markdown in-app with a table of contents and anchors.|Load bundled documents, jump to headings and adjust text scale.|Offline mode restricts remote loads with content rules and sanitization.|Check the list returned by JobsMarkdownCatalog.bundled() and pass the chosen document to JobsMarkdownView.load. Disable allowsRemoteContent for offline use.',
  ),
  JobsSwiftNumberStepper: note(
    'ui',
    '组合减号、整数输入和加号，统一处理数值边界。|支持可选上下限，反向边界会校正，非法步长回退为 1。|点击和直接输入共用 valueChanged 事件。|用 configure 或 setBounds 配置 JobsSwiftNumberStepper。监听 valueChanged 读取 value，移除上下限后可继续使用原控件。',
    'Combine integer entry and step buttons with shared bounds.|Optional bounds are normalized and invalid steps default to 1.|Button presses and direct edits send the same valueChanged event.|Set up JobsSwiftNumberStepper with configure or setBounds. Listen to valueChanged, read value and remove bounds if the same control should accept unrestricted values.',
  ),
  JobsSwiftOpen: note(
    'app',
    '为应用内网页和系统浏览器提供统一打开入口。|配置链接、打开方式、标题与动画。|展示完成与网页加载完成是两个独立回调，可以分别处理失败。|给 JobsOpenConfiguration 设置 byURL 和 byMode，交给 JobsOpen.shared.open。需要判断页面内容是否就绪时订阅 byPageLoadCompletion。',
    'Open links in an embedded browser or the system browser.|Set the URL, destination, title and animation.|Separate presentation completion from the eventual web load result.|Configure JobsOpenConfiguration with byURL and byMode and pass it to JobsOpen.shared.open. Use byPageLoadCompletion to observe actual page readiness.',
  ),
  JobsSwiftPatch: note(
    'tools',
    '在本地演示可撤销的方法返回值替换。|模型记录标识、目标类、选择子和本地载荷，仅覆盖支持的运行时签名。|管理器保留原实现，检查替换后失效的回滚标识。|仅在受控 Demo 中为自己的对象创建 JobsSwiftPatchModel，交给 JobsSwiftPatchMgr 安装。页面退出时按标识 rollbackPatch，核对原始行为恢复。',
    'Demonstrate reversible local changes to a method return value.|A model records the ID, target, selector and local payload for supported runtime signatures.|The manager retains the original implementation and rejects stale rollback IDs.|Use JobsSwiftPatchModel on your own demo object and install via JobsSwiftPatchMgr. Call rollbackPatch on exit and verify that the original behavior returns.',
  ),
  JobsSwiftRefresher: note(
    'lists',
    '给滚动视图安装纵向或横向刷新与加载。|刷新状态与动画槽分离，页面可以对调水平两端的职责。|支持在刷新中替换动画插件，现有任务可以继续执行。|用 byRefreshHeader 设置动画、容器与触发距离，回调里发起加载并在完成或失败时结束刷新。按需启用 Lottie 和 SDWebImage 子规格。',
    'Attach vertical or horizontal refresh and pagination to a scroll view.|Separate refresh state from animation slots and swap horizontal edge roles.|Replace the animation during an active refresh without restarting the task.|Set an animator, container and threshold via byRefreshHeader. Finish the refresh on success or failure. Add Lottie and SDWebImage subspecs when needed.',
  ),
  JobsSwiftSearcher: note(
    'lists',
    '在同一个搜索视图中组织输入、历史与结果。|支持推荐词、空态和自定义结果区，也可只保留输入栏。|搜索历史可按账号隔离，持久化策略由配置决定。|用 JobsSwiftSearcherConfig 注册输入、提交和取消事件，为不同用户设置历史范围。将结果视图交给 JobsSwiftSearcherView 并同步 byResultCount。',
    'Manage query entry, history and results in one search view.|Offer suggestions, empty states and a custom results area or just the input bar.|Scope history per account and choose its persistence policy.|Set input, submit and cancel handlers in JobsSwiftSearcherConfig. Scope history per account, attach results to JobsSwiftSearcherView and update byResultCount.',
  ),
  JobsSwiftSplash: note(
    'app',
    '用图片、动图或视频呈现可跳过的开屏页。|本地素材可以直接展示，远程视频缓存就绪前先用本地兜底。|下次启动偏好可以持久化，倒计时与主动跳过共用退出行为。|选择 JobsSplashConfiguration 的内容类型和倒计时，用 JobsSplashPresenter.show 覆盖宿主页面。退出回调只执行一次后续导航。',
    'Present a skippable image, GIF or video at launch.|Local assets display immediately and cover remote video until its cache is ready.|Store next-launch preferences and share one exit path for skip and timeout.|Choose content and countdown in JobsSplashConfiguration. Present over the host using JobsSplashPresenter.show and route once after dismissal.',
  ),
  JobsSwiftStandardLibrary: note(
    'core',
    '扩展数组构造、可选值处理与时长显示。|Array.build 返回独立结果，后续修改构造器不会改变已交付的数组。|时长格式处理负值和小时边界，可选值回退保留已有值。|需要条件组装列表时在 Array.build 闭包中连续调用 addBy。构造完成后传递结果数组，避免跨线程共享可变构造器。',
    'Extend array construction, optional values and duration display.|Array.build returns a snapshot that later builder mutations cannot alter.|Formatting handles negative durations and hour boundaries. Fallbacks preserve present values.|Chain addBy inside Array.build for conditional lists. Pass the completed array onward and avoid sharing mutable builders across threads.',
  ),
  JobsSwiftTaskCenter: note(
    'time',
    '将一次性和重复任务拆成执行计划、动作与等待。|JobsPeriod 支持时间运算，计划可以独立迭代并设置重复边界。|异步子任务随父任务取消。waitAny 返回首个终态，其余任务仍独立运行。|用 JobsPlan.after 或 every 定义触发时间，通过 do 或 doAsync 绑定动作。保存任务句柄，在业务停止时取消并让异步动作检查取消状态。',
    'Separate execution plans, work and waiting for one-off or repeating tasks.|JobsPeriod supports arithmetic and plans have independent iterators with repeat limits.|Cancellation propagates to async children. waitAny returns the first terminal state and leaves other tasks running.|Choose JobsPlan.after or every, attach do or doAsync and retain the handle. Cancel it on teardown and honor cancellation in asynchronous work.',
  ),
  JobsSwiftTimer: note(
    'time',
    '用相同生命周期管理四种计时内核。|可按任务选择 GCD、RunLoop 或显示刷新等驱动，统一处理线程归属。|配置会修正非法间隔和容差，支持暂停、恢复与单次触发。|用 JobsSwiftTimerConfig 设置 interval 和 tolerance，构造 JobsTimer 并调用 start。页面退出时 stop，回调中避免强持有页面。',
    'Use one lifecycle across four timer engines.|Choose a GCD, run loop or display-driven engine with thread-aware lifecycle handling.|Invalid intervals and tolerances are normalized. Pause, resume or fire once.|Set interval and tolerance on JobsSwiftTimerConfig, create JobsTimer and start it. Stop on exit and avoid retaining the page in the callback.',
  ),
  JobsSwiftTimerMgr: note(
    'time',
    '按业务标识集中管理多个计时器。|同名注册可保留旧项、替换或报错，旧句柄不会清除新注册。|应用失活后可暂停恢复、取消或保持原状。|同时导入 JobsSwiftTimer。通过 JobsSwiftTimerMgr.shared.create 提交唯一标识、配置和冲突策略，在业务结束时解除对应注册。',
    'Manage timers by business identifier.|Keep, replace or reject duplicate registrations. Stale handles cannot clear replacements.|Pause and resume, cancel or ignore application inactivity.|Import JobsSwiftTimer too. Pass an ID, configuration and conflict policy to JobsSwiftTimerMgr.shared.create. Remove that registration when its owner finishes.',
  ),
  JobsSwiftTools: note(
    'app',
    '把权限、媒体选择、错误记录和跨引擎服务放在应用集成层。|Flutter 桥接与 Unity 生命周期分别封装，实际能力取决于宿主引擎产物。|模型默认值工具可区分缺失字段和错误类型。|按需配置媒体权限。启用 Flutter 后把已有引擎传给 FlutterBridge.setup(engine:)，未集成引擎的目标保留原生入口。',
    'Collect permissions, media selection, diagnostics and engine services at the app layer.|Flutter bridging and Unity lifecycle handling depend on the host engine artifacts.|Model defaults distinguish missing fields from type errors.|Set the required media permissions. For Flutter-enabled builds, pass the running engine to FlutterBridge.setup(engine:). Retain native entry points for targets without the engine.',
  ),
  JobsSwiftUILabelScrolling: note(
    'ui',
    '在原生 UILabel 中处理固定宽度的长标题。|提供缩小字号、单行截断、多行截断与滚动四种策略。|溢出文字可连续或往返滚动，速度和等待时间会校正无效值。|直接调用 label.byTextDisplayMode，滚动模式传入 JobsLabelScrollConfiguration。单元格复用时重设内容与展示模式。',
    'Fit long text into an existing UILabel.|Choose font shrinking, single-line truncation, multiline truncation or scrolling.|Overflow can loop or bounce with normalized speed and delay settings.|Call label.byTextDisplayMode directly and pass JobsLabelScrollConfiguration for scrolling. Reset both text and mode during cell reuse.',
  ),
  JobsSwiftWebSocket: note(
    'data',
    '管理基于 URLSession 的 WebSocket 长连接。|循环收取消息，状态和发送完成回到主线程。|默认每 30 秒发心跳，等待 pong 10 秒，断线后最多重连五次。|持有 JobsSwiftWebSocketClient，设置 onStateChange 和消息处理后 connect。宿主负责鉴权和业务协议，主动退出时 disconnect 取消心跳与重连。',
    'Manage a URLSession-backed WebSocket connection.|Receive continuously and deliver state and send completion on the main thread.|Defaults use a 30-second heartbeat, 10-second pong timeout and up to five reconnects.|Retain JobsSwiftWebSocketClient and set state and message handlers before connect. Keep authentication and framing in the host. Call disconnect to stop heartbeats and retries.',
  ),
  JobsSwiftWorker: note(
    'time',
    '观察数值变化并组合轻量的响应式任务。|ever 和 once 观察变化，debounce 与 interval 调节触发频率。|map、filter 和 combineLatest 组合数据，可绑定标签和输入框。|创建 JobsObservable，通过 accept 更新值。将订阅交给 JobsWorkerBag 管理，或在页面离开时对单个 Worker 调用 dispose。',
    'Observe value changes and compose lightweight reactive work.|Watch with ever or once and regulate activity using debounce or interval.|Transform and combine data with map, filter and combineLatest, then bind to labels or fields.|Create a JobsObservable and push values through accept. Use JobsWorkerBag to manage subscriptions or dispose individual workers on exit.',
  ),
  JobsTextTools: note(
    'core',
    '以值语义拼接普通文本与富文本。|为文本添加属性会生成独立结果，原始内容可继续复用。|混合拼接保留原有属性区间，附件仍可能持有可变对象。|用 JobsText 包装文案，通过 applying 设置属性，再组合用于展示的片段。含可变附件的对象留在其所属执行环境。',
    'Compose plain and attributed strings with value semantics.|Applying attributes creates a separate result and keeps the source reusable.|Mixed concatenation preserves attribute ranges, while attachments can still be mutable.|Wrap strings in JobsText, add styles with applying and combine the pieces. Keep mutable attachments on their owning execution context.',
  ),
  JobsToast: note(
    'ui',
    '在当前窗口展示短时提示。|可配置停留时长、边距、偏移与外观。|窗口记录当前提示。iOS 26 以上没有可用场景时安全跳过并完成回调。|使用 JobsToast.Config 调整样式，在窗口连接后展示。由点击或完成回调处理后续动作，避免多次提示重复触发同一操作。',
    'Show short messages in the current window.|Configure duration, margins, offset and appearance.|Each window tracks its active toast. On iOS 26 and later an unavailable scene skips display and completes.|Adjust JobsToast.Config and present after window attachment. Handle taps or completion without triggering the same follow-up twice.',
  ),
  JobsViewPush: note(
    'ui',
    '让内容从指定方向推入容器，或作为侧滑抽屉展示。|视图级转场支持四个方向、遮罩与沿原路拖回。|控制器抽屉支持主内容跟随、边缘手势和交互阈值。|单个面板用 JobsViewPushPresentation。整页抽屉用 JobsSideDrawerVC，通过 shouldBeginOpeningGesture 协调当前页面与系统返回手势。',
    'Slide views into a container or present a side drawer.|View transitions support four directions, a backdrop and reverse dragging.|Controller drawers support moving content, edge gestures and interaction thresholds.|Use JobsViewPushPresentation for one panel or JobsSideDrawerVC for a full page. Coordinate edge gestures with system navigation via shouldBeginOpeningGesture.',
  ),
  JobsVoicePlayback: note(
    'media',
    '播放本地语音文件，同步顶部控制条与消息波形。|支持暂停、关闭以及 1、2、3、5 倍速切换。|按真实振幅绘制波形，拖动中预览，松手定位并保留暂停状态。|准备本地文件后调用 play(_:id:from:)，以 byOnChange 更新 JobsVoicePlaybackBar。将波形 onSeek 接到 seek(to:)，开始录音前先结束播放。',
    'Play local voice files with synchronized controls and message waveforms.|Pause, close or cycle through 1×, 2×, 3× and 5× speeds.|File amplitudes shape the waveform. Scrubbing previews and seeks while retaining pause state.|Call play(_:id:from:) with a local file. Update JobsVoicePlaybackBar via byOnChange, wire onSeek to seek(to:) and stop playback before recording.',
  ),
  JobsWalletCard: note(
    'lists',
    '用可展开的卡片堆叠展示钱包列表。|默认只拉开当前卡片与下一张的间距，也可统一展开或收起。|替换数据或切换展开模式会重置状态，可保留添加入口。|给 JobsWalletCardView 调用 byCards 与 byExpansionMode。宿主处理选择、添加和空态重载，展示前先对敏感卡号脱敏。',
    'Display an expandable wallet card stack.|Expand one gap by default or toggle the entire stack.|Replacing data or switching modes resets expansion and can preserve an add action.|Bind JobsWalletCardView using byCards and byExpansionMode. Handle selection, addition and empty-state reload in the host. Mask sensitive card numbers before display.',
  ),
  Jobsl10n: note(
    'app',
    '在运行时切换应用语言并刷新界面文案。|语言代码保留支持的地区和文字系统，缺失资源逐级回退。|恢复跟随系统会清除之前的资源覆盖。|将翻译键放入语言资源，通过字符串的 tr 读取。用 LanguageManager 管理当前语言，切换时更新已有控件，调用 followSystemLanguage() 恢复系统偏好。',
    'Switch languages at runtime and refresh interface text.|Language codes preserve supported scripts and regions. Missing resources fall back in stages.|Following system settings again clears the resource override.|Store keys in localization resources and read through the string tr extension. Use LanguageManager to update existing controls and call followSystemLanguage() to follow the system again.',
  ),
  JobsSwiftMetalKit: note(
    'core',
    '为 Metal 描述符提供可复用的配置预设。|视频采样预设设置线性过滤和边界策略，限制各向异性参数。|深度描述符支持连续配置，描述符测试无需创建 GPU 设备。|目录名是 MetalKit@Pods，导入名为 JobsSwiftMetalKit。配合系统 Metal 调用 MTLSamplerDescriptor.videoLinearClamp(aniso:)，再由设备创建采样状态。',
    'Reuse configuration presets for Metal descriptors.|A video preset sets linear filtering and edge behavior and limits anisotropy.|Depth descriptors support chaining. Descriptor tests can run without a GPU device.|The folder is MetalKit@Pods but the module is JobsSwiftMetalKit. Import Metal, call MTLSamplerDescriptor.videoLinearClamp(aniso:) and create the sampler state on a device.',
  ),
  Texture: note(
    'manual',
    '手工托管的 Texture 节点框架，用于异步布局和绘制。|ASDisplayNode 组织界面节点，测量和渲染可以移出主线程。|本工程采用 Core 子规格，报告中的可选依赖未必进入当前构建。|保留 ManualBySwiftPods 下的本地 Texture/Core 声明，Swift 导入 AsyncDisplayKit。提前创建节点，在布局回调中描述节点关系。',
    'A vendored node framework for asynchronous layout and drawing.|ASDisplayNode organizes the hierarchy and supports off-main measurement and rendering.|The host selects Core. Optional dependencies in the report may be absent from this build.|Keep the local Texture/Core declaration under ManualBySwiftPods and import AsyncDisplayKit. Create nodes ahead of time and describe their relationships in the layout callback.',
  ),
  TextureSwiftSupport: note(
    'manual',
    '手工托管的 Texture Swift 布局扩展。|用声明式布局组合节点、内边距、背景和覆盖层。|布局回调可能反复执行，复用已有节点能避免重复创建内容。|与本地 Texture/Core 一起接入。导入 TextureSwiftSupport，在 layoutSpecThatFits 内用已有节点构造布局，节点生命周期交给所属容器。',
    'A vendored Swift layout layer for Texture.|Describe nodes, padding, backgrounds and overlays declaratively.|Layout callbacks can run many times, so reuse existing nodes.|Include the local Texture/Core Pod as well. Import TextureSwiftSupport and compose existing nodes in layoutSpecThatFits, leaving ownership to the containing node.',
  ),
}
