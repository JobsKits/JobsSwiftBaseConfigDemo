//
//  JobsAsyncMediaGridView.swift
//  JobsAsyncMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsMediaGrid   // 媒体网格与预览
import JobsAsyncUIKit  // 异步界面组件

@MainActor
public final class JobsAsyncMediaGridView: JobsMediaGridView {
    public override func makeThumbnailView() -> UIView {
        return AsyncMediaGridThumbnailView()
    }

    public override func configureThumbnail(_ thumbnail: UIView, item: JobsMediaGridItem?) {
        (thumbnail as? AsyncMediaGridThumbnailView)?.display(item)
    }

    public override func configureCustomThumbnail(_ thumbnail: UIView, image: UIImage?) {
        (thumbnail as? AsyncMediaGridThumbnailView)?.displayCustom(image)
    }
}

@MainActor
private final class AsyncMediaGridThumbnailView: UIView {
    private let render = JobsAsyncUIKitControls.renderView()
    private var poster: Task<Void, Never>?

    override init(frame: CGRect) {
        super.init(frame: frame)
        render.translatesAutoresizingMaskIntoConstraints = false
        render.accessibilityElementsHidden = true
        addSubview(render)
        NSLayoutConstraint.activate([render.leadingAnchor.constraint(equalTo: leadingAnchor),
                                     render.trailingAnchor.constraint(equalTo: trailingAnchor),
                                     render.topAnchor.constraint(equalTo: topAnchor),
                                     render.bottomAnchor.constraint(equalTo: bottomAnchor),])
    }

    required init?(coder: NSCoder) {
        return nil
    }

    deinit {
        poster?.cancel()
    }

    func displayCustom(_ thumbnail: UIImage?) {
        poster?.cancel()
        render.prepareForReuse()
        render.byPlaceholderImage(thumbnail)
    }

    func display(_ item: JobsMediaGridItem?) {
        poster?.cancel()
        render.prepareForReuse()
        poster = nil
        render.prepareForReuse()
        switch item?.kind {
        case .image(let data), .animatedImage(let data):
            render.byContent(.image(.init(data: data, mode: .aspectFill)))
        case .video(let url):
            poster = Task { [weak self] in
                let data = await JobsMediaGridThumbnail.videoPoster(for: url)
                guard let self, let data, !Task.isCancelled else {
                    return
                }
                render.byContent(.image(.init(data: data, mode: .aspectFill)))
            }
        case .deferred, nil:
            break
        }
    }
}
