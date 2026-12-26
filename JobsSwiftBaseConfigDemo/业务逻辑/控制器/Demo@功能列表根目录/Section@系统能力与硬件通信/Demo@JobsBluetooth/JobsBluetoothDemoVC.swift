//
//  JobsBluetoothDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年7月13日，星期一.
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
import JobsBluetooth         // 蓝牙操作封装
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

/// JobsBluetooth 全能力目录。真实设备和 Mock 设备共用同一套上层调用。
final class JobsBluetoothDemoVC: BaseVC {

    private let features = ["蓝牙状态与权限",
                            "扫描配置",
                            "扫描过滤与去重",
                            "实时 RSSI",
                            "单设备连接",
                            "多设备并发连接",
                            "Service / Characteristic / Descriptor 浏览",
                            "Read",
                            "Write With Response",
                            "Write Without Response",
                            "Notify 开启与关闭",
                            "MTU 与自动分包",
                            "命令队列",
                            "超时与重试",
                            "自动重连",
                            "主动断开与异常断开",
                            "前后台与状态恢复",
                            "Device Profile",
                            "协议 Encoder / Decoder",
                            "CRC 校验策略",
                            "初始化握手",
                            "Mock 蓝牙设备",
                            "数据录制与回放",
                            "错误与诊断日志",
                            "Swift DSL",
                            "Objective-C Facade 设计",
                            "OTA 扩展接口",
                            "未知协议占位接入"]
    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .insetGrouped)
            .byAccessibilityIdentifier("jobs.list.JobsBluetoothDemoVC")
            .byDataSource(self)
            .byDelegate(self)
            .byRowHeight(76)
            .byRegisterCell(UITableViewCell.self)
            .byBackgroundColor(JobsCor.systemGroupedBackground)
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(gk_navigationBar.snp.bottom)
                }
                else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
                }
                make.left.right.bottom.equalToSuperview()
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "JobsBluetooth 全能力".tr)
        tableView.byVisible(true)
    }
}

extension JobsBluetoothDemoVC: UITableViewDataSource,
                               UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        features.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let title = "\(indexPath.row + 1). \(features[indexPath.row])"
        let subTitle = indexPath.row == 21 ? "进入详情页，模拟器可直接运行" : "进入独立功能详情页"
        return tableView
            .byDequeueReusableCell(withType: UITableViewCell.self,
                                   for: indexPath)
            .byAccessibilityIdentifier("jobs.route.JobsBluetoothDemoVC.feature.\(indexPath.row)")
            .byContentConfiguration { content in
                content = UIListContentConfiguration
                    .jobsSubtitleCell(text: title,
                                      secondary: subTitle)
                    .byTextFont(JobsFont.systemFont(ofSize: 17,
                                                    weight: .semibold))
                    .bySecondaryFont(JobsFont.systemFont(ofSize: 13,
                                                         weight: .regular))
                    .byTextLines(1)
                    .bySecondaryLines(1)
                    .byPrimarySecondaryVerticalPadding(3)
            }
            .byTitleCor(JobsCor.label)
            .byDetailTitleCor(JobsCor.secondaryLabel)
            .byAccessoryType(.disclosureIndicator)
            .byBackgroundColor(JobsCor.secondarySystemGroupedBackground)
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath,
                              animated: true)
        navigationController?.pushViewController(JobsBluetoothFeatureDemoVC(featureIndex: indexPath.row,
                                                                            featureTitle: features[indexPath.row]),
                                                 animated: true)
    }
}
