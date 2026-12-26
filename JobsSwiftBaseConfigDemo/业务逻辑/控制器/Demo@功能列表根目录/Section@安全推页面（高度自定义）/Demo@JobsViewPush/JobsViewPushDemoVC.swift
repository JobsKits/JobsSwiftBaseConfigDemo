//
//  JobsViewPushDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026/6/21.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsViewPush          // 页面跳转与导航
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsViewPushDemoVC: BaseVC {

    private lazy var demoPanel = JobsViewPushDemoPanel()
    private lazy var directionControl: UISegmentedControl = {
        UISegmentedControl(items: ["上".tr,
                                   "下".tr,
                                   "左".tr,
                                   "右".tr])
            .bySelectedSegmentIndex(3)
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(24)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(24)
                }
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(36)
            }
    }()

    private lazy var ratioLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("覆盖比例：65%".tr)
            .byFont(JobsFont.systemFont(ofSize: 16,
                                        weight: .semibold))
            .byTextColor(JobsCor.label)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(directionControl.snp.bottom).offset(28)
                make.left.equalToSuperview().offset(24)
            }
    }()

    private lazy var ratioSlider: UISlider = {
        UISlider
            .jobsMake { _ in }
            .byMinimumValue(0.25)
            .byMaximumValue(1)
            .byValue(0.65)
            .onJobsChange { [weak self] (slider: UISlider) in
                self?.ratioLabel.byText("覆盖比例：\(Int(slider.value * 100))%")
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(ratioLabel.snp.bottom).offset(12)
                make.left.right.equalToSuperview().inset(24)
            }
    }()

    private lazy var tipLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("推出后可沿来路拖动退出；比例不足 100% 时，点击露出的底层区域也会退出。".tr)
            .byNumberOfLines(0)
            .byFont(JobsFont.systemFont(ofSize: 14))
            .byTextColor(JobsCor.secondaryLabel)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(ratioSlider.snp.bottom).offset(24)
                make.left.right.equalToSuperview().inset(24)
            }
    }()

    private lazy var pushButton: UIButton = {
        UIButton.sys()
            .byTitle("Push BView",
                     for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 18,
                                             weight: .bold))
            .byBackgroundColor(JobsCor.systemBlue)
            .byCornerRadius(12)
            .onTap { [weak self] _ in
                self?.pushDemoView()
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(tipLabel.snp.bottom).offset(32)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(52)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "JobsViewPush")
        view.byBackgroundColor(JobsCor.systemBackground)
        directionControl.byVisible(YES)
        ratioLabel.byVisible(YES)
        ratioSlider.byVisible(YES)
        tipLabel.byVisible(YES)
        pushButton.byVisible(YES)
    }
}

private extension JobsViewPushDemoVC {

    var selectedDirection: JobsViewPushDirection {
        switch directionControl.selectedSegmentIndex {
        /// 处理 数值 0 分支
        case 0:
            return .top
        /// 处理 数值 1 分支
        case 1:
            return .bottom
        /// 处理 数值 2 分支
        case 2:
            return .left
        /// 未匹配已知分支时执行兜底处理
        default:
            return .right
        }
    }

    func pushDemoView() {
        let presentation = view.jobsPush(demoPanel,
                                         configuration: JobsViewPushConfiguration(direction: selectedDirection,
                                                                                  presentedRatio: CGFloat(ratioSlider.value)))
        demoPanel.closeHandler = { [weak presentation] in
            presentation?.dismiss()
        }
    }
}

private final class JobsViewPushDemoPanel: UIView {

    var closeHandler: (() -> Void)?

    private lazy var titleLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .byText("BView")
            .byTextAlignment(.center)
            .byFont(JobsFont.systemFont(ofSize: 32,
                                        weight: .black))
            .byTextColor(JobsCor.white)
            .byAddTo(self) { make in
                make.center.equalToSuperview()
            }
    }()

    private lazy var closeButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("主动退出".tr, for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .semibold))
            .byBorderColor(JobsCor.white)
            .byBorderWidth(1)
            .byCornerRadius(10)
            .onTap { [weak self] _ in
                self?.closeHandler?()
            }
            .byAddTo(self) { [unowned self] make in
                make.top.equalTo(titleLabel.snp.bottom).offset(28)
                make.centerX.equalToSuperview()
                make.width.equalTo(120)
                make.height.equalTo(44)
            }
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        self.byBackgroundColor(JobsCor.systemIndigo)
        layer.shadowColor = JobsCor.black.cgColor
        layer.shadowOpacity = 0.24
        layer.shadowRadius = 12
        titleLabel.byVisible(YES)
        closeButton.byVisible(YES)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
