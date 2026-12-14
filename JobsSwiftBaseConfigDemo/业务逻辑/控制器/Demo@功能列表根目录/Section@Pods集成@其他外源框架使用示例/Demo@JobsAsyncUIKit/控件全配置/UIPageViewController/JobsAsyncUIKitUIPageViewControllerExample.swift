//
//  JobsAsyncUIKitUIPageViewControllerExample.swift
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

extension JobsAsyncUIKitControllerSampleVC: UIPageViewControllerDataSource, UIPageViewControllerDelegate {
    func showPageController() {
        let controller = JobsAsyncUIKitControls.pageViewController(transitionStyle: .scroll, orientation: .horizontal)
            .byDataSource(self)
            .byDelegate(self)
            .byViewControllers([pages[0]], direction: .forward, animated: false)
        mountViewportChild(controller)
        showOutput("第 1 / \(pages.count) 页")
    }

    func pageViewController(_ pageViewController: UIPageViewController,
                            viewControllerBefore viewController: UIViewController) -> UIViewController? {
        guard let index = pages.firstIndex(of: viewController), index > 0 else {
            return nil
        }
        return pages[index - 1]
    }

    func pageViewController(_ pageViewController: UIPageViewController,
                            viewControllerAfter viewController: UIViewController) -> UIViewController? {
        guard let index = pages.firstIndex(of: viewController), index < pages.count - 1 else {
            return nil
        }
        return pages[index + 1]
    }

    func presentationCount(for pageViewController: UIPageViewController) -> Int {
        return pages.count
    }

    func presentationIndex(for pageViewController: UIPageViewController) -> Int {
        guard let current = pageViewController.viewControllers?.first else {
            return 0
        }
        return pages.firstIndex(of: current) ?? 0
    }

    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool,
                            previousViewControllers: [UIViewController], transitionCompleted completed: Bool) {
        if completed {
            showOutput("第 \(presentationIndex(for: pageViewController) + 1) / \(pages.count) 页")
        }
    }
}
