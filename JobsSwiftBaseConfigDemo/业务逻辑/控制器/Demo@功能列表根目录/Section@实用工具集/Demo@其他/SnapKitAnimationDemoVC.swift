//
//  SnapKitAnimationDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月26日，星期四.
//

import UIKit
import SnapKit               // 自动布局约束
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import Jobsl10n              // 界面本地化
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsInheritance       // 页面和控件基类

final class SnapKitAnimationDemoVC: BaseVC {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(.systemBackground)
        jobsSetupGKNav(title: "SnapKit 约束动画".tr)
        installAnimationDemos()
    }

    private func installAnimationDemos() {
        let scroll = UIScrollView()
            .byAddTo(view) { [unowned self] make in
                make.top.equalTo(gk_navigationBar.snp.bottom)
                make.leading.trailing.bottom.equalTo(view.safeAreaLayoutGuide)
            }
        let stack = UIStackView()
            .byAxis(.vertical)
            .bySpacing(14)
            .byAddTo(scroll) { make in
                make.edges.equalTo(scroll.contentLayoutGuide).inset(16)
                make.width.equalTo(scroll.frameLayoutGuide).offset(-32)
            }
        installPositionDemo(in: stack)
        installSizeDemo(in: stack)
        installAlignmentDemo(in: stack)
    }

    private func addStage(to stack: UIStackView,
                          title: String,
                          action: @escaping (UIView) -> Void) -> UIView {
        let card = UIStackView()
            .byAxis(.vertical)
            .byBackgroundColor(.secondarySystemGroupedBackground)
            .byCornerRadius(14)
        card.isLayoutMarginsRelativeArrangement = true
        card.directionalLayoutMargins = NSDirectionalEdgeInsets(top: 8, leading: 10, bottom: 10, trailing: 10)
        stack.addArrangedSubview(card)

        let stage = UIView.jobsMake { _ in }
            .byBackgroundColor(.tertiarySystemGroupedBackground)
            .byCornerRadius(10)
            .byClipsToBounds(true)
        let button = UIButton.sys()
            .tr_setTitle(title.tr, for: .normal)
            .byTitleColor(.systemBlue, for: .normal)
            .byTitleFont(.preferredFont(forTextStyle: .headline))
            .onTap { _ in
                stage.layoutIfNeeded()
                action(stage)
                if UIAccessibility.isReduceMotionEnabled {
                    stage.layoutIfNeeded()
                } else {
                    UIView.animate(withDuration: 0.35, delay: 0, options: .beginFromCurrentState) {
                        stage.layoutIfNeeded()
                    }
                }
            }
        card.addArrangedSubview(button)
        card.addArrangedSubview(stage)
        button.snp.makeConstraints { make in
            make.height.greaterThanOrEqualTo(44)
        }
        stage.snp.makeConstraints { make in
            make.height.equalTo(68)
        }
        return stage
    }

    private func installPositionDemo(in stack: UIStackView) {
        let marker = UIView.jobsMake { _ in }
            .byBackgroundColor(.systemBlue)
            .byCornerRadius(10)
        var moved = false
        var horizontalPosition: Constraint?
        let stage = addStage(to: stack, title: "位置移动") { _ in
            moved.toggle()
            horizontalPosition?.update(offset: moved ? 66 : 0)
        }
        marker.byAddTo(stage) { make in
            horizontalPosition = make.centerX.equalToSuperview().constraint
            make.centerY.equalToSuperview()
            make.size.equalTo(CGSize(width: 44, height: 30))
        }
    }

    private func installSizeDemo(in stack: UIStackView) {
        let marker = UIView.jobsMake { _ in }
            .byBackgroundColor(.systemTeal)
            .byCornerRadius(10)
        var expanded = false
        let stage = addStage(to: stack, title: "尺寸变化") { _ in
            expanded.toggle()
            marker.snp.updateConstraints { make in
                make.width.equalTo(expanded ? 126 : 58)
                make.height.equalTo(expanded ? 48 : 28)
            }
        }
        marker.byAddTo(stage) { make in
            make.center.equalToSuperview()
            make.width.equalTo(58)
            make.height.equalTo(28)
        }
    }

    private func installAlignmentDemo(in stack: UIStackView) {
        let marker = UIView.jobsMake { _ in }
            .byBackgroundColor(.systemIndigo)
            .byCornerRadius(10)
        var alignedTrailing = false
        let stage = addStage(to: stack, title: "对齐切换") { _ in
            alignedTrailing.toggle()
            marker.snp.remakeConstraints { make in
                make.centerY.equalToSuperview()
                make.size.equalTo(CGSize(width: 128, height: 36))
                if alignedTrailing {
                    make.trailing.equalToSuperview().inset(8)
                } else {
                    make.leading.equalToSuperview().inset(8)
                }
            }
        }
        marker.byAddTo(stage) { make in
            make.leading.equalToSuperview().inset(8)
            make.centerY.equalToSuperview()
            make.size.equalTo(CGSize(width: 128, height: 36))
        }
    }
}
