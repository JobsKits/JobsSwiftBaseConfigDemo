//
//  Demo@ASDisplayNode.swift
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
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftBlock        // 闭包类型封装
import JobsSwiftBaseDefines  // 基础常量与系统工具

// MARK: - 卡片节点（等价 CK 的“一张卡”）
final class CardNode: ASDisplayNode {

    // 头部
    private let titleNode = ASTextNode()
    private let subtitleNode = ASTextNode()
    // 内容（按 kind 切）
    private var contentNode: ASDisplayNode = ASDisplayNode()
    // 背景卡片
    private let backgroundNode: ASDisplayNode = {
        let n = ASDisplayNode()
        JobsThemeCenter.shared.bind(n,
                                    slot: "CardNode.background") { object, center in
            (object as? ASDisplayNode)?.backgroundColor =
                center.resolvedColor(.backgroundSecondary)
        }
        n.cornerRadius = 12
        n.clipsToBounds = true
        return n
    }()
    // 主题色
    private let theme: UIColor
    // Button 的回调示例
    var onButtonTap: (jobsByVoidBlock)?

    init(item: DemoItemStruct,
         theme: UIColor) {
        self.theme = theme
        super.init()
        automaticallyManagesSubnodes = true
        bindAttributedText(item.title,
                           to: titleNode,
                           font: JobsFont.systemFont(ofSize: 16,
                                                     weight: .semibold),
                           color: JobsCor.label)
        bindAttributedText(item.subtitle,
                           to: subtitleNode,
                           font: JobsFont.systemFont(ofSize: 13),
                           color: JobsCor.secondaryLabel)
        switch item.kind {
        /// 处理 .text 分支
        case .text:
            let text = ASTextNode()
            bindAttributedText("ASTextNode：字体/颜色/多行…（对应 CKLabelComponent）。",
                               to: text,
                               font: JobsFont.systemFont(ofSize: 14),
                               color: JobsCor.label)
            contentNode = text
        /// 处理 .image 分支
        case .image:
            let img = ASImageNode()
            img.image = item.image ?? "photo".sysImg
            img.contentMode = .scaleAspectFill
            img.style.preferredSize = CGSize(width: 120,
                                             height: 120)
            img.clipsToBounds = true
            img.cornerRadius = 8
            contentNode = img
        /// 处理 .button 分支
        case .button:
            let btn = ASButtonNode()
            btn.setTitle("Tap Me",
                         with: JobsFont.systemFont(ofSize: 15,
                                                   weight: .medium),
                         with: theme,
                         for: .normal)
            btn.contentEdgeInsets = UIEdgeInsets(top: 8,
                                                 left: 14,
                                                 bottom: 8,
                                                 right: 14)
            btn.backgroundColor = theme.withAlphaComponent(0.12)
            btn.cornerRadius = 8
            btn.addTarget(self,
                          action: #selector(handleTap),
                          forControlEvents: .touchUpInside)
            contentNode = btn
        /// 处理 .flexRow 分支
        case .flexRow:
            // 横向 3 列，等比伸展（flexGrow）
            let a = textNode("A",
                             color: theme)
            let b = textNode("B",
                             color: theme)
            let c = textNode("C",
                             color: theme)
            a.style.flexGrow = 1
            b.style.flexGrow = 1
            c.style.flexGrow = 1
            contentNode = ASDisplayNode() // 占位，布局里再组合
            // 把子节点挂上，避免自动管理下丢失
            addSubnode(a)
            addSubnode(b)
            addSubnode(c)
            // 用闭包返回布局（见 layoutSpecThatFits）
            self._customContentLayout = { [weak a, weak b, weak c] in
                let row = ASStackLayoutSpec.horizontal()
                row.spacing = 6
                row.alignItems = .center
                row.justifyContent = .spaceBetween
                row.children = [a,
                                b,
                                c].compactMap {
                    $0
                }
                return row
            }
        /// 处理 .flexColumn 分支
        case .flexColumn:
            let t1 = textNode("1️⃣ 上")
            let t2 = textNode("2️⃣ 中",
                              color: JobsCor.secondaryLabel)
            let t3 = textNode("3️⃣ 下",
                              color: theme)
            contentNode = ASDisplayNode()
            addSubnode(t1)
            addSubnode(t2)
            addSubnode(t3)
            self._customContentLayout = { [weak t1, weak t2, weak t3] in
                let col = ASStackLayoutSpec.vertical()
                col.spacing = 4
                col.children = [t1,
                                t2,
                                t3].compactMap {
                    $0
                }
                return col
            }
        /// 处理 .insetCard 分支
        case .insetCard:
            let t = textNode("ASInsetLayoutSpec: 卡片内容留白。")
            contentNode = t
        /// 处理 .backgroundOverlay 分支
        case .backgroundOverlay:
            let baseImage = ASImageNode()
            baseImage.image = "photo".sysImg
            baseImage.style.preferredSize = CGSize(width: 140,
                                                   height: 90)
            baseImage.contentMode = .scaleAspectFill
            baseImage.cornerRadius = 6
            baseImage.clipsToBounds = true
            let bg = ASDisplayNode()
            bg.backgroundColor = JobsCor.tertiarySystemFill
            let overlay = textNode("Overlay",
                                   font: JobsFont.systemFont(ofSize: 12,
                                                             weight: .semibold),
                                   color: theme)
            // 直接作为内容树子节点，布局时组合 Background+Overlay
            addSubnode(baseImage)
            addSubnode(bg)
            addSubnode(overlay)
            contentNode = ASDisplayNode()
            self._customContentLayout = { [weak baseImage, weak bg, weak overlay] in
                guard let base = baseImage, let bg = bg, let ov = overlay else {
                    return ASLayoutSpec()
                }
                let bgSpec = ASBackgroundLayoutSpec(child: base,
                                                    background: bg)
                let ovInset = ASInsetLayoutSpec(insets: UIEdgeInsets(top: 4,
                                                                     left: 6,
                                                                     bottom: 0,
                                                                     right: 0),
                                                child: ov)
                return ASOverlayLayoutSpec(child: bgSpec,
                                           overlay: ovInset)
            }
        /// 处理 .center 分支
        case .center:
            let inner = textNode("居中",
                                 font: JobsFont.systemFont(ofSize: 14,
                                                           weight: .medium),
                                 color: theme)
            addSubnode(inner)
            contentNode = ASDisplayNode()
            self._customContentLayout = { [weak inner] in
                guard let inner = inner else {
                    return ASLayoutSpec()
                }
                return ASCenterLayoutSpec(centeringOptions: .XY,
                                          sizingOptions: [],
                                          child: inner)
            }
        /// 处理 .ratio 分支
        case .ratio:
            // 16:9
            let img = ASImageNode()
            img.image = "photo".sysImg
            img.contentMode = .scaleAspectFill
            img.clipsToBounds = true
            addSubnode(img)
            contentNode = ASDisplayNode()
            self._customContentLayout = { [weak img] in
                guard let img = img else {
                    return ASLayoutSpec()
                }
                return ASRatioLayoutSpec(ratio: 16.0 / 9.0,
                                         child: img)
            }
        /// 处理 .zstack 分支
        case .zstack:
            let bottom = ASImageNode()
            bottom.image = "photo".sysImg
            bottom.style.preferredSize = CGSize(width: 120,
                                                height: 80)
            bottom.contentMode = .scaleAspectFill
            bottom.cornerRadius = 6
            bottom.clipsToBounds = true
            let top = textNode("Top",
                               font: JobsFont.systemFont(ofSize: 12),
                               color: JobsCor.white)
            addSubnode(bottom)
            addSubnode(top)
            contentNode = ASDisplayNode()
            self._customContentLayout = { [weak bottom, weak top] in
                guard let b = bottom, let t = top else {
                    return ASLayoutSpec()
                }
                let tInset = ASInsetLayoutSpec(insets: UIEdgeInsets(top: 4,
                                                                    left: 6,
                                                                    bottom: 0,
                                                                    right: 0),
                                               child: t)
                return ASOverlayLayoutSpec(child: b,
                                           overlay: tInset)
            }
        }
    }

