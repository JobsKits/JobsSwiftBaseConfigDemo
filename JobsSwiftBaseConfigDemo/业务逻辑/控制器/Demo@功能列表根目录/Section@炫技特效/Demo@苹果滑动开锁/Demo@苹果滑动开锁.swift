//
//  Demo@苹果滑动开锁.swift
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
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsInheritance       // 页面和控件基类
import JobsGestureUnlock     // 手势解锁控件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class SlideToUnlockDemoVC: BaseVC {

    private lazy var slideView: SlideToUnlockView = {
        SlideToUnlockView()
            .byAccessibilityIdentifier("jobs.gesture.slideUnlock")
            .byBackgroundColor(JobsCor.clear)
        //            .byDirection(.rightToLeft)      // 从右往左滑动解锁
        .bySkeletonEnabled(true)          // 开启骨架屏闪动
        .byOnUnlock { [weak self] in
                guard let self else {
                    return
                }
                print("✅ 已滑到最右侧，执行解锁 block")
                goBack(nil)
            }
            .byAddTo(view) { [unowned self] make in
                make.center.equalToSuperview()
                make.width.equalTo(260)
                make.height.equalTo(56)
            }
    }()

    private lazy var dependencyCard: UIView = { [unowned self] in
        UIView
            .jobsMake { _ in }
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(14)
            .byMasksToBounds(YES)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(slideView.snp.bottom).offset(32)
                make.left.right.equalToSuperview().inset(24)
            }
    }()

    private lazy var dependencyLabel: UILabel = { [unowned self] in
        UILabel
            .jobsMake { _ in }
            .byText("""
            ① Demo 页面 · SlideToUnlockDemoVC
            ② 交互组件 · JobsGestureUnlock / SlideToUnlockView
            ③ 流光底层 · JobsByUIKit / UIView Shimmer
            """)
            .byTextColor(JobsCor.secondaryLabel)
            .byFont(JobsFont.systemFont(ofSize: 13,
                                        weight: .medium))
            .byNumberOfLines(0)
            .byLineBreakMode(.byWordWrapping)
            .byAddTo(dependencyCard) { make in
                make.edges.equalToSuperview().inset(16)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        slideView.byVisible(YES)
        dependencyLabel.byVisible(YES)
    }
}
