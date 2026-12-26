//
//  Demo@JobsSwiftRefresher.swift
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
import ImageIO
import AVFoundation
import UniformTypeIdentifiers
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsBy3rdTools        // 第三方组件的 Jobs 适配
import JobsInheritance       // 页面和控件基类
import JobsFuseAnimation     // 融合动画组件
import JobsSwiftRefresher    // 列表刷新工具
import JobsSwiftBaseDefines  // 基础常量与系统工具
/// 上：横向侧拉（Left/Right）
/// 下：纵向下拉/上拉（Header/Footer）

final class JobsSwiftRefresherDemoVC: BaseVC {

    private let cardHeight: CGFloat = 110
    private let animatorTitles = ["今日头条",
                                  "抖音双球",
                                  "单图",
                                  "多图定时轮播",
                                  "GIF",
                                  "Lottie",
                                  "系统菊花"]
    private let animatorDetails = ["蝴蝶结与尖角轮廓连续形变",
                                   "红绿双球交叉换位",
                                   "一张 UIImage 静态展示",
                                   "多张 UIImage 由 JobsTimer 定时换帧",
                                   "运行时生成 GIF Data 并循环播放",
                                   "下拉进度驱动 Lottie，刷新态循环播放",
                                   "UIActivityIndicatorView 系统动画"]
    private let instructions = "选择同一套动画，应用到横向左右侧拉和竖向下拉、上拉。横向两端分别回退和添加卡片；竖向下拉刷新列表，上拉加载更多。"
    private var hItems = 18
    private var rows = 20
    private var selectedAnimatorIndex = 0
    private var didAutoStart = false
    private var showsAnimators = false
    private lazy var frames = jobs_makeRefreshFrames()
    private lazy var gif = jobs_makeGIFData(frames: frames)

    private lazy var hLayout: UICollectionViewFlowLayout = {
        UICollectionViewFlowLayout
            .jobsMake { _ in }
            .byScrollDirection(.horizontal)
            .byMinimumLineSpacing(12)
            .byMinimumInteritemSpacing(12)
            .bySectionInset(UIEdgeInsets(top: 12,
                                         left: 12,
                                         bottom: 12,
                                         right: 12))
            .byItemSize(CGSize(width: 112, height: cardHeight))
    }()

    private lazy var collectionView: UICollectionView = {
        UICollectionView(frame: .zero,
                         collectionViewLayout: hLayout)
            .byDataSource(self)
            .byDelegate(self)
            .byRegisterCell(HCell.self)
            .byBackgroundView(nil)
            .byShowsHorizontalScrollIndicator(false)
            .byAlwaysBounceHorizontal(true)// 即使不满一屏也允许左右拉
            .byAccessibilityIdentifier("jobs.refresher.horizontal")
            .byContentInsetAdjustmentBehavior(.never)
            .enableRefreshHaptics(true)
            .setRefreshSound("Sound.wav")
        // 左侧拉：比如“上一页/回退”
        .bySideRefresh(with: jobs_makeAnimator(at: 0),
                       container: self,
                       at: .left,
                       trigger: 70) { [weak self] in
                guard let self else {
                    return
                }
                onMainAsync(self) { vc in
                    try? await Task.sleep(nanoseconds: 900_000_000)
                // 模拟“刷新完成”：减少一个 item 并刷新
                    self.hItems = max(8,
                                      self.hItems - 1)
                    self.collectionView.byReloadData()
                    self.collectionView.switchSideRefresh(.left,
                                                          to: .normal)
                }
            }
        // 右侧拉：比如“下一页/加载更多卡片”
        .bySideRefresh(with: jobs_makeAnimator(at: 0),
                       container: self,
                       at: .right,
                       trigger: 70) { [weak self] in
                guard let self else {
                    return
                }
                onMainAsync(self) { vc in
                    try? await Task.sleep(nanoseconds: 900_000_000)
                    self.hItems += 3
                    self.collectionView.byReloadData()
                    self.collectionView.switchSideRefresh(.right,
                                                          to: .normal)
                }
            }
    }()

