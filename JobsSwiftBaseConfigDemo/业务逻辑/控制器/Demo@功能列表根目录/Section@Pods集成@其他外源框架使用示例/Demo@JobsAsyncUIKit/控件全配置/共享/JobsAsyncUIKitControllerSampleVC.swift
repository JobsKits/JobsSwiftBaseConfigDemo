//
//  JobsAsyncUIKitControllerSampleVC.swift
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

final class JobsAsyncUIKitControllerSampleVC: JobsAsyncUIKitControlExampleVC {
    lazy var pages = ["第一页",
                      "第二页",
                      "第三页"].map { makePage($0) }

    override func viewDidLoad() {
        super.viewDidLoad()
        switch control {
        case .controller:
            showPlainController()
        case .navigation:
            showNavigationController()
        case .tabController:
            showTabController()
        case .splitController:
            showSplitController()
        case .pageController:
            showPageController()
        default:
            break
        }
    }

    func makePage(_ title: String, identifier: String? = nil) -> UIViewController {
        let controller = JobsAsyncUIKitControls.viewController()
            .byTitle(title)
            .byView { view in
                view.byBackgroundColor(JobsCor.secondarySystemBackground)
            }
        JobsAsyncUIKitControls.label()
            .byText(title)
            .byTextColor(JobsCor.label)
            .byFont(JobsFont.preferredFont(forTextStyle: .headline))
            .byNumberOfLines(0)
            .byTextAlignment(.center)
            .byAccessibilityIdentifier(identifier)
            .byAddTo(controller.view) { make in
                make.leading.trailing.equalTo(controller.view.safeAreaLayoutGuide).inset(12)
                make.centerY.equalTo(controller.view.safeAreaLayoutGuide)
            }
        return controller
    }

}
