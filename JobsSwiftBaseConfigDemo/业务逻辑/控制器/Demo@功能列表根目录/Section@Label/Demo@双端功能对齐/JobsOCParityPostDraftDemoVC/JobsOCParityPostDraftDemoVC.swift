//
//  JobsOCParityPostDraftDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年7月24日，星期五.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import PhotosUI
import AVFoundation
import UniformTypeIdentifiers
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsToast             // 短时提示
import JobsByUIKit           // UIKit 控件与配置封装
import JobsImageTools        // 图片处理工具
import JobsSwiftTools        // 通用应用工具
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具
import JobsPhotoSourceSheet  // 媒体来源选择面板

final class JobsPostDraftDemoVC: BaseVC {

    private struct Draft: Codable,
                          Equatable {

        let text: String
        let images: [String]
        let videoPath: String?
    }

#if DEBUG
    private var coverageDraftData: Data?
    private lazy var coverageDeleteButton: UIButton = {
        UIButton.sys()
            .byAccessibilityIdentifier("jobs.coverage.post.fixtureDelete")
            .tr_setTitle("组件：移到真实删除区".tr, for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 11))
            .onTap { [weak self] _ in
                self?.finishCoverageImageInDeleteZone()
            }
            .byAddTo(view) { [unowned self] make in
                make.right.equalTo(self.view.safeAreaLayoutGuide).inset(12)
                make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(4)
                make.width.equalTo(170)
                make.height.equalTo(32)
            }
    }()
