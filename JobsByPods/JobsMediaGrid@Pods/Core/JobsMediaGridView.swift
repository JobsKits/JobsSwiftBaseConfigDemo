//
//  JobsMediaGridView.swift
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsSwiftDSL  // 链式配置扩展

@MainActor
open class JobsMediaGridView: UIView, UIGestureRecognizerDelegate {
    public static let maximumItems = 9
    public static let spacing: CGFloat = 6

    public private(set) var items: [JobsMediaGridItem] = []
    public weak var presenter: UIViewController?
    public var onItemsChange: (([JobsMediaGridItem]) -> Void)?
    public var accessibilityPrefix = "jobs.mediaGrid" {
        didSet {
            syncTiles()
        }
    }

    public var isEditing = false {
        didSet {
            guard isEditing != oldValue else {
                return
            }
            cancelDrag()
            finishCompaction()
            invalidateSelection()
            syncTiles()
        }
    }

    var visibleTileCount: Int {
        return items.count + (addTileIndex == nil ? 0 : 1)
    }

    var addTileIndex: Int? {
        guard isEditing, items.count < Self.maximumItems else {
            return nil
        }
        return items.count
    }

    private lazy var columns = makeStack(axis: .vertical)
    private var rows: [UIStackView] = []
    private var slots: [UIView] = []
    private var tiles: [JobsMediaGridTile] = []
    private var placements: [ObjectIdentifier: (slot: UIView, anchors: [NSLayoutConstraint])] = [:]
    private lazy var dragGesture = UILongPressGestureRecognizer
        .byConfig { [weak self] (gesture: UILongPressGestureRecognizer) in
            self?.handleMediaLongPress(gesture)
        }
        .byMinDuration(0.5)
        .byMovement(12)
        .byTouches(1)
        .byCancelsTouchesInView(true)
        .byDelegate(self)
    private var drag: JobsMediaGridDrag?
    private var compactionAnimator: UIViewPropertyAnimator?
    private var selectionID: UUID?
    private var picker: JobsMediaGridPicker?
    private var previewLoader: JobsMediaPreviewViewController.Loader?
    private var canPreview: (() -> Bool)?
    private var onPreviewVisibilityChange: ((Bool) -> Void)?
    private var previewWhileEditing = false
    private var onAddRequested: (() -> Void)?
    private var addIdentifier: String?
    private var deleteTitle = "拖动到此处进行删除"
    private var deleteIdentifier: String?

    public override init(frame: CGRect) {
        super.init(frame: frame)
        install()
    }

    public required init?(coder: NSCoder) {
        super.init(coder: coder)
        install()
    }

    @discardableResult
    public func byItems(_ items: [JobsMediaGridItem]) -> Self {
        let supplied = normalized(items)
        if self.items != supplied {
            invalidateSelection()
            update(supplied, notify: false)
        }
        return self
    }

    @discardableResult
    public func byEditing(_ editing: Bool) -> Self {
        isEditing = editing
        return self
    }

    @discardableResult
    public func byPresenter(_ presenter: UIViewController?) -> Self {
        self.presenter = presenter
        return self
    }

    @discardableResult
    public func byOnItemsChange(_ handler: (([JobsMediaGridItem]) -> Void)?) -> Self {
        onItemsChange = handler
        return self
    }

    @discardableResult
    public func byAccessibilityPrefix(_ prefix: String) -> Self {
        accessibilityPrefix = prefix
        return self
    }

    @discardableResult
    public func byPreviewLoader(_ loader: JobsMediaPreviewViewController.Loader?) -> Self {
        previewLoader = loader
        return self
    }

    @discardableResult
    public func byCanPreview(_ permission: (() -> Bool)?) -> Self {
        canPreview = permission
        return self
    }

    @discardableResult
    public func byOnPreviewVisibilityChange(_ handler: ((Bool) -> Void)?) -> Self {
        onPreviewVisibilityChange = handler
        return self
    }

    @discardableResult
    public func byPreviewWhileEditing(_ enabled: Bool) -> Self {
        previewWhileEditing = enabled
        return self
    }

