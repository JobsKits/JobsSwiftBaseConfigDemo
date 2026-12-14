//
//  AppDelegate+JobsDebugPanel.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年10月5日，星期一.
//

#if DEBUG
import UIKit
import JobsByUIKit      // UIKit 控件与配置封装
import JobsDebugPanel   // 调试入口与面板
import JobsNetworking   // 网络请求封装
import JobsInheritance  // 页面和控件基类

extension AppDelegate {

    func setupDebugPanel() {
        JobsDebugPanel.shared
            .byEnvironments([
                JobsDebugEnvironment()
                    .byIdentifier("local")
                    .byTitle("本地 Mock".tr)
                    .byBaseURL("http://127.0.0.1:18080"),
                JobsDebugEnvironment()
                    .byIdentifier("httpbin")
                    .byTitle("公共测试".tr)
                    .byBaseURL("https://httpbin.org"),
                JobsDebugEnvironment()
                    .byIdentifier("postman")
                    .byTitle("联调测试".tr)
                    .byBaseURL("https://postman-echo.com")
            ])
            .byEnvironmentDidChange { environment in
                JobsNetworkingDebugEnvironment.shared.byBaseURL(environment.baseURL)
            }
            .byAddAction(
            JobsDebugAction()
                .byTitle("调试面板使用示例".tr)
                .byAction { source in
                source.navigationController?.pushViewControllerByAnimated(JobsDebugPanelDemoVC())
            }
        )
            .byAddAction(
            JobsDebugAction()
                .byTitle("查看当前环境".tr)
                .byAction { source in
                let environment = JobsDebugPanel.shared.selectedEnvironment
                let message = "\(environment?.title ?? "未配置")\n\(environment?.urlString ?? "")"
                UIAlertController.makeAlert("当前网络环境",
                                            message)
                    .byAddAction(title: "知道了")
                    .byPresent(source,
                               animated: true)
            }
        )
            .byStart()
    }
}
#endif
