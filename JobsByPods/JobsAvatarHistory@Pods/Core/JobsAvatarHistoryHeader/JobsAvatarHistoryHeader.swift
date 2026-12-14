//
//  JobsAvatarHistoryHeader.swift
//  JobsAvatarHistory
//
//  Created by Jobs on 2026年11月26日，星期四.
//

import UIKit
import SnapKit               // 自动布局约束
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftTimer        // 计时器封装
import JobsPhotoSourceSheet  // 媒体来源选择面板
import JobsSwiftBaseDefines  // 基础常量与系统工具

@MainActor
public final class JobsAvatarHistoryHeader: UIView {
    public static let collapsedHeight: CGFloat = 96

    public private(set) var isExpanded = false
    public var configureAvatar: ((UIView, String?) -> Void)?
    public var configureHistoryAvatar: ((UIView, String?) -> Void)?
    public var onHistoryVisibilityChanged: ((UIView, Bool) -> Void)?
    public var onEdit: (() -> Void)?
    public var onRequestDelete: ((String) -> Void)?
    public var onUserCollapse: ((String) -> Void)?
    public var onSuccessfulExpansion: (() -> Void)?
    public var includesCurrentInGallery = true
    public var allowsAutomaticPaging = true {
        didSet { updateTimer() }
    }
    public var editActionTitle = ""
    public var deleteActionTitle = ""

    private static let collapsedSize: CGFloat = 84
    private static let expandedHeight: CGFloat = 272
    private static let expansionDistance: CGFloat = 83
    private static let pageIdentifier = "JobsAvatarHistoryPage"

    private let makeAvatarView: () -> UIView
    private weak var tableView: UITableView?
    private var collapsedWidthConstraint: Constraint?
    private var collapsedHeightConstraint: Constraint?
    private var collapsedCenterConstraint: Constraint?
    private var pageIDs: [String] = []
    private var videoIDs: Set<String> = []
    private lazy var expansionFeedback = UIImpactFeedbackGenerator(style: .light)
    private var pageIndex = 0
    private var pulledDistance: CGFloat = 0
    private var updatingHeight = false
    private var visible = false
    private var interactingWithGallery = false
    private var pagingAnimation = false
    private var showingContextMenu = false
    private var timer: JobsTimer?
    private var previousGallerySize: CGSize = .zero
    private var returnSnapshot: UIView?
    private var returnID: String?
    private var returnProgress: CGFloat = 0
    private var transitionID: UUID?

    private lazy var collapsedAvatar = makeAvatarView()
        .byUserInteractionEnabled(false)
        .byAddTo(editButton) { make in
            make.edges.equalToSuperview()
        }

    private lazy var editButton = UIButton.sys()
        .byAccessibilityIdentifier("jobs.avatarHistory.edit")
        .onTap { [weak self] _ in
            self?.onEdit?()
        }
        .byAddTo(self) { [unowned self] make in
            make.centerX.equalToSuperview()
            collapsedCenterConstraint = make.centerY.equalToSuperview().constraint
            collapsedWidthConstraint = make.width.equalTo(Self.collapsedSize).constraint
            collapsedHeightConstraint = make.height.equalTo(Self.collapsedSize).constraint
        }

    private lazy var gallery = makeGallery()

    private lazy var dots = UIPageControl.jobsMake { _ in }
        .byAccessibilityIdentifier("jobs.avatarHistory.pages")
        .byUserInteractionEnabled(false)
        .byAddTo(self) { make in
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview().inset(9)
        }

    public static func defaultAvatarView() -> UIView {
        UIImageView.jobsMake { _ in }
            .byContentMode(.scaleAspectFill)
            .byClipsToBounds(true)
    }

    public init(makeAvatarView: (() -> UIView)? = nil) {
        self.makeAvatarView = makeAvatarView ?? Self.defaultAvatarView
        super.init(frame: .zero)
        clipsToBounds = false
        _ = collapsedAvatar
        gallery.isHidden = true
        dots.backgroundStyle = .prominent
        dots.currentPageIndicatorTintColor = .label
        dots.pageIndicatorTintColor = .secondaryLabel
        dots.isHidden = true
        let notifications = NotificationCenter.default
        for name in [UIAccessibility.reduceMotionStatusDidChangeNotification,
                     UIAccessibility.voiceOverStatusDidChangeNotification,
                     UIApplication.didBecomeActiveNotification] {
            notifications.addObserver(self, selector: #selector(playbackEligibilityChanged),
                                      name: name, object: nil)
        }
        for name in [UIApplication.willResignActiveNotification,
                     UIApplication.didEnterBackgroundNotification] {
            notifications.addObserver(self, selector: #selector(suspendPlayback),
                                      name: name, object: nil)
        }
    }