    @discardableResult
    public func byOnAddRequested(_ handler: (() -> Void)?) -> Self {
        onAddRequested = handler
        return self
    }

    @discardableResult
    public func byAddTileAccessibilityIdentifier(_ identifier: String?) -> Self {
        addIdentifier = identifier
        syncTiles()
        return self
    }

    @discardableResult
    public func byDeleteAreaTitle(_ title: String, accessibilityIdentifier: String? = nil) -> Self {
        deleteTitle = title
        deleteIdentifier = accessibilityIdentifier
        return self
    }

    public func setThumbnail(_ image: UIImage?, for id: UUID) {
        guard let slot = slot(for: id) else {
            return
        }
        configureCustomThumbnail(tiles[slot].thumbnail, image: image)
    }

    public func setAccessibilityLabel(_ label: String, for id: UUID) {
        guard let slot = slot(for: id) else {
            return
        }
        tiles[slot].setCustomAccessibilityLabel(label)
    }

    private func slot(for id: UUID) -> Int? {
        guard let index = items.firstIndex(where: { $0.id == id }) else {
            return nil
        }
        return index
    }

    @discardableResult
    public func byAddingItems(_ newItems: [JobsMediaGridItem]) -> Self {
        guard addTileIndex != nil else {
            return self
        }
        let existing = Set(items.map(\.id))
        let added = normalized(newItems).filter { !existing.contains($0.id) }.prefix(Self.maximumItems - items.count)
        guard !added.isEmpty else {
            return self
        }
        update(items + added, notify: true)
        return self
    }

    @discardableResult
    public func bySwappingItem(at source: Int, with destination: Int) -> Self {
        guard isEditing, source != destination, items.indices.contains(source), items.indices.contains(destination) else {
            return self
        }
        var reordered = items
        reordered.swapAt(source, destination)
        update(reordered, notify: true)
        return self
    }

    @discardableResult
    public func byRemovingItem(at index: Int) -> Self {
        guard isEditing, items.indices.contains(index) else {
            return self
        }
        var remaining = items
        remaining.remove(at: index)
        update(remaining, notify: true, animateCompaction: true)
        return self
    }

    public func height(for width: CGFloat) -> CGFloat {
        let count = (visibleTileCount + 2) / 3
        guard count > 0, width.isFinite, width > 0 else {
            return 0
        }
        let cell = max(0, (width - 2 * Self.spacing) / 3)
        return CGFloat(count) * cell + CGFloat(count - 1) * Self.spacing
    }

    open func makeThumbnailView() -> UIView {
        return JobsMediaGridThumbnailView()
    }

    open func configureThumbnail(_ thumbnail: UIView, item: JobsMediaGridItem?) {
        (thumbnail as? JobsMediaGridThumbnailView)?.display(item)
    }

    open func configureCustomThumbnail(_ thumbnail: UIView, image: UIImage?) {
        (thumbnail as? JobsMediaGridThumbnailView)?.displayCustom(image)
    }

    public override func didMoveToWindow() {
        super.didMoveToWindow()
        if window == nil {
            cancelDrag()
            finishCompaction()
        }
    }

    private func install() {
        columns.translatesAutoresizingMaskIntoConstraints = false
        addSubview(columns)
        NSLayoutConstraint.activate([columns.topAnchor.constraint(equalTo: topAnchor),
                                     columns.leadingAnchor.constraint(equalTo: leadingAnchor),
                                     columns.trailingAnchor.constraint(equalTo: trailingAnchor),
                                     columns.bottomAnchor.constraint(equalTo: bottomAnchor),])

        for _ in 0..<3 {
            let row = makeStack(axis: .horizontal)
            rows.append(row)
            columns.addArrangedSubview(row)
            // 隐藏行时让系统的零高约束优先，避免与方格约束竞争。
            let square = row.heightAnchor.constraint(equalTo: row.widthAnchor, multiplier: 1.0 / 3,
                                                      constant: -2 * Self.spacing / 3)
            square.priority = UILayoutPriority(999)
            square.isActive = true
            for _ in 0..<3 {
                installTile(in: row)
            }
        }

        addGestureRecognizer(dragGesture)
        syncTiles()
    }

