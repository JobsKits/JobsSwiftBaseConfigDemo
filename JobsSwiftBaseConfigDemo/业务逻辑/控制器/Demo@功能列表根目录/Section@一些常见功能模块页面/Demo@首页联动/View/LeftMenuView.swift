//
//  LeftMenuView.swift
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
import JobsSwiftBaseDefines  // 基础常量与系统工具

struct LeftMenuItem {

    let icon: String
    let title: String
}

final class LeftMenuView: UIView {

    private let items: [LeftMenuItem]
    private(set) var selectedIndex: Int
    var selectionChanged: ((Int) -> Void)?
    var currentTitle: String {
        items[selectedIndex].title
    }

    private lazy var tableView: UITableView = {
        let table = UITableView(frame: .zero,
                    style: .plain)
        table.jobs_emptyAutoDisabled = true
        return table
            .byDataSource(self)
            .byDelegate(self)
            .byRegisterCell(LeftMenuCell.self)
            .byRowHeight(UITableView.automaticDimension)
            .byEstimatedRowHeight(64)
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .bySeparatorStyle(.none)
            .byNoContentInsetAdjustment()
            .byAddTo(self) { make in
                make.edges.equalToSuperview()
            }
    }()

    init(items: [LeftMenuItem],
         defaultIndex: Int) {
        self.items = items
        self.selectedIndex = defaultIndex
        super.init(frame: .zero)
        self.byBackgroundColor(JobsCor.secondarySystemBackground)
        // 右侧 0.5 分隔线
        UIView
            .jobsMake { _ in }
            .byBackgroundColor(JobsCor.quaternaryLabel)
            .byAddTo(self) { make in
                make.top.bottom.trailing.equalToSuperview()
                make.width.equalTo(0.5)
            }
        DispatchQueue.main.async { [weak self] in
            self?.tableView.selectRow(at: IndexPath(row: defaultIndex,
                                                    section: 0),
                                      animated: false,
                                      scrollPosition: .none)
        }
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension LeftMenuView: UITableViewDataSource,
                        UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        items.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let m = items[indexPath.row]
        return (tableView.byDequeueReusableCell(withType: LeftMenuCell.self,
                                                for: indexPath) as LeftMenuCell)
            .byMenu(icon: m.icon,
                    title: m.title,
                    selected: indexPath.row == selectedIndex)
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        selectedIndex = indexPath.row
        tableView.reloadData()
        selectionChanged?(indexPath.row)
    }


}

extension LeftMenuView {

    /// 左侧菜单选中变化（链式）
    @discardableResult
    func onSelectionChanged(_ handler: @escaping (Int) -> Void) -> Self {
        self.selectionChanged = handler
        return self
    }
}
