//
//  JobsAsyncUIKitUITableViewHeaderFooterViewExample.swift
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
    func showTableHeaderExample() {
        let table = configuredTable(JobsAsyncUIKitControls.tableView(style: .grouped))
        mountViewport(table)
        showOutput("查看每组标题与独立复用的页眉。")
    }

    func configureTableHeader(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        guard let header = tableView.dequeueReusableHeaderFooterView(withIdentifier: tableHeaderKey) else {
            return nil
        }
        header.contentConfiguration = UIListContentConfiguration.groupedHeader()
            .byText("分组 \(section + 1)")
            .byImage("folder".sysImg)
        return header
    }
}
