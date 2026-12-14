//
//  ObjectBoxDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
import Jobsl10n              // 界面本地化
#endif
import SnapKit               // 自动布局约束
import ObjectBox             // 本地对象数据库
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsToast             // 短时提示
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsEmptyView         // 空状态视图
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

final class ObjectBoxDemoVC: BaseVC {

    // MARK: - Data
    private lazy var personBox: Box<Human>? = {
        switch ObjectBoxManager.sharedResult {
        case .success(let manager):
            return manager.humanBox
        case .failure(let error):
            "ObjectBox 初始化失败: \(error)".toast
            return nil
        }
    }()
    private var dataSource: [Human] = []
    private var selectedPerson: Human?
    // MARK: - UI
    private lazy var nameTextField: UITextField = {
        UITextField
            .jobsMake { _ in }
            .tr_setPlaceholder("输入姓名".tr)
            .byBorderStyle(.roundedRect)
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(16)
                } else {
                    make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(16)
                }
                make.left.equalToSuperview().offset(16)
                make.right.equalToSuperview().inset(16)
                make.height.equalTo(44)
            }
    }()

    private lazy var ageTextField: UITextField = {
        UITextField
            .jobsMake { _ in }
            .tr_setPlaceholder("输入年龄".tr)
            .byBorderStyle(.roundedRect)
            .byKeyboardType(.numberPad)
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(nameTextField.snp.bottom).offset(12)
                make.left.right.height.equalTo(nameTextField)
            }
    }()

    private lazy var addButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("新增".tr, for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16, weight: .semibold))
            .byTitleColor(JobsCor.white)
            .byBackgroundColor(JobsCor.systemBlue)
            .byCornerRadius(10)
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                guard let personBox else {
                    return
                }
                guard let input = buildInputPerson() else {
                    return
                }
                do {
                    try personBox.put(input)
                    clearInput()
                    selectedPerson = nil
                    loadAllPersons()
                } catch {
                    "新增失败: \(error)".toast
                }
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(ageTextField.snp.bottom).offset(16)
                make.left.equalToSuperview().offset(16)
                make.height.equalTo(44)
                make.width.equalTo(view).multipliedBy(0.5).offset(-22)
            }
    }()

    private lazy var updateButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("修改选中项".tr, for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16, weight: .semibold))
            .byTitleColor(JobsCor.label)
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(10)
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                guard let personBox else {
                    return
                }
                guard let selectedPerson else {
                    "请先在列表里选中一条数据".tr.toast
                    return
                }
                guard let name = nameTextField.text?
                    .trimmingCharacters(in: .whitespacesAndNewlines),
                      !name.isEmpty else {
                    "姓名不能为空".tr.toast
                    return
                }
                guard let ageText = ageTextField.text?
                    .trimmingCharacters(in: .whitespacesAndNewlines),
                      let age = Int32(ageText) else {
                    "年龄不合法".tr.toast
                    return
                }
                selectedPerson.name = name
                selectedPerson.age = age
                do {
                    try personBox.put(selectedPerson)
                    clearInput()
                    self.selectedPerson = nil
                    loadAllPersons()
                } catch {
                    "修改失败: \(error)".toast
                }
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(addButton)
                make.left.equalTo(addButton.snp.right).offset(12)
                make.height.width.equalTo(addButton)
            }
    }()

    private lazy var deleteButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("删除选中项".tr, for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16, weight: .semibold))
            .byTitleColor(JobsCor.label)
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(10)
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                guard let personBox else {
                    return
                }
                guard let selectedPerson else {
                    "请先在列表里选中一条数据".tr.toast
                    return
                }
                do {
                    try personBox.remove(selectedPerson.id)
                    clearInput()
                    self.selectedPerson = nil
                    loadAllPersons()
                } catch {
                    "删除失败: \(error)".toast
                }
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(addButton.snp.bottom).offset(12)
                make.left.equalToSuperview().offset(16)
                make.height.equalTo(44)
                make.width.equalTo(view).multipliedBy(0.5).offset(-22)
            }
    }()

    private lazy var queryButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("查询全部".tr, for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16, weight: .semibold))
            .byTitleColor(JobsCor.label)
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(10)
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                self.loadAllPersons()
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(deleteButton)
                make.left.equalTo(deleteButton.snp.right).offset(12)
                make.height.width.equalTo(deleteButton)
            }
    }()

    private lazy var clearInputButton: UIButton = {
        UIButton.sys()
            .tr_setTitle("清空输入".tr, for: .normal)
            .byTitleFont(JobsFont.systemFont(ofSize: 16, weight: .semibold))
            .byTitleColor(JobsCor.label)
            .byBackgroundColor(JobsCor.secondarySystemBackground)
            .byCornerRadius(10)
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                self.clearInput()
                self.selectedPerson = nil
                self.tableView.reloadData()
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(deleteButton.snp.bottom).offset(12)
                make.left.equalToSuperview().offset(16)
                make.height.equalTo(44)
                make.width.equalTo(view).multipliedBy(0.5).offset(-22)
            }
    }()

    private lazy var tableView: UITableView = {
        UITableView
            .jobsMake { _ in }
            .byDataSource(self)
            .byDelegate(self)
            .byRegisterCell(UITableViewCell.self)
            .byRowHeight(UITableView.automaticDimension)
            .byEstimatedRowHeight(64)
            .byNoContentInsetAdjustment()
            .bySeparatorStyle(.singleLine)
            .byNoSectionHeaderTopPadding()
            .byEmptyButtonProvider { [weak self] in
                UIButton.sys()
                    .tr_setTitle("暂无数据".tr, for: .normal)
                    .bySubTitle("查询全部".tr, for: .normal)
                    .byImage("tray".sysImg, for: .normal)
                    .byImagePlacement(.top)
                    .onTap { [weak self] _ in
                        self?.loadAllPersons()
                    }
            }
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(clearInputButton.snp.bottom).offset(16)
                make.left.right.equalToSuperview()
                make.bottom.equalTo(view.safeAreaLayoutGuide)
            }
    }()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "ObjectBox CRUD".tr)
        view.byBackgroundColor(JobsCor.systemBackground)
        _ = personBox
        nameTextField.byVisible(YES)
        ageTextField.byVisible(YES)
        addButton.byVisible(YES)
        updateButton.byVisible(YES)
        deleteButton.byVisible(YES)
        queryButton.byVisible(YES)
        clearInputButton.byVisible(YES)
        tableView.byVisible(YES)
        loadAllPersons()
    }
}
// MARK: - Data
private extension ObjectBoxDemoVC {

