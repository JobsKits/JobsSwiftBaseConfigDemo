//
//  JobsAsyncUIKitUIRefreshControlExample.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import SnapKit               // 自动布局约束
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

extension JobsAsyncUIKitContainerDemoVC {
    func showRefreshExample() {
        let button = JobsAsyncUIKitControls.button(type: .system)
            .byConfiguration(UIButton.Configuration.tinted().byTitle("刷新"))
            .onTap { [weak self] _ in
                guard let self, !refreshControl.isRefreshing else {
                    return
                }
                refreshControl.beginRefreshing()
                finishRefresh(refreshControl, table: refreshTable)
            }
        mountViewport(refreshTable, accessory: button)
        showOutput("下拉或点按刷新")
    }

    func makeRefreshControl() -> UIRefreshControl {
        return JobsAsyncUIKitControls.refreshControl()
            .byTintColor(JobsCor.systemIndigo)
            .byAttributedTitle(NSAttributedString(string: "下拉刷新"))
            .onJobsChange { [weak self] (refresh: UIRefreshControl) in
                self?.finishRefresh(refresh, table: self?.refreshTable)
            }
    }

    private func finishRefresh(_ refresh: UIRefreshControl, table: UITableView?) {
        refreshCount += 1
        table?.reloadData()
        refresh.endRefreshing()
        showOutput("已刷新 \(refreshCount) 次")
    }
}

private extension UIRefreshControl {
    func byAttributedTitle(_ title: NSAttributedString?) -> Self {
        attributedTitle = title
        return self
    }
}
