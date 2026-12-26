//
//  Demo@倒计时.swift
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
import SnapKit                 // 自动布局约束
import GKNavigationBarSwift    // 自定义导航栏与页面转场
import Jobsl10n                // 界面本地化
import JobsToast               // 短时提示
import JobsByUIKit             // UIKit 控件与配置封装
import JobsSwiftDSL            // 链式配置扩展
import JobsTextTools           // 文本布局与处理
import JobsBy3rdTools          // 第三方组件的 Jobs 适配
import JobsInheritance         // 页面和控件基类
import JobsCountdownButton     // 倒计时按键
import JobsSwiftBaseDefines    // 基础常量与系统工具
import JobsSwiftNumberStepper  // 数字步进控件

final class JobsCountdownDemoVC: BaseVC {

    /// 外层滚动视图
    private lazy var scrollView: UIScrollView = { [unowned self] in
        UIScrollView
            .jobsMake { _ in }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(gk_navigationBar.snp.bottom).offset(10)
                make.left.right.bottom.equalTo(view.safeAreaLayoutGuide)
            }
    }()
    /// 内容容器，用来放所有标题和按钮
    private lazy var contentView: UIView = { [unowned self] in
        UIView
            .jobsMake { _ in }
            .byAddTo(scrollView) { [unowned self] make in
                make.edges.equalToSuperview()
                make.width.equalTo(scrollView.snp.width)
            }
    }()
    private lazy var introLabel = UILabel
        .jobsMake { _ in }
        .byText("设置只在当前页面有效。倒计时期间无法重复点击。".tr)
        .byFont(UIFont.preferredFont(forTextStyle: .body))
        .byTextColor(JobsCor.label)
        .byNumberOfLines(0)
        .byAccessibilityIdentifier("jobs.countdown.intro")
        .byAddTo(contentView) { make in
            make.top.equalToSuperview().offset(12)
            make.left.right.equalToSuperview().inset(24)
        }

    private lazy var prefixField = makeTextSetting(title: "前缀".tr,
                                                    value: "倒计时".tr,
                                                    identifier: "jobs.countdown.prefix")
    private lazy var suffixField = makeTextSetting(title: "后缀".tr,
                                                    value: "秒后再次发送验证码".tr,
                                                    identifier: "jobs.countdown.suffix")
    private lazy var startStepper = makeSecondsSetting(title: "起始秒数".tr,
                                                         value: 7,
                                                         identifier: "jobs.countdown.start-value")
    private lazy var endStepper = makeSecondsSetting(title: "结束秒数".tr,
                                                       value: 0,
                                                       identifier: "jobs.countdown.end-value")

    private lazy var settingsStack = UIStackView(arrangedSubviews: [makeSettingsLabel("前缀".tr),
                                                                    prefixField,
                                                                    makeSettingsLabel("后缀".tr),
                                                                    suffixField,
                                                                    makeSecondsRow(title: "起始秒数".tr,
                                                                                   stepper: startStepper),
                                                                    makeSecondsRow(title: "结束秒数".tr,
                                                                                   stepper: endStepper)])
    .byAxis(.vertical)
    .bySpacing(10)
    .byAddTo(contentView) { [unowned self] make in
        make.top.equalTo(introLabel.snp.bottom).offset(14)
        make.left.right.equalToSuperview().inset(24)
    }

    @available(iOS 15.0, *)
    private lazy var button1Basic: UIButton = {
        UIButton.sys()
            .byBackgroundColor(UIColor(red: 0.09, green: 0.34, blue: 0.66, alpha: 1),
                               for: .normal)
            .tr_setTitle("获取验证码".tr, for: .normal)
            .byTitleColor(JobsCor.white, for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16, weight: .semibold))
            .byAccessibilityIdentifier("jobs.countdown.button")
            .byCountdown { cfg in
                cfg.renderOnInit = false
            }
            .onTap { [weak self] sender in
                self?.startCountdown(on: sender)
            }
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(settingsStack.snp.bottom).offset(12)
                make.left.right.equalToSuperview().inset(24)
                make.height.greaterThanOrEqualTo(54)
            }
    }()

    @available(iOS 15.0, *)
    private lazy var statusLabel = UILabel
        .jobsMake { _ in }
        .byTextColor(JobsCor.secondaryLabel)
        .byFont(UIFont.preferredFont(forTextStyle: .subheadline))
        .byNumberOfLines(0)
        .byAccessibilityIdentifier("jobs.countdown.status")
        .byAddTo(contentView) { [unowned self] make in
            make.top.equalTo(button1Basic.snp.bottom).offset(6)
            make.left.right.equalToSuperview().inset(24)
        }

    private func makeSettingsLabel(_ title: String) -> UILabel {
        let label = UILabel
            .jobsMake { _ in }
            .byText(title)
            .byFont(UIFont.preferredFont(forTextStyle: .subheadline))
            .byTextColor(JobsCor.label)
            .byNumberOfLines(0)
        label.adjustsFontForContentSizeCategory = true
        return label
    }

    private func makeTextSetting(title: String,
                                 value: String,
                                 identifier: String) -> UITextField {
        let field = UITextField
            .jobsMake { _ in }
            .byText(value)
            .byPlaceholder(title)
            .byTextColor(JobsCor.label)
            .byBorderStyle(.roundedRect)
            .byAccessibilityIdentifier(identifier)
        field.accessibilityLabel = title
        field.snp.makeConstraints { make in
            make.height.greaterThanOrEqualTo(44)
        }
        return field
    }

    private func makeSecondsSetting(title: String,
                                    value: Int,
                                    identifier: String) -> JobsSwiftNumberStepper {
        let stepper = JobsSwiftNumberStepper().configure(value: value,
                                                        minimumValue: 0,
                                                        maximumValue: 3600)
        stepper.accessibilityIdentifier = identifier
        stepper.textField.accessibilityLabel = title
        return stepper
    }

    private func makeSecondsRow(title: String, stepper: JobsSwiftNumberStepper) -> UIStackView {
        UIStackView(arrangedSubviews: [makeSettingsLabel(title),
                                       stepper])
            .byAxis(.horizontal)
            .byAlignment(.center)
            .bySpacing(8)
    }

    @available(iOS 15.0, *)
    private func startCountdown(on button: UIButton) {
        guard let controller = button.jobsCountdownController, !controller.isRunning else {
            return
        }
        view.endEditing(true)
        let start = startStepper.value
        let end = endStepper.value
        guard start > end else {
            statusLabel.byText("起始秒数必须大于结束秒数".tr)
            return
        }
        let prefix = prefixField.text ?? ""
        let suffix = suffixField.text ?? ""
        let spacer = prefix.isEmpty ? "" : " "
        controller.config.mode = .down(from: start - end)
        controller.config.renderOnInit = true
        controller.config.renderConfiguration = { [weak button] remaining, base in
            let title = "\(prefix)\(spacer)\(remaining + end)\(suffix)"
            button?.accessibilityLabel = title
            var configuration = base
            configuration.title = title
            configuration.titleLineBreakMode = .byWordWrapping
            return configuration
        }
        controller.config.onFinish = { [weak self] finishedButton, _ in
            finishedButton.accessibilityLabel = nil
            guard let self else {
                return
            }
            self.setSettingsEnabled(true)
            self.statusLabel.byText("倒计时结束，可以重新获取验证码".tr)
        }
        statusLabel.byText(nil)
        setSettingsEnabled(false)
        controller.start()
    }

    private func setSettingsEnabled(_ enabled: Bool) {
        prefixField.isEnabled = enabled
        suffixField.isEnabled = enabled
        startStepper.isEnabled = enabled
        endStepper.isEnabled = enabled
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        if #available(iOS 15.0, *) {
            let buttons = [button1Basic,
                           button2Flash,
                           button3Up,
                           button4RenderOnInit,
                           button5RichText,
                           button6Attachment,
                           button7Locked]
            for button in buttons {
                if let controller = button.jobsCountdownController, controller.isRunning {
                    controller.stop()
                }
            }
            button1Basic.accessibilityLabel = nil
            setSettingsEnabled(true)
        }
    }

    // MARK: - 2️⃣ 每秒闪烁（背景交替颜色）
    @available(iOS 15.0, *)
    private lazy var title2Label: UILabel = { [unowned self] in
        UILabel
            .jobsMake { _ in }
            .byFont(JobsFont.systemFont(ofSize: 13,
                                        weight: .semibold))
            .tr_setText("2️⃣ 每秒换色闪烁".tr)
            .byTextColor(JobsCor.secondaryLabel)
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(statusLabel.snp.bottom).offset(24)
                make.left.right.equalToSuperview().inset(24)
            }
    }()

    @available(iOS 15.0, *)
    private lazy var button2Flash: UIButton = { [unowned self] in
        UIButton.sys()
            .byBackgroundColor(JobsCor.systemTeal,
                               for: .normal)
            .tr_setTitle("开始闪烁倒计时".tr, for: .normal)
            .tr_setTitle("开始闪烁倒计时".tr, for: .selected)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .selected)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .medium))
        /// 倒计时按钮核心配置
        .byCountdown { cfg in
                cfg.mode = .down(from: 20)
                cfg.renderConfiguration = { sec, base in
                    var c = base
                    c.title = "闪烁 \(sec)s"
                    c.baseBackgroundColor = (sec % 2 == 0) ? JobsCor.systemTeal : JobsCor.systemBlue
                    return c
                }
                cfg.onTick = { _, _, sec in
                    print("💡 闪烁中：\(sec)")
                }
            }
        /// 把「点击按钮」和「启动倒计时」自动绑定起来
        .byCountdownOnTapAuto()
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(title2Label.snp.bottom).offset(8)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(46)
            }
    }()
    // MARK: - 3️⃣ 0.5s 间隔上数
    @available(iOS 15.0, *)
    private lazy var title3Label: UILabel = { [unowned self] in
        UILabel
            .jobsMake { _ in }
            .byFont(JobsFont.systemFont(ofSize: 13,
                                        weight: .semibold))
            .tr_setText("3️⃣ 上数到 10（0.5s 间隔）".tr)
            .byTextColor(JobsCor.secondaryLabel)
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(button2Flash.snp.bottom).offset(24)
                make.left.right.equalToSuperview().inset(24)
            }
    }()

    @available(iOS 15.0, *)
    private lazy var button3Up: UIButton = { [unowned self] in
        UIButton.sys()
            .byBackgroundColor(JobsCor.systemGreen,
                               for: .normal)
            .tr_setTitle("0.5s 起步".tr, for: .normal)
            .tr_setTitle("0.5s 起步".tr, for: .selected)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .selected)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .medium))
        /// 倒计时按钮核心配置
        .byCountdown { cfg in
                cfg.mode = .up(to: 10)
                cfg.interval = 0.5
                cfg.renderConfiguration = { sec, base in
                    var c = base
                    c.title = "进度 \(sec)/10"
                    return c
                }
                cfg.onTick = { _, _, sec in
                    print("⚡️ 进度: \(sec)/10")
                }
            }
        /// 把「点击按钮」和「启动倒计时」自动绑定起来
        .byCountdownOnTapAuto()
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(title3Label.snp.bottom).offset(8)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(46)
            }
    }()
    // MARK: - 4️⃣ 进入即渲染（renderOnInit）
    @available(iOS 15.0, *)
    private lazy var title4Label: UILabel = { [unowned self] in
        UILabel
            .jobsMake { _ in }
            .byFont(JobsFont.systemFont(ofSize: 13,
                                        weight: .semibold))
            .tr_setText("4️⃣ 进入即渲染（renderOnInit）".tr)
            .byTextColor(JobsCor.secondaryLabel)
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(button3Up.snp.bottom).offset(24)
                make.left.right.equalToSuperview().inset(24)
            }
    }()

    @available(iOS 15.0, *)
    private lazy var button4RenderOnInit: UIButton = { [unowned self] in
        UIButton.sys()
            .byBackgroundColor(JobsCor.systemIndigo,
                               for: .normal)
            .tr_setTitle("进入已显示".tr, for: .normal)
            .tr_setTitle("进入已显示".tr, for: .selected)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .selected)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .medium))
        /// 倒计时按钮核心配置
        .byCountdown { cfg in
                cfg.mode = .down(from: 10)
                cfg.renderOnInit = true
                cfg.renderConfiguration = { sec, base in
                    var c = base
                    c.title = "剩余 \(sec)s"
                    return c
                }
            }
        /// 把「点击按钮」和「启动倒计时」自动绑定起来
        .byCountdownOnTapAuto()
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(title4Label.snp.bottom).offset(8)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(46)
            }
    }()
    // MARK: - 5️⃣ 富文本标题（JobsRichText）
    @available(iOS 15.0, *)
    private lazy var title5Label: UILabel = { [unowned self] in
        UILabel
            .jobsMake { _ in }
            .byFont(JobsFont.systemFont(ofSize: 13,
                                        weight: .semibold))
            .tr_setText("5️⃣ 富文本标题（JobsRichText）".tr)
            .byTextColor(JobsCor.secondaryLabel)
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(button4RenderOnInit.snp.bottom).offset(24)
                make.left.right.equalToSuperview().inset(24)
            }
    }()

    @available(iOS 15.0, *)
    private lazy var button5RichText: UIButton = { [unowned self] in
        UIButton.sys()
            .byBackgroundColor(JobsCor.systemPurple,
                               for: .normal)
            .tr_setTitle("富文本倒计时".tr, for: .normal)
            .tr_setTitle("富文本倒计时".tr, for: .selected)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .selected)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .medium))
        /// 倒计时按钮核心配置
        .byCountdown { cfg in
                cfg.mode = .down(from: 15)
                cfg.renderConfiguration = { sec, base in
                    var c = base
                    let ps = jobsMakeParagraphStyle {
                        $0.alignment = .center
                        $0.lineSpacing = 1.5
                    }
                    let runs: [JobsRichRun] = [JobsRichRun(.text("剩余 "))
                        .font(JobsFont.systemFont(ofSize: 16,
                                                  weight: .semibold))
                        .color(JobsCor.systemBlue),
                                               JobsRichRun(.text("\(sec)"))
                        .font(JobsFont.monospacedDigitSystemFont(ofSize: 16,
                                                                 weight: .bold))
                        .color(JobsCor.systemBlue)
                        .underline(.single,
                                   color: JobsCor.systemBlue),
                                               JobsRichRun(.text(" s"))
                        .font(JobsFont.systemFont(ofSize: 16))
                        .color(JobsCor.systemBlue)]
                    let ns = JobsRichText.make(runs,
                                               paragraphStyle: ps)
                    c.title = nil
                    c.attributedTitle = AttributedString(ns)
                    return c
                }
            }
        /// 把「点击按钮」和「启动倒计时」自动绑定起来
        .byCountdownOnTapAuto()
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(title5Label.snp.bottom).offset(8)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(46)
            }
    }()
    // MARK: - 6️⃣ 图标附件 + 文本富文本
    @available(iOS 15.0, *)
    private lazy var title6Label: UILabel = { [unowned self] in
        UILabel
            .jobsMake { _ in }
            .byFont(JobsFont.systemFont(ofSize: 13,
                                        weight: .semibold))
            .tr_setText("6️⃣ 附件 + 文本富文本".tr)
            .byTextColor(JobsCor.secondaryLabel)
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(button5RichText.snp.bottom).offset(24)
                make.left.right.equalToSuperview().inset(24)
            }
    }()

    @available(iOS 15.0, *)
    private lazy var button6Attachment: UIButton = { [unowned self] in
        UIButton.sys()
            .byBackgroundColor(JobsCor.systemPink,
                               for: .normal)
            .tr_setTitle("附件说明".tr, for: .normal)
            .tr_setTitle("附件说明".tr, for: .selected)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .selected)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .medium))
        /// 倒计时按钮核心配置
        .byCountdown { cfg in
                cfg.mode = .down(from: 8)
                cfg.renderConfiguration = { sec, base in
                    var c = base
                    let att = jobsMakeTextAttachment {
                        $0.image = "paperclip".sysImg(UIImage.SymbolConfiguration(pointSize: 14,
                                                                                  weight: .medium))
                    }
                    let runs: [JobsRichRun] = [JobsRichRun(.attachment(att,
                                                                       CGSize(width: 14,
                                                                              height: 14))),
                                               JobsRichRun(.text(" 附件 \(sec)s"))
                        .font(JobsFont.systemFont(ofSize: 14))
                        .color(JobsCor.white)]
                    let ps = jobsMakeParagraphStyle {
                        $0.alignment = .center
                    }
                    let ns = JobsRichText.make(runs,
                                               paragraphStyle: ps)
                    c.title = nil
                    c.attributedTitle = AttributedString(ns)
                    return c
                }
            }
        /// 把「点击按钮」和「启动倒计时」自动绑定起来
        .byCountdownOnTapAuto()
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(title6Label.snp.bottom).offset(8)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(46)
            }
    }()
    // MARK: - 7️⃣ 运行中锁定
    @available(iOS 15.0, *)
    private lazy var title7Label: UILabel = { [unowned self] in
        UILabel
            .jobsMake { _ in }
            .byFont(JobsFont.systemFont(ofSize: 13,
                                        weight: .semibold))
            .tr_setText("7️⃣ 运行中锁定".tr)
            .byTextColor(JobsCor.secondaryLabel)
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(button6Attachment.snp.bottom).offset(24)
                make.left.right.equalToSuperview().inset(24)
            }
    }()

    @available(iOS 15.0, *)
    private lazy var button7Locked: UIButton = { [unowned self] in
        UIButton.sys()
            .byBackgroundColor(JobsCor.systemOrange,
                               for: .normal)
            .tr_setTitle("运行中锁定".tr, for: .normal)
            .tr_setTitle("运行中锁定".tr, for: .selected)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .selected)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .medium))
        /// 倒计时按钮核心配置
        .byCountdown { cfg in
                cfg.mode = .down(from: 12)
                cfg.renderConfiguration = { sec, base in
                    var c = base
                    c.title = "剩余 \(sec)s"
                    return c
                }
            }
        /// 把「点击按钮」和「启动倒计时」自动绑定起来
        .byCountdownOnTapAuto()
            .byAddTo(contentView) { [unowned self] make in
                make.top.equalTo(title7Label.snp.bottom).offset(8)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(46)
            // 最后一个顺便把 contentView 的 bottom 撑开，保证 Scroll 正常滚动
                make.bottom.equalTo(contentView.snp.bottom).offset(-24)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(
            title: "倒计时按钮".tr
        )
        if #available(iOS 15.0, *) {
            introLabel.byVisible(YES)
            settingsStack.byVisible(YES)
            button1Basic.byVisible(YES)
            statusLabel.byVisible(YES)
            title2Label.byVisible(YES)
            button2Flash.byVisible(YES)
            title3Label.byVisible(YES)
            button3Up.byVisible(YES)
            title4Label.byVisible(YES)
            button4RenderOnInit.byVisible(YES)
            title5Label.byVisible(YES)
            button5RichText.byVisible(YES)
            title6Label.byVisible(YES)
            button6Attachment.byVisible(YES)
            title7Label.byVisible(YES)
            button7Locked.byVisible(YES)
        } else {
            UILabel
                .jobsMake { _ in }
                .byText("需要 iOS 15+ 的 UIButton.Configuration".tr)
                .byTextColor(JobsCor.secondaryLabel)
                .byTextAlignment(.center)
                .byAddTo(view) { make in
                    make.center.equalToSuperview()
                }
        }
    }
}
