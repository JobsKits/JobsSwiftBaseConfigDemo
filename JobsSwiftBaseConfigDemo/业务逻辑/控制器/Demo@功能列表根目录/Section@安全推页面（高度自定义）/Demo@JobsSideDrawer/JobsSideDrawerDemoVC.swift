//
//  JobsSideDrawerDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年7月12日，星期日.
//

import UIKit
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsViewPush          // 页面跳转与导航
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsSideDrawerDemoVC: BaseVC {

#if DEBUG
    private var coverageConfiguration: JobsSideDrawerConfiguration?
    private lazy var coverageMinimumButton: UIButton = {
        UIButton.sys()
            .byAccessibilityIdentifier("jobs.coverage.drawer.boundary.min")
            .tr_setTitle("组件比例 20%".tr, for: .normal)
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                ratioSlider.byValue(ratioSlider.minimumValue)
                updateRatio()
            }
    }()
    private lazy var coverageMaximumButton: UIButton = {
        UIButton.sys()
            .byAccessibilityIdentifier("jobs.coverage.drawer.boundary.max")
            .tr_setTitle("组件比例 90%".tr, for: .normal)
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                ratioSlider.byValue(ratioSlider.maximumValue)
                updateRatio()
            }
    }()
    private lazy var coverageBoundaryBar: UIStackView = {
        UIStackView.jobsMake { _ in }
            .byAxis(.horizontal)
            .byDistribution(.fillEqually)
            .bySpacing(12)
            .byAddArrangedSubview(coverageMinimumButton)
            .byAddArrangedSubview(coverageMaximumButton)
            .byAddTo(view) { [unowned self] make in
                make.left.right.equalTo(self.view.safeAreaLayoutGuide).inset(16)
                make.bottom.equalTo(self.view.safeAreaLayoutGuide).inset(8)
                make.height.equalTo(34)
            }
    }()
#endif

    private lazy var directionControl: UISegmentedControl = {
        UISegmentedControl(items: ["上".tr,
                                   "下".tr,
                                   "左".tr,
                                   "右".tr])
            .bySelectedSegmentIndex(2)
    }()

    private lazy var modeControl: UISegmentedControl = {
        UISegmentedControl(items: ["跟随".tr,
                                   "固定".tr])
            .bySelectedSegmentIndex(0)
    }()

    private lazy var carrierControl: UISegmentedControl = {
        UISegmentedControl(items: ["UIViewController",
                                   "UIView"])
            .bySelectedSegmentIndex(0)
    }()

    private lazy var ratioSlider: UISlider = {
        UISlider
            .jobsMake { _ in }
            .byAccessibilityIdentifier("jobs.coverage.drawer.ratio")
            .byMinimumValue(0.2)
            .byMaximumValue(0.9)
            .byValue(0.5)
            .byAddTarget(self,
                         action: #selector(updateRatio),
                         for: .valueChanged)
    }()

    private lazy var ratioLabel: UILabel = {
        UILabel.jobsMake { _ in }
            .byAccessibilityIdentifier("jobs.coverage.drawer.status")
    }()

    private lazy var previewButton: UIButton = {
        UIButton.sys()
            .byAccessibilityIdentifier("jobs.coverage.drawer.preview")
            .tr_setTitle("立即预览".tr, for: .normal)
            .onTap { [weak self] _ in
                self?.preview()
            }
    }()

    private lazy var optionStack: UIStackView = {
        UIStackView(arrangedSubviews: [self.directionControl,
                                       self.modeControl,
                                       self.carrierControl,
                                       self.ratioLabel,
                                       self.ratioSlider,
                                       self.previewButton])
            .byAxis(.vertical)
            .bySpacing(22)
            .byTranslatesAutoresizingMaskIntoConstraints(false)
    }()

    private var drawerPage: UIView?
    private var mainPage: UIView?
    private var drawerPageController: UIViewController?
    private var mainPageController: UIViewController?
    private var sideDrawerController: JobsSideDrawerVC?
    private var pageViews: [UIView] = []
    private var pageLabels: [UILabel] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "侧滑抽屉".tr)
        view.byBackgroundColor(JobsCor.systemBackground)
        optionStack.byAddTo(view) { [unowned self] make in
            make.leading.trailing.equalToSuperview().inset(24)
            if view.jobs_hasVisibleTopBar() {
                make.top.equalTo(gk_navigationBar.snp.bottom).offset(16)
            } else {
                make.top.equalTo(view.safeAreaLayoutGuide).offset(32)
            }
        }
        updateRatio()
