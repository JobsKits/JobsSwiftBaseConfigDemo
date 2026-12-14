//
//  UIScrollView+JobsSwiftRefresher.swift
//  JobsSwiftRefresher
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import ObjectiveC
#if os(iOS) || os(tvOS)
import AudioToolbox
import AVFoundation
#endif
import JobsSwiftBlock     // 闭包类型封装
import JobsFuseAnimation  // 融合动画组件

@MainActor
private struct JobsAssocKeys {

    static var proxy: UInt8 = 0
}

@MainActor
extension UIScrollView {

    var mrk_proxy: JobsProxy {
        if let p = objc_getAssociatedObject(self,
                                            &JobsAssocKeys.proxy) as? JobsProxy {
            return p
        }
        let p = JobsProxy(scrollView: self)
        objc_setAssociatedObject(self,
                                 &JobsAssocKeys.proxy,
                                 p,
                                 .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        return p
    }
}

@MainActor
extension UIScrollView {

    // MARK: - Info visibility (group)
    /// 头部信息：竖向 Header + 横向 Left
    @discardableResult
    public func showRefreshHeaderInfo(_ show: Bool) -> Self {
        mrk_proxy.showsHeaderInfo = show
        mrk_proxy.header?.showsInfo = show
        mrk_proxy.left?.showsInfo = show
        return self
    }
    /// 尾部信息：竖向 Footer + 横向 Right
    @discardableResult
    public func showRefreshFooterInfo(_ show: Bool) -> Self {
        mrk_proxy.showsFooterInfo = show
        mrk_proxy.footer?.showsInfo = show
        mrk_proxy.right?.showsInfo = show
        return self
    }
    /// 横向语义模式：默认右拉刷新、左拉加载；可切换为右拉加载、左拉刷新。
    @discardableResult
    public func setHorizontalRefreshMode(_ mode: JobsRefreshHorizontalMode) -> Self {
        mrk_proxy.horizontalMode = mode
        (mrk_proxy.left?.view as? JobsRefreshRoleConfigurable)?.refreshRole = mode.role(for: .left)
        (mrk_proxy.right?.view as? JobsRefreshRoleConfigurable)?.refreshRole = mode.role(for: .right)
        return self
    }
    // MARK: - Lottie per-slot (instance override > global)
    @discardableResult
    public func setHeaderLottie(_ pref: JobsLottiePreference) -> Self {
        mrk_proxy.headerLottiePref = pref
        (mrk_proxy.header?.view as? JobsLottieConfigurable)?.lottiePreference = pref
        return self
    }

    @discardableResult
    public func setFooterLottie(_ pref: JobsLottiePreference) -> Self {
        mrk_proxy.footerLottiePref = pref
        (mrk_proxy.footer?.view as? JobsLottieConfigurable)?.lottiePreference = pref
        return self
    }

    @discardableResult
    public func setLeftLottie(_ pref: JobsLottiePreference) -> Self {
        mrk_proxy.leftLottiePref = pref
        (mrk_proxy.left?.view as? JobsLottieConfigurable)?.lottiePreference = pref
        return self
    }

    @discardableResult
    public func setRightLottie(_ pref: JobsLottiePreference) -> Self {
        mrk_proxy.rightLottiePref = pref
        (mrk_proxy.right?.view as? JobsLottieConfigurable)?.lottiePreference = pref
        return self
    }
    // MARK: - Image / GIF / frame / network image per-slot
    @discardableResult
    public func setHeaderImage(_ pref: JobsRefreshImagePreference) -> Self {
        mrk_proxy.headerImagePref = pref
        (mrk_proxy.header?.view as? JobsRefreshImageConfigurable)?.imagePreference = pref
        return self
    }

    @discardableResult
    public func setFooterImage(_ pref: JobsRefreshImagePreference) -> Self {
        mrk_proxy.footerImagePref = pref
        (mrk_proxy.footer?.view as? JobsRefreshImageConfigurable)?.imagePreference = pref
        return self
    }

    @discardableResult
    public func setLeftImage(_ pref: JobsRefreshImagePreference) -> Self {
        mrk_proxy.leftImagePref = pref
        (mrk_proxy.left?.view as? JobsRefreshImageConfigurable)?.imagePreference = pref
        return self
    }

