//
//  JobsAsyncUIKitUICollectionViewControllerExample.swift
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
    func showCollectionControllerExample() {
        let child = JobsAsyncUIKitControls.collectionViewController(layout: makeCollectionLayout())
        mountViewportChild(child)
        if let collectionView = child.collectionView {
            configuredCollection(collectionView).byReloadData()
        }
    }
}