    @available(*, unavailable)
    public required init?(coder: NSCoder) {
        fatalError("Use init(makeAvatarView:)")
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
        timer?.stop()
    }

    public func attach(to tableView: UITableView) {
        self.tableView = tableView
        tableView.alwaysBounceVertical = true
        setHeaderHeight(isExpanded ? Self.expandedHeight : Self.collapsedHeight)
    }

    public func usePhotoSourceSheet(from presenter: UIViewController,
                                    albumTitle: String,
                                    cameraTitle: String,
                                    cancelTitle: String,
                                    cameraSubtitle: String? = nil,
                                    onAlbum: @escaping () -> Void,
                                    onCamera: @escaping () -> Void) {
        onEdit = { [weak presenter] in
            guard let presenter else {
                return
            }
            JobsPhotoSourceSheet.present(from: presenter,
                                         albumTitle: albumTitle,
                                         cameraTitle: cameraTitle,
                                         cancelTitle: cancelTitle,
                                         cameraSubtitle: cameraSubtitle,
                                         onAlbum: onAlbum,
                                         onCamera: onCamera)
        }
    }

    public func setVisible(_ visible: Bool) {
        self.visible = visible
        setVisibleHistoryPages(visible)
        updateTimer()
    }

    public func setContent(currentID: String?, historyIDs: [String], videoIDs: Set<String> = []) {
        let selectedID = pageIDs.indices.contains(pageIndex) ? pageIDs[pageIndex] : nil
        var seen = Set<String>()
        let ordered = includesCurrentInGallery ? (currentID.map { [$0] } ?? []) + historyIDs : historyIDs
        let updated = ordered.filter { !$0.isEmpty && seen.insert($0).inserted }
        let updatedVideos = videoIDs.intersection(historyIDs + (currentID.map { [$0] } ?? []))
        configureAvatar?(collapsedAvatar, currentID)
        guard updated != pageIDs || updatedVideos != self.videoIDs else {
            return
        }
        stopTimer()
        setVisibleHistoryPages(false)
        pageIDs = updated
        self.videoIDs = updatedVideos
        pageIndex = selectedID.flatMap { updated.firstIndex(of: $0) } ?? min(pageIndex, max(updated.count - 1, 0))
        dots.numberOfPages = updated.count
        dots.isHidden = !isExpanded || updated.count < 2
        gallery.isScrollEnabled = updated.count > 1
        gallery.reloadData()
        showPage(pageIndex, animated: false)
        updateTimer()
    }

    public func updateScroll(_ scrollView: UIScrollView) {
        guard scrollView === tableView, !updatingHeight else {
            return
        }
        let distanceFromTop = scrollView.contentOffset.y + scrollView.adjustedContentInset.top
        if isExpanded {
            if distanceFromTop < 0 {
                updatingHeight = true
                scrollView.contentOffset.y = -scrollView.adjustedContentInset.top
                updatingHeight = false
            }
            if transitionID == nil, scrollView.isDragging {
                previewReturn(max(distanceFromTop, 0))
            }
            return
        }
        guard transitionID == nil else {
            return
        }
        pulledDistance = min(max(-distanceFromTop, 0), Self.expansionDistance)
        if distanceFromTop < -Self.expansionDistance, scrollView.isDragging {
            updatingHeight = true
            scrollView.contentOffset.y = -scrollView.adjustedContentInset.top - Self.expansionDistance
            updatingHeight = false
        }
        let progress = UIAccessibility.isReduceMotionEnabled ? 0 : pulledDistance / Self.expansionDistance
        setHeaderHeight(Self.collapsedHeight + (Self.expandedHeight - Self.collapsedHeight) * progress)
        setEditFrame(avatarFrame(expansion: progress), scrollDistance: 0)
    }

    public func endPull(in scrollView: UIScrollView) {
        guard scrollView === tableView, transitionID == nil else {
            return
        }
        let cancelled = scrollView.panGestureRecognizer.state == .cancelled
        if isExpanded {
            guard returnProgress > 0 || returnSnapshot != nil else {
                return
            }
            completeReturn(in: scrollView, commit: !cancelled && returnProgress >= 0.50)
        } else if !cancelled && pulledDistance >= Self.expansionDistance {
            expand()
        } else {
            pulledDistance = 0
            setHeaderHeight(Self.collapsedHeight)
            setEditFrame(avatarFrame(expansion: 0), scrollDistance: 0)
        }
    }