#endif
    private let draftKey = "JobsPostDraftDemoVC.Draft"
    private let maximumTextCount = 10
    private let maximumImageCount = 9
    private var images: [UIImage] = []
    private var videoURL: URL?
    private var videoThumbnailToken: JobsImageLoadToken?
    private var imageButtons: [UIButton] = []
    private var gridHeightConstraint: Constraint?
    private var lastMediaGridWidth: CGFloat = 0
    private var snapshot = Draft(text: "",
                                 images: [],
                                 videoPath: nil)
    private var previousInteractivePopEnabled = true

    private lazy var backButton: UIButton = {
        UIButton.sys()
            .byImage("chevron.left".sysImg,
                     for: .normal)
            .byTintColor(JobsCor.label)
            .byBackgroundColor(JobsCor.clear,
                               for: .normal)
            .onTap { [weak self] _ in
                self?.handleBack()
            }
    }()

    private lazy var publishButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("发布".tr, for: .normal)
            .byTitleFont(JobsFont.boldSystemFont(ofSize: 14))
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byBackgroundColor(JobsCor.systemBlue,
                               for: .normal)
            .byCornerRadius(16)
            .onTap { [weak self] _ in
                self?.publish()
            }
    }()

    private lazy var scrollView: UIScrollView = {
        UIScrollView
            .jobsMake { _ in }
            .byAlwaysBounceVertical(YES)
            .byShowsVerticalScrollIndicator(false)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(gk_navigationBar.snp.bottom)
                make.left.right.bottom.equalToSuperview()
            }
    }()

    private lazy var contentView: UIView = {
        UIView
            .jobsMake { _ in }
            .byAddTo(scrollView) { [unowned self] make in
                make.edges.equalTo(scrollView.contentLayoutGuide)
                make.width.equalTo(scrollView.frameLayoutGuide)
            }
    }()

    private lazy var postTextView: UITextView = {
        UITextView
            .jobsMake { _ in }
            .byFont(JobsFont.systemFont(ofSize: 16))
            .byTextColor(JobsCor.label)
            .byDelegate(self)
            .byBackgroundColor(JobsCor.systemBackground)
            .byTextContainerInset(UIEdgeInsets(top: 12,
                                               left: 12,
                                               bottom: 24,
                                               right: 12))
            .byAddTo(contentView) { make in
                make.top.left.right.equalToSuperview()
                make.height.equalTo(101)
            }
    }()

    private lazy var placeholderLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("撩骚内容，写在这里哦~".tr)
            .byFont(JobsFont.systemFont(ofSize: 16))
            .byTextColor(JobsCor.placeholderText)
            .byAddTo(postTextView) { make in
                make.top.equalToSuperview().offset(12)
                make.left.equalToSuperview().offset(16)
            }
    }()

    private lazy var countLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .byText("0/\(maximumTextCount)")
            .byFont(JobsFont.systemFont(ofSize: 11))
            .byTextColor(JobsCor.secondaryLabel)
            .byAddTo(postTextView) { make in
                make.right.bottom.equalToSuperview().inset(8)
            }
    }()

    private lazy var tipsLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .byText(
            "1、内容不允许出现纯数字，英文字母；\n"
                + "2、图片/视频(图片最多9张/仅上传一段视频，大小不超100M)。"
        )
            .byFont(JobsFont.systemFont(ofSize: 12))
            .byTextColor(JobsCor.secondaryLabel)
            .byNumberOfLines(0)
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(postTextView.snp.bottom)
                make.left.right.equalToSuperview()
                make.height.equalTo(68)
            }
    }()

    private lazy var mediaGridView: UIView = {
        UIView
            .jobsMake { _ in }
            .byBackgroundColor(JobsCor.systemBackground)
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(tipsLabel.snp.bottom).offset(12)
                make.left.right.equalToSuperview().inset(16)
                gridHeightConstraint = make.height.equalTo(1).constraint
                make.bottom.equalTo(contentView.snp.bottom).inset(24)
            }
    }()

    private lazy var addImageButton: UIButton = {
        UIButton.sys()
            .byAccessibilityIdentifier("jobs.coverage.post.addMedia")
            .byAccessibilityLabel("选择媒体".tr)
            .byImage("plus".sysImg,
                     for: .normal)
            .byTintColor(JobsCor.secondaryLabel)
            .byBackgroundColor(JobsCor.systemGray6,
                               for: .normal)
            .byCornerRadius(8)
            .byBorderWidth(1)
            .byBorderColor(JobsCor.separator)
            .onTap { [weak self] _ in
                self?.chooseMedia()
            }
    }()

    private lazy var deleteZoneLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("拖到这里删除".tr)
            .byFont(JobsFont.boldSystemFont(ofSize: 16))
            .byTextColor(JobsCor.white)
            .byTextAlignment(.center)
            .byBackgroundColor(JobsCor.systemRed.withAlphaComponent(0.92))
            .byCornerRadius(12)
            .byVisible(NO)
            .byAddTo(view) { make in
                make.left.right.equalToSuperview().inset(36)
                make.bottom.equalTo(self.view.safeAreaLayoutGuide.snp.bottom).inset(18)
                make.height.equalTo(58)
            }
    }()

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let width = mediaGridView.bounds.width
        guard width > 0, width != lastMediaGridWidth else {
            return
        }
        lastMediaGridWidth = width
        reloadMediaGrid()
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "图文发帖编辑与草稿存取".tr,
                       leftButton: backButton,
                       rightButtons: [publishButton])
        scrollView.byVisible(YES)
        contentView.byVisible(YES)
        postTextView.byVisible(YES)
        placeholderLabel.byVisible(YES)
        countLabel.byVisible(YES)
        tipsLabel.byVisible(YES)
        mediaGridView.byVisible(YES)
        addImageButton.byVisible(YES)
        deleteZoneLabel.byVisible(NO)
        loadDraft()
#if DEBUG
        if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") {
            coverageDeleteButton.byVisible(YES)
        }
