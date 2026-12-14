//
//  JobsAsyncUIKitDisplayControlVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import SnapKit               // 自动布局约束
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitDisplayControlVC: JobsAsyncUIKitControlExampleVC {
    lazy var indicator = JobsAsyncUIKitControls.activityIndicator(style: .large)
        .byTintColor(JobsCor.systemIndigo)
        .byColor(JobsCor.systemIndigo)
        .byHidesWhenStopped(true)
    lazy var progress = JobsAsyncUIKitControls.progressView()
        .byProgressViewStyle(.bar)
        .byProgress(0.4)
        .byProgressTintColor(JobsCor.systemTeal)
        .byTrackTintColor(JobsCor.secondarySystemBackground)

    override func viewDidLoad() {
        super.viewDidLoad()
        switch control {
        case .visualEffect:
            showMaterial()
        case .activity:
            showActivity()
        case .progress:
            showProgress()
        case .pageControl:
            showPageControl()
        case .listContent:
            showListContent()
        case .unavailable:
            showUnavailable()
        case .backgroundExtension:
            showExtendedBackground()
        default:
            break
        }
    }
}
