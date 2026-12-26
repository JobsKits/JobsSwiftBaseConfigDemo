//
//  Demo@FMDB.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

import UIKit
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

class JobsDatabaseUsersDemoVC: BaseVC, UITableViewDataSource, UITableViewDelegate {
    class var demoTitle: String {
        return "FMDB示例"
    }

    func openStore() throws -> any JobsDatabaseUserStore {
        return try ManDB()
    }

    private var store: (any JobsDatabaseUserStore)?
    private var users: [JobsDatabaseUserRecord] = []
    private var loadError: Error?
    private var tokens: [NSObjectProtocol] = []

    private lazy var helpLabel = UILabel.jobsMake { _ in }
        .byNumberOfLines(0)
        .byFont(JobsFont.preferredFont(forTextStyle: .subheadline))
        .byAccessibilityIdentifier("jobs.database.users.info")

    private lazy var addButton = actionButton("jobs.database.users.add") { [weak self] in
        self?.showEditor()
    }

    private lazy var queryButton = actionButton("jobs.database.users.query") { [weak self] in
        self?.reloadUsers()
    }

    private lazy var buttons = UIStackView.jobsMake { [unowned self] stack in
        stack.byAxis(.horizontal)
            .bySpacing(8)
            .byDistribution(.fillEqually)
            .byAddArrangedSubview(addButton)
            .byAddArrangedSubview(queryButton)
    }

    private lazy var countLabel = UILabel.jobsMake { _ in }
        .byFont(JobsFont.preferredFont(forTextStyle: .footnote))
        .byAdjustsFontForContentSizeCategory(YES)
        .byNumberOfLines(0)
        .byAccessibilityIdentifier("jobs.database.users.count")

    private lazy var list = UITableView.jobsMake { _ in }
        .byDataSource(self)
        .byDelegate(self)
        .byRowHeight(UITableView.automaticDimension)
        .byEstimatedRowHeight(60)
        .byAccessibilityIdentifier("jobs.database.users.list")
        .byEmptyButtonProvider { [weak self] in
            JobsEmptyAuto.Config.defaultProvider()
                .byAccessibilityIdentifier("jobs.database.users.empty")
                .onTap { [weak self] _ in
                    self?.reloadUsers()
                }
        }

    override func viewDidLoad() {
        super.viewDidLoad()
        JobsDatabaseActionArtwork.addUser.apply(to: addButton)
        JobsDatabaseActionArtwork.queryUsers.apply(to: queryButton)
        reloadUsers()
        configureAppearance()
        helpLabel.byAddTo(view) { [unowned self] make in
            make.top.equalTo(gk_navigationBar.snp.bottom).offset(12)
            make.left.right.equalTo(view.safeAreaLayoutGuide).inset(20)
        }
        buttons.byAddTo(view) { [unowned self] make in
            make.top.equalTo(helpLabel.snp.bottom).offset(10)
            make.left.right.equalTo(helpLabel)
            make.height.greaterThanOrEqualTo(44)
        }
        countLabel.byAddTo(view) { [unowned self] make in
            make.top.equalTo(buttons.snp.bottom).offset(8)
            make.left.right.equalTo(helpLabel)
        }
        list.byAddTo(view) { [unowned self] make in
            make.top.equalTo(countLabel.snp.bottom).offset(4)
            make.left.right.bottom.equalTo(view.safeAreaLayoutGuide)
        }
        tokens = [.JobsLanguageDidChange,
                  .JobsThemeDidChange].map { notification in
            NotificationCenter.default.addObserver(forName: notification, object: nil, queue: .main) { [weak self] _ in
                self?.configureAppearance()
            }
        }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        reloadUsers()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        renderUsers()
    }

    deinit {
        for token in tokens {
            NotificationCenter.default.removeObserver(token)
        }
    }

    private func actionButton(_ identifier: String, action: @escaping () -> Void) -> UIButton {
        return UIButton.sys()
            .byAccessibilityIdentifier(identifier)
            .byTitleFont(JobsFont.preferredFont(forTextStyle: .body))
            .onTap { _ in
                action()
            }
    }

    private func configureAppearance() {
        jobsSetupGKNav(title: type(of: self).demoTitle.tr)
        RootListPreferences.applyThemeChrome(to: self,
                                             backgroundColor: RootListPreferences.pageBackgroundColor)
        helpLabel.byTextColor(RootListPreferences.secondaryTextColor)
        countLabel.byTextColor(JobsThemeCenter.shared.resolvedColor(.textSecondary).withAlphaComponent(1))
        addButton.byTitle("添加用户".tr)
        queryButton.byTitle("查询全部".tr)
        list.byBackgroundColor(RootListPreferences.pageBackgroundColor)
            .bySeparatorColor(RootListPreferences.separatorColor)
        renderUsers()
    }