#if DEBUG
        if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") {
            coverageBoundaryBar.byVisible(YES)
        }
#endif
    }

    @objc private func updateRatio() {
        ratioLabel.byText(String(format: "推出比例：%.0f%%",
                                 ratioSlider.value * 100))
    }

    private func preview() {
        let directions: [JobsSideDrawerDirection] = [.top,
                                                     .bottom,
                                                     .left,
                                                     .right]
        let configuration = JobsSideDrawerConfiguration(direction: directions[directionControl.selectedSegmentIndex],
                                                        contentMode: modeControl.selectedSegmentIndex == 0 ? .following : .fixed,
                                                        presentedRatio: CGFloat(ratioSlider.value),
                                                        onDidClose: { [weak self] in
            self?.dismissPreview()
        })
#if DEBUG
        if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") {
            coverageConfiguration = configuration
        }
#endif
        pageViews.removeAll()
        pageLabels.removeAll()
        drawerPage = makePage(text: "侧滑菜单\n点击遮罩原路返回",
                              color: JobsCor.systemBlue)
        mainPage = makePage(text: "底部内容",
                            color: JobsCor.systemBackground)
        guard let drawerPage, let mainPage else {
            return
        }
        drawerPage.byAccessibilityIdentifier("jobs.coverage.drawer.menu")
        mainPage.byAccessibilityIdentifier("jobs.coverage.drawer.main")
        if carrierControl.selectedSegmentIndex == 0 {
            drawerPageController = UIViewController.jobsMake { _ in }
            drawerPageController?.view = drawerPage
            mainPageController = UIViewController.jobsMake { _ in }
            mainPageController?.view = mainPage
            guard let drawerPageController, let mainPageController else {
                return
            }
            sideDrawerController = JobsSideDrawerVC(drawerViewController: drawerPageController,
                                                    mainViewController: mainPageController,
                                                    configuration: configuration)
        } else {
            drawerPageController = nil
            mainPageController = nil
            sideDrawerController = JobsSideDrawerVC(drawerView: drawerPage,
                                                    mainView: mainPage,
                                                    configuration: configuration)
        }
        guard let sideDrawerController else {
            return
        }
        sideDrawerController.byModalPresentationStyle(.fullScreen)
        present(sideDrawerController,
                animated: false) {
            sideDrawerController.openDrawer()
#if DEBUG
            self.recordCoverageDrawerOpened()
#endif
        }
    }

    private func dismissPreview() {
        sideDrawerController?.dismiss(animated: false) { [weak self] in
            self?.resetPreview()
        }
    }

    private func resetPreview() {
#if DEBUG
        if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route"),
           let controller = sideDrawerController, !controller.isOpen,
           let state = coverageDrawerState(controller) {
            ratioLabel.byAccessibilityLabel(state)
        }
#endif
        sideDrawerController = nil
        drawerPageController = nil
        mainPageController = nil
        drawerPage = nil
        mainPage = nil
        pageViews.removeAll()
        pageLabels.removeAll()
    }

#if DEBUG
    private func coverageDrawerState(_ controller: JobsSideDrawerVC) -> String? {
        guard let configuration = coverageConfiguration else {
            return nil
        }
        let carrier = drawerPageController == nil ? "UIView" : "UIViewController"
        return "drawer:" + (controller.isOpen ? "open:" : "closed:") +
            String(describing: configuration.direction) + ":" +
            String(describing: configuration.contentMode) + ":" +
            String(format: "%.2f", configuration.presentedRatio) + ":" + carrier
    }

    private func recordCoverageDrawerOpened() {
        guard ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route"),
              let controller = sideDrawerController, controller.view.window != nil,
              controller.isOpen, let state = coverageDrawerState(controller) else {
            return
        }
        controller.view
            .byAccessibilityIdentifier("jobs.coverage.drawer.presented")
            .byAccessibilityLabel(state)
        let controls = controller.view.subviews.compactMap { $0 as? UIControl }
        if controls.count == 1 {
            controls[0].byAccessibilityIdentifier("jobs.coverage.drawer.dim")
        }
    }
#endif

    private func makePage(text: String,
                          color: UIColor) -> UIView {
        let page = UIView
            .jobsMake { _ in }
            .byBackgroundColor(color)
        pageViews.append(page)
        let label = UILabel
            .jobsMake { _ in }
            .byText(text)
            .byNumberOfLines(0)
            .byTextAlignment(.center)
        pageLabels.append(label)
        label.byAddTo(page) { make in
            make.center.equalToSuperview()
        }
        return page
    }
}