#endif
        reloadMediaGrid()
        refreshState()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        previousInteractivePopEnabled = navigationController?
            .interactivePopGestureRecognizer?
            .isEnabled ?? true
        navigationController?.interactivePopGestureRecognizer?.isEnabled = false
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationController?
            .interactivePopGestureRecognizer?
            .isEnabled = previousInteractivePopEnabled
    }

    private func chooseMedia() {
        guard images.count < maximumImageCount else {
            "最多选择 \(maximumImageCount) 张图片".toast
            return
        }
        view.endEditing(true)
        JobsPhotoSourceSheet.present(from: self,
                                     albumTitle: "从手机相册选择".tr,
                                     cameraTitle: "拍摄".tr,
                                     cancelTitle: "取消".tr,
                                     cameraSubtitle: "照片或视频".tr,
                                     accessibilityIdentifierPrefix: "jobs.coverage.post.mediaSource",
                                     onAlbum: { [weak self] in
            self?.openDraftAlbum()
        }, onCamera: { [weak self] in
            self?.openDraftCamera()
        })
    }

    private func openDraftAlbum() {
        let filter: PHPickerFilter
        if videoURL != nil {
            filter = .videos
        } else if images.isEmpty {
            filter = .any(of: [.images,
                               .videos])
        } else {
            filter = .images
        }
        var configuration = PHPickerConfiguration(photoLibrary: .shared())
        configuration
            .bySelectionLimit(videoURL == nil ? maximumImageCount - images.count : 1)
            .byFilter(filter)
        configuration.selection = .ordered
        PHPickerViewController(configuration: configuration)
            .byDelegate(self)
            .byPresent(self)
    }

    private func openDraftCamera() {
        guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
            "此设备不支持相机".tr.toast
            return
        }
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        /// 已授权后直接进入相机。
        case .authorized:
            presentDraftCamera()
        /// 请求结束后只从仍可见的页面呈现。
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { [weak self] granted in
                DispatchQueue.main.async {
                    guard let self, self.viewIfLoaded?.window != nil else {
                        return
                    }
                    if granted {
                        self.presentDraftCamera()
                    } else {
                        "请在系统设置中允许相机访问。".tr.toast
                    }
                }
            }
        /// 相机访问受限时保留当前草稿。
        default:
            "请在系统设置中允许相机访问。".tr.toast
        }
    }

    private func presentDraftCamera() {
        guard viewIfLoaded?.window != nil, presentedViewController == nil else {
            return
        }
        var permittedTypes = (UIImagePickerController.availableMediaTypes(for: .camera) ?? []).filter { identifier in
            guard let type = UTType(identifier) else {
                return false
            }
            return type.conforms(to: .image) || type.conforms(to: .movie)
        }
        if videoURL != nil {
            permittedTypes.removeAll { !(UTType($0)?.conforms(to: .movie) ?? false) }
        } else if !images.isEmpty {
            permittedTypes.removeAll { !(UTType($0)?.conforms(to: .image) ?? false) }
        }
        guard !permittedTypes.isEmpty else {
            "此设备不支持相机".tr.toast
            return
        }
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.mediaTypes = permittedTypes
        picker.delegate = self
        picker.modalPresentationStyle = .fullScreen
        picker.byPresent(self)
    }

    private func reloadMediaGrid() {
        videoThumbnailToken?.cancel()
        videoThumbnailToken = nil
        imageButtons.forEach {
            $0.removeFromSuperview()
        }
        if let videoURL {
            let videoButton = makeMediaButton(image: "video.fill".sysImg,
                                              tag: -1)
            videoButton
                .byTitle("▶︎",
                         for: .normal)
                .byTitleFont(JobsFont.boldSystemFont(ofSize: 34))
                .byTitleColor(JobsCor.white,
                              for: .normal)
            imageButtons = [videoButton]
            videoThumbnailToken = JobsImageLoader.videoThumbnail(at: videoURL,
                                                                  time: CMTime(seconds: 0.2,
                                                                               preferredTimescale: 600)) { [weak self, weak videoButton] image in
                guard let self, self.videoURL == videoURL, let image else {
                    return
                }
                videoButton?.byImage(image,
                                     for: .normal)
            }
        } else {
            imageButtons = images.enumerated().map { index, image in
                makeMediaButton(image: image,
                                tag: index)
            }
        }
        imageButtons.forEach(mediaGridView.addSubview)
        let showsAddButton = videoURL == nil && images.count < maximumImageCount
        if showsAddButton {
            mediaGridView.addSubview(addImageButton)
        } else {
            addImageButton.removeFromSuperview()
        }
        let side = max(0,
                       (mediaGridView.bounds.width - 16) / 3)
        let allViews: [UIView] = imageButtons + (showsAddButton ? [addImageButton] : [])
        allViews.enumerated().forEach { index, cellView in
            let row = index / 3
            let column = index % 3
            cellView.snp.remakeConstraints { make in
                make.top.equalToSuperview().offset(CGFloat(row) * (side + 8))
                make.left.equalToSuperview().offset(CGFloat(column) * (side + 8))
                make.width.height.equalTo(side)
            }
        }
        let rowCount = max(1,
                           Int(ceil(Double(allViews.count) / 3.0)))
        gridHeightConstraint?.update(offset: CGFloat(rowCount) * side + CGFloat(rowCount - 1) * 8)
    }

    private func handleImagePan(_ gesture: UIGestureRecognizer) {
        guard let pan = gesture as? UIPanGestureRecognizer,
              let button = pan.view as? UIButton else {
            return
        }
        let translation = pan.translation(in: view)
        switch pan.state {
        /// 显示删除区并将当前图片提到最上层
        case .began:
            deleteZoneLabel.byVisible(YES)
            view.bringSubviewToFront(deleteZoneLabel)
            mediaGridView.bringSubviewToFront(button)
        /// 图片跟随手指拖动
        case .changed:
            button.byTransform(CGAffineTransform(translationX: translation.x,
                                                 y: translation.y))
#if DEBUG
            if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route"), !button.transform.isIdentity {
                button.byAccessibilityLabel("post:dragging")
            }
#endif
        /// 进入删除区则删除，否则回到原位
        case .ended:
            finishImagePan(button)
        /// 取消或失败时恢复原位
        case .cancelled, .failed:
            restoreImageButton(button)
            deleteZoneLabel.byVisible(NO)
        /// 未匹配已知分支时不处理
        default:
            break
        }
    }

    private func finishImagePan(_ button: UIButton) {
        let buttonFrame = button.convert(button.bounds, to: view)
        if buttonFrame.intersects(deleteZoneLabel.frame) {
            if button.tag == -1 {
                videoURL = nil
            } else if images.indices.contains(button.tag) {
                images.remove(at: button.tag)
            }
            reloadMediaGrid()
            refreshState()
        } else {
            restoreImageButton(button)
#if DEBUG
            if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route"),
               button.accessibilityLabel == "post:dragging", button.transform.isIdentity {
                button.byAccessibilityLabel("post:restored")
            }
#endif
        }
        deleteZoneLabel.byVisible(NO)
    }