    public func showHistory(itemID: String) {
        guard let page = pageIDs.firstIndex(of: itemID), tableView != nil else {
            return
        }
        if isExpanded {
            showPage(page, animated: false)
        } else {
            expand(page: page, providesFeedback: false)
        }
    }

    public func resetExpansion() {
        transitionID = nil
        gallery.layer.removeAllAnimations()
        editButton.layer.removeAllAnimations()
        dots.layer.removeAllAnimations()
        returnSnapshot?.removeFromSuperview()
        returnSnapshot = nil
        returnID = nil
        returnProgress = 0
        pulledDistance = 0
        gallery.alpha = 1
        dots.alpha = 1
        editButton.alpha = 1
        isExpanded = false
        interactingWithGallery = false
        pagingAnimation = false
        showingContextMenu = false
        setVisibleHistoryPages(false)
        gallery.isHidden = true
        dots.isHidden = true
        editButton.isHidden = false
        setHeaderHeight(Self.collapsedHeight)
        setEditFrame(avatarFrame(expansion: 0), scrollDistance: 0)
        stopTimer()
    }

    private func avatarFrame(expansion: CGFloat) -> CGRect {
        let width = Self.collapsedSize + (bounds.width - Self.collapsedSize) * expansion
        let height = Self.collapsedSize + (Self.expandedHeight - Self.collapsedSize) * expansion
        let top = (Self.collapsedHeight - Self.collapsedSize) / 2 * (1 - expansion)
        return CGRect(x: (bounds.width - width) / 2, y: top, width: width, height: height)
    }

    private func setEditFrame(_ frame: CGRect, scrollDistance: CGFloat) {
        collapsedWidthConstraint?.update(offset: frame.width)
        collapsedHeightConstraint?.update(offset: frame.height)
        collapsedCenterConstraint?.update(offset: frame.midY - bounds.midY + scrollDistance)
    }

    private func expand(page: Int = 0, providesFeedback: Bool = true) {
        isExpanded = true
        let operation = UUID()
        transitionID = operation
        if let tableView {
            updateScroll(tableView)
        }
        gallery.isHidden = false
        gallery.alpha = 0
        dots.isHidden = pageIDs.count < 2
        dots.alpha = 0
        setHeaderHeight(Self.expandedHeight)
        showPage(page, animated: false)
        UIView.jobsAnimateWithOptions(UIAccessibility.isReduceMotionEnabled ? 0 : 0.24,
                                      options: [.curveEaseInOut, .beginFromCurrentState],
                                      animations: {
            self.setEditFrame(self.avatarFrame(expansion: 1), scrollDistance: 0)
            self.layoutIfNeeded()
            self.editButton.alpha = 0
            self.gallery.alpha = 1
            self.dots.alpha = 1
        }, completion: { [weak self] _ in
            guard let self, self.transitionID == operation else {
                return
            }
            self.transitionID = nil
            self.editButton.isHidden = true
            self.setVisibleHistoryPages(true)
            self.updateTimer()
            if providesFeedback, self.visible, UIApplication.shared.applicationState == .active {
                self.expansionFeedback.impactOccurred()
                self.onSuccessfulExpansion?()
            }
        })
    }

    private func previewReturn(_ distance: CGFloat) {
        let progress = min(max(distance / Self.expansionDistance, 0), 1)
        guard progress > 0 || returnSnapshot != nil || returnProgress > 0 else {
            return
        }
        if returnProgress == 0 && returnSnapshot == nil {
            returnID = visiblePageIndex().map { pageIDs[$0] }
            stopTimer()
            setVisibleHistoryPages(false)
            if !UIAccessibility.isReduceMotionEnabled, let snapshot = gallery.snapshotView(afterScreenUpdates: false) {
                returnSnapshot = snapshot.byUserInteractionEnabled(false).byAddTo(self)
                returnSnapshot?.isAccessibilityElement = false
                gallery.alpha = 0
            }
        }
        returnProgress = progress
        if progress == 0 && returnSnapshot == nil {
            returnID = nil
            updateTimer()
            return
        }
        let displacement = max(distance, 0) * progress
        let target = avatarFrame(expansion: 1 - progress).offsetBy(dx: 0, dy: displacement)
        returnSnapshot?.frame = target
        if returnSnapshot != nil {
            let height = Self.expandedHeight + (Self.collapsedHeight - Self.expandedHeight) * progress + displacement
            setHeaderHeight(height)
            dots.alpha = 1 - progress
        }
    }

