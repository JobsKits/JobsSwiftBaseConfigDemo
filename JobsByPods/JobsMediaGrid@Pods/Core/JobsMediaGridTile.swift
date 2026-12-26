//
//  JobsMediaGridTile.swift
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit

@MainActor
final class JobsMediaGridTile: UIButton {
    let thumbnail: UIView
    private(set) var item: JobsMediaGridItem?
    private static let jiggleKey = "jobs.mediaGrid.jiggle"
    private let symbol = UIImageView()
    private var customAccessibilityLabel: String?
    private(set) var isAddTile = false

    init(thumbnail: UIView) {
        self.thumbnail = thumbnail
        super.init(frame: .zero)
        clipsToBounds = true
        layer.cornerRadius = 10
        layer.cornerCurve = .continuous
        isAccessibilityElement = true
        thumbnail.isUserInteractionEnabled = false
        thumbnail.translatesAutoresizingMaskIntoConstraints = false
        addSubview(thumbnail)

        symbol.preferredSymbolConfiguration = .init(pointSize: 21, weight: .medium)
        symbol.contentMode = .scaleAspectFit
        symbol.translatesAutoresizingMaskIntoConstraints = false
        symbol.isUserInteractionEnabled = false
        addSubview(symbol)
        let symbolWidth = symbol.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.34)
        symbolWidth.priority = .defaultHigh
        NSLayoutConstraint.activate([thumbnail.leadingAnchor.constraint(equalTo: leadingAnchor),
                                     thumbnail.trailingAnchor.constraint(equalTo: trailingAnchor),
                                     thumbnail.topAnchor.constraint(equalTo: topAnchor),
                                     thumbnail.bottomAnchor.constraint(equalTo: bottomAnchor),
                                     symbol.centerXAnchor.constraint(equalTo: centerXAnchor),
                                     symbol.centerYAnchor.constraint(equalTo: centerYAnchor),
                                     symbolWidth,
                                     symbol.heightAnchor.constraint(equalTo: symbol.widthAnchor),
                                     symbol.widthAnchor.constraint(lessThanOrEqualToConstant: 30),])
    }

    required init?(coder: NSCoder) {
        return nil
    }

    func update(item: JobsMediaGridItem?, isAddTile: Bool, editing: Bool, prefix: String, index: Int, addIdentifier: String?) {
        if self.item != item {
            customAccessibilityLabel = nil
        }
        self.item = item
        self.isAddTile = isAddTile
        isHidden = item == nil && !isAddTile
        thumbnail.isHidden = isAddTile
        symbol.isHidden = true
        symbol.layer.shadowOpacity = 0
        accessibilityHint = item != nil && editing ? "长按可换位或删除" : nil
        backgroundColor = isAddTile ? .secondarySystemGroupedBackground : .secondarySystemFill
        setDropTarget(false)
        if isAddTile {
            accessibilityIdentifier = addIdentifier ?? prefix + ".add"
            accessibilityLabel = "添加媒体"
            symbol.image = UIImage(systemName: "plus")
            symbol.tintColor = .secondaryLabel
            symbol.isHidden = false
            return
        }

        accessibilityIdentifier = item == nil ? nil : prefix + "." + String(index)
        switch item?.kind.mediaType {
        case .image:
            accessibilityLabel = editing ? "图片 \(index + 1)" : "预览图片 \(index + 1)"
        case .animatedImage:
            accessibilityLabel = editing ? "动图 \(index + 1)" : "预览动图 \(index + 1)"
        case .video:
            accessibilityLabel = editing ? "视频 \(index + 1)" : "播放视频 \(index + 1)"
            symbol.image = UIImage(systemName: "play.circle.fill")?
                .withTintColor(.white, renderingMode: .alwaysOriginal)
            symbol.tintColor = .white
            symbol.layer.shadowOpacity = 0.42
            symbol.layer.shadowRadius = 3
            symbol.layer.shadowOffset = .zero
            symbol.isHidden = false
        case nil:
            accessibilityLabel = nil
        }
        if let customAccessibilityLabel {
            accessibilityLabel = customAccessibilityLabel
        }
    }

    func setCustomAccessibilityLabel(_ label: String) {
        customAccessibilityLabel = label
        accessibilityLabel = label
    }

    func startJiggle() {
        let animation = CAKeyframeAnimation(keyPath: "transform.rotation.z")
        let tilt = Double.random(in: 0.02...0.035)
        animation.values = [0,
                            -tilt,
                            tilt,
                            0]
        animation.duration = Double.random(in: 0.22...0.32)
        let phase = Double.random(in: 0..<animation.duration)
        animation.beginTime = layer.convertTime(CACurrentMediaTime(), from: nil) - phase
        animation.repeatCount = .infinity
        animation.calculationMode = .cubic
        layer.add(animation, forKey: Self.jiggleKey)
    }

    func stopJiggle() {
        layer.removeAnimation(forKey: Self.jiggleKey)
    }

    func setDropTarget(_ active: Bool) {
        layer.borderWidth = active ? 2 : (isAddTile ? 1 : 0)
        layer.borderColor = (active ? UIColor.systemBlue : UIColor.separator)
            .resolvedColor(with: traitCollection).cgColor
    }

    override func traitCollectionDidChange(_ previousTraitCollection: UITraitCollection?) {
        super.traitCollectionDidChange(previousTraitCollection)
        setDropTarget(layer.borderWidth == 2)
    }
}