#if DEBUG
    private func finishCoverageImageInDeleteZone() {
        guard ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route"), view.window != nil else {
            return
        }
        deleteZoneLabel.byVisible(YES)
        view.layoutIfNeeded()
        guard let button = imageButtons.first else {
            return
        }
        let origin = button.convert(button.bounds, to: view)
        let target = deleteZoneLabel.frame
        button.byTransform(CGAffineTransform(translationX: target.midX - origin.midX,
                                            y: target.midY - origin.midY))
        // 组件夹具只安排真实几何位置，结束仍走与原pan相同的删除逻辑。
        finishImagePan(button)
    }
#endif

    private func restoreImageButton(_ button: UIButton) {
        UIView.jobsAnimateWithSpring(0.30,
                                     dampingRatio: 0.80,
                                     initialVelocity: 0.7,
                                     options: [.beginFromCurrentState],
                                     animations: {
            button.byTransform(.identity)
        })
    }

    private func makeMediaButton(image: UIImage?,
                                 tag: Int) -> UIButton {
        UIButton.sys()
            .byAccessibilityIdentifier("jobs.coverage.post.media." + String(tag))
            .byTag(tag)
            .byImage(image,
                     for: .normal)
            .byImageViewContentMode(.scaleAspectFill)
            .byBackgroundColor(JobsCor.systemGray6,
                               for: .normal)
            .byCornerRadius(8)
            .byClipsToBounds()
            .addPanAction { [weak self] gesture in
                self?.handleImagePan(gesture)
            }
    }

    private func refreshState() {
#if DEBUG
        if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") {
            view.byAccessibilityLabel("postMedia:" + String(images.count) + ":video=" + String(videoURL != nil))
        }