    private func completeReturn(in scrollView: UIScrollView, commit: Bool) {
        let operation = UUID()
        transitionID = operation
        let selectedID = returnID
        let finalHeight = commit ? Self.collapsedHeight : Self.expandedHeight
        UIView.jobsAnimateWithOptions(UIAccessibility.isReduceMotionEnabled ? 0 : 0.24,
                                      options: [.curveEaseInOut, .beginFromCurrentState],
                                      animations: {
            self.setHeaderHeight(finalHeight)
            scrollView.contentOffset.y = -scrollView.adjustedContentInset.top
            self.returnSnapshot?.frame = self.avatarFrame(expansion: commit ? 0 : 1)
            self.dots.alpha = commit ? 0 : 1
            self.tableView?.layoutIfNeeded()
            self.layoutIfNeeded()
        }, completion: { [weak self] finished in
            guard let self, self.transitionID == operation else {
                return
            }
            if commit && finished && self.visible && UIApplication.shared.applicationState == .active {
                self.resetExpansion()
                if let selectedID, self.pageIDs.contains(selectedID) {
                    self.onUserCollapse?(selectedID)
                }
                return
            }
            self.transitionID = nil
            self.returnSnapshot?.removeFromSuperview()
            self.returnSnapshot = nil
            self.returnID = nil
            self.returnProgress = 0
            self.setHeaderHeight(Self.expandedHeight)
            self.gallery.alpha = 1
            self.dots.alpha = 1
            self.setVisibleHistoryPages(true)
            self.updateTimer()
        })
    }

    private func setVisibleHistoryPages(_ visible: Bool) {
        let active = visible && self.visible && isExpanded && !interactingWithGallery && !pagingAnimation
            && returnProgress == 0 && returnSnapshot == nil && transitionID == nil
            ? visiblePageIndex() : nil
        for case let cell as JobsAvatarHistoryCell in gallery.visibleCells {
            if let avatar = cell.avatarView, let path = gallery.indexPath(for: cell) {
                onHistoryVisibilityChanged?(avatar, path.item == active)
            }
        }
    }

    public override func layoutSubviews() {
        super.layoutSubviews()
        editButton.accessibilityLabel = editActionTitle
        let size = gallery.bounds.size
        guard size.width > 0, size.height > 0, size != previousGallerySize else {
            return
        }
        previousGallerySize = size
        showPage(pageIndex, animated: false)
    }

    public override func didMoveToWindow() {
        super.didMoveToWindow()
        updateTimer()
    }

    private func makeGallery() -> UICollectionView {
        let pageSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1))
        let item = NSCollectionLayoutItem(layoutSize: pageSize)
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: pageSize, subitems: [item])
        let section = NSCollectionLayoutSection(group: group)
        let configuration = UICollectionViewCompositionalLayoutConfiguration()
        configuration.scrollDirection = .horizontal
        let layout = UICollectionViewCompositionalLayout(section: section, configuration: configuration)
        return UICollectionView(frame: .zero, collectionViewLayout: layout)
            .byAddTo(self) { make in
                make.edges.equalToSuperview()
            }
            .byAccessibilityIdentifier("jobs.avatarHistory.gallery")
            .byBackgroundColor(.clear)
            .byShowsHorizontalScrollIndicator(false)
            .byShowsVerticalScrollIndicator(false)
            .byPagingEnabled(true)
            .byDirectionalLockEnabled(true)
            .byAlwaysBounceVertical(false)
            .byContentInsetAdjustmentBehavior(.never)
            .byDelegate(self)
            .byDataSource(self)
            .byRegisterCell(JobsAvatarHistoryCell.self, reuseID: Self.pageIdentifier)
    }

    private func setHeaderHeight(_ height: CGFloat) {
        guard let tableView else {
            return
        }
        let size = CGSize(width: tableView.bounds.width, height: height)
        guard frame.size != size || tableView.tableHeaderView !== self else {
            return
        }
        updatingHeight = true
        defer {
            updatingHeight = false
        }
        // UITableView measures its tableHeaderView by frame even when its contents use constraints.
        frame.size = size
        tableView.tableHeaderView = self
    }

    @objc private func playbackEligibilityChanged() {
        setVisibleHistoryPages(true)
        updateTimer()
    }

    @objc private func suspendPlayback() {
        if returnSnapshot != nil || transitionID != nil {
            resetExpansion()
        }
        setVisibleHistoryPages(false)
        stopTimer()
    }

    private func stopTimer() {
        timer?.stop()
        timer = nil
    }

    private func updateTimer() {
        guard UIApplication.shared.applicationState == .active, isExpanded, window != nil,
              visible, allowsAutomaticPaging, videoIDs.isEmpty, pageIDs.count > 1, !interactingWithGallery,
              !showingContextMenu, returnProgress == 0, returnSnapshot == nil, transitionID == nil,
              !UIAccessibility.isReduceMotionEnabled, !UIAccessibility.isVoiceOverRunning else {
            stopTimer()
            return
        }
        guard timer == nil else {
            return
        }
        timer = JobsTimer(kind: .gcd, config: .init(interval: 5, queue: .main, autoManageAppState: false)) { [weak self] in
            MainActor.assumeIsolated {
                guard let self, self.pageIDs.count > 1 else {
                    return
                }
                let next = (self.pageIndex + 1) % self.pageIDs.count
                self.showPage(next, animated: next != 0)
            }
        }
        timer?.start()
    }

    private func showPage(_ index: Int, animated: Bool) {
        setVisibleHistoryPages(false)
        pageIndex = index
        dots.currentPage = index
        let offset = CGPoint(x: CGFloat(index) * gallery.bounds.width, y: 0)
        pagingAnimation = animated && offset != gallery.contentOffset
        gallery.setContentOffset(offset, animated: pagingAnimation)
        if !pagingAnimation {
            gallery.layoutIfNeeded()
            setVisibleHistoryPages(true)
        }
    }

    private func endGalleryDrag() {
        interactingWithGallery = false
        if let index = visiblePageIndex() {
            pageIndex = index
            dots.currentPage = pageIndex
        }
        setVisibleHistoryPages(true)
        updateTimer()
    }

    private func visiblePageIndex() -> Int? {
        guard !pageIDs.isEmpty, gallery.bounds.width > 0 else {
            return nil
        }
        let visiblePage = (gallery.contentOffset.x / gallery.bounds.width).rounded()
        return min(max(0, Int(visiblePage)), pageIDs.count - 1)
    }
}