    @discardableResult
    public func setRightImage(_ pref: JobsRefreshImagePreference) -> Self {
        mrk_proxy.rightImagePref = pref
        (mrk_proxy.right?.view as? JobsRefreshImageConfigurable)?.imagePreference = pref
        return self
    }
    // MARK: - Human interaction feedback (haptic + sound)
    /// ScrollView 级反馈配置，Header / Footer / Left / Right 默认继承这里。
    @discardableResult
    public func setRefreshFeedback(_ feedback: JobsRefreshFeedback) -> Self {
        mrk_proxy.refreshFeedback = feedback
        return self
    }
    /// Header 独立反馈；传 nil 恢复继承 ScrollView 级配置。
    @discardableResult
    public func setHeaderRefreshFeedback(_ feedback: JobsRefreshFeedback?) -> Self {
        mrk_proxy.headerRefreshFeedback = feedback
        return self
    }
    /// Footer 独立反馈；传 nil 恢复继承 ScrollView 级配置。
    @discardableResult
    public func setFooterRefreshFeedback(_ feedback: JobsRefreshFeedback?) -> Self {
        mrk_proxy.footerRefreshFeedback = feedback
        return self
    }
    /// Left 独立反馈；传 nil 恢复继承 ScrollView 级配置。
    @discardableResult
    public func setLeftRefreshFeedback(_ feedback: JobsRefreshFeedback?) -> Self {
        mrk_proxy.leftRefreshFeedback = feedback
        return self
    }
    /// Right 独立反馈；传 nil 恢复继承 ScrollView 级配置。
    @discardableResult
    public func setRightRefreshFeedback(_ feedback: JobsRefreshFeedback?) -> Self {
        mrk_proxy.rightRefreshFeedback = feedback
        return self
    }
    /// Enable/disable haptic feedback when user triggers refresh/loading by reaching threshold.
    @discardableResult
    public func enableRefreshHaptics(_ enable: Bool) -> Self {
        mrk_proxy.refreshFeedback = JobsRefreshFeedback(enablesHaptics: enable,
                                                        soundFileName: mrk_proxy.refreshFeedback.soundFileName)
        return self
    }
    /// Configure a sound file to play when user triggers refresh/loading by reaching threshold.
    /// - Parameter fileName: Supports full name (e.g. "Sound.wav") or base name (e.g. "Sound").
    /// Passing nil or empty string disables sound.
    @discardableResult
    public func setRefreshSound(_ fileName: String?) -> Self {
        mrk_proxy.refreshFeedback = JobsRefreshFeedback(enablesHaptics: mrk_proxy.refreshFeedback.enablesHaptics,
                                                        soundFileName: fileName)
        return self
    }
    // MARK: - Config header/footer/side
    @discardableResult
    public func byRefreshHeader(component: (UIView & JobsAnimatable)? = nil,
                                container: AnyObject? = nil,
                                trigger: CGFloat = 60,
                                action: @escaping jobsByVoidBlock) -> Self {
        let c = component ?? JobsDefaultHeader()
        if let v = c as? JobsLottieConfigurable {
            v.lottiePreference = mrk_proxy.headerLottiePref
        }
        if let v = c as? JobsRefreshImageConfigurable {
            v.imagePreference = mrk_proxy.headerImagePref
        }
        let slot = JobsSlot(position: .header,
                            role: .refresh,
                            view: c,
                            trigger: trigger,
                            container: container,
                            action: action)
        slot.showsInfo = mrk_proxy.showsHeaderInfo
        mrk_proxy.header?.detach()
        mrk_proxy.header = slot
        slot.attach(to: self)
        return self
    }

    /// 使用 JobsFuseAnimation 插件创建 Header；刷新状态机仍由 JobsSwiftRefresher 持有。
    @discardableResult
    public func byRefreshHeader(animator: JobsRefreshAnimatorProtocol,
                                container: AnyObject? = nil,
                                height: CGFloat = 60,
                                trigger: CGFloat = 60,
                                action: @escaping jobsByVoidBlock) -> Self {
        byRefreshHeader(component: JobsRefreshAnimatorContainerView(animator: animator,
                                                                    heightOrWidth: height),
                        container: container,
                        trigger: trigger,
                        action: action)
    }

    @discardableResult
    public func switchRefreshHeader(to state: JobsSwitch) -> Self {
        guard let slot = mrk_proxy.header, let sv = mrk_proxy.scrollView else {
            return self
        }
        switch state {
        /// 处理 .refreshing 分支
        case .refreshing:
            slot.beginRefreshing(on: sv)
        /// 处理 .normal 分支
        case .normal:
            slot.reset(on: sv)
        /// 处理 .failed 分支
        case .failed:
            slot.fail(on: sv)
        /// 处理 .disabled 分支
        case .disabled:
            slot.disable(on: sv)
        /// 处理 .removed 分支
        case .removed:
            slot.detach()
            mrk_proxy.header = nil
        /// 处理 .noMoreData 分支
        case .noMoreData:
            break
        }
        return self
    }