    private lazy var tableView: UITableView = {
        UITableView(frame: .zero,
                    style: .insetGrouped)
            .byRowHeight(48)
            .byEstimatedRowHeight(48)
            .byDataSource(self)
            .byDelegate(self)
            .byBackgroundColor(JobsCor.systemGroupedBackground)
            .byAccessibilityIdentifier("jobs.refresher.vertical")
            .byNoContentInsetAdjustment()
            .byNoSectionHeaderTopPadding()
            .enableRefreshHaptics(true)
            .setRefreshSound("Sound.wav")
        // 下拉刷新 Header
        .byRefreshHeader(animator: jobs_makeAnimator(at: 0),
                         container: self,
                         height: 72,
                         trigger: 66) { [weak self] in
                guard let self else {
                    return
                }
                onMainAsync(self) { vc in
                    try? await Task.sleep(nanoseconds: 1_000_000_000)
                    self.rows = 20
                    self.tableView.byReloadData()
                    self.tableView.switchRefreshHeader(to: .normal)
                    self.tableView.switchRefreshFooter(to: .normal) // 复位“无更多”
                }
            }
        // 上拉加载 Footer
        .byRefreshFooter(animator: jobs_makeAnimator(at: 0),
                         container: self,
                         trigger: 66) { [weak self] in
                guard let self else {
                    return
                }
                onMainAsync(self) { vc in
                    try? await Task.sleep(nanoseconds: 1_000_000_000)
                    if self.rows < 60 {
                        self.rows += 20
                        self.tableView.byReloadData()
                        self.tableView.switchRefreshFooter(to: .normal)
                    } else {
                        self.tableView.switchRefreshFooter(to: .noMoreData)
                    }
                }
            }
    }()

    private lazy var instructionsTextView = UITextView.jobsMake { _ in }
        .byAccessibilityIdentifier("jobs.refresher.instructions")
        .byFont(JobsFont.preferredFont(forTextStyle: .footnote))
        .byTextColor(JobsCor.label)
        .byEditable(false)
        .bySelectable(false)
        .byTextContainerInset(UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12))
        .byLineFragmentPadding(0)
        .byBackgroundColor(JobsCor.secondarySystemGroupedBackground)
        .byCornerRadius(12)

    private lazy var animationSectionButton = UIButton.sys()
        .byAccessibilityIdentifier("jobs.refresher.animationSection")
        .byTitleColor(JobsCor.label)
        .byTitleFont(JobsFont.preferredFont(forTextStyle: .headline))
        .byImagePlacement(.trailing, padding: 8)
        .byContentHorizontalAlignment(.leading)
        .onTap { [weak self] _ in
            guard let self else {
                return
            }
            showsAnimators.toggle()
            updateAnimationSection()
            UIView.jobsAnimateWithOptions(UIAccessibility.isReduceMotionEnabled ? 0 : 0.22,
                                          options: [.beginFromCurrentState, .curveEaseInOut],
                                          animations: {
                self.animatorPicker.isHidden = !self.showsAnimators
                self.view.layoutIfNeeded()
            })
        }

    private lazy var animatorPicker = UITableView(frame: .zero, style: .plain)
        .byAccessibilityIdentifier("jobs.refresher.animatorPicker")
        .byDataSource(self)
        .byDelegate(self)
        .byRowHeight(48)
        .byNoContentInsetAdjustment()
        .byCornerRadius(12)
        .byBackgroundColor(JobsCor.secondarySystemGroupedBackground)

    override func viewDidLoad() {
        super.viewDidLoad()
        jobsSetupGKNav(title: "JobsSwiftRefresher")
        gk_navTitleView = UIStackView(arrangedSubviews: [UILabel.jobsMake { _ in }
            .byText("JobsSwiftRefresher")
            .byFont(JobsFont.systemFont(ofSize: 17,
                                        weight: .semibold))
            .byThemeTextColor(.textPrimary),
                                                         UILabel.jobsMake { _ in }
                                                             .tr_setText("横向与竖向刷新".tr)
                .byFont(JobsFont.systemFont(ofSize: 12))
                                                             .byThemeTextColor(.textSecondary),])
        .byAxis(.vertical)
        .byAlignment(.center)
        .bySpacing(1)
        view.byBackgroundColor(JobsCor.systemBackground)
        instructionsTextView.byText(instructions.tr)
        animatorPicker.isHidden = true
        let stack = UIStackView(arrangedSubviews: [instructionsTextView,
                                                   animationSectionButton,
                                                   animatorPicker,
                                                   demoLabel("横向刷新".tr),
                                                   collectionView,
                                                   demoLabel("竖向刷新".tr),
                                                   tableView,]).byAxis(.vertical).bySpacing(6)
        stack.byAddTo(view) { [unowned self] make in
            make.top.equalTo(gk_navigationBar.snp.bottom).offset(8)
            make.leading.trailing.equalTo(view.safeAreaLayoutGuide).inset(12)
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(6)
        }
        instructionsTextView.snp.makeConstraints { make in
            make.height.equalTo(80).priority(.high)
            make.height.greaterThanOrEqualTo(44)
        }
        animationSectionButton.snp.makeConstraints { $0.height.equalTo(44) }
        animatorPicker.snp.makeConstraints { $0.height.equalTo(144).priority(.high) }
        collectionView.snp.makeConstraints { $0.height.equalTo(cardHeight + 12).priority(.high) }
        tableView.snp.makeConstraints { $0.height.greaterThanOrEqualTo(60).priority(.required) }
        updateAnimationSection()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard !didAutoStart else {
            return
        }
        didAutoStart = true
        tableView.switchRefreshHeader(to: .refreshing)
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        tableView.switchRefreshHeader(to: .normal)
    }

    private func demoLabel(_ title: String) -> UILabel {
        UILabel.jobsMake { _ in }
            .tr_setText(title)
            .byFont(JobsFont.preferredFont(forTextStyle: .subheadline))
            .byThemeTextColor(.textPrimary)
    }

    private func updateAnimationSection() {
        let title = "动画插件".tr + " · " + animatorTitles[selectedAnimatorIndex].tr
        let chevron = showsAnimators ? "chevron.down" : "chevron.right"
        animationSectionButton.byTitle(title).byImage(chevron.sysImg)
        animationSectionButton.accessibilityValue = (showsAnimators ? "已展开".tr : "已折叠".tr)
    }
}

