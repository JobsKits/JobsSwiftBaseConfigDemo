//
//  JobsAsyncUIKitControlsVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月3日，星期四.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitControlsVC: JobsAsyncUIKitControlExampleVC {
    lazy var specimen = JobsAsyncUIKitDemoAppearance.renderView()
        .byPlaceholderImage(control == .image || control == .networkImage ? "photo".sysImg : nil)
        .byRenderPriority(.visible)
    var networkLoad: JobsAsyncUIKitImageLoad?
    var revision = 0
    var variant = false
    lazy var nativeLabel = JobsAsyncUIKitControls.label()
        .byTextColor(JobsCor.label)
        .byFont(JobsFont.systemFont(ofSize: 19))
        .byNumberOfLines(2)
        .byAdjustsFontForContentSizeCategory()

    lazy var nativeImage = JobsAsyncUIKitControls.imageView()
        .byClipsToBounds()

    lazy var nativeView = JobsAsyncUIKitControls.view()
        .byBackgroundColor(JobsCor.systemTeal)
        .byCornerRadius(18)

    lazy var urlField = JobsAsyncUIKitControls.textField()
        .byPlaceholder("HTTPS 图片地址")
        .byBorderStyle(.roundedRect)
        .byKeyboardType(.URL)
        .byAutocorrectionType(.no)
        .byAutocapitalizationType(.none)

    override func viewDidLoad() {
        super.viewDidLoad()
        switch control {
        case .label:
            mount(nativeLabel, height: 90)
        case .image:
            mount(nativeImage, height: 120)
        case .view:
            mount(nativeView, height: 56)
        default:
            break
        }
        mount(specimen, height: control == .label ? 110 : 200)
        if control == .networkImage {
            mountNetworkControls()
        } else {
            mount(JobsAsyncUIKitControls.button(type: .system)
                .byConfiguration(UIButton.Configuration.tinted().byTitle("切换配置"))
                .onTap { [weak self] _ in
                    guard let self else {
                        return
                    }
                    variant.toggle()
                    configureSpecimen()
                })
            configureSpecimen()
        }
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        if isMovingFromParent {
            revision += 1
            networkLoad?.cancel()
        }
    }

    private func configureSpecimen() {
        switch control {
        case .label:
            configureText()
        case .image:
            configureImage()
        case .view:
            configureShape()
        default:
            break
        }
    }
}
