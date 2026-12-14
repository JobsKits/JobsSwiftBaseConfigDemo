//
//  JobsAsyncUIKitUICollectionReusableViewExample.swift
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
    func showCollectionReusableExample() {
        let collection = configuredCollection(JobsAsyncUIKitControls.collectionView(layout: makeCollectionLayout()))
        mountViewport(collection)
        showOutput("垂直滚动可查看两组复用页眉。")
    }

    func configureCollectionHeader(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String,
                        at indexPath: IndexPath) -> UICollectionReusableView {
        let header = collectionView.dequeueReusableSupplementaryView(ofKind: kind,
                                                                       withReuseIdentifier: collectionHeaderKey,
                                                                       for: indexPath)
        if let title = header.subviews.first as? UILabel {
            title.byText("集合分组 \(indexPath.section + 1)")
        } else {
            makeLabel("集合分组 \(indexPath.section + 1)").byAddTo(header) { make in
                make.edges.equalToSuperview()
            }
        }
        return header
    }
}