    @objc private func handleTap() {
        onButtonTap?()
    }
    // 可注入的内容布局（用于 flexRow/Column 等组合）
    private var _customContentLayout: (() -> ASLayoutSpec)?
    // 小工具：文本节点
    private func textNode(_ s: String,
                          font: UIFont = JobsFont.systemFont(ofSize: 14),
                          color: UIColor = JobsCor.label) -> ASTextNode {
        let n = ASTextNode()
        bindAttributedText(s,
                           to: n,
                           font: font,
                           color: color)
        return n
    }

    private func bindAttributedText(_ string: String,
                                    to node: ASTextNode,
                                    font: UIFont,
                                    color: UIColor) {
        guard let key = color.jobsThemeColorKey else {
            node.attributedText = NSAttributedString(string: string,
                                                     attributes: [.font: font, .foregroundColor: color])
            return
        }
        JobsThemeCenter.shared.bind(node,
                                    slot: "ASTextNode.attributedText") { object, center in
            (object as? ASTextNode)?.attributedText = NSAttributedString(string: string,
                                                                         attributes: [
                    .font: font,
                    .foregroundColor: center.resolvedColor(key)
                ])
        }
    }
    // 布局：标题 / 副标题 / 内容 + 背景 + 外层内边距（等价 Inset+Background+Overlay 组合）
    override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        // 标题列
        let column = ASStackLayoutSpec.vertical()
        column.spacing = 8
        // 标题 + 副标题
        let head = ASStackLayoutSpec.vertical()
        head.spacing = 2
        head.children = [titleNode,
                         subtitleNode]
        // 内容布局
        let contentElement: ASLayoutElement = _customContentLayout?() ?? contentNode
        column.children = [head,
                           contentElement]
        // 内边距（卡片内容留白）
        let innerInset = ASInsetLayoutSpec(insets: UIEdgeInsets(top: 12,
                                                                left: 12,
                                                                bottom: 12,
                                                                right: 12),
                                           child: column)
        // 背景卡片
        let bg = ASBackgroundLayoutSpec(child: innerInset,
                                        background: backgroundNode)
        // 外层卡边距
        return ASInsetLayoutSpec(insets: UIEdgeInsets(top: 10,
                                                      left: 16,
                                                      bottom: 10,
                                                      right: 16),
                                 child: bg)
    }
}
// MARK: - 整页节点：纵向栈，持有多张卡
final class KitchenSinkNode: ASScrollNode {

