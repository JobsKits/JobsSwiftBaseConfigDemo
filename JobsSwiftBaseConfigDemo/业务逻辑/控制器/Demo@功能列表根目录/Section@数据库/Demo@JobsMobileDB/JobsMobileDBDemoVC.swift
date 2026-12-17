//
//  JobsMobileDBDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月15日，星期二.
//

import UIKit
import SwiftUI
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏
import JobsByUIKit           // UIKit 控件配置
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 宿主页面基类

final class JobsMobileDBDemoVC: BaseVC {
    private lazy var content = UIHostingController(rootView: JobsMobileDBDemoView())

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "JobsMobileDB")
        addChild(content)
        content.view.byAddTo(view) { [unowned self] make in
            make.top.equalTo(gk_navigationBar.snp.bottom)
            make.leading.trailing.equalTo(view.safeAreaLayoutGuide)
            make.bottom.equalToSuperview()
        }
        content.didMove(toParent: self)
    }
}
