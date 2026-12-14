//
//  Demo@被Push或者Present的次级页面.swift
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
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具
/// 示例模型，用于演示传参

struct DemoModel {

    let id: Int
    let title: String
}
// MARK: - 一个示例页面（用来被 push）
class DemoDetailVC: BaseVC {

    // ✅ 缓存任意类型的入参
    private var input: Any?
    private var demoNavigationTitle: String?

    override func loadView() {
        super.loadView()
        // ✅ 需要的再按类型拆
        if let id = input as? Int {
            print("收到 Int:",
                  id)
        }
        if let info = input as? [String: Any] {
            print("收到 Dictionary:",
                  info)
        }
        if let arr = input as? [Int] {
            print("收到 Array:",
                  arr)
        }
        if let any = input {
            print("收到任意数据:",
                  any)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(
            title: (demoNavigationTitle ?? "🍰 自定义高度 HalfSheet (320)").tr
        )
        UIButton.sys()
            .byAccessibilityIdentifier("jobs.demoDetail.close")
        // 普通文字：未选中状态标题
        .tr_setTitle("关闭".tr, for: .normal)
        // 字体统一
        .byTitleFont(JobsFont.boldSystemFont(ofSize: 16))
        // 点按事件（统一入口）
        .onTap { [weak self] sender in
                guard let self else {
                    return
                }
                goBack(input)
            }
            .byAddTo(view) { make in
                make.center.equalToSuperview()
            }
    }

    @discardableResult
    func byData(_ any: Any?) -> Self {
        input = any
        return self
    }

    @discardableResult
    func byNavigationTitle(_ title: String) -> Self {
        demoNavigationTitle = title
        return self
    }
}
// MARK: - 自定义半屏弹窗 VC（内容随便，这里示意）
class HalfSheetDemoVC: DemoDetailVC {

    override func viewDidLoad() {
        super.viewDidLoad()
        view
            .byBackgroundColor(JobsCor.systemBackground)
            .byCornerRadius(16)
            .byClipsToBounds(true)
        UILabel
            .jobsMake { _ in }
            .byText("".tr)
            .byFont(JobsFont.boldSystemFont(ofSize: 18))
            .byTextAlignment(.center)
            .byAddTo(view) { make in
                make.top.equalToSuperview().offset(20)
                make.centerX.equalToSuperview()
            }
    }
}