    @discardableResult
    public func byRefreshFooter(component: (UIView & JobsAnimatable)? = nil,
                                container: AnyObject? = nil,
                                trigger: CGFloat = 60,
                                action: @escaping jobsByVoidBlock) -> Self {
        let c = component ?? JobsDefaultFooter()
        if let v = c as? JobsLottieConfigurable {
            v.lottiePreference = mrk_proxy.footerLottiePref
        }
        if let v = c as? JobsRefreshImageConfigurable {
            v.imagePreference = mrk_proxy.footerImagePref
        }
        let slot = JobsSlot(position: .footer,
                            role: .loadMore,
                            view: c,
                            trigger: trigger,
                            container: container,
                            action: action)
        slot.showsInfo = mrk_proxy.showsFooterInfo
        mrk_proxy.footer?.detach()
        mrk_proxy.footer = slot
        slot.attach(to: self)
        return self
    }

    /// 使用 JobsFuseAnimation 插件创建 Footer。
    @discardableResult
    public func byRefreshFooter(animator: JobsRefreshAnimatorProtocol,
                                container: AnyObject? = nil,
                                height: CGFloat = 60,
                                trigger: CGFloat = 60,
                                action: @escaping jobsByVoidBlock) -> Self {
        byRefreshFooter(component: JobsRefreshAnimatorContainerView(animator: animator,
                                                                    heightOrWidth: height),
                        container: container,
                        trigger: trigger,
                        action: action)
    }

    @discardableResult
    public func switchRefreshFooter(to state: JobsSwitch) -> Self {
        guard let slot = mrk_proxy.footer, let sv = mrk_proxy.scrollView else {
            return self
        }
        switch state {
        /// 处理 .refreshing 分支
        case .refreshing:
            slot.beginRefreshing(on: sv,
                                 isFooter: true)
        /// 处理 .normal 分支
        case .normal:
            slot.reset(on: sv)
        /// 处理 .failed 分支
        case .failed:
            slot.fail(on: sv)
        /// 处理 .disabled 分支
        case .disabled:
            slot.disable(on: sv)
        /// 处理 .removed 分支
        case .removed:
            slot.detach()
            mrk_proxy.footer = nil
        /// 处理 .noMoreData 分支
        case .noMoreData:
            slot.noticeNoMoreData(on: sv)
        }
        return self
    }

    @discardableResult
    public func bySideRefresh(with component: (UIView & JobsAnimatable),
                              container: AnyObject? = nil,
                              at position: JobsPosition,
                              trigger: CGFloat = 60,
                              action: @escaping jobsByVoidBlock) -> Self {
        precondition(position == .left || position == .right,
                     "SideRefresh 仅支持 .left / .right")
        // apply per-slot pref
        if let v = component as? JobsLottieConfigurable {
            v.lottiePreference = (position == .left) ? mrk_proxy.leftLottiePref : mrk_proxy.rightLottiePref
        }
        if let v = component as? JobsRefreshImageConfigurable {
            v.imagePreference = (position == .left) ? mrk_proxy.leftImagePref : mrk_proxy.rightImagePref
        }
        let role = mrk_proxy.role(for: position)
        if let v = component as? JobsRefreshRoleConfigurable {
            v.refreshRole = role
        }
        let slot = JobsSlot(position: position,
                            role: role,
                            view: component,
                            trigger: trigger,
                            container: container,
                            action: action)
        slot.showsInfo = (position == .left) ? mrk_proxy.showsHeaderInfo : mrk_proxy.showsFooterInfo
        if position == .left {
            mrk_proxy.left?.detach()
            mrk_proxy.left = slot
        } else {
            mrk_proxy.right?.detach()
            mrk_proxy.right = slot
        }
        slot.attach(to: self)
        return self
    }

    /// 使用 JobsFuseAnimation 插件创建横向刷新槽位。
    @discardableResult
    public func bySideRefresh(with animator: JobsRefreshAnimatorProtocol,
                              container: AnyObject? = nil,
                              at position: JobsPosition,
                              width: CGFloat = 60,
                              trigger: CGFloat = 60,
                              action: @escaping jobsByVoidBlock) -> Self {
        bySideRefresh(with: JobsRefreshAnimatorContainerView(animator: animator,
                                                             heightOrWidth: width),
                      container: container,
                      at: position,
                      trigger: trigger,
                      action: action)
    }

