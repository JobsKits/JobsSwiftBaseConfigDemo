//
//  CoreTextLearningDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月24日，星期二.
//

import UIKit
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class CoreTextLearningDemoVC: BaseVC {

    private lazy var scroll = UIScrollView.jobsMake { _ in }
        .byAlwaysBounceVertical(true)
        .byContentInsetAdjustmentBehavior(.never)
    private lazy var content = UIStackView.jobsMake { _ in }
        .byAxis(.vertical)
        .bySpacing(14)
    private lazy var exampleControl = UISegmentedControl(items: ["",
                                                                 ""])
        .bySelectedSegmentIndex(0)
        .byAccessibilityIdentifier("jobs.coreText.example")
    private lazy var widthSwitch = UISwitch()
        .byAccessibilityIdentifier("jobs.coreText.narrow")
    private lazy var baselinesSwitch = UISwitch()
        .byAccessibilityIdentifier("jobs.coreText.baselines")
    private lazy var sample = JobsCoreTextSampleView()
        .byCornerRadius(14)
        .byClipsToBounds(true)
        .byAccessibilityIdentifier("jobs.coreText.canvas")
    private lazy var instruction = makeLabel(.body)
    private lazy var widthTitle = makeLabel(.body)
    private lazy var baselineTitle = makeLabel(.body)
    private lazy var explanationTitle = makeLabel(.headline)
    private lazy var explanation = makeLabel(.body)
    private var observers: [NSObjectProtocol] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        assembleLesson()
        localizeLesson()
        let center = NotificationCenter.default
        observers = [center.addObserver(forName: .JobsThemeDidChange,
                                        object: nil,
                                        queue: .main) { [weak self] _ in
            self?.updateAppearance()
        },
                     center.addObserver(forName: .JobsLanguageDidChange,
                                        object: nil,
                                        queue: .main) { [weak self] _ in
                         self?.localizeLesson()
                     },
                     center.addObserver(forName: UIContentSizeCategory.didChangeNotification,
                                        object: nil,
                                        queue: .main) { [weak self] _ in
                         self?.updateAppearance()
                     }]
    }

    deinit {
        for observer in observers {
            NotificationCenter.default.removeObserver(observer)
        }
    }

    private func makeLabel(_ style: UIFont.TextStyle) -> UILabel {
        return UILabel.jobsMake { _ in }
            .byNumberOfLines(0)
            .byFont(.preferredFont(forTextStyle: style))
            .byAdjustsFontForContentSizeCategory(true)
    }

    private func makeRow(title: UILabel, control: UISwitch) -> UIStackView {
        control.setContentHuggingPriority(.required, for: .horizontal)
        return UIStackView.jobsMake { _ in }
            .byAxis(.horizontal)
            .byAlignment(.center)
            .bySpacing(12)
            .byAddArrangedSubviews([title,
                                    control])
    }

    private func assembleLesson() {
        scroll.byAddTo(view) { [unowned self] make in
            make.top.equalTo(gk_navigationBar.snp.bottom)
            make.leading.trailing.bottom.equalTo(view.safeAreaLayoutGuide)
        }
        content.byAddTo(scroll) { [unowned self] make in
            make.edges.equalTo(scroll.contentLayoutGuide).inset(18)
            make.width.equalTo(scroll.frameLayoutGuide).offset(-36)
        }
        content.byAddArrangedSubviews([instruction,
                                       exampleControl,
                                       makeRow(title: widthTitle,
                                               control: widthSwitch),
                                       makeRow(title: baselineTitle,
                                               control: baselinesSwitch),
                                       sample,
                                       explanationTitle,
                                       explanation])
        for control: UIControl in [exampleControl,
                                   widthSwitch,
                                   baselinesSwitch] {
            control.addAction(UIAction { [weak self] _ in
                self?.refreshExample()
            }, for: .valueChanged)
        }
    }

    private func localizeLesson() {
        jobsSetupGKNav(title: "Core Text 排版实验".tr)
        instruction.byText("切换示例和栏宽，打开基线辅助线，看看 Core Text 如何安排每一行。".tr)
        exampleControl.setTitle("段落".tr, forSegmentAt: 0)
        exampleControl.setTitle("行内图片".tr, forSegmentAt: 1)
        widthTitle.byText("窄栏".tr)
        widthSwitch.byAccessibilityLabel(widthTitle.text)
        baselineTitle.byText("显示基线".tr)
        baselinesSwitch.byAccessibilityLabel(baselineTitle.text)
        explanationTitle.byText("排版原理".tr)
        refreshExample()
    }

    private func refreshExample() {
        let includesAttachment = exampleControl.selectedSegmentIndex == 1
        sample.show(attachment: includesAttachment,
                    narrowColumn: widthSwitch.isOn,
                    baselines: baselinesSwitch.isOn)
        explanation.byText(includesAttachment
            ? "CTRunDelegate 提供图片宽度和基线高度。Core Text 预留位置，视图找到对应的 CTRun 再绘制图标。".tr
            : "CTFramesetter 按栏宽生成 CTFrame。每一行是 CTLine，基线决定字形从哪里绘制。每个 CTRun 包含一组使用相同属性的字形。".tr)
        updateAppearance()
    }

    private func updateAppearance() {
        let center = JobsThemeCenter.shared
        view.byBackgroundColor(center.resolvedColor(.backgroundPrimary))
        sample.byBackgroundColor(center.resolvedColor(.backgroundSecondary))
        let foreground = center.resolvedColor(.textPrimary)
        for label in [instruction,
                      widthTitle,
                      baselineTitle,
                      explanationTitle,
                      explanation] {
            label.byTextColor(foreground)
        }
        let accent = UIColor(hex: center.isDarkMode ? "#77D8C4" : "#0D6259") ?? .systemTeal
        widthSwitch.onTintColor = accent
        baselinesSwitch.onTintColor = accent
        sample.invalidateIntrinsicContentSize()
        sample.setNeedsDisplay()
    }
}
