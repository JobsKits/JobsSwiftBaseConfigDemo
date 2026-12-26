//
//  Demo@骨架屏视图.swift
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
import SkeletonView          // 骨架屏
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

// MARK: - 数据模型
struct User {

    let name: String
    let detail: String
    let color: UIColor
}
// MARK: - Demo VC
final class SkeletonViewDemoVC: BaseVC {

    // 状态
    private var data: [User] = []
    private var isLoading = true
    private var useGradient = true
    private var fetchTask: Task<Void, Never>?
    // Skeleton 配置
    private let gradient = SkeletonGradient(baseColor: JobsCor.systemGray5)
    // UI
    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .insetGrouped)
            .byBackgroundColor(JobsCor.systemGroupedBackground)
            .bySeparatorStyle(.none)
            .byRowHeight(UITableView.automaticDimension)
            .byEstimatedRowHeight(72)
            .byAccessibilityIdentifier("jobs.skeleton.table")
            .byRegisterCell(SkeletonUserCell.self)
            .byDataSource(self)
            .byDelegate(self)
            .bySkeletonable(YES)
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
                    make.left.right.bottom.equalTo(view.safeAreaLayoutGuide)
                } else {
                    make.edges.equalTo(view.safeAreaLayoutGuide)
                }
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "Demo@骨架屏视图".tr,
                       rightButtons: [UIButton.sys().byAccessibilityIdentifier("jobs.skeleton.reload")
                           /// 按钮图片@图文关系
                           .byImage("arrow.clockwise.circle".sysImg,
                                    for: .normal)
                           .byImage("arrow.clockwise.circle.fill".sysImg,
                                    for: .selected)
                           /// 事件触发@点按
                           .onTap { [weak self] sender in
                               guard let self else {
                    return
                }
                               sender.byToggleSelected()
                               simulateFetch()
                           },
                                      UIButton.sys().byAccessibilityIdentifier("jobs.skeleton.animation")
                                          /// 按钮图片@图文关系
                                          .byImage("waveform.path.ecg".sysImg,
                                                   for: .normal)
                                          .byImage("waveform.path.ecg".sysImg,
                                                   for: .selected)
                                          /// 事件触发@点按
                                          .onTap { [weak self] sender in
                                              guard let self else {
                    return
                }
                                              sender.byToggleSelected()
                                              // 动画模式在渐变滑动 & 脉冲之间切换
                                              useGradient.toggle()
                                              if isLoading {
                    refreshSkeletonAppearance()
                }
                                          }])
        view
            .byBackgroundColor(JobsCor.systemBackground)
            .bySkeletonable(YES) // 容器也打标，避免传导问题
        simulateFetch()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if isLoading && fetchTask == nil {
            simulateFetch()
        }
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        fetchTask?.cancel()
        fetchTask = nil
    }
}
// MARK: - UITableViewDataSource / UITableViewDelegate
extension SkeletonViewDemoVC: UITableViewDataSource,
                              UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        data.count
    }
    func numberOfSections(in tableView: UITableView) -> Int {
        1
    }
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let c = tableView.byDequeueReusableCell(withType: SkeletonUserCell.self,
                                                for: indexPath)
        if !isLoading && data.indices.contains(indexPath.row) {
            c.configure(with: data[indexPath.row])
        }
        return c
    }
}
// MARK: - Skeleton 数据源（关键）
extension SkeletonViewDemoVC: SkeletonTableViewDataSource {

    // 骨架期的占位行数
    func numSections(in collectionSkeletonView: UITableView) -> Int {
        1
    }
    func collectionSkeletonView(_ skeletonView: UITableView,
                                numberOfRowsInSection section: Int) -> Int {
        8
    }
    func collectionSkeletonView(_ skeletonView: UITableView,
                                cellIdentifierForRowAt indexPath: IndexPath) -> ReusableCellIdentifier {
        String(describing: SkeletonUserCell.self)
    }
}

extension SkeletonViewDemoVC {

    // MARK: - Skeleton 显隐
    private func refreshSkeletonAppearance() {
        if tableView.isSkeletonActive {
            tableView.hideSkeleton(reloadDataAfter: false, transition: .none)
        }
        if useGradient {
            // 渐变骨架：用 builder/sliding
            let anim = GradientDirection.leftRight.slidingAnimation()
            tableView.showAnimatedGradientSkeleton(usingGradient: gradient,
                                                   animation: anim,
                                                   transition: .crossDissolve(0.2))
        } else {
            // 纯色骨架：直接用内置“脉冲”，不要 builder
            tableView.showAnimatedSkeleton(transition: .crossDissolve(0.2))
        }
    }

    private func stopSkeletonAndReload() {
        isLoading = false
        tableView.hideSkeleton(reloadDataAfter: true,
                               transition: .crossDissolve(0.25))
    }
    // MARK: - 模拟网络
    private func simulateFetch() {
        fetchTask?.cancel()
        isLoading = true
        refreshSkeletonAppearance()
        fetchTask = Task { [weak self] in
            do {
                try await Task.sleep(nanoseconds: 2_000_000_000)
            } catch {
                return
            }
            guard let self, !Task.isCancelled else {
                return
            }
            self.fetchTask = nil
            self.data = Self.mockUsers(count: 20)
            self.stopSkeletonAndReload()
        }
    }

    private static func mockUsers(count: Int) -> [User] {
        let names = ["Alice",
                     "Bob",
                     "Cindy",
                     "David",
                     "Eva",
                     "Frank",
                     "Grace",
                     "Henry",
                     "Iris",
                     "Jack",
                     "Kate",
                     "Leo",
                     "Mia",
                     "Nina",
                     "Owen",
                     "Paul",
                     "Quinn",
                     "Ruby",
                     "Sam",
                     "Tina"]
        let descs = ["这是一段较短的简介。",
                     "这里是两行简介，展示骨架文本的多行效果。第二行用来填充视觉。",
                     "偏长的描述，目的是让 subtitleLabel 在骨架时出现 2 行以上，从而看到 lastLineFillPercent。"]
        func randColor() -> UIColor {
            let all: [UIColor] = [JobsCor.systemBlue,
                                  JobsCor.systemTeal,
                                  JobsCor.systemPink,
                                  JobsCor.systemOrange,
                                  JobsCor.systemPurple,
                                  JobsCor.systemGreen,
                                  JobsCor.systemIndigo,
                                  JobsCor.systemRed]
            return all.randomElement() ?? JobsCor.systemGray
        }
        return (0 ..< count).map { i in
            .init(name: names[i % names.count],
                  detail: descs[i % descs.count],
                  color: randColor())
        }
    }
}
