//
//  JobsAsyncUIKitUISearchBarExample.swift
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

extension JobsAsyncUIKitInputControlVC: UISearchBarDelegate {
    func showSearchBar() {
        let search = JobsAsyncUIKitControls.searchBar()
            .byPlaceholder("查找期间")
            .bySearchBarStyle(.minimal)
            .byScopeButtonTitles(["全部",
                                  "精选"])
            .byShowsScopeBar(true)
            .byShowsCancelButton(true)
            .byDelegate(self)
        mount(search)
        showOutput(options.joined(separator: "、"))
    }

    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        let results = options.filter { searchText.isEmpty || $0.localizedCaseInsensitiveContains(searchText) }
        showOutput(results.isEmpty ? "没有匹配结果" : results.joined(separator: "、"))
    }

    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.byText(nil)
        searchBar.resignFirstResponder()
        showOutput(options.joined(separator: "、"))
    }
}
