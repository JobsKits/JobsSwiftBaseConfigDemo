//
//  JobsAsyncUIKitControlExampleVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

class JobsAsyncUIKitControlExampleVC: BaseVC {
    let control: JobsAsyncUIKitCatalogControl

    private lazy var output = JobsAsyncUIKitDemoAppearance.renderView()
        .byAccessibilityIdentifier("\(control.exampleIdentifier).output")

    private lazy var scroll = JobsAsyncUIKitControls.scrollView()
        .byAlwaysBounceVertical(true)
        .byKeyboardDismissMode(.onDrag)
        .byAccessibilityIdentifier(control.exampleIdentifier)
        .byAddTo(contentArea) { make in
            make.edges.equalToSuperview()
        }

    private lazy var stack = JobsAsyncUIKitControls.stackView()
        .byAxis(.vertical)
        .bySpacing(16)
        .byAddTo(scroll) { make in
            make.edges.equalTo(self.scroll.contentLayoutGuide).inset(18)
            make.width.equalTo(self.scroll.frameLayoutGuide).offset(-36)
        }

    private let contentArea = JobsAsyncUIKitControls.view()
    private var viewport: UIStackView?
    private lazy var viewportOutput = JobsAsyncUIKitControls.label()
        .byFont(JobsFont.preferredFont(forTextStyle: .footnote))
        .byTextColor(JobsCor.secondaryLabel)
        .byTextAlignment(.center)
        .byNumberOfLines(0)
        .byAccessibilityIdentifier("\(control.exampleIdentifier).output")

    init(control: JobsAsyncUIKitCatalogControl) {
        self.control = control
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        return nil
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: control.rawValue)
        gk_navLeftBarButtonItem?.customView?.byAccessibilityIdentifier("jobs.asyncUIKit.controls.back")
        view.byBackgroundColor(JobsCor.systemBackground)
        contentArea.byAddTo(view) { make in
            make.leading.trailing.bottom.equalTo(self.view.safeAreaLayoutGuide)
            make.top.equalTo(self.view.jobs_hasVisibleTopBar()
                ? self.gk_navigationBar.snp.bottom : self.view.safeAreaLayoutGuide.snp.top)
        }
    }

    func mount(_ content: UIView, height: CGFloat? = nil) {
        stack.byAddArrangedSubview(content)
        if let height {
            content.snp.makeConstraints { make in
                make.height.equalTo(height)
            }
        }
    }

    func mountViewport(_ content: UIView, accessory: UIView? = nil) {
        let column = JobsAsyncUIKitControls.stackView(arrangedSubviews: [content])
            .byAxis(.vertical)
            .byAddTo(contentArea) { make in
                make.edges.equalToSuperview()
            }
        if let accessory {
            column.byAddArrangedSubview(accessory)
            accessory.snp.makeConstraints { make in
                make.height.greaterThanOrEqualTo(44)
            }
        }
        viewport = column
    }

    func mountViewportChild(_ controller: UIViewController, accessory: UIView? = nil) {
        addChild(controller)
        mountViewport(controller.view, accessory: accessory)
        controller.didMove(toParent: self)
    }

    func showOutput(_ text: String) {
        if let viewport {
            viewportOutput.byText(text)
            if viewportOutput.superview == nil {
                viewport.byAddArrangedSubview(viewportOutput)
                viewportOutput.snp.makeConstraints { make in
                    make.height.greaterThanOrEqualTo(44)
                }
            }
            return
        }
        if output.superview == nil {
            mount(output, height: 84)
        }
        JobsAsyncUIKitDemoAppearance.bind(output, slot: "asyncDemo.output") { view, center in
            view.byContent(.text(.init(text: text,
                                       font: JobsFont.preferredFont(forTextStyle: .body),
                                       color: center.resolvedColor(.textPrimary),
                                       numberOfLines: 3,
                                       insets: UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12))))
        }
    }

    func showAvailability(_ version: String) {
        showOutput("\(control.rawValue) 需要 \(version)。")
    }
}