    private var items: [DemoItemStruct]
    private let theme: UIColor
    private var cardNodes: [CardNode] = []

    init(items: [DemoItemStruct],
         theme: UIColor = JobsCor.systemBlue) {
        self.items = items
        self.theme = theme
        super.init()
        automaticallyManagesSubnodes = true
        automaticallyManagesContentSize = true   // ✅ 关键
        scrollableDirections = .down             // ✅ 关键
        buildsCards()
    }

    override func didLoad() {
        super.didLoad()
        view.alwaysBounceVertical = true
        view.showsVerticalScrollIndicator = true
    }

    override func layoutSpecThatFits(_ constrainedSize: ASSizeRange) -> ASLayoutSpec {
        let v = ASStackLayoutSpec.vertical()
        v.alignItems = .stretch
        v.children = cardNodes
        v.style.width = ASDimension(unit: .fraction,
                                    value: 1.0)
        return ASInsetLayoutSpec(insets: UIEdgeInsets(top: 0,
                                                      left: 0,
                                                      bottom: 16,
                                                      right: 0),
                                 child: v)
    }

    private func buildsCards() {
        cardNodes = items.map { item in
            let n = CardNode(item: item,
                             theme: theme)
            n.onButtonTap = { [weak self] in
                guard let self else {
                    return
                }
                // 简单交互：点按钮后插入一条新文本
                var copy = self.items
                copy.append(.item(.text,
                                  "New Text",
                                  "Appended by button"))
                self.update(items: copy,
                            animated: true)
            }
            return n
        }
    }

    func update(items: [DemoItemStruct],
                animated: Bool) {
        self.items = items
        buildsCards()
        if animated {
            transitionLayout(withAnimation: true,
                             shouldMeasureAsync: true)
        } else {
            setNeedsLayout()
        }
    }
}
