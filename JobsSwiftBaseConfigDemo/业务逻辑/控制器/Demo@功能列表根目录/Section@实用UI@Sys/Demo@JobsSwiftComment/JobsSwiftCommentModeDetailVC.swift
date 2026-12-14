//
//  JobsSwiftCommentModeDetailVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年7月7日，星期二.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsScale             // 界面尺寸与字号适配
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 页面和控件基类
import JobsSwiftComment      // 评论界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

class JobsSwiftCommentModeDetailVC: BaseVC {

    var mode: JobsSwiftCommentMode = .netEase
    var popupStyle = false
    var replyDetailStyle = false
    var commentArr: [JobsSwiftCommentModel] = []
    var popUpHeight: CGFloat = 0 {
        didSet {
            updatePreferredContentSizeIfNeeded()
        }
    }

    private var demoRefreshCount = 0
    private var demoLoadMoreCount = 0
    private var replyDetailViewController: JobsSwiftCommentModeDetailVC?
    private lazy var closeButton: UIButton = {
        UIButton.sys()
            .byFrame(CGRect(x: 0,
                            y: 0,
                            width: 44.w,
                            height: 44.h))
            .byTintColor(JobsCor.label)
            .byImage("xmark".sysImg.withRenderingMode(.alwaysTemplate),
                     for: .normal)
            .byContentEdgeInsets(.zero)
            .onTap { [weak self] _ in
                self?.dismiss(animated: true)
            }
    }()

    private lazy var commentView: JobsSwiftCommentView = {
        JobsSwiftCommentView(config: commentConfig())
            .byComments(commentArr)
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(gk_navigationBar.snp.bottom)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
                }
                make.left.right.bottom.equalToSuperview()
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        setupNavigation()
        updatePreferredContentSizeIfNeeded()
        commentView.byVisible(true)
        #if DEBUG
        if ProcessInfo.processInfo.arguments.contains("--jobs-coverage-route") {
            let page = replyDetailStyle
                ? "reply.\(commentArr.first?.messageID ?? "missing")"
                : "main"
            view.byAccessibilityIdentifier("jobs.comment.page.\(mode).\(page)")
        }
        #endif
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        updatePreferredContentSizeIfNeeded()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        updatePreferredContentSizeIfNeeded()
    }
}

private extension JobsSwiftCommentModeDetailVC {

    func setupNavigation() {
        byTitle(titleText)
        if popupStyle {
            jobsSetupGKNav(title: titleText,
                           rightButtons: [closeButton])
        } else {
            jobsSetupGKNav(title: titleText)
        }
    }

    func commentConfig() -> JobsSwiftCommentConfig {
        let config = JobsSwiftCommentConfig.defaultConfig
        config.mode = mode
        config.title = titleText
        config.showsReplyEntrance = !replyDetailStyle
        bindRefresher(by: config)
        config.commentSelectedBlock = { [weak self] comment in
            guard let self else {
                return
            }
            if self.mode == .toutiao, !comment.children.isEmpty, !self.replyDetailStyle {
                self.openReplyPage(by: comment)
            } else {
                print("点击评论：\(comment.messageID)")
            }
        }
        config.replySelectedBlock = { [weak self] comment in
            guard let self else {
                return
            }
            if self.mode == .toutiao, !comment.children.isEmpty, !self.replyDetailStyle {
                self.openReplyPage(by: comment)
            } else {
                print("点击回复入口：\(comment.messageID)")
            }
        }
        return config
    }

    func bindRefresher(by config: JobsSwiftCommentConfig) {
        guard mode == .netEase || mode == .custom else {
            config.enablesPullRefresh = false
            config.enablesLoadMore = false
            return
        }
        config.pullRefreshBlock = { [weak self] commentView in
            self?.pullRefresh(by: commentView)
        }
        config.loadMoreBlock = { [weak self] commentView in
            self?.loadMore(by: commentView)
        }
    }

    func pullRefresh(by commentView: JobsSwiftCommentView) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) { [weak self, weak commentView] in
            guard let self, let commentView else {
                return
            }
            self.demoRefreshCount += 1
            self.commentArr.insert(self.demoGeneratedComment(action: "refresh",
                                                             index: self.demoRefreshCount),
                                   at: 0)
            commentView.reloadWithComments(self.commentArr)
            commentView.endPullRefresh()
        }
    }

    func loadMore(by commentView: JobsSwiftCommentView) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) { [weak self, weak commentView] in
            guard let self, let commentView else {
                return
            }
            self.demoLoadMoreCount += 1
            self.commentArr.append(
                self.demoGeneratedComment(action: "loadMore",
                                          index: self.demoLoadMoreCount)
            )
            commentView.reloadWithComments(self.commentArr)
            commentView.endLoadMore()
        }
    }

    func demoGeneratedComment(action: String,
                              index: Int) -> JobsSwiftCommentModel {
        let isRefresh = action == "refresh"
        let nickname = isRefresh ? "刷新来的评论" : "加载来的评论"
        let content = isRefresh
            ? "这条是下拉刷新插入的新一级评论，用来验证模式一/三的刷新入口。"
            : "这条是上拉加载追加的新一级评论，用来验证模式一/三的加载入口。"
        return JobsSwiftCommentModel.comment(messageID: "c-\(action)-\(mode.rawValue)-\(index)",
                                             nickname: "\(nickname)\(index)",
                                             replyID: "news-20260706",
                                             publishTime: "刚刚",
                                             content: content,
                                             device: "JobsSwiftRefresher",
                                             location: "深圳")
    }

    func openReplyPage(by comment: JobsSwiftCommentModel) {
        replyDetailViewController = JobsSwiftCommentReplyDetailVC()
        replyDetailViewController?.mode = .toutiao
        replyDetailViewController?.replyDetailStyle = true
        replyDetailViewController?.commentArr = [comment]
        if let replyDetailViewController {
            navigationController?.pushViewController(replyDetailViewController,
                                                     animated: true)
        }
    }

    var titleText: String {
        if replyDetailStyle {
            guard let comment = commentArr.first, !comment.nickname.isEmpty else {
                return "评论回复"
            }
            return "\(comment.nickname) 的回复"
        }
        return JobsSwiftCommentConfig.title(by: mode)
    }

    func updatePreferredContentSizeIfNeeded() {
        guard popupStyle else {
            return
        }
        let available = presentingViewController?.view.bounds.size ?? view.bounds.size
        guard available.width > 0, available.height > 0 else {
            return
        }
        let size = CGSize(width: available.width,
                          height: available.height * 0.62)
        if preferredContentSize != size {
            preferredContentSize = size
        }
    }
}

// 回复详情是独立页面类型，避免同类页面防重逻辑拦截正常的主列表 → 回复导航。
private final class JobsSwiftCommentReplyDetailVC: JobsSwiftCommentModeDetailVC {}
