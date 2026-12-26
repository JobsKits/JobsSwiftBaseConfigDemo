//
//  LGOEditProfileDemoVC.swift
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
import SwiftEntryKit         // 浮层与提示入口
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsToast             // 短时提示
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsSwiftTools        // 通用应用工具
import JobsInheritance       // 页面和控件基类
import JobsSwiftAppTools     // 应用层工具
import BRPickerViewSwift     // 滚轮选择器与日期面板
import JobsPhotoSourceSheet  // 媒体来源选择面板
import JobsSwiftBaseDefines  // 基础常量与系统工具

// MARK: - 行模型
private enum EditProfileRow: CaseIterable {

    case avatar
    case nickname
    case gender
    case sign
    case birthday
    case emotion
    case hometown
    case profession

    var title: JobsText {
        switch self {
        /// 处理 .avatar 分支
        case .avatar:
            return "头像"
        /// 处理 .nickname 分支
        case .nickname:
            return "昵称"
        /// 处理 .gender 分支
        case .gender:
            return "性别"
        /// 处理 .sign 分支
        case .sign:
            return "签名"
        /// 处理 .birthday 分支
        case .birthday:
            return "生日"
        /// 处理 .emotion 分支
        case .emotion:
            return "情感"
        /// 处理 .hometown 分支
        case .hometown:
            return "家乡"
        /// 处理 .profession 分支
        case .profession:
            return "职业"
        }
    }
    /// ❤️ 这里的字段“detail”，既可以是String类型，也可以是NSAttributedString类型。合二为一
    var detail: JobsText? {
        switch self {
        /// 处理 .avatar 分支
        case .avatar:
            return nil
        /// 处理 .nickname 分支
        case .nickname:
            return JobsText(JobsRichText.make([JobsRichRun(
                            .text("等级达到2级才能修改昵称"))
                            .font(JobsFont.systemFont(ofSize: 14))
                            .color(JobsCor.systemRed),
                                               JobsRichRun(
                            .text("Eric"))
                            .font(JobsFont.systemFont(ofSize: 14,
                                                      weight: .semibold))
                            .color(JobsCor.secondaryLabel)]))
        /// 处理 .gender 分支
        case .gender:
            return "female"
        /// 处理 .sign 分支
        case .sign:
            return "This person left nothing behind"
        /// 处理 .birthday 分支
        case .birthday:
            return "2025-09-22"
        /// 处理 .emotion 分支
        case .emotion:
            return "secret"
        /// 处理 .hometown 分支
        case .hometown:
            return "Mars"
        /// 处理 .profession 分支
        case .profession:
            return "product manager"
        }
    }
}

final class LGOEditProfileDemoVC: BaseVC {

    private let sections: [[EditProfileRow]] = [[.avatar,
                                                 .nickname,
                                                 .gender,
                                                 .sign],
                                                [.birthday,
                                                 .emotion,
                                                 .hometown,
                                                 .profession]]
    private static let birthdayKey = "LGOEditProfileDemoVC.Birthday"
    private let birthdayIndexPath = IndexPath(row: 0, section: 1)
    private let avatarIndexPath = IndexPath(row: 0, section: 0)