    /// 已挂载后原位替换动画，不重建或打断 JobsSwiftRefresher 状态机。
    @discardableResult
    public func byReplaceRefreshAnimator(_ animator: JobsRefreshAnimatorProtocol,
                                         at position: JobsPosition) -> Self {
        let slot: JobsSlot?
        switch position {
        /// 替换顶部刷新槽位
        case .header:
            slot = mrk_proxy.header
        /// 替换底部加载槽位
        case .footer:
            slot = mrk_proxy.footer
        /// 替换左侧刷新槽位
        case .left:
            slot = mrk_proxy.left
        /// 替换右侧加载槽位
        case .right:
            slot = mrk_proxy.right
        }
        guard let slot,
              let scrollView = mrk_proxy.scrollView else {
            return self
        }
        slot.replaceAnimator(animator,
                             on: scrollView)
        return self
    }

    @discardableResult
    public func switchSideRefresh(_ position: JobsPosition,
                                  to state: JobsSwitch) -> Self {
        guard (position == .left || position == .right),
              let sv = mrk_proxy.scrollView else {
            return self
        }
        let slot = (position == .left) ? mrk_proxy.left : mrk_proxy.right
        guard let s = slot else {
            return self
        }
        switch state {
        /// 处理 .refreshing 分支
        case .refreshing:
            s.beginRefreshing(on: sv)
        /// 处理 .normal 分支
        case .normal:
            s.reset(on: sv)
        /// 处理 .failed 分支
        case .failed:
            s.fail(on: sv)
        /// 处理 .disabled 分支
        case .disabled:
            s.disable(on: sv)
        /// 处理 .removed 分支
        case .removed:
            s.detach()
            if position == .left {
                mrk_proxy.left = nil
            } else {
                mrk_proxy.right = nil
            }
        /// 处理 .noMoreData 分支
        case .noMoreData:
            s.noticeNoMoreData(on: sv)
        }
        return self
    }
}
// MARK: - Feedback helpers (defined in this category)
@MainActor
extension UIScrollView {

    /// Called by JobsSlot when a refresh/loading is actually triggered (state -> refreshing).
    public func byRefreshFeedback(for position: JobsPosition) {
        let feedback = mrk_proxy.refreshFeedback(for: position)
        guard feedback.enablesHaptics || feedback.soundFileName != nil else {
            return
        }
        if feedback.enablesHaptics {
            jobs_playHapticImpact()
        }
        if let sound = feedback.soundFileName {
            jobs_playSound(named: sound)
        }
    }

    private func jobs_playHapticImpact() {
        #if os(iOS) || os(tvOS)
        if #available(iOS 10.0, *) {
            let generator = UIImpactFeedbackGenerator(style: .medium)
            generator.prepare()
            generator.impactOccurred()
        }
        #endif
    }

    private func jobs_playSound(named fileName: String) {
        #if os(iOS) || os(tvOS)
        let trimmed = fileName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            return
        }
        // Supports:
        //  - "Sound.wav" (full name)
        //  - "Sound" (base name; default to wav)
        let (base, ext): (String, String) = {
            if let dot = trimmed.lastIndex(of: ".") {
                let b = String(trimmed[..<dot])
                let e = String(trimmed[trimmed.index(after: dot)...])
                return (b, e.isEmpty ? "wav" : e)
            } else {
                return (trimmed, "wav")
            }
        }()
        if let url = Self.jobs_resolveSoundURL(baseName: base,
                                               ext: ext,
                                               preferredFullName: trimmed) {
            Self.jobs_playSystemSound(url: url)
        }
        #endif
    }

    #if os(iOS) || os(tvOS)
    private static var jobs_soundCache: [String: SystemSoundID] = [:]
    private static func jobs_resolveSoundURL(baseName: String,
                                             ext: String,
                                             preferredFullName: String) -> URL? {
        // 1) Fast path: direct lookup by base/ext.
        if let url = Bundle.main.url(forResource: baseName,
                                     withExtension: ext) {
            return url
        }
        // 2) Enumerate all matching ext files (works even if the file is inside subdirectories)
        let urls = Bundle.main.urls(forResourcesWithExtension: ext,
                                    subdirectory: nil) ?? []
        if let exact = urls.first(where: {
            $0.lastPathComponent == preferredFullName
        }) {
            return exact
        }
        if let byBase = urls.first(where: {
            $0.deletingPathExtension().lastPathComponent == baseName
        }) {
            return byBase
        }
        return nil
    }

    private static func jobs_playSystemSound(url: URL) {
        let key = url.absoluteString
        let soundID: SystemSoundID
        if let cached = jobs_soundCache[key] {
            soundID = cached
        } else {
            var id: SystemSoundID = 0
            AudioServicesCreateSystemSoundID(url as CFURL,
                                             &id)
            jobs_soundCache[key] = id
            soundID = id
        }
        AudioServicesPlaySystemSound(soundID)
    }
    #endif
}
