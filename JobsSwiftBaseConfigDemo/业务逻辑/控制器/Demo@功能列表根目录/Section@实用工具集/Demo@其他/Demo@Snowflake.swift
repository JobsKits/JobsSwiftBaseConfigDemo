//
//  Demo@Snowflake.swift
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
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具
//import JobsBy3rdTools
import JobsTextTools         // 文本布局与处理
import JobsSwiftBaseTools    // 基础工具封装

final class SnowflakeDemoVC: BaseVC {

    private let general = SnowflakeSwift(IDCID: 4,
                                         machineID: 30)
    // 结果展示
    private lazy var resultLabel: UILabel = {
        UILabel
            .jobsMake { _ in }
            .tr_setText("未开始".tr)
            .byTextColor(JobsCor.secondaryLabel)
            .byNumberOfLines(0)
            .byFont(JobsFont.systemFont(ofSize: 14))
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
                } else {
                    make.top.equalToSuperview().offset(10)
                }
                make.left.right.equalToSuperview().inset(20)
            }
    }()

    // 生成按钮
    private lazy var genButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("开始生成".tr, for: .normal)
            .tr_setTitle("生成中…".tr, for: .selected)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .semibold))
            .byContentEdgeInsets(.init(top: 12,
                                       left: 16,
                                       bottom: 12,
                                       right: 16))
            .byBackgroundColor(JobsCor.systemBlue)
            .byCornerRadius(12)
            .byMasksToBounds(YES)
            .byImage("bolt.fill".sysImg,
                     for: .normal)
            .byImagePlacement(.leading)
            .byTitleEdgeInsets(.init(top: 0,
                                     left: 6,
                                     bottom: 0,
                                     right: -6))
            .byCornerBadgeText("NEW") { cfg in
                cfg
                    .byOffset(.init(horizontal: -8,
                                    vertical: 8))
                    .byInset(.init(top: 2,
                                   left: 6,
                                   bottom: 2,
                                   right: 6))
                    .byBackgroundColor(JobsCor.systemRed)
                    .byFont(JobsFont.systemFont(ofSize: 11,
                                                weight: .bold))
            }
            .onTap { [weak self] _ in
                self?.runBenchmark()
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(self.resultLabel.snp.bottom).offset(16)
                make.left.right.equalToSuperview().inset(24)
                make.height.equalTo(48)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "雪花算法".tr)
        resultLabel.byVisible(YES)
        genButton.byVisible(YES)
    }

    // MARK: - 生成逻辑（放后台，避免卡 UI）
    private func runBenchmark() {
        guard genButton.jobs_effectiveState != .selected else {
            return
        } // 防抖
        genButton
            .bySelected(true)
            .byUserInteractionEnabled(false)
        let total = 1_000_000
        let start = Date()
        let startTS = Date().timeIntervalSince1970
        // UI 先更新一次
        resultLabel.byText("开始：\(startTS)\n正在生成 \(total) 个 ID…")
        DispatchQueue.global(qos: .userInitiated).async { [weak self] in
            guard let self else {
                return
            }
            var lastID: UInt64 = 0
            var failCount = 0
            for _ in 0 ..< total {
                if let id = self.general.nextID() {
                    lastID = id
                // 如需打印更多信息，可解注：
                // _ = self.general.time(id: id)
                // _ = self.general.IDC(id: id)
                // _ = self.general.machine(id: id)
                } else {
                    failCount &+= 1
                }
            }
            let end = Date()
            let endTS = end.timeIntervalSince1970
            let elapsed = end.timeIntervalSince(start)
            DispatchQueue.main.async {
                self.genButton
                    .bySelected(false)
                    .byUserInteractionEnabled(true)
                var text = ""
                text += "开始：\(startTS)\n结束：\(endTS)\n"
                text += String(format: "耗时：%.3f s\n",
                               elapsed)
                text += "总数：\(total)\n失败：\(failCount)\n"
                text += "最后一个ID：\(lastID)"
                self.resultLabel.byText(text)
                print(text) // 控制台也打一份
            }
        }
    }
}