#endif
        let textCount = postTextView.text.count
        placeholderLabel.byVisible(textCount == 0)
        countLabel.byText("\(textCount)/\(maximumTextCount)")
        let canPublish = textCount > 0 || !images.isEmpty || videoURL != nil
        publishButton
            .byEnabled(canPublish)
            .byBackgroundColor(canPublish ? JobsCor.systemBlue : JobsCor.systemGray3,
                               for: .normal)
    }

    private func loadDraft() {
#if DEBUG
        if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") {
            // 只用随包素材安排触摸样本；不读用户草稿或照片库。
            images = ["Ani".img,
                      "唐老鸭".img]
            snapshot = currentDraft()
            return
        }
#endif
        guard let data = UserDefaults.standard.data(forKey: draftKey),
              let draft = try? JSONDecoder.make { _ in }.decode(Draft.self,
                                                                from: data) else {
            snapshot = currentDraft()
            return
        }
        postTextView.byText(draft.text)
        images = draft.images.compactMap { encoded in
            Data(base64Encoded: encoded).flatMap(UIImage.init(data:))
        }
        if let videoPath = draft.videoPath,
           FileManager.default.fileExists(atPath: videoPath) {
            videoURL = URL(fileURLWithPath: videoPath)
        }
        snapshot = currentDraft()
    }

    private func currentDraft() -> Draft {
        Draft(text: postTextView.text ?? "",
              images: images.compactMap { image in
            (image.pngData() ?? image.jpegData(compressionQuality: 0.88))?.base64EncodedString()
        },
              videoPath: videoURL?.path)
    }

    private func saveDraft() {
        let draft = currentDraft()
        if let data = try? JSONEncoder.make { _ in }.encode(draft) {
#if DEBUG
            if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") {
                coverageDraftData = data
                snapshot = draft
                return
            }
#endif
            UserDefaults.standard.set(data,
                                      forKey: draftKey)
            snapshot = draft
        }
    }

    private func clearDraft() {
#if DEBUG
        if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") {
            coverageDraftData = nil
            return
        }
#endif
        UserDefaults.standard.removeObject(forKey: draftKey)
    }

    private func publish() {
        guard publishButton.isEnabled else {
            return
        }
        let content = postTextView.text.trimmingCharacters(in: .whitespacesAndNewlines)
        let isPureASCIIAlphaNumeric = !content.isEmpty && content.unicodeScalars.allSatisfy { scalar in
            let value = scalar.value
            return (48 ... 57).contains(value)
                || (65 ... 90).contains(value)
                || (97 ... 122).contains(value)
        }
        guard !isPureASCIIAlphaNumeric else {
            "内容不允许为纯数字或英文字母".toast
            return
        }
        clearDraft()
        snapshot = currentDraft()
        let mediaDescription = videoURL == nil ? "\(images.count) 张图片" : "1 段视频"
        "发布成功：\(postTextView.text.count) 个字，\(mediaDescription)".toast
    }

    private func handleBack() {
        guard currentDraft() != snapshot else {
            navigationController?.popViewController(animated: YES)
            return
        }
        let alertController = UIAlertController(title: "提示".tr,
                                                message: "是否将当前内容保存为草稿？".tr,
                                                preferredStyle: .alert)
        alertController.addAction(UIAlertAction(title: "不保存".tr,
                                                style: .destructive) { [weak self] _ in
            self?.clearDraft()
            self?.navigationController?.popViewController(animated: YES)
        })
        alertController.addAction(UIAlertAction(title: "保存".tr,
                                                style: .default) { [weak self] _ in
            self?.saveDraft()
            self?.navigationController?.popViewController(animated: YES)
        })
        alertController.byPresent(self)
    }
}

extension JobsPostDraftDemoVC: UITextViewDelegate {