    private lazy var birthdayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }()

    private lazy var birthdayDate: Date = {
        let stored = UserDefaults.standard.string(forKey: Self.birthdayKey) ?? "2025-09-22"
        return birthdayFormatter.date(from: stored) ?? Date()
    }()

    private lazy var profileAvatar: UIImage? = {
        guard let url = Self.avatarURL else {
            return nil
        }
        return UIImage(contentsOfFile: url.path)
    }()

    private static func applyAdaptivePickerTheme(_ theme: BRPickerTheme) {
        theme
            .byPanelBackgroundColor(JobsCor.systemGroupedBackground)
            .byToolbarBackgroundColor(JobsCor.secondarySystemGroupedBackground)
            .byTitleColor(JobsCor.label)
            .byButtonColor(JobsCor.systemBlue)
            .byMaskColor(JobsCor.black.withAlphaComponent(0.55))
            .byPickerTextColor(JobsCor.secondaryLabel)
            .byPickerSelectedTextColor(JobsCor.label)
            .byAutoSelect(false)
    }

    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .plain)
            .byBackgroundColor(JobsCor.systemGroupedBackground)
            .byDataSource(self)
            .byDelegate(self)
            .register()
            .byRegisterCell(AvatarCell.self)
            .byNoContentInsetAdjustment()
            .byNoSectionHeaderTopPadding()
            .byTableFooterView(UIView.jobsMake { _ in })
            .byAddTo(view) { [unowned self] make in
                if view.jobs_hasVisibleTopBar() {
                    make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(5)
                    make.left.right.bottom.equalTo(view.safeAreaLayoutGuide)
                } else {
                    make.edges.equalTo(view.safeAreaLayoutGuide)
                }
            }
    }()
    /// 文本：单列（性别）
    private lazy var eduPicker: BRStringPicker = { [unowned self] in
        BRStringPicker()
            .byDataSource(["女",
                           "男",
                           "不想透露"])
            .bySelectedIndex(2)
            .byTheme { theme in
                Self.applyAdaptivePickerTheme(theme)
            }
            .byToolbar { cfg in
                cfg
                    .byTitle("".tr)
                    .byCancelText("取消")
                    .byConfirmText("完成")
            }
            .byResult { value in
                let idx = ["女",
                           "男",
                           "不想透露"].firstIndex(of: value) ?? -1
                ("单列：\(value)（index=\(idx)）").toast
            }
    }()
    /// 文本：单列（情感状态）
    private lazy var emotionPicker: BRStringPicker = { [unowned self] in
        BRStringPicker()
            .byDataSource(["已婚",
                           "单身",
                           "不想透露"])
            .bySelectedIndex(2)
            .byTheme { theme in
                Self.applyAdaptivePickerTheme(theme)
            }
            .byToolbar { cfg in
                cfg
                    .byTitle("".tr)
                    .byCancelText("取消")
                    .byConfirmText("完成")
            }
            .byResult { value in
                ("单列：\(value)（index=?）").toast
            }
    }()
    private lazy var birthdayPicker: BRDatePicker = {
        BRDatePicker()
            .byMode(.ymd)
            .byTheme { theme in
                Self.applyAdaptivePickerTheme(theme)
            }
            .byToolbar { configuration in
                configuration
                    .byTitle("选择年月日".tr)
                    .byCancelText("取消".tr)
                    .byConfirmText("完成".tr)
            }
            .byResult { [weak self] date in
                guard let self else {
                    return
                }
                birthdayDate = date
                UserDefaults.standard.set(birthdayFormatter.string(from: date), forKey: Self.birthdayKey)
                tableView.byReloadRows(at: [birthdayIndexPath], with: .none)
            }
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemGroupedBackground)
        jobsSetupGKNav(title: "编辑个人资料".tr)
        tableView.byVisible(YES)
    }

    private func pickAvatar() {
        JobsPhotoSourceSheet.present(from: self,
                                     albumTitle: "从手机相册选择".tr,
                                     cameraTitle: "拍摄".tr,
                                     cancelTitle: "取消".tr,
                                     cameraSubtitle: "照片".tr,
                                     onAlbum: { [weak self] in
            guard let self else {
                return
            }
            MediaPickerService.pickFromPhotoLibrary(from: self, maxSelection: 1, thumbnailMaxPixelSize: 512,
                                                    onFailure: { [weak self] error in
                guard let self, error != .cancelled, error != .presenterBusy else {
                    return
                }
                JobsToast.show(text: "图片加载失败".tr, in: view.window)
            }) { [weak self] images in
                if let image = images.first {
                    self?.savePickedAvatar(image)
                }
            }
        }, onCamera: { [weak self] in
            guard let self else {
                return
            }
            MediaPickerService.pickFromCamera(from: self) { [weak self] image in
                self?.savePickedAvatar(image)
            }
        })
    }

    private func savePickedAvatar(_ image: UIImage) {
        do {
            profileAvatar = try Self.saveAvatar(image)
            tableView.byReloadRows(at: [avatarIndexPath], with: .none)
        } catch {
            JobsToast.show(text: "保存失败".tr, in: view.window)
        }
    }

    private static var avatarURL: URL? {
        return FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first?
            .appendingPathComponent("JobsEditProfile", isDirectory: true)
            .appendingPathComponent("avatar.png")
    }

    private static func saveAvatar(_ image: UIImage) throws -> UIImage {
        let largestSide = max(image.size.width, image.size.height)
        guard largestSide.isFinite, largestSide > 0 else {
            throw CocoaError(.fileWriteUnknown)
        }
        let scale = min(1, 512 / largestSide)
        let size = CGSize(width: max(1, (image.size.width * scale).rounded()),
                          height: max(1, (image.size.height * scale).rounded()))
        let format = UIGraphicsImageRendererFormat.default()
        format.scale = 1
        let avatar = UIGraphicsImageRenderer(size: size, format: format).image { _ in
            image.draw(in: CGRect(origin: .zero, size: size))
        }
        guard let data = avatar.pngData(), let url = avatarURL else {
            throw CocoaError(.fileWriteUnknown)
        }
        try FileManager.default.createDirectory(at: url.deletingLastPathComponent(),
                                                withIntermediateDirectories: true)
        try data.write(to: url, options: .atomic)
        return avatar
    }
}
// MARK: - UITableViewDataSource
extension LGOEditProfileDemoVC: UITableViewDataSource {