    private func makeStack(axis: NSLayoutConstraint.Axis) -> UIStackView {
        let stack = UIStackView()
        stack.axis = axis
        stack.spacing = Self.spacing
        stack.distribution = axis == .horizontal ? .fillEqually : .fill
        stack.semanticContentAttribute = .forceLeftToRight
        return stack
    }

    private func installTile(in row: UIStackView) {
        let slot = UIView()
        let tile = JobsMediaGridTile(thumbnail: makeThumbnailView())
        tile.translatesAutoresizingMaskIntoConstraints = false
        tile.addAction(UIAction { [weak self, weak tile] _ in
            guard let self, let tile, let index = tiles.firstIndex(where: { $0 === tile }) else {
                return
            }
            activateTile(at: index)
        }, for: .touchUpInside)
        slots.append(slot)
        tiles.append(tile)
        row.addArrangedSubview(slot)
        addSubview(tile)
        position(tile, in: slot)
    }

    private func position(_ tile: JobsMediaGridTile, in slot: UIView) {
        let identifier = ObjectIdentifier(tile)
        if let current = placements[identifier] {
            guard current.slot !== slot else {
                return
            }
            NSLayoutConstraint.deactivate(current.anchors)
        }
        let anchors = [tile.topAnchor.constraint(equalTo: slot.topAnchor),
                       tile.leadingAnchor.constraint(equalTo: slot.leadingAnchor),
                       tile.trailingAnchor.constraint(equalTo: slot.trailingAnchor),
                       tile.bottomAnchor.constraint(equalTo: slot.bottomAnchor),]
        placements[identifier] = (slot, anchors)
        NSLayoutConstraint.activate(anchors)
    }

    private func normalized(_ items: [JobsMediaGridItem]) -> [JobsMediaGridItem] {
        var ids: Set<UUID> = []
        var valid: [JobsMediaGridItem] = []
        for item in items where ids.insert(item.id).inserted {
            valid.append(item)
            if valid.count == Self.maximumItems {
                break
            }
        }
        return valid
    }

    private func update(_ newItems: [JobsMediaGridItem], notify: Bool, animateCompaction: Bool = false) {
        guard items != newItems else {
            return
        }
        cancelDrag()
        let oldCenters = animateCompaction && window != nil && !UIAccessibility.isReduceMotionEnabled
            ? visibleTileCenters() : [:]
        finishCompaction()
        items = newItems
        syncTiles()
        animateTiles(from: oldCenters)
        if notify {
            onItemsChange?(items)
        }
    }

    private func visibleTileCenters() -> [ObjectIdentifier: CGPoint] {
        layoutIfNeeded()
        var centers: [ObjectIdentifier: CGPoint] = [:]
        for tile in tiles where !tile.isHidden {
            centers[ObjectIdentifier(tile)] = tile.layer.presentation()?.position ?? tile.center
        }
        return centers
    }

    private func animateTiles(from centers: [ObjectIdentifier: CGPoint]) {
        guard !centers.isEmpty else {
            return
        }
        layoutIfNeeded()
        let movingTiles = tiles.filter { tile in
            guard !tile.isHidden, let origin = centers[ObjectIdentifier(tile)], origin != tile.center else {
                return false
            }
            tile.transform = CGAffineTransform(translationX: origin.x - tile.center.x, y: origin.y - tile.center.y)
            return true
        }
        guard !movingTiles.isEmpty else {
            return
        }
        let animator = UIViewPropertyAnimator(duration: 0.24, curve: .easeInOut) {
            for tile in movingTiles {
                tile.transform = .identity
            }
        }
        animator.addCompletion { [weak self, weak animator] _ in
            if self?.compactionAnimator === animator {
                self?.compactionAnimator = nil
            }
        }
        compactionAnimator = animator
        animator.startAnimation()
    }

    private func finishCompaction() {
        guard let animator = compactionAnimator else {
            return
        }
        compactionAnimator = nil
        animator.stopAnimation(true)
        for tile in tiles {
            tile.transform = .identity
        }
    }

