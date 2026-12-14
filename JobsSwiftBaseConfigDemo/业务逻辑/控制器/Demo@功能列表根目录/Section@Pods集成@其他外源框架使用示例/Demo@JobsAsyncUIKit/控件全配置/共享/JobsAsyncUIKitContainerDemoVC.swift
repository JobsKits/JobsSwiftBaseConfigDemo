//
//  JobsAsyncUIKitContainerDemoVC.swift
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

final class JobsAsyncUIKitContainerDemoVC: JobsAsyncUIKitControlExampleVC, UITableViewDataSource,
    UITableViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    let specimenPrefix = "jobs.asyncUIKit.controls.specimen."
    private let rowKey = "row"
    let tableHeaderKey = UITableViewHeaderFooterView.className
    let collectionHeaderKey = "header"
    private let tileKey = "tile"
    private let listTileKey = "list"
    var refreshCount = 0

    lazy var refreshTable = configuredTable(JobsAsyncUIKitControls.tableView(style: .insetGrouped))
        .byRefreshControl(refreshControl)

    lazy var refreshControl = makeRefreshControl()

    override func viewDidLoad() {
        super.viewDidLoad()
        switch control {
        case .table:
            showTableExample()
        case .tableCell:
            showTableCellExample()
        case .tableHeader:
            showTableHeaderExample()
        case .refresh:
            showRefreshExample()
        case .scroll:
            showScrollableContent()
        case .collection:
            showCollectionExample()
        case .collectionCell:
            showCollectionCellExample()
        case .listCell:
            showCollectionListCellExample()
        case .collectionReusable:
            showCollectionReusableExample()
        case .stack:
            showStack()
        case .tableController:
            showTableControllerExample()
        case .collectionController:
            showCollectionControllerExample()
        default:
            break
        }
    }

    func configuredTable(_ table: UITableView) -> UITableView {
        return table.byDataSource(self)
            .byDelegate(self)
            .byAlwaysBounceVertical(true)
            .byRowHeight(UITableView.automaticDimension)
            .byEstimatedRowHeight(64)
            .bySectionHeaderHeight(UITableView.automaticDimension)
            .byEstimatedSectionHeaderHeight(42)
            .bySeparatorStyle(.singleLine)
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byRegisterCellOnID(CellCls: UITableViewCell.self, ID: rowKey)
            .byRegister(headerFooterViewClassType: UITableViewHeaderFooterView.self)
            .byAccessibilityIdentifier(specimenPrefix + control.rawValue)
    }

    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return control == .tableCell ? 3 : 6
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let content = UIListContentConfiguration.subtitleCell()
            .byText(title(for: indexPath))
            .bySecondaryText(control == .refresh ? "已刷新 \(refreshCount) 次" : "可选中的示例项目")
            .byImage("doc.text".sysImg)
            .byTintColor(JobsCor.systemIndigo)
            .byTextLines(0)
            .bySecondaryLines(0)
            .bySecondaryLineBreakMode(.byWordWrapping)
            .byPrimarySecondaryVerticalPadding(3)
        let cell = tableView.dequeueReusableCell(withIdentifier: rowKey, for: indexPath)
            .byAccessoryType(.disclosureIndicator)
        return JobsAsyncUIKitDemoAppearance.bind(cell, slot: "asyncDemo.list") { cell, center in
            let foreground = center.resolvedColor(.textPrimary)
            cell.byContentConfiguration(content
                .byTextColor(foreground)
                .bySecondaryColor(foreground.withAlphaComponent(0.68)))
        }
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        return configureTableHeader(tableView, viewForHeaderInSection: section)
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        showOutput("选中 \(title(for: indexPath))")
    }

    func makeCollectionLayout() -> UICollectionViewLayout {
        if control == .listCell {
            return UICollectionViewCompositionalLayout.list(using: .init(appearance: .insetGrouped))
        }
        let layout = UICollectionViewFlowLayout.jobsMake { _ in }
            .byMinimumLineSpacing(12)
            .byMinimumInteritemSpacing(12)
            .bySectionInset(UIEdgeInsets(top: 12, left: 16, bottom: 16, right: 16))
        if control == .collectionReusable {
            layout.byHeaderReferenceSize(CGSize(width: 1, height: 44))
                .byHeadersPinToVisibleBounds(true)
        }
        return layout
    }

    func configuredCollection(_ collection: UICollectionView) -> UICollectionView {
        return collection.byDataSource(self)
            .byDelegate(self)
            .byAlwaysBounceVertical(true)
            .byBackgroundColor(JobsCor.systemBackground)
            .byRegisterCell(UICollectionViewCell.self, reuseID: tileKey)
            .byRegisterCell(UICollectionViewListCell.self, reuseID: listTileKey)
            .byRegisterSupplementaryView(UICollectionReusableView.self,
                                         kind: UICollectionView.elementKindSectionHeader,
                                         reuseID: collectionHeaderKey)
            .byAccessibilityIdentifier(specimenPrefix + control.rawValue)
    }

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        guard let layout = collectionViewLayout as? UICollectionViewFlowLayout else {
            return .zero
        }
        let viewport = collectionView.bounds.inset(by: collectionView.adjustedContentInset).width
        let sectionWidth = viewport - layout.sectionInset.left - layout.sectionInset.right
        let spacing = layout.minimumInteritemSpacing
        let columns = min(4, max(1, floor((sectionWidth + spacing) / (132 + spacing))))
        let width = max(1, floor((sectionWidth - spacing * (columns - 1)) / columns))
        let lineHeight = JobsFont.preferredFont(forTextStyle: .headline,
                                               compatibleWith: collectionView.traitCollection).lineHeight
        return CGSize(width: width, height: max(96, ceil(lineHeight * 2 + 28)))
    }

    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return control == .collectionReusable ? 2 : 1
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return control == .collection || control == .collectionController ? 20 : 12
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let listStyle = control == .listCell
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: listStyle ? listTileKey : tileKey, for: indexPath)
        let content = UIListContentConfiguration.cell()
            .byText(title(for: indexPath))
            .byImage(listStyle ? "list.bullet".sysImg : nil)
        if let listCell = cell as? UICollectionViewListCell {
            listCell.accessories = [.disclosureIndicator()]
        }
        return JobsAsyncUIKitDemoAppearance.bind(cell, slot: "asyncDemo.collection") { cell, center in
            var themedContent = content.byTextColor(center.resolvedColor(.textPrimary))
            if !listStyle {
                themedContent = themedContent
                    .byTextFont(JobsFont.preferredFont(forTextStyle: .headline, compatibleWith: cell.traitCollection))
                    .byTextAlignment(.center)
                    .byTextLines(2)
                    .byDirectionalLayoutMargins(.init(top: 12, leading: 12, bottom: 12, trailing: 12))
            }
            cell.byContentConfiguration({ $0 = themedContent },
                                        automaticallyUpdates: cell.automaticallyUpdatesContentConfiguration)
            if !listStyle {
                let background = UIBackgroundConfiguration.clear()
                    .byBackgroundColor(center.resolvedColor(.backgroundSecondary))
                    .byCornerRadius(14)
                cell.byBackgroundConfiguration({ $0 = background },
                                               automaticallyUpdates: cell.automaticallyUpdatesBackgroundConfiguration)
            }
        }
    }

    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String,
                        at indexPath: IndexPath) -> UICollectionReusableView {
        return configureCollectionHeader(collectionView, viewForSupplementaryElementOfKind: kind, at: indexPath)
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        collectionView.deselectItem(at: indexPath, animated: true)
        showOutput("选中 \(title(for: indexPath))")
    }

    private func title(for indexPath: IndexPath) -> String {
        return "项目 \(indexPath.section + 1).\(indexPath.item + 1)"
    }

    func makeLabel(_ text: String) -> UILabel {
        return JobsAsyncUIKitControls.label()
            .byText(text)
            .byFont(JobsFont.preferredFont(forTextStyle: .body))
            .byTextColor(JobsCor.label)
            .byTextAlignment(.center)
            .byBackgroundColor(JobsCor.tertiarySystemBackground)
            .byCornerRadius(8)
            .byClipsToBounds()
    }
}
