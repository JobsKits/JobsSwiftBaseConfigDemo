//
//  JobsAvatarHistoryCell.swift
//  JobsAvatarHistory
//
//  Created by Jobs on 2026年11月26日，星期四.
//

import JobsByUIKit
import JobsSwiftDSL
import SnapKit
import UIKit

final class JobsAvatarHistoryCell: UICollectionViewCell {
    private(set) var avatarView: UIView?

    func display(makeAvatar: () -> UIView, configureAvatar: (UIView) -> Void) {
        if avatarView == nil {
            avatarView = makeAvatar().byAddTo(contentView) { make in
                make.edges.equalToSuperview()
            }
        }
        if let avatarView {
            configureAvatar(avatarView)
        }
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        // Releasing the old view cancels its image load and animation before it can be reused.
        avatarView?.removeFromSuperview()
        avatarView = nil
        accessibilityIdentifier = nil
    }
}