    private func reloadUsers() {
        do {
            if store == nil {
                store = try openStore()
            }
            users = try store?.fetchUsers() ?? []
            loadError = nil
        } catch {
            loadError = error
        }
        renderUsers()
    }

    private func renderUsers() {
        let help = "点击记录编辑姓名与年龄，左滑删除。所有操作立即保存，重启后仍可读取。".tr
        helpLabel.byText(loadError.map(errorMessage(for:)) ?? help)
        countLabel.byText(String(format: "记录数量：%@".tr, String(users.count)))
        addButton.byEnabled(store != nil && loadError == nil)
        guard list.window != nil else {
            return
        }
        list
            .byReloadData()
            .byReloadEmptyViewAuto(animated: false)
        list.jobs_emptyButton?
            .bySubTitle("下拉刷新或点我试试".tr)
            .bySubTitleColor(JobsThemeCenter.shared.resolvedColor(.textPrimary))
    }

    private func showEditor(user: JobsDatabaseUserRecord? = nil) {
        let title = (user == nil ? "添加用户" : "编辑用户").tr
        let alert = UIAlertController.makeAlert(title, "年龄须为 0～150 的整数。".tr)
            .byAddTextField(placeholder: "姓名".tr,
                            text: user?.name,
                            contentType: .name,
                            onChange: { alert, _, _, _, _ in
                Self.updateEditorValidation(alert)
            })
            .byAddTextField(placeholder: "年龄".tr,
                            text: String(user?.age ?? 18),
                            keyboard: .numberPad,
                            onChange: { alert, _, _, _, _ in
                Self.updateEditorValidation(alert)
            })
            .byAddCancel("取消".tr)
            .byAddAction(title: (user == nil ? "添加用户" : "保存修改").tr,
                         isPreferred: true,
                         byActionBlock: { [weak self] alert, _ in
                let name = alert.textFields?.first?.text ?? ""
                let ageText = alert.textFields?.last?.text ?? ""
                alert.byDismiss { [weak self] in
                    self?.performMutation { store in
                        let input = try JobsCoreDataUserStore.validatedInput(name: name, ageText: ageText)
                        try store.saveUser(id: user?.id, name: input.name, age: Int(input.age))
                    }
                }
            })
        Self.updateEditorValidation(alert)
        alert.byPresent(self)
    }

    private static func updateEditorValidation(_ alert: UIAlertController) {
        let validated = try? JobsCoreDataUserStore.validatedInput(
            name: alert.textFields?.first?.text ?? "",
            ageText: alert.textFields?.last?.text ?? ""
        )
        alert.actions.last?.byEnabled(validated != nil)
    }

    private func performMutation(_ action: (any JobsDatabaseUserStore) throws -> Void) {
        guard let store else {
            return
        }
        do {
            try action(store)
            reloadUsers()
        } catch {
            reloadUsers()
            UIAlertController.makeAlert("数据库操作失败".tr, errorMessage(for: error))
                .byAddCancel("确定".tr)
                .byPresent(self)
        }
    }

    private func errorMessage(for error: Error) -> String {
        if let inputError = error as? JobsCoreDataUserError {
            return inputError.messageKey.tr
        }
        return "数据库操作失败".tr + "\n" + error.localizedDescription
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return users.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let user = users[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "JobsDatabaseUser")
            ?? UITableViewCell.make(style: .subtitle, reuseIdentifier: "JobsDatabaseUser")
        return cell
            .byAccessibilityIdentifier("jobs.database.users.record.\(indexPath.row)")
            .byText(user.name)
            .byDetailText("年龄".tr + ": " + String(user.age))
            .byTitleCor(RootListPreferences.primaryTextColor)
            .byDetailTitleCor(RootListPreferences.secondaryTextColor)
            .byBackgroundColor(RootListPreferences.cardBackgroundColor)
            .byAccessoryType(.disclosureIndicator)
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.byDeselectRow(indexPath)
        showEditor(user: users[indexPath.row])
    }

    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle,
                   forRowAt indexPath: IndexPath) {
        guard editingStyle == .delete else {
            return
        }
        let id = users[indexPath.row].id
        performMutation { store in
            try store.deleteUser(id: id)
        }
    }
}

final class FMDBDemoVC: JobsDatabaseUsersDemoVC {}
