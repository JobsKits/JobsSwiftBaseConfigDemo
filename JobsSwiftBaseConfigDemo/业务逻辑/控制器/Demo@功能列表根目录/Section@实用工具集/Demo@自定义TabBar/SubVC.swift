//
//  SubVC.swift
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

// MARK: - 示例子页（简化）
final class HomeVC: BaseVC {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "首页".tr)
    }
}

final class DiscountVC: BaseVC {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "优惠".tr)
    }
}

final class WalletVC: BaseVC {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "钱包".tr)
    }
}

final class FriendsVC: BaseVC {

    private lazy var exampleButton: UIButton = {
        UIButton.sys()
            .byAccessibilityIdentifier("jobs.friends.detail")
            .tr_setTitle("显示".tr, for: .normal)
            .tr_setTitle("隐藏".tr, for: .selected)
            .byTitleColor(JobsCor.systemBlue,
                          for: .normal)
            .byTitleColor(JobsCor.systemRed,
                          for: .selected)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .medium))
            .onTap { [weak self] sender in
                guard let self else {
                    return
                }
                DemoDetailVC()
                    .byData(DemoModel(id: 7,
                                      title: "详情".tr))
                    .onResult { id in
                        print("回来了 id=\(String(describing: id))")
                    }
                    .byPush(self)
                    .byCompletion {
                        print("❤️结束❤️")
                    }
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(gk_navigationBar.snp.bottom).offset(10)
                make.center.equalToSuperview()
                make.height.equalTo(44)
                make.width.equalTo(44)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "好友".tr)
        exampleButton.byAlpha(1)
    }
}

final class ActivityVC: BaseVC {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "活动".tr)
    }
}

final class ServiceVC: BaseVC {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "客服".tr)
    }
}