extension JobsAvatarHistoryHeader: UICollectionViewDataSource, UICollectionViewDelegate {
    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        max(pageIDs.count, 1)
    }

    public func collectionView(_ collectionView: UICollectionView,
                               cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: Self.pageIdentifier,
                                                      for: indexPath) as! JobsAvatarHistoryCell
        let id = pageIDs.indices.contains(indexPath.item) ? pageIDs[indexPath.item] : nil
        cell.display(makeAvatar: makeAvatarView) { avatar in
            (configureHistoryAvatar ?? configureAvatar)?(avatar, id)
        }
        cell.accessibilityIdentifier = id.map { "jobs.avatarHistory.image." + $0 }
        return cell
    }

    public func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        setVisibleHistoryPages(true)
    }

    public func collectionView(_ collectionView: UICollectionView, didEndDisplaying cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        if let avatar = (cell as? JobsAvatarHistoryCell)?.avatarView {
            onHistoryVisibilityChanged?(avatar, false)
        }
    }

    public func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        interactingWithGallery = true
        pagingAnimation = false
        setVisibleHistoryPages(false)
        stopTimer()
    }

    public func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        if !decelerate {
            endGalleryDrag()
        }
    }

    public func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        endGalleryDrag()
    }

    public func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {
        pagingAnimation = false
        setVisibleHistoryPages(true)
    }

    public func collectionView(_ collectionView: UICollectionView,
                               contextMenuConfigurationForItemAt indexPath: IndexPath,
                               point: CGPoint) -> UIContextMenuConfiguration? {
        guard pageIDs.indices.contains(indexPath.item), !deleteActionTitle.isEmpty, onRequestDelete != nil else {
            return nil
        }
        let id = pageIDs[indexPath.item]
        return UIContextMenuConfiguration(identifier: id as NSString, previewProvider: nil) { [weak self] _ in
            guard let self else {
                return nil
            }
            let delete = UIAction.make(title: self.deleteActionTitle, image: UIImage(systemName: "trash"),
                                       attributes: .destructive) { [weak self] _ in
                guard let self, self.pageIDs.contains(id) else {
                    return
                }
                self.onRequestDelete?(id)
            }
            return UIMenu.make(children: [delete])
        }
    }

    public func collectionView(_ collectionView: UICollectionView,
                               willDisplayContextMenu configuration: UIContextMenuConfiguration,
                               animator: UIContextMenuInteractionAnimating?) {
        showingContextMenu = true
        stopTimer()
    }

    public func collectionView(_ collectionView: UICollectionView,
                               willEndContextMenuInteraction configuration: UIContextMenuConfiguration,
                               animator: UIContextMenuInteractionAnimating?) {
        showingContextMenu = false
        updateTimer()
    }
}