    func numberOfSections(in tableView: UITableView) -> Int {
        sections.count
    }

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        sections[section].count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let row = sections[indexPath.section] [indexPath.row]
        switch row {
        /// 处理 .avatar 分支
        case .avatar:
            return tableView
                .byDequeueReusableCell(withType: AvatarCell.self,
                                       for: indexPath)
                .byAccessibilityIdentifier("jobs.profile.row.avatar")
                .byAccessoryType(.disclosureIndicator)
                .byData(JobsBaseCellConfig(title: row.title, image: profileAvatar))
        /// 未匹配已知分支时执行兜底处理
        default:
            let detail = row == .birthday
                ? JobsText(birthdayFormatter.string(from: birthdayDate))
                : row.detail
            return tableView
                .byDequeueReusableCell(withType: BaseTableViewCellByValue1.self,
                                       for: indexPath)
                .byAccessibilityIdentifier("jobs.profile.row.\(row)")
                .byTitleFont(JobsFont.systemFont(ofSize: 16))
                .byDetailTitleFont((JobsFont.systemFont(ofSize: 14)))
                .bySelectionStyle(.none)
                .byAccessoryType(.disclosureIndicator)
                .bySeparatorInset(.init(top: 0,
                                        left: 16,
                                        bottom: 0,
                                        right: 16))
                .byTitleCor(JobsCor.label)
                .byDetailTitleCor(JobsCor.secondaryLabel)
                .byBackgroundColor(JobsCor.secondarySystemGroupedBackground)
                .byData(JobsBaseCellConfig(title: row.title,
                                           detail: detail))
        }
    }
}
// MARK: - UITableViewDelegate
extension LGOEditProfileDemoVC: UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   heightForRowAt indexPath: IndexPath) -> CGFloat {
        let row = sections[indexPath.section] [indexPath.row]
        return row == .avatar ? 72 : 52
    }

    func tableView(_ tableView: UITableView,
                   heightForHeaderInSection section: Int) -> CGFloat {
        return section == 0 ? 4 : 8
    }

    func tableView(_ tableView: UITableView,
                   viewForHeaderInSection section: Int) -> UIView? {
        UIView
            .jobsMake { _ in }
            .byBackgroundColor(JobsCor.clear)
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath,
                              animated: true)
        let row = sections[indexPath.section] [indexPath.row]
        switch row {
        /// 处理 .avatar 分支
        case .avatar:
            pickAvatar()
        /// 处理 .nickname 分支
        case .nickname:
            LGOEditNicknameVC()
                .byData("https://www.baidu.com")
                .byPush(self)
                .byCompletion {
                    print("❤️结束❤️ fromBottom")
                }
        /// 处理 .gender 分支
        case .gender:
            self.eduPicker.byPresent(in: self.view)
        /// 处理 .sign 分支
        case .sign:
            SwiftEntryKit.display(entry: PhotoPermissionAlertView()
                .onLimited {
                    print("有限访问")
                    SwiftEntryKit.dismiss()
                }
                .onFull {
                    print("全部允许")
                    SwiftEntryKit.dismiss()
                }
                .onDeny {
                    print("不允许")
                    SwiftEntryKit.dismiss()
                },
                                  using: makeEKAttributes())
        /// 处理 .birthday 分支
        case .birthday:
            let now = Date()
            birthdayPicker
                .bySelectDate(birthdayDate)
                .byMinDate(birthdayFormatter.calendar.date(byAdding: .year, value: -80, to: now))
                .byMaxDate(now)
                .byPresent(in: view)
        /// 处理 .emotion 分支
        case .emotion:
            eduPicker.byPresent(in: self.view)
        /// 处理 .hometown 分支
        case .hometown:
            "可能这个最后要被取消".tr.toast
        /// 处理 .profession 分支
        case .profession:
            SwiftEntryKit.display(entry: PhotoPermissionAlertView()
                .onLimited {
                    print("有限访问")
                    SwiftEntryKit.dismiss()
                }
                .onFull {
                    print("全部允许")
                    SwiftEntryKit.dismiss()
                }
                .onDeny {
                    print("不允许")
                    SwiftEntryKit.dismiss()
                },
                                  using: makeEKAttributes())
        }
    }
}
// MARK: - 头像 cell
public final class AvatarCell: UITableViewCell {

