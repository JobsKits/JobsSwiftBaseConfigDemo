//
//  JobsAvatarHistoryDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月26日，星期四.
//

import UIKit
import AudioToolbox
import AVFoundation
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsToast             // 短时提示
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftTools        // 通用应用工具
import JobsAvatarHistory     // 头像历史组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAvatarHistoryDemoVC: UIViewController, UITableViewDataSource, UITableViewDelegate {
    private var current: String? = "sun.max.fill"
    private var history = ["leaf.fill",
                           "moon.stars.fill",
                           "paperplane.fill"]
    private var pickedImages: [String: UIImage] = [:]
    private var pickedVideos: [String: URL] = [:]
    private let mediaDirectory = FileManager.default.temporaryDirectory
        .appendingPathComponent("JobsAvatarHistory-\(UUID().uuidString)", isDirectory: true)
    private let header = JobsAvatarHistoryHeader { JobsAvatarDemoMediaView() }
    private lazy var expansionSound: SystemSoundID? = {
        guard let url = Bundle.main.url(forResource: "JobsAvatarHistoryWhoosh", withExtension: "wav") else {
            return nil
        }
        var sound: SystemSoundID = 0
        return AudioServicesCreateSystemSoundID(url as CFURL, &sound) == kAudioServicesNoError ? sound : nil
    }()

    private lazy var table = UITableView.jobsMake { table in
        table.jobs_emptyAutoDisabled = true
    }
        .byAccessibilityIdentifier("jobs.avatarHistory.demoTable")
        .byDelegate(self)
        .byDataSource(self)

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "下拉头像为轮播图".tr)
        view.byBackgroundColor(.systemGroupedBackground)
        table.byAddTo(view) { [unowned self] make in
            make.top.equalTo(gk_navigationBar.snp.bottom)
            make.leading.trailing.bottom.equalTo(view.safeAreaLayoutGuide)
        }
        header.editActionTitle = "编辑头像".tr
        header.deleteActionTitle = "删除".tr
        header.configureAvatar = { [weak self] avatar, id in
            guard let self, let imageView = avatar as? JobsAvatarDemoMediaView else {
                return
            }
            imageView
                .byImage(self.previewImage(id))
                .byContentMode(.scaleAspectFit)
                .byBackgroundColor(.secondarySystemBackground)
                .byCornerRadius(18)
                .byClipsToBounds(true)
        }
        header.includesCurrentInGallery = false
        header.configureHistoryAvatar = { [weak self] avatar, id in
            guard let self, let page = avatar as? JobsAvatarDemoMediaView else {
                return
            }
            let poster = self.previewImage(id)
            let tinted = poster?.withTintColor(.systemGreen, renderingMode: .alwaysOriginal)
            let frames = id == "paperplane.fill" ? [poster,
                                                    tinted].compactMap { $0 } : []
            let movie = id.flatMap { self.pickedVideos[$0] } ?? (id == "moon.stars.fill"
                ? Bundle.main.url(forResource: "JobsAvatarHistorySample", withExtension: "mp4") : nil)
            page.byContentMode(.scaleAspectFill)
                .byBackgroundColor(.secondarySystemBackground)
                .byCornerRadius(0)
                .byClipsToBounds(true)
            page.show(poster: poster, frames: frames, movie: movie)
        }
        header.onHistoryVisibilityChanged = { avatar, visible in
            (avatar as? JobsAvatarDemoMediaView)?.setVisible(visible)
        }
        header.onUserCollapse = { [weak self] id in
            self?.makeCurrent(id)
        }
        header.onSuccessfulExpansion = { [weak self] in
            if let sound = self?.expansionSound {
                AudioServicesPlaySystemSound(sound)
            }
        }
        header.usePhotoSourceSheet(from: self,
                                   albumTitle: "从手机相册选择".tr,
                                   cameraTitle: "拍摄".tr,
                                   cancelTitle: "取消".tr,
                                   cameraSubtitle: "照片".tr,
                                   onAlbum: { [weak self] in
            guard let self else {
                return
            }
            MediaPickerService.pickPhotoOrVideo(from: self, copyingVideosTo: self.mediaDirectory, onFailure: { error in
                if error != .cancelled {
                    "无法载入所选媒体".tr.toast
                }
            }) { [weak self] media in
                guard let self else {
                    if case let .video(url) = media {
                        try? FileManager.default.removeItem(at: url)
                    }
                    return
                }
                switch media {
                case .image(let image):
                    self.usePickedImage(image)
                case .video(let url):
                    self.usePickedVideo(url)
                }
            }
        }, onCamera: { [weak self] in
            guard let self else {
                return
            }
            MediaPickerService.pickFromCamera(from: self) { [weak self] image in
                self?.usePickedImage(image)
            }
        })
        header.onRequestDelete = { [weak self] id in
            self?.deleteAvatar(id)
        }
        header.attach(to: table)
        updateHeader()
    }

    deinit {
        try? FileManager.default.removeItem(at: mediaDirectory)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        header.setVisible(true)
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        header.setVisible(false)
        header.resetExpansion()
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        header.updateScroll(scrollView)
    }

    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        header.endPull(in: scrollView)
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        0
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        UITableViewCell()
    }

    private func previewImage(_ id: String?) -> UIImage? {
        if let id, let image = pickedImages[id] {
            return image
        }
        let symbols = UIImage.SymbolConfiguration(pointSize: 62, weight: .medium)
        let name = id.flatMap { pickedVideos[$0] } == nil
            ? (id ?? "person.crop.circle.fill") : "play.rectangle.fill"
        let colors: [String: UIColor] = [
            "leaf.fill": .systemGreen, "moon.stars.fill": .systemPurple, "paperplane.fill": .systemTeal,
            "sun.max.fill": .systemOrange,
        ]
        return UIImage(systemName: name, withConfiguration: symbols)?
            .withTintColor(colors[name] ?? .secondaryLabel, renderingMode: .alwaysOriginal)
    }

    private func updateHeader() {
        var videos = Set(pickedVideos.keys)
        if Bundle.main.url(forResource: "JobsAvatarHistorySample", withExtension: "mp4") != nil {
            videos.insert("moon.stars.fill")
        }
        header.includesCurrentInGallery = current.flatMap { pickedVideos[$0] } != nil
        header.setContent(currentID: current, historyIDs: history.filter { $0 != current }, videoIDs: videos)
    }

    private func makeCurrent(_ id: String) {
        guard current != id else {
            return
        }
        history.removeAll { $0 == id }
        if let current {
            history.insert(current, at: 0)
        }
        current = id
        updateHeader()
    }

    private func deleteAvatar(_ id: String) {
        history.removeAll { $0 == id }
        pickedImages.removeValue(forKey: id)
        let video = pickedVideos.removeValue(forKey: id)
        if current == id {
            current = nil
        }
        updateHeader()
        if let video {
            try? FileManager.default.removeItem(at: video)
        }
    }

    private func usePickedVideo(_ url: URL) {
        let id = UUID().uuidString
        pickedVideos[id] = url
        makeCurrent(id)
        header.setVisible(viewIfLoaded?.window != nil)
        header.showHistory(itemID: id)
        let generator = AVAssetImageGenerator(asset: AVURLAsset(url: url))
        generator.appliesPreferredTrackTransform = true
        generator.maximumSize = CGSize(width: 512, height: 512)
        generator.generateCGImagesAsynchronously(forTimes: [NSValue(time: .zero)]) { [weak self, generator] _, image, _, _, _ in
            _ = generator
            DispatchQueue.main.async {
                guard let self, let image, self.pickedVideos[id] == url else {
                    return
                }
                self.pickedImages[id] = UIImage(cgImage: image)
                self.updateHeader()
            }
        }
    }

    private func usePickedImage(_ image: UIImage) {
        let identifier = UUID().uuidString
        pickedImages[identifier] = image
        makeCurrent(identifier)
    }
}