@MainActor
final class JobsMediaGridDrag {
    let index: Int
    private let tile: JobsMediaGridTile
    private let preview: UIView
    private let deleteZone: UIView
    private let origin: CGPoint
    private(set) var didMove = false
    private(set) var isDeleting = false

    init(index: Int, tile: JobsMediaGridTile, in window: UIWindow, at point: CGPoint,
         deleteTitle: String, deleteIdentifier: String) {
        self.index = index
        self.tile = tile
        self.origin = point

        preview = tile.snapshotView(afterScreenUpdates: false) ?? UIView()
        preview.backgroundColor = preview.backgroundColor ?? tile.backgroundColor
        preview.bounds.size = tile.bounds.size
        preview.isUserInteractionEnabled = false
        preview.layer.cornerRadius = tile.layer.cornerRadius
        preview.layer.shadowColor = UIColor.black.cgColor
        preview.layer.shadowOpacity = 0.25
        preview.layer.shadowRadius = 9
        preview.layer.shadowOffset = CGSize(width: 0, height: 4)

        let font = UIFont.preferredFont(forTextStyle: .headline, compatibleWith: window.traitCollection)
        let height = max(66, font.lineHeight * 2 + 16) + window.safeAreaInsets.bottom
        deleteZone = UIView(frame: CGRect(x: 0, y: window.bounds.maxY - height,
                                         width: window.bounds.width, height: height))
        deleteZone.autoresizingMask = [.flexibleWidth, .flexibleTopMargin]
        deleteZone.isAccessibilityElement = true
        deleteZone.accessibilityTraits = .staticText
        deleteZone.accessibilityLabel = deleteTitle
        deleteZone.accessibilityIdentifier = deleteIdentifier

        let icon = UIImageView(image: UIImage(systemName: "trash.fill"))
        icon.tintColor = .white
        icon.contentMode = .scaleAspectFit
        icon.widthAnchor.constraint(equalToConstant: 20).isActive = true
        icon.heightAnchor.constraint(equalToConstant: 20).isActive = true

        let title = UILabel()
        title.font = font
        title.textColor = .white
        title.numberOfLines = 0
        title.text = deleteTitle
        let content = UIStackView(arrangedSubviews: [icon,
                                                     title])
        content.alignment = .center
        content.spacing = 8
        content.translatesAutoresizingMaskIntoConstraints = false
        deleteZone.addSubview(content)
        NSLayoutConstraint.activate([content.centerXAnchor.constraint(equalTo: deleteZone.centerXAnchor),
                                     content.centerYAnchor.constraint(equalTo: deleteZone.safeAreaLayoutGuide.centerYAnchor),
                                     content.leadingAnchor.constraint(greaterThanOrEqualTo: deleteZone.leadingAnchor,
                                                                      constant: 12),
                                     content.trailingAnchor.constraint(lessThanOrEqualTo: deleteZone.trailingAnchor,
                                                                       constant: -12),])

        window.addSubview(deleteZone)
        window.addSubview(preview)
        tile.alpha = 0.32
        update(at: point)
    }

    func update(at point: CGPoint) {
        if hypot(point.x - origin.x, point.y - origin.y) >= 12 {
            didMove = true
        }
        isDeleting = didMove && deleteZone.frame.contains(point)
        preview.center = point
        preview.alpha = isDeleting ? 0.72 : 1
        preview.transform = isDeleting ? CGAffineTransform(scaleX: 0.82, y: 0.82) : .identity
        deleteZone.backgroundColor = isDeleting
            ? UIColor(red: 0.58, green: 0.08, blue: 0.13, alpha: 1)
            : UIColor(red: 0.70, green: 0.13, blue: 0.18, alpha: 1)
    }

    func finish() {
        tile.alpha = 1
        preview.removeFromSuperview()
        deleteZone.removeFromSuperview()
    }
}