    private static var defaultAvatar: UIImage? {
        return UIImage.make(named: "Ani") ?? UIImage(systemName: "person.crop.circle.fill")
    }

    private lazy var avatarView: UIImageView = {
        UIImageView
            .jobsMake { _ in }
            .byContentMode(.scaleAspectFill)
            .byImage(Self.defaultAvatar)
            .byClipsToBounds(true)
            .byCornerRadius(22)
            .byBackgroundColor(JobsCor.tertiarySystemBackground)
            .byAddTo(contentView) { [unowned self] make in
                make.size.equalTo(CGSize(width: 44, height: 44))
                make.centerY.equalToSuperview()
            // 预留 disclosureIndicator 的空间
                make.trailing.equalToSuperview().inset(16)
            }
    }()

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override init(style: UITableViewCell.CellStyle,
                  reuseIdentifier: String?) {
        super.init(style: .default,
                   reuseIdentifier: reuseIdentifier)
        byBackgroundColor(JobsCor.secondarySystemGroupedBackground)
        contentView.byBackgroundColor(JobsCor.secondarySystemGroupedBackground)
        textLabel?
            .byFont(JobsFont.systemFont(ofSize: 16))
            .byTextColor(JobsCor.label)
        detailTextLabel?
            .byFont(JobsFont.systemFont(ofSize: 14))
            .byTextColor(JobsCor.secondaryLabel)
        avatarView.byVisible(YES)
    }

    @discardableResult
    /// 富文本的优先级比普通文本高。即，如果同时设置富文本和普通文本，优先展示富文本
    func byData(_ any: Any?) -> Self {
        guard let cfg = any as? JobsBaseCellConfig else {
            return self
        }
        if let title = cfg.title {
            textLabel?.byJobsAttributedText(title)
        }
        if let detail = cfg.detail {
            detailTextLabel?.byJobsAttributedText(detail)
        }
        avatarView.byImage(cfg.image ?? Self.defaultAvatar)
        return self
    }
}
