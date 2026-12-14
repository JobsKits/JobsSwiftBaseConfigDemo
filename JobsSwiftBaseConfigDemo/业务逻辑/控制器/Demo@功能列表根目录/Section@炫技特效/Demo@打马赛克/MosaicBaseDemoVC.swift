//
//  MosaicBaseDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年6月30日，星期二.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
import Jobsl10n              // 界面本地化
#endif
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsScale             // 界面尺寸与字号适配
import JobsToast             // 短时提示
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsImageTools        // 图片处理工具
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

class MosaicBaseDemoVC: BaseVC {

    var pageTitle: String {
        "打马赛克"
    }
    var preferredLoader: JobsImageLoaderPreference {
        .automatic
    }
    var imageForSaving: UIImage? {
        imageView.image
    }

    var originalImage: UIImage?
    var hasEdited = false

    private var imageLoadToken: JobsImageLoadToken?
    private var isExitAlertShowing = false
    private var previousInteractivePopEnabled: Bool?
    private var exitAlertController: UIAlertController?

    lazy var imageContainerView: UIView = {
        UIView
            .jobsMake { _ in }
            .byThemeBackground(.backgroundGrouped)
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(gk_navigationBar.snp.bottom)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
                }
                make.left.right.bottom.equalToSuperview()
            }
    }()

    lazy var imageView: MosaicBrushImageView = {
        MosaicBrushImageView(frame: .zero)
            .byContentMode(.scaleAspectFit)
            .byClipsToBounds()
            .byUserInteractionEnabled(true)
            .byAddTo(imageContainerView) { make in
                make.edges.equalToSuperview().inset(12)
            }
    }()

    lazy var loadingLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("图片加载中...".tr)
            .byThemeTextColor(.textPrimary)
            .byThemeBackground(.backgroundSecondary)
            .byCornerRadius(8)
            .byClipsToBounds(YES)
            .byFont(JobsFont.systemFont(ofSize: 15,
                                        weight: .medium))
            .byTextAlignment(.center)
            .byNumberOfLines(0)
            .byAddTo(imageContainerView) { make in
                make.center.equalToSuperview()
                make.left.right.equalToSuperview().inset(24.w)
            }
    }()

    deinit {
        imageLoadToken?.cancel()
        restoreInteractivePopGesture()
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: pageTitle,
                       leftButton: makeBackButton(),
                       rightButtons: makeRightButtons())
        imageContainerView.byVisible(true)
        imageView.byVisible(true)
        loadingLabel.byVisible(true)
        loadRemoteImage()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        lockInteractivePopGesture()
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        if isMovingFromParent || isBeingDismissed || navigationController == nil {
            restoreInteractivePopGesture()
        }
    }

    func makeRightButtons() -> [UIButton] {
        []
    }

    func onImageLoaded(_ image: UIImage) {}

    func requestLeavePage() {
        guard hasEdited, let image = imageForSaving else {
            leavePage()
            return
        }
        guard isExitAlertShowing == false else {
            return
        }
        isExitAlertShowing = true
        exitAlertController = UIAlertController(title: "是否保存修改后的照片？".tr,
                                                message: "保存后会写入系统相册。".tr,
                                                preferredStyle: .alert)
        exitAlertController?.addAction(UIAlertAction(title: "取消".tr,
                                                     style: .cancel) { [weak self] _ in
            self?.isExitAlertShowing = false
        })
        exitAlertController?.addAction(UIAlertAction(title: "不保存".tr,
                                                     style: .destructive) { [weak self] _ in
            self?.isExitAlertShowing = false
            self?.leavePage()
        })
        exitAlertController?.addAction(UIAlertAction(title: "保存并退出".tr,
                                                     style: .default) { [weak self] _ in
            guard let self else {
                return
            }
            self.saveImageAndLeave(image)
        })
        if let exitAlertController {
            present(exitAlertController,
                    animated: true)
        }
    }

    func makeBackButton() -> UIButton {
        UIButton.sys()
            .byFrame(CGRect(x: 0,
                            y: 0,
                            width: 32.w,
                            height: 32.h))
            .byImage("chevron.left".sysImg,
                     for: .normal)
            .onTap { [weak self] _ in
                self?.requestLeavePage()
            }
    }

    private func loadRemoteImage() {
        #if DEBUG
        if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") {
            guard let fixture = UIImage.make(named: "Ani") else {
                loadingLabel.byText("巡检测试图片缺失：Ani".tr)
                return
            }
            // 手势回归使用随包图片，仍执行原图规范化和子页面的同一绘画初始化。
            let image = fixture.jobs_mosaicNormalized()
            originalImage = image
            imageView.byImage(image)
            loadingLabel.byHidden(true)
            onImageLoaded(image)
            return
        }
        #endif
        guard let url = URL(string: MosaicDemoImageURLProvider.sampleImage) else {
            loadingLabel.byText("图片地址无效".tr)
            return
        }
        imageView.byImage("Ani".img)
        loadingLabel
            .byText("图片加载中...".tr)
            .byHidden(false)
        imageLoadToken = JobsImageLoader.shared.load(.remote(url),
                                                     options: JobsImageLoadOptions(preferredLoader: preferredLoader)) { [weak self] result in
            guard let self else {
                return
            }
            switch result {
            /// 处理 .success 分支
            case .success(let value):
                let image = value.image.jobs_mosaicNormalized()
                self.originalImage = image
                self.imageView.byImage(image)
                self.loadingLabel.byHidden(true)
                self.onImageLoaded(image)
            /// 处理 .failure 分支
            case .failure(let error):
                self.loadingLabel.byText("图片加载失败".tr)
                "图片加载失败：\(error)".toast
            }
        }
    }

    private func saveImageAndLeave(_ image: UIImage) {
        loadingLabel
            .byText("正在保存到系统相册...".tr)
            .byHidden(false)
        MosaicPhotoAlbumSaver.save(image) { [weak self] result in
            guard let self else {
                return
            }
            self.loadingLabel.byHidden(true)
            self.isExitAlertShowing = false
            switch result {
            /// 处理 .success 分支
            case .success:
                "已保存到系统相册".tr.toast
                self.leavePage()
            /// 处理 .failure 分支
            case .failure(let error):
                "保存失败：\(error.localizedDescription)".toast
            }
        }
    }

    private func leavePage() {
        restoreInteractivePopGesture()
        goBack(nil)
    }

    private func lockInteractivePopGesture() {
        guard let gesture = navigationController?.interactivePopGestureRecognizer else {
            return
        }
        if previousInteractivePopEnabled == nil {
            previousInteractivePopEnabled = gesture.isEnabled
        }
        gesture.byEnabled(false)
    }

    private func restoreInteractivePopGesture() {
        guard let gesture = navigationController?.interactivePopGestureRecognizer,
              let previousInteractivePopEnabled else {
            return
        }
        gesture.byEnabled(previousInteractivePopEnabled)
        self.previousInteractivePopEnabled = nil
    }
}
