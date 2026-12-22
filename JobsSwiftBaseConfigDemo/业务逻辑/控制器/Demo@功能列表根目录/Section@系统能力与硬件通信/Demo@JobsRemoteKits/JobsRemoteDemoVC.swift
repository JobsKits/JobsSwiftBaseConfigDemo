//
//  JobsRemoteDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月20日，星期日.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import WebKit
import SnapKit               // 安全区约束
import GKNavigationBarSwift  // 自定义导航栏
import JobsByUIKit           // 宿主控件
import JobsSwiftDSL          // WebKit 配置与页面挂载
import JobsInheritance       // 宿主页面基类

final class JobsRemoteDemoVC: BaseVC {

    private lazy var practice = WKWebView.make(configuration: WKWebViewConfiguration().byWebsiteDataStore(.nonPersistent()))
        .byAddTo(view) { [unowned self] make in
            make.top.equalTo(gk_navigationBar.snp.bottom)
            make.leading.trailing.bottom.equalTo(view.safeAreaLayoutGuide)
        }

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "JobsRemoteKits")
        guard let file = Bundle.main.url(forResource: "JobsRemoteKitsDemo",
                                         withExtension: "html") else {
            practice.loadHTMLString("<h1>JobsRemoteKitsDemo.html ?</h1>",
                                    baseURL: nil)
            return
        }
        practice.byLoadFileURL(file,
                               allowingReadAccessTo: file)
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        practice.jobsEval("document.getElementById('stop')?.click()")
    }
}