extension JobsSwiftRefresherDemoVC: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        tableView === animatorPicker ? animatorTitles.count : rows
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView === animatorPicker {
            let identifier = "AnimatorCell"
            let cell = tableView.dequeueReusableCell(withIdentifier: identifier)
                ?? UITableViewCell.make(style: .subtitle, reuseIdentifier: identifier)
            return cell
                .byAccessibilityIdentifier("jobs.refresher.animator.\(indexPath.row)")
                .byText(animatorTitles[indexPath.row].tr)
                .bySecondaryText(animatorDetails[indexPath.row].tr)
                .byTitleCor(JobsCor.label)
                .byDetailTitleCor(JobsCor.secondaryLabel)
                .byAccessoryType(indexPath.row == selectedAnimatorIndex ? .checkmark : .none)
                .byBackgroundColor(JobsCor.secondarySystemGroupedBackground)
        }
        let identifier = "ContentCell"
        let cell = tableView.dequeueReusableCell(withIdentifier: identifier)
            ?? UITableViewCell.make(style: .default, reuseIdentifier: identifier)
        return cell
            .byText("Row \(indexPath.row)")
            .byTitleCor(JobsCor.label)
            .bySelectionStyle(.none)
            .byBackgroundColor(JobsCor.secondarySystemGroupedBackground)
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.byDeselectRow(indexPath)
        if tableView === animatorPicker {
            jobs_selectAnimator(at: indexPath.row)
        }
    }
}
// MARK: - UICollectionViewDataSource
extension JobsSwiftRefresherDemoVC: UICollectionViewDataSource {

    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        hItems
    }
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        collectionView
            .byDequeueCell(HCell.self,
                           for: indexPath)
            .byData(indexPath.item)
            .onResult { _ in
            }
    }
}
// MARK: - UICollectionViewDelegateFlowLayout (可选扩展)
extension JobsSwiftRefresherDemoVC: UICollectionViewDelegateFlowLayout { }

