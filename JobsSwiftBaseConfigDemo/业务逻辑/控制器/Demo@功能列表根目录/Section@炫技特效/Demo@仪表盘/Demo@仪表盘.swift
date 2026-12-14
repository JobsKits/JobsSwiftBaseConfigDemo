//
//  Demo@仪表盘.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class FTDashboadDemoVC: BaseVC {

    private let horizontalInset: CGFloat = 20
    private var didInitProgress = false
    private lazy var dashboardView: FTDashboardView = {
        FTDashboardView()
            .byAccessibilityIdentifier("jobs.dashboard.gauge")
            .byLineWidth(16)
            .byProgressColor(JobsCor.systemGreen)
            .byTickCount(11)
            .byNeedleInnerRadiusRatio(0.42)
            .byNeedleOuterInset(12)
            .byCenterDotRadius(6)
            .byValueFont(.monospacedDigitSystemFont(ofSize: 18, weight: .semibold))
            .byDraggable(YES)
            .byConfig { dashboard in
                JobsThemeCenter.shared.bind(dashboard,
                                            slot: "FTDashboardDemo.themeColors") { object, center in
                    guard let dashboard = object as? FTDashboardView else {
                        return
                    }
                    let foregroundColor = center.resolvedColor(.textPrimary)
                    dashboard
                        .byTrackColor(foregroundColor.withAlphaComponent(0.18))
                        .byTickColor(foregroundColor.withAlphaComponent(0.48))
                        .byNeedleColor(foregroundColor)
                        .byCenterDotColor(foregroundColor)
                        .byValueTextColor(foregroundColor)
                }
            }
            .onProgressChanged { [weak self] progress in
                self?.slider.byValue(Float(progress))
            }
            .byAddTo(view) { [unowned self] make in
                make.centerX.equalToSuperview()
                make.width.height.equalTo(260)
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
                }
            }
    }()

    private lazy var slider: UISlider = {
        UISlider
            .jobsMake { _ in }
            .byAccessibilityIdentifier("jobs.dashboard.slider")
            .byMinimumValue(0)
            .byMaximumValue(1)
            .byValue(0.44)
            .onJobsChange { [weak self] (s: UISlider) in
                guard let self else {
                    return
                }
                dashboardView.setProgress(CGFloat(s.value),
                                          animated: false)
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(dashboardView.snp.bottom).offset(24)
                make.left.equalToSuperview().offset(horizontalInset)
                make.right.equalToSuperview().inset(horizontalInset)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "仪表盘".tr)
        dashboardView.byVisible(YES)
        slider.byVisible(YES)
    }
    /// 关键：布局完成后，再做一次初始 setProgress，避免首帧角度/中心未就位导致乱晃
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        guard !didInitProgress else {
            return
        }
        didInitProgress = true
        dashboardView.setProgress(CGFloat(slider.value),
                                  animated: false)
    }
}
