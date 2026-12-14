//
//  LocalNotificationDemoVC.swift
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
import SnapKit                // 自动布局约束
import RxSwift                // 响应式事件流
import RxCocoa                // 界面响应式绑定
import Jobsl10n               // 界面本地化
import JobsByUIKit            // UIKit 控件与配置封装
import JobsSwiftDSL           // 链式配置扩展
import JobsTextTools          // 文本布局与处理
import JobsBy3rdTools         // 第三方组件的 Jobs 适配
import JobsInheritance        // 页面和控件基类
import JobsSwiftBaseDefines   // 基础常量与系统工具
import JobsLocalNotification  // 本地通知封装

final class LocalNotificationDemoVC: BaseVC {

    private lazy var btn: UIButton = {
        UIButton.sys()
        /// 背景色
        .byBackgroundColor(JobsCor.systemBlue,
                           for: .normal)
        /// 普通字符串@设置主标题
        .tr_setTitle("推送本地通知".tr, for: .normal)
            .byTitleColor(JobsCor.white,
                          for: .normal)
            .byCornerRadius(12)
            .byTitleFont(JobsFont.systemFont(ofSize: 17,
                                             weight: .medium))
        /// 普通@点按事件触发
        .onTap { [weak self] sender in
                guard let self else {
                    return
                }
                sender.byToggleSelected()
                JobsMakeLocalNotification().triggerLocalNotification(JobsLocalNotificationModel())
            }
            .byAddTo(view) { [unowned self] make in
                make.center.equalToSuperview()
                make.width.equalTo(280)
                make.height.equalTo(52)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "推送本地通知".tr)
        btn.byVisible(true)
        NotificationCenter.default.rx
            .notification(Notification.Name("IFReceivedSocketPush"))
            .observe(on: MainScheduler.instance) // 需要更新 UI 的话
        .subscribe(onNext: { [weak self] noti in
            })
            .disposed(by: disposeBag)
    }
}
