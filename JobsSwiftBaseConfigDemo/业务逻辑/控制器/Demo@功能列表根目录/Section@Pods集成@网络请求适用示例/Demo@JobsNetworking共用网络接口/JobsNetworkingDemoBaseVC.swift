//
//  JobsNetworkingDemoBaseVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
import Jobsl10n              // 界面本地化
#endif
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsScale             // 界面尺寸与字号适配
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsNetworking        // 网络请求封装
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

// MARK: - 统一的 UI 骨架：TextView + Button（SnapKit）
class JobsNetworkingDemoBaseVC: BaseVC {

    lazy var runButton: UIButton = {
        UIButton.sys()
        /// 背景色
        .byBackgroundColor(JobsCor.systemBlue,
                           for: .normal)
        .byTitleColor(JobsCor.white,
                      for: .normal)
        /// 普通字符串@设置主标题
        .tr_setTitle("点我运行".tr, for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16,
                                             weight: .medium))
            .byAddTo(view) { [unowned self] make in
                make.centerX.equalTo(view)
                make.size.mas_equalTo(CGSizeMake(200.w,
                                                 44.h))
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
                }
            }
    }()

    lazy var textView: UITextView = {
        UITextView
            .jobsMake { _ in }
            .byFont(JobsFont.systemFont(ofSize: 16))
            .byKeyboardType(.default)
            .byEditable(NO)
            .bySelectable(true)
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byTextContainerInset(UIEdgeInsets(top: 12,
                                               left: 12,
                                               bottom: 12,
                                               right: 12))
            .byRoundedBorder(color: JobsCor.systemGray4,
                             width: 1,
                             radius: 8)
            .byPlaceHolder("这里显示请求结果".tr)
            .byPlaceHolderCor(JobsCor.blue)
            .byPlaceHolderFont(JobsFont.boldSystemFont(ofSize: 15))
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(runButton.mas_bottom).offset(12)
                make.leading.equalTo(view.safeAreaLayoutGuide).offset(16)
                make.trailing.equalTo(view.safeAreaLayoutGuide).inset(16)
                make.bottom.equalTo(view.safeAreaLayoutGuide).inset(16)
            }
            .byClipsToBounds(YES)
            .byCornerRadius(8.h)
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
    }

    func append(_ s: String) {
        onMainAsync {
            self.textView.byText((self.textView.text ?? "") + s)
            self.textView.scrollRangeToVisible(NSRange(location: max(0,
                                                                     self.textView.text.count - 1),
                                                       length: 1))
        }
    }
}

struct DemoAuthHook: JobsHeaderHook {

    func headers(for request: JobsRequest) -> [String : String] {
        [
            "Authorization": "Bearer xxx"
        ]
    }
}
