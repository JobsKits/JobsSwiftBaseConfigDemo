//
//  JobsAvatarHistoryDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月26日，星期四.
//

import JobsAvatarHistory
import JobsByUIKit
import JobsSwiftBaseDefines
import JobsSwiftDSL
import Jobsl10n
import SnapKit
import UIKit

final class JobsAvatarHistoryDemoVC: UIViewController, UITableViewDataSource, UITableViewDelegate {
    private let samples = ["leaf.fill", "moon.stars.fill", "paperplane.fill"]
    private var current: String? = "sun.max.fill"
    private var history = ["leaf.fill", "moon.stars.fill", "paperplane.fill"]
    private let header = JobsAvatarHistoryHeader { JobsAvatarDemoMediaView() }

    private lazy var table = UITableView.jobsMake { _ in }
        .byAccessibilityIdentifier("jobs.avatarHistory.demoTable")
        .byDelegate(self)
        .byDataSource(self)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "下拉头像历史".tr
        view.byBackgroundColor(.systemGroupedBackground)
        table.byAddTo(view) { [unowned self] make in
            make.edges.equalTo(view.safeAreaLayoutGuide)
        }
        header.editActionTitle = "编辑头像".tr
        header.deleteActionTitle = "删除".tr
        header.configureAvatar = { [weak self] avatar, id in
            guard let self, let imageView = avatar as? JobsAvatarDemoMediaView else {
                return
            }
            imageView
                .byImage(self.previewImage(id))
                .byContentMode(.scaleAspectFit)
                .byBackgroundColor(.secondarySystemBackground)
                .byCornerRadius(18)
                .byClipsToBounds(true)
        }
        header.includesCurrentInGallery = false
        header.configureHistoryAvatar = { [weak self] avatar, id in
            guard let self, let page = avatar as? JobsAvatarDemoMediaView else {
                return
            }
            let poster = self.previewImage(id)
            let tinted = poster?.withTintColor(.systemGreen, renderingMode: .alwaysOriginal)
            let frames = id == "paperplane.fill" ? [poster, tinted].compactMap { $0 } : []
            let movie = id == "moon.stars.fill"
                ? Bundle.main.url(forResource: "JobsAvatarHistorySample", withExtension: "mp4") : nil
            page.byContentMode(.scaleAspectFill)
                .byBackgroundColor(.secondarySystemBackground)
                .byCornerRadius(0)
                .byClipsToBounds(true)
            page.show(poster: poster, frames: frames, movie: movie)
        }
        header.onHistoryVisibilityChanged = { avatar, visible in
            (avatar as? JobsAvatarDemoMediaView)?.setVisible(visible)
        }
        header.onUserCollapse = { [weak self] id in
            self?.makeCurrent(id)
        }
        header.onEdit = { [weak self] in
            self?.showAvatarChoices()
        }
        header.onRequestDelete = { [weak self] id in
            self?.deleteAvatar(id)
        }
        header.attach(to: table)
        updateHeader()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        header.setVisible(true)
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        header.setVisible(false)
        header.resetExpansion()
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        header.updateScroll(scrollView)
    }

    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        header.endPull(in: scrollView)
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        2
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let label = indexPath.row == 0 ? "编辑头像".tr : "收起头像历史".tr
        return UITableViewCell.make(style: .default, reuseIdentifier: nil)
            .byText(label)
            .byAccessoryType(.disclosureIndicator)
            .byAccessibilityIdentifier(indexPath.row == 0 ? "jobs.avatarHistory.demoEdit" : "jobs.avatarHistory.demoCollapse")
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        if indexPath.row == 0 {
            showAvatarChoices()
        } else {
            header.resetExpansion()
        }
    }

    private func previewImage(_ id: String?) -> UIImage? {
        let symbols = UIImage.SymbolConfiguration(pointSize: 62, weight: .medium)
        let name = id ?? "person.crop.circle.fill"
        let colors: [String: UIColor] = [
            "leaf.fill": .systemGreen, "moon.stars.fill": .systemPurple, "paperplane.fill": .systemTeal,
            "sun.max.fill": .systemOrange,
        ]
        return UIImage(systemName: name, withConfiguration: symbols)?
            .withTintColor(colors[name] ?? .secondaryLabel, renderingMode: .alwaysOriginal)
    }

    private func updateHeader() {
        header.setContent(currentID: current, historyIDs: history.filter { $0 != current })
    }

    private func makeCurrent(_ id: String) {
        guard current != id else {
            return
        }
        history.removeAll { $0 == id }
        if let current {
            history.insert(current, at: 0)
        }
        current = id
        updateHeader()
    }

    private func deleteAvatar(_ id: String) {
        history.removeAll { $0 == id }
        if current == id {
            current = nil
        }
        updateHeader()
    }

    private func showAvatarChoices() {
        let menu = UIAlertController.makeAlert("编辑头像".tr)
        let optionTitles = ["绿叶".tr, "月亮".tr, "纸飞机".tr]
        for (id, label) in zip(samples, optionTitles) {
            menu.byAddAction(title: label) { [weak self] _ in
                guard let self else {
                    return
                }
                self.makeCurrent(id)
            }
        }
        menu.byAddAction(title: "取消".tr, style: .cancel)
        present(menu, animated: true)
    }
}
