//
//  JobsMediaGridDemoVC.swift
//  JobsSwiftBaseConfigDemo
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsMediaGrid         // 媒体网格与预览
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

class JobsMediaGridDemoVC: BaseVC {

    var pageTitle: String {
        return "UIKit 九宫格"
    }

    var gridPrefix: String {
        return "jobs.mediaGrid.demo.native"
    }

    private lazy var grid = makeGrid()
        .byPresenter(self)
        .byAccessibilityPrefix(gridPrefix)
        .byItems(demoItems())
        .byEditing(true)
        .byOnItemsChange { [weak self] items in
            self?.updateCount(items.count)
        }

    private lazy var editorSwitch = UISwitch.jobsMake { _ in }
        .byOn(true)
        .byAccessibilityLabel("编辑模式")
        .byAccessibilityIdentifier("jobs.mediaGrid.demo.editing")
        .onJobsChange { [weak self] (control: UISwitch) in
            self?.grid.byEditing(control.isOn)
        }

    private lazy var titleLabel = UILabel.jobsMake { label in
        label.byText("编辑模式")
            .byFont(JobsFont.preferredFont(forTextStyle: .headline))
            .byTextColor(JobsCor.label)
            .byAdjustsFontForContentSizeCategory()
            .byNumberOfLines(0)
    }

    private lazy var countLabel = UILabel.jobsMake { label in
        label.byFont(JobsFont.preferredFont(forTextStyle: .subheadline))
            .byTextColor(JobsCor.secondaryLabel)
            .byAdjustsFontForContentSizeCategory()
            .byAccessibilityIdentifier("jobs.mediaGrid.demo.count")
    }

    private lazy var controls = UIStackView.jobsMake { row in
        row.byAxis(.horizontal)
            .byAlignment(.center)
            .bySpacing(12)
            .byAddArrangedSubview(titleLabel)
            .byAddArrangedSubview(editorSwitch)
    }

    private lazy var content = UIStackView.jobsMake { column in
        column.byAxis(.vertical)
            .bySpacing(12)
            .byAddArrangedSubview(controls)
            .byAddArrangedSubview(countLabel)
            .byAddArrangedSubview(grid)
    }

    private lazy var scroll = UIScrollView.jobsMake { view in
        view.byAlwaysBounceVertical(true)
            .byShowsHorizontalScrollIndicator(false)
    }

    func makeGrid() -> JobsMediaGridView {
        return JobsMediaGridView()
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: pageTitle)
        view.byBackgroundColor(JobsCor.systemBackground)
        scroll.byAddTo(view) { make in
            make.leading.trailing.bottom.equalTo(self.view.safeAreaLayoutGuide)
            make.top.equalTo(self.view.jobs_hasVisibleTopBar()
                             ? self.gk_navigationBar.snp.bottom
                             : self.view.safeAreaLayoutGuide.snp.top)
        }
        content.byAddTo(scroll) { make in
            make.edges.equalTo(self.scroll.contentLayoutGuide).inset(20)
            make.width.equalTo(self.scroll.frameLayoutGuide).offset(-40)
        }
        updateCount(grid.items.count)
    }

    private func updateCount(_ count: Int) {
        countLabel.byText("\(count) / 9")
    }

    private func demoItems() -> [JobsMediaGridItem] {
        var items = [JobsMediaGridItem(kind: .image(AsyncMomentsContent.image(at: 0)))]
        if let animation = AsyncMomentsContent.animatedSample {
            items.append(JobsMediaGridItem(kind: .animatedImage(animation)))
        }
        if let video = JobsAppSplashVideo.url {
            items.append(JobsMediaGridItem(kind: .video(video)))
        }
        return items
    }
}