    private func syncTiles() {
        placeTilesByIdentity()
        for (index, row) in rows.enumerated() {
            row.isHidden = index * 3 >= visibleTileCount
        }
        for (slot, tile) in tiles.enumerated() {
            let index = itemIndex(atSlot: slot)
            let item = index.map { items[$0] }
            if tile.item != item {
                configureThumbnail(tile.thumbnail, item: item)
            }
            let isAddTile = slot == addTileIndex
            tile.update(item: item, isAddTile: isAddTile, editing: isEditing,
                        prefix: accessibilityPrefix, index: slot, addIdentifier: addIdentifier)
            tile.isEnabled = !isAddTile || selectionID == nil
            tile.accessibilityCustomActions = isEditing ? index.map { accessibilityActions(at: $0) } : nil
        }
        accessibilityElements = tiles.filter { !$0.isHidden }
    }

    private func placeTilesByIdentity() {
        let resources = Dictionary(uniqueKeysWithValues: tiles.compactMap { tile in
            tile.item.map { ($0.id, tile) }
        })
        var ordered: [JobsMediaGridTile?] = slots.indices.map { index in
            if let itemIndex = itemIndex(atSlot: index) {
                return resources[items[itemIndex].id]
            }
            if index == addTileIndex {
                return tiles.first(where: \.isAddTile)
            }
            return nil
        }
        let retained = Set(ordered.compactMap { $0 }.map(ObjectIdentifier.init))
        var spare = tiles.filter { !retained.contains(ObjectIdentifier($0)) }.makeIterator()
        for index in ordered.indices where ordered[index] == nil {
            ordered[index] = spare.next()
        }
        tiles = ordered.compactMap { $0 }
        for (slot, tile) in zip(slots, tiles) {
            position(tile, in: slot)
        }
    }

    private func accessibilityActions(at index: Int) -> [UIAccessibilityCustomAction] {
        var actions = [UIAccessibilityCustomAction(name: "删除资源") { [weak self] _ in
            guard let self else {
                return false
            }
            byRemovingItem(at: index)
            return true
        }]
        if index > 0 {
            actions.append(UIAccessibilityCustomAction(name: "向前移动") { [weak self] _ in
                guard let self else {
                    return false
                }
                bySwappingItem(at: index, with: index - 1)
                return true
            })
        }
        if index + 1 < items.count {
            actions.append(UIAccessibilityCustomAction(name: "向后移动") { [weak self] _ in
                guard let self else {
                    return false
                }
                bySwappingItem(at: index, with: index + 1)
                return true
            })
        }
        return actions
    }

    private func activateTile(at slot: Int) {
        if slot == addTileIndex {
            if let onAddRequested {
                onAddRequested()
            } else {
                presentSourceSheet()
            }
            return
        }
        guard !isEditing || previewWhileEditing, let index = itemIndex(atSlot: slot) else {
            return
        }
        previewMedia(at: index)
    }

    private func previewMedia(at index: Int) {
        guard items.indices.contains(index), canPreview?() ?? true, let presenter = availablePresenter else {
            return
        }
        let preview = JobsMediaPreviewViewController(items: items, initialIndex: index, loader: previewLoader)
        let visibilityChange = onPreviewVisibilityChange
        preview.onDismiss = { visibilityChange?(false) }
        visibilityChange?(true)
        presenter.present(preview, animated: true)
    }

    private var availablePresenter: UIViewController? {
        var responder: UIResponder? = self
        while let current = responder, !(current is UIViewController) {
            responder = current.next
        }
        guard let resolved = presenter ?? (responder as? UIViewController),
              resolved.viewIfLoaded?.window != nil, resolved.presentedViewController == nil else {
            return nil
        }
        return resolved
    }

    private func presentSourceSheet() {
        guard selectionID == nil, let presenter = availablePresenter else {
            return
        }
        JobsMediaGridPicker.presentSourceSheet(from: presenter, identifierPrefix: accessibilityPrefix + ".source",
                                              onAlbum: { [weak self] in self?.beginSelection(camera: false) },
                                              onCamera: { [weak self] in self?.beginSelection(camera: true) })
    }

