//
//  Demo@Texture.swift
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
import AsyncDisplayKit       // 异步界面渲染节点
import GKNavigationBarSwift  // 自定义导航栏与页面转场
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsTextTools         // 文本布局与处理
import JobsInheritance       // 页面和控件基类
import JobsSwiftBaseDefines  // 基础常量与系统工具

// MARK: - 数据模型（等价 CKDemoItem）
enum DemoKind {

    case text,
    image,
    button,
    flexRow,
    flexColumn,
    insetCard,
    backgroundOverlay,
    center,
    ratio,
    zstack
}

struct DemoItemStruct {

    let kind: DemoKind
    let title: String
    let subtitle: String
    let image: UIImage?
    static func item(_ k: DemoKind,
                     _ t: String,
                     _ s: String = "",
                     _ img: UIImage? = nil) -> DemoItemStruct {
        .init(kind: k,
              title: t,
              subtitle: s,
              image: img)
    }
}
// MARK: - 视图控制器：外层用 SnapKit 约束
final class ComponentKitLikeKitchenSinkVC: BaseVC {

    private let rootNode = KitchenSinkNode(items: [])
    private var items: [DemoItemStruct] = [.item(.text,
                                                 "Text",
                                                 "ASTextNode"),
                                           .item(.image,
                                                 "Image",
                                                 "ASImageNode",
                                                 "photo".sysImg),
                                           .item(.flexRow,
                                                 "Flex Row",
                                                 "ASStackLayoutSpec(.horizontal)"),
                                           .item(.flexColumn,
                                                 "Flex Column",
                                                 "ASStackLayoutSpec(.vertical)"),
                                           .item(.insetCard,
                                                 "Inset",
                                                 "ASInsetLayoutSpec"),
                                           .item(.backgroundOverlay,
                                                 "BG + Overlay",
                                                 "ASBackgroundLayoutSpec + ASOverlayLayoutSpec"),
                                           .item(.center,
                                                 "Center",
                                                 "ASCenterLayoutSpec"),
                                           .item(.ratio,
                                                 "Ratio 16:9",
                                                 "ASRatioLayoutSpec"),
                                           .item(.zstack,
                                                 "ZStack",
                                                 "Overlay as stack"),
                                           .item(.button,
                                                 "Button",
                                                 "ASButtonNode (action)"),]
    override func viewDidLoad() {
        super.viewDidLoad()
        view.byBackgroundColor(JobsCor.systemBackground)
        jobsSetupGKNav(title: "Kitchen-Sink (Swift+Texture)",
                       rightButtons: [UIButton.sys().byImage("shuffle".sysImg,
                                                             for: .normal)
                           .byImage("shuffle".sysImg,
                                    for: .selected)
                           .onTap { [weak self] sender in
                               guard let self else {
                    return
                }
                               sender.byToggleSelected()
                               items.shuffle()
                               rootNode.update(items: items,
                                               animated: true)
                           },
                                      UIButton.sys().byImage("plus.circle".sysImg,
                                                             for: .normal)
                                          .byImage("plus.circle.fill".sysImg,
                                                   for: .selected)
                                          .onTap { [weak self] sender in
                                              guard let self else {
                    return
                }
                                              sender.byToggleSelected()
                                              items.append(.item(.text,
                                                                 "New Text",
                                                                 "Append at \(items.count)"))
                                              rootNode.update(items: items,
                                                              animated: true)
                                          }])
        rootNode.view.byAddTo(view) { [unowned self] make in
            make.left.right.equalTo(view.safeAreaLayoutGuide)
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
            if view.jobs_hasVisibleTopBar() {
                make.top.equalTo(self.gk_navigationBar.snp.bottom).offset(10)
            } else {
                make.top.equalTo(view.safeAreaLayoutGuide.snp.top)
            }
        }
        // 初次渲染
        rootNode.update(items: items,
                        animated: false)
    }
}