private extension JobsSwiftRefresherDemoVC {

    func jobs_selectAnimator(at index: Int) {
        guard animatorTitles.indices.contains(index) else {
            return
        }
        selectedAnimatorIndex = index
        let vertical: [JobsPosition] = [.header,
                                        .footer]
        for edge in vertical {
            tableView.byReplaceRefreshAnimator(jobs_makeAnimator(at: index), at: edge)
        }
        let horizontal: [JobsPosition] = [.left,
                                          .right]
        for edge in horizontal {
            collectionView.byReplaceRefreshAnimator(jobs_makeAnimator(at: index), at: edge)
        }
        animatorPicker.byReloadData()
        updateAnimationSection()
        tableView.switchRefreshHeader(to: .refreshing)
    }

    func jobs_makeAnimator(at index: Int) -> JobsRefreshAnimatorProtocol {
        switch index {
        case 0:
            return JobsTodayNewsRefreshView(config: JobsTodayNewsRefreshConfig(lineWidth: 2, triangleWidth: 18,
                triangleHeight: 19, centerGap: 1, cycleDuration: 0.65))
        case 1:
            return JobsDouyinRefreshView(config: JobsDouyinRefreshConfig(dotDiameter: 16, horizontalTravel: 30,
                jumpHeight: 10, cycleDuration: 0.84))
        case 2:
            return JobsImageRefreshView(image: frames.first ?? UIImage(named: "菊花加载") ?? UIImage.make { _ in })
        case 3:
            return JobsImageRefreshView(images: frames, frameInterval: 0.12)
        case 4:
            return JobsGIFRefreshView(gifData: gif)
        case 5:
            return JobsLottieRefreshView(animationNamed: "9squares_AlBoardman",
                                         indicatorSize: CGSize(width: 34, height: 34))
        default:
            return JobsSystemRefreshView()
        }
    }

    func jobs_makeRefreshFrames() -> [UIImage] {
        let names = ["arrow.up",
                     "arrow.right",
                     "arrow.down",
                     "arrow.left"]
        let colors = [JobsCor.systemRed,
                      JobsCor.systemOrange,
                      JobsCor.systemBlue,
                      JobsCor.systemGreen]
        let symbolConfiguration = UIImage.SymbolConfiguration(pointSize: 28,
                                                              weight: .semibold)
        return zip(names,
                   colors).compactMap { name, color in
            UIImage(systemName: name,
                    withConfiguration: symbolConfiguration)?
                .withTintColor(color,
                               renderingMode: .alwaysOriginal)
        }
    }

    func jobs_makeGIFData(frames: [UIImage]) -> Data {
        let data = NSMutableData.jobsMake { _ in }
        guard !frames.isEmpty,
              let destination = CGImageDestinationCreateWithData(data,
                                                                 UTType.gif.identifier as CFString,
                                                                 frames.count,
                                                                 nil) else {
            return Data()
        }
        let gifProperties: [CFString: Any] = [
            kCGImagePropertyGIFLoopCount: 0
        ]
        CGImageDestinationSetProperties(destination,
                                        [
                kCGImagePropertyGIFDictionary: gifProperties
            ] as CFDictionary)
        let frameProperties: [CFString: Any] = [
            kCGImagePropertyGIFDelayTime: 0.12
        ]
        let canvas = UIGraphicsImageRenderer(size: CGSize(width: 48, height: 48))
        for frame in frames {
            let raster = canvas.image { _ in
                let destination = CGRect(x: 0, y: 0, width: 48, height: 48)
                let symbol = AVMakeRect(aspectRatio: frame.size, insideRect: destination.insetBy(dx: 8, dy: 8))
                frame.draw(in: symbol)
            }
            guard let image = raster.cgImage else {
                continue
            }
            CGImageDestinationAddImage(destination, image, [kCGImagePropertyGIFDictionary: frameProperties] as CFDictionary)
        }
        guard CGImageDestinationFinalize(destination) else {
            return Data()
        }
        return data as Data
    }
}