    func textView(_ textView: UITextView,
                  shouldChangeTextIn range: NSRange,
                  replacementText text: String) -> Bool {
        guard let current = textView.text,
              let swiftRange = Range(range,
                                     in: current) else {
            return false
        }
        return current
            .replacingCharacters(in: swiftRange,
                                 with: text)
            .count <= maximumTextCount
    }

    func textViewDidChange(_ textView: UITextView) {
        refreshState()
    }
}

extension JobsPostDraftDemoVC: PHPickerViewControllerDelegate,
                               UIImagePickerControllerDelegate,
                               UINavigationControllerDelegate {

    func picker(_ picker: PHPickerViewController,
                didFinishPicking results: [PHPickerResult]) {
        picker.dismiss(animated: true)
        let providers = results.map(\.itemProvider)
        guard !providers.isEmpty else {
            return
        }
        let movies = providers.filter { provider in
            return provider.hasItemConformingToTypeIdentifier(UTType.movie.identifier)
        }
        if let movie = movies.first {
            guard providers.count == 1 else {
                "图片和视频不能同时选择".tr.toast
                return
            }
            movie.loadFileRepresentation(forTypeIdentifier: UTType.movie.identifier) { [weak self] url, _ in
                if let url {
                    self?.storeDraftVideo(from: url)
                }
            }
        } else {
            Task { [weak self] in
                var selected: [UIImage] = []
                for provider in providers where provider.canLoadObject(ofClass: UIImage.self) {
                    if let image: UIImage = await withCheckedContinuation({ continuation in
                        provider.loadObject(ofClass: UIImage.self) { object, _ in
                            continuation.resume(returning: object as? UIImage)
                        }
                    }) {
                        selected.append(image)
                    }
                }
                self?.appendDraftImages(selected)
            }
        }
    }

    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
    }

    func imagePickerController(_ picker: UIImagePickerController,
                               didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]) {
        if let video = info[.mediaURL] as? URL {
            // 系统相机关闭后可能清理临时文件，先在后台复制。
            DispatchQueue.global(qos: .userInitiated).async { [weak self, weak picker] in
                self?.storeDraftVideo(from: video)
                DispatchQueue.main.async {
                    picker?.dismiss(animated: true)
                }
            }
            return
        }
        if let image = info[.originalImage] as? UIImage {
            appendDraftImages([image])
        }
        picker.dismiss(animated: true)
    }

    private func appendDraftImages(_ selected: [UIImage]) {
        let availableCount = maximumImageCount - images.count
        guard videoURL == nil, availableCount > 0, !selected.isEmpty else {
            return
        }
        images.append(contentsOf: selected.prefix(availableCount))
        reloadMediaGrid()
        refreshState()
    }

    nonisolated private func storeDraftVideo(from temporaryURL: URL) {
        let fileSize = (try? temporaryURL.resourceValues(forKeys: [.fileSizeKey]).fileSize) ?? 0
        guard fileSize <= 100 * 1024 * 1024 else {
            DispatchQueue.main.async {
                "视频大小不能超过 100M".tr.toast
            }
            return
        }
        do {
            let directory = try FileManager.default.url(for: .applicationSupportDirectory,
                                                        in: .userDomainMask,
                                                        appropriateFor: nil,
                                                        create: true).appendingPathComponent("JobsPostDraftDemo",
                                                                                             isDirectory: true)
            try FileManager.default.createDirectory(at: directory,
                                                    withIntermediateDirectories: true)
            let destination = directory.appendingPathComponent("\(UUID().uuidString).mov")
            try FileManager.default.copyItem(at: temporaryURL,
                                             to: destination)
            DispatchQueue.main.async { [weak self] in
                guard let self, images.isEmpty else {
                    try? FileManager.default.removeItem(at: destination)
                    return
                }
                videoURL = destination
                reloadMediaGrid()
                refreshState()
            }
        } catch {
            DispatchQueue.main.async {
                "视频保存失败：\(error.localizedDescription)".tr.toast
            }
        }
    }
}
