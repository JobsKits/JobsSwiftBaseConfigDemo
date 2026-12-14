//
//  JobsAsyncUIKitMomentsVC.swift
//  JobsSwiftBaseConfigDemo
//  Created by Jobs on 2026年12月3日，星期四.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif
import SnapKit                 // 自动布局约束
import GKNavigationBarSwift    // 自定义导航栏与页面转场
import IQKeyboardManagerSwift  // 键盘避让管理
import JobsByUIKit             // UIKit 控件与配置封装
import JobsSwiftDSL            // 链式配置扩展
import JobsAsyncUIKit          // 异步界面组件
import JobsInheritance         // 页面和控件基类
import JobsSwiftRefresher      // 列表刷新工具
import JobsSwiftBaseDefines    // 基础常量与系统工具

final class JobsAsyncUIKitMomentsVC: BaseVC,
                                   UITableViewDataSource,
                                   UITableViewDelegate,
                                   UITextFieldDelegate,
                                   UIGestureRecognizerDelegate {
    private var posts = AsyncMomentsContent.page(startingAt: 1)
    private var editedPosts: [Int: AsyncMomentPost] = [:]
    private var hasPendingHeightUpdate = false
    private var activeCommentID: Int?
    private var drafts: [Int: String] = [:]
    private var listSafeAreaBottom: Constraint?
    private var listComposerBottom: Constraint?
    private weak var cellWithActions: JobsAsyncUIKitMomentCell?
    private lazy var dismissActionsTap = UITapGestureRecognizer
        .byConfig { [weak self] (_: UITapGestureRecognizer) in
            self?.dismissActions()
        }
        .byCancelsTouchesInView(false)
        .byDelaysTouchesEnded(false)
        .byDelegate(self)
    private lazy var list = JobsAsyncUIKitControls.tableView()
        .byAlwaysBounceVertical(true)
        .byBackgroundColor(JobsCor.systemBackground)
        .byDataSource(self)
        .byDelegate(self)
        .byRowHeight(UITableView.automaticDimension)
        .byKeyboardDismissMode(.interactive)
        .bySeparatorStyle(.singleLine)
        .byRegisterCellOnID(CellCls: JobsAsyncUIKitMomentCell.self, ID: JobsAsyncUIKitMomentCell.reuseIdentifier)
        .byAccessibilityIdentifier("jobs.asyncUIKit.momentsPage")
        .byRefreshHeader { [weak self] in
            self?.refreshFeed()
        }
        .byRefreshFooter { [weak self] in
            self?.loadNextPage()
        }

    private lazy var commentField = JobsAsyncUIKitControls.textField()
        .byPlaceholder("输入评论")
        .byBorderStyle(.roundedRect)
        .byFont(JobsFont.preferredFont(forTextStyle: .body))
        .byReturnKeyType(.send)
        .byEnablesReturnKeyAutomatically(true)
        .byDelegate(self)
        .byAccessibilityIdentifier("jobs.asyncUIKit.moments.composer.input")

    private lazy var sendButton = JobsAsyncUIKitControls.button()
        .byTitle("发送")
        .byAccessibilityIdentifier("jobs.asyncUIKit.moments.composer.send")
        .onTap { [weak self] _ in
            self?.sendComment()
        }
        .byMakeConstraints { make in
            make.width.height.greaterThanOrEqualTo(44)
        }

    private lazy var composer = JobsAsyncUIKitControls.view()
        .byBackgroundColor(JobsCor.secondarySystemBackground)
        .byHidden(true)

    private lazy var composerInputs = JobsAsyncUIKitControls.stackView()
        .byAxis(.horizontal)
        .byAlignment(.center)
        .bySpacing(10)
        .byAddArrangedSubview(commentField)
        .byAddArrangedSubview(sendButton)

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "朋友圈")
        view.byBackgroundColor(JobsCor.systemBackground)
            .jobs_addGestureRetView(dismissActionsTap)
        let manager = IQKeyboardManager.shared
        if !manager.disabledDistanceHandlingClasses.contains(where: { $0 == Self.self }) {
            manager.disabledDistanceHandlingClasses.append(Self.self)
        }
        list.byAddTo(view) { make in
            make.leading.trailing.equalTo(self.view.safeAreaLayoutGuide)
            self.listSafeAreaBottom = make.bottom.equalTo(self.view.safeAreaLayoutGuide).constraint
            make.top.equalTo(self.view.jobs_hasVisibleTopBar()
                             ? self.gk_navigationBar.snp.bottom
                             : self.view.safeAreaLayoutGuide.snp.top)
        }
        mountComposer()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        dismissActions()
        if isMovingFromParent || isBeingDismissed {
            commentField.resignFirstResponder()
        }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        posts.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let reuse = JobsAsyncUIKitMomentCell.reuseIdentifier
        guard let cell = tableView.dequeueReusableCell(withIdentifier: reuse, for: indexPath) as? JobsAsyncUIKitMomentCell else {
            assertionFailure("JobsAsyncUIKitMomentCell registration is missing")
            return JobsAsyncUIKitControls.tableCell()
        }

        let post = posts[indexPath.row]
        cell.configure(post, presenter: self, onExpand: { [weak self, weak cell] in
            guard let self, let cell else {
                return
            }
            expand(post.id, cell: cell)
        }, onLike: { [weak self, weak cell] in
            guard let self, let cell else {
                return
            }
            toggleLike(post.id, cell: cell)
        }, onComment: { [weak self] in
            guard let self else {
                return
            }
            writeComment(post.id)
        }, onMore: { [weak self] cell in
            self?.toggleActions(for: cell)
        }, onMeasuredHeightChange: { [weak self] in
            self?.scheduleHeightUpdate()
        })
        return cell
    }

    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        (cell as? JobsAsyncUIKitMomentCell)?.resumePreparing()
    }

    func tableView(_ tableView: UITableView, didEndDisplaying cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        (cell as? JobsAsyncUIKitMomentCell)?.stopPreparing()
        if cell === cellWithActions {
            dismissActions()
        }
    }

    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        dismissActions()
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        dismissActions()
    }

    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldReceive touch: UITouch) -> Bool {
        guard gestureRecognizer === dismissActionsTap else {
            return true
        }
        guard let cell = cellWithActions, !cell.actionsContain(touch) else {
            return false
        }
        // 更多按钮自己切换菜单，避免同一次点击又被外侧手势收起。
        return !list.visibleCells.contains { visibleCell in
            (visibleCell as? JobsAsyncUIKitMomentCell)?.moreButtonContains(touch) == true
        }
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        dismissActions()
    }

    private func toggleActions(for cell: JobsAsyncUIKitMomentCell) {
        let show = !cell.showsActions
        dismissActions()
        cell.setActionsVisible(show)
        cellWithActions = show ? cell : nil
    }

    private func dismissActions() {
        cellWithActions?.setActionsVisible(false)
        cellWithActions = nil
    }

    private func refreshFeed() {
        dismissActions()
        posts = page(startingAt: 1)
        list.byReloadData()
            .switchRefreshHeader(to: .normal)
            .switchRefreshFooter(to: .normal)
    }

    private func loadNextPage() {
        dismissActions()
        let oldCount = posts.count
        let newPosts = page(startingAt: oldCount + 1)
        guard !newPosts.isEmpty else {
            list.switchRefreshFooter(to: .noMoreData)
            return
        }
        posts.append(contentsOf: newPosts)
        let paths = (oldCount..<posts.count).map { IndexPath(row: $0, section: 0) }
        list.insertRows(at: paths, with: .none)
        list.switchRefreshFooter(to: posts.count >= AsyncMomentsContent.maximumPosts ? .noMoreData : .normal)
    }

    private func expand(_ id: Int, cell: JobsAsyncUIKitMomentCell) {
        guard let index = posts.firstIndex(where: { $0.id == id }) else {
            return
        }
        posts[index].expanded.toggle()
        editedPosts[id] = posts[index]
        cell.configureBody(posts[index])
    }

    private func toggleLike(_ id: Int, cell: JobsAsyncUIKitMomentCell) {
        dismissActions()
        guard let index = posts.firstIndex(where: { $0.id == id }) else {
            return
        }
        posts[index].liked.toggle()
        editedPosts[id] = posts[index]
        cell.updateSocialState(posts[index])
    }

    private func writeComment(_ id: Int) {
        dismissActions()
        if activeCommentID == id {
            commentField.becomeFirstResponder()
            return
        }
        if let current = activeCommentID {
            drafts[current] = commentField.text
        }
        activeCommentID = id
        commentField.byText(drafts[id])
        composer.byHidden(false)
        listSafeAreaBottom?.deactivate()
        listComposerBottom?.activate()
        if !commentField.becomeFirstResponder() {
            hideComposer()
        }
    }

    private func mountComposer() {
        composer.byAddTo(view) { make in
            make.leading.trailing.equalTo(self.view.safeAreaLayoutGuide)
            make.bottom.equalTo(self.view.keyboardLayoutGuide.snp.top)
        }
        composerInputs.byAddTo(composer) { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 6, left: 14, bottom: 6, right: 14))
        }
        listComposerBottom = list.snp.prepareConstraints { make in
            make.bottom.equalTo(composer.snp.top)
        }.first
    }

    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        sendComment()
        return false
    }

    func textFieldDidEndEditing(_ textField: UITextField) {
        if let id = activeCommentID {
            drafts[id] = textField.text
        }
        hideComposer()
    }

    private func hideComposer() {
        activeCommentID = nil
        composer.byHidden(true)
        listComposerBottom?.deactivate()
        listSafeAreaBottom?.activate()
    }

    private func sendComment() {
        guard let id = activeCommentID,
              commentField.markedTextRange == nil,
              let text = commentField.text?.trimmingCharacters(in: .whitespacesAndNewlines),
              !text.isEmpty,
              let row = posts.firstIndex(where: { $0.id == id }) else {
            return
        }
        posts[row].comments.append("我：\(text)")
        editedPosts[id] = posts[row]
        drafts[id] = nil
        commentField.byText(nil)
        commentField.resignFirstResponder()
        let path = IndexPath(row: row, section: 0)
        (list.cellForRow(at: path) as? JobsAsyncUIKitMomentCell)?.updateSocialState(posts[row])
        scheduleHeightUpdate()
    }

    private func page(startingAt start: Int) -> [AsyncMomentPost] {
        AsyncMomentsContent.page(startingAt: start).map { editedPosts[$0.id] ?? $0 }
    }

    private func scheduleHeightUpdate() {
        guard !hasPendingHeightUpdate else {
            return
        }
        hasPendingHeightUpdate = true
        DispatchQueue.main.async { [weak self] in
            guard let self else {
                return
            }
            hasPendingHeightUpdate = false
            guard list.window != nil else {
                return
            }
            UIView.jobsPerformWithoutAnimation {
                self.list.performBatchUpdates(nil)
            }
        }
    }

}