    private func beginSelection(camera: Bool) {
        guard isEditing, selectionID == nil, items.count < Self.maximumItems, let presenter = availablePresenter else {
            return
        }
        let operation = UUID()
        selectionID = operation
        syncTiles()
        let picker = JobsMediaGridPicker { [weak self] result in
            guard let self, selectionID == operation else {
                return
            }
            invalidateSelection()
            syncTiles()
            switch result {
            case .success(let selected):
                byAddingItems(selected)
            case .failure(let error):
                guard let presenter = availablePresenter else {
                    return
                }
                JobsMediaGridPicker.show(error, from: presenter)
            }
        }
        self.picker = picker
        if camera {
            picker.openCamera(from: presenter)
        } else {
            picker.openAlbum(from: presenter, limit: Self.maximumItems - items.count)
        }
    }

    private func invalidateSelection() {
        selectionID = nil
        picker?.cancel()
        picker = nil
    }

    public override func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        guard gestureRecognizer === dragGesture else {
            return super.gestureRecognizerShouldBegin(gestureRecognizer)
        }
        return tileSlot(for: gestureRecognizer.location(in: self)) != nil
    }

    private func itemIndex(atSlot slot: Int) -> Int? {
        return items.indices.contains(slot) ? slot : nil
    }

    private func tileSlot(for point: CGPoint) -> Int? {
        return tiles.indices.first { slot in
            guard itemIndex(atSlot: slot) != nil else {
                return false
            }
            let tile = tiles[slot]
            return tile.bounds.contains(convert(point, to: tile))
        }
    }

    private func handleMediaLongPress(_ recognizer: UILongPressGestureRecognizer) {
        let point = recognizer.location(in: self)
        guard let window else {
            cancelDrag()
            return
        }
        let windowPoint = recognizer.location(in: window)
        switch recognizer.state {
        case .began:
            guard let slot = tileSlot(for: point), let index = itemIndex(atSlot: slot) else {
                return
            }
            triggerResourceLongPressFeedback()
            guard isEditing else {
                previewMedia(at: index)
                return
            }
            finishCompaction()
            window.endEditing(true)
            drag = JobsMediaGridDrag(index: index, tile: tiles[slot], in: window, at: windowPoint,
                                     deleteTitle: deleteTitle,
                                     deleteIdentifier: deleteIdentifier ?? accessibilityPrefix + ".deleteZone")
            if !UIAccessibility.isReduceMotionEnabled {
                for tile in tiles where tile.item != nil {
                    tile.startJiggle()
                }
            }
        case .changed:
            guard let drag else {
                return
            }
            drag.update(at: windowPoint)
            let target = drag.isDeleting ? nil : tileSlot(for: point)
            for (slot, tile) in tiles.enumerated() {
                tile.setDropTarget(slot == target && itemIndex(atSlot: slot) != drag.index)
            }
        case .ended:
            guard let drag else {
                return
            }
            drag.update(at: windowPoint)
            let shouldDelete = drag.isDeleting
            cancelDrag()
            if drag.didMove {
                if shouldDelete {
                    byRemovingItem(at: drag.index)
                } else if let slot = tileSlot(for: point), let target = itemIndex(atSlot: slot) {
                    bySwappingItem(at: drag.index, with: target)
                }
            } else if tileSlot(for: point) == drag.index {
                previewMedia(at: drag.index)
            }
        case .cancelled, .failed:
            cancelDrag()
        default:
            break
        }
    }

    private func triggerResourceLongPressFeedback() {
        if #available(iOS 17.5, *) {
            UIImpactFeedbackGenerator(style: .heavy, view: self).impactOccurred()
        } else {
            UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
        }
    }

    private func cancelDrag() {
        guard let drag else {
            return
        }
        drag.finish()
        self.drag = nil
        for tile in tiles {
            tile.setDropTarget(false)
            tile.stopJiggle()
        }
    }
}