    func buildInputPerson() -> Human? {
        guard let name = nameTextField.text?
            .trimmingCharacters(in: .whitespacesAndNewlines),
              !name.isEmpty else {
            "姓名不能为空".tr.toast
            return nil
        }
        guard let ageText = ageTextField.text?
            .trimmingCharacters(in: .whitespacesAndNewlines),
              let age = Int32(ageText) else {
            "年龄不合法".tr.toast
            return nil
        }
        return Human(name: name,
                     age: age)
    }

    func loadAllPersons() {
        guard let personBox else {
            dataSource.removeAll()
            tableView.reloadData()
            return
        }
        do {
            let persons = try personBox.all()
            dataSource = persons.sorted {
                $0.id > $1.id
            }
            tableView.reloadData()
        } catch {
            "查询失败: \(error)".toast
        }
    }

    func clearInput() {
        nameTextField.byText(nil)
        ageTextField.byText(nil)
    }
}
// MARK: - UITableViewDataSource
extension ObjectBoxDemoVC: UITableViewDataSource {

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        dataSource.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let human = dataSource[indexPath.row]
        return tableView
            .byDequeueReusableCell(withType: UITableViewCell.self,
                                   for: indexPath)
            .byListConfig {
                $0
                    .byText("\(human.name) - \(human.age)岁")
                    .bySecondaryText("id: \(human.id)")
            }
            .byAccessoryType(human.id == selectedPerson?.id ? .checkmark : .none)
    }
}
// MARK: - UITableViewDelegate
extension ObjectBoxDemoVC: UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath,
                              animated: true)
        let human = dataSource[indexPath.row]
        selectedPerson = human
        nameTextField.byText(human.name)
        ageTextField.byText("\(human.age)")
        tableView.reloadData()
    }
}
