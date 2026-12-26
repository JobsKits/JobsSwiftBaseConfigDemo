//
//  JobsAsyncUIKitUISearchControllerExampleVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class JobsAsyncUIKitUISearchControllerExampleVC: JobsAsyncUIKitSystemControlVC, UISearchResultsUpdating {
    private lazy var search = JobsAsyncUIKitControls.searchController()
        .bySearchResults(updater: self, obscuresBackground: false, hidesNavigationBar: false)
        .bySearchBar { searchBar in
            searchBar.byPlaceholder("筛选水果")
        }
    private let fruits = ["Apple",
                          "Apricot",
                          "Banana",
                          "Peach"]

    override func viewDidLoad() {
        super.viewDidLoad()
        mountSearchController()
    }

    private func mountSearchController() {
        definesPresentationContext = true
        mount(search.searchBar, height: 56)
        showOutput(fruits.joined(separator: " · "))
    }

    func updateSearchResults(for searchController: UISearchController) {
        let query = searchController.searchBar.text ?? ""
        let matches = query.isEmpty ? fruits : fruits.filter { $0.localizedCaseInsensitiveContains(query) }
        showOutput(matches.isEmpty ? "没有匹配项目" : matches.joined(separator: " · "))
    }
}

private extension UISearchController {
    func bySearchResults(updater: UISearchResultsUpdating, obscuresBackground: Bool, hidesNavigationBar: Bool) -> Self {
        searchResultsUpdater = updater
        obscuresBackgroundDuringPresentation = obscuresBackground
        hidesNavigationBarDuringPresentation = hidesNavigationBar
        return self
    }

    func bySearchBar(_ configure: (UISearchBar) -> Void) -> Self {
        configure(searchBar)
        return self
    }
}
