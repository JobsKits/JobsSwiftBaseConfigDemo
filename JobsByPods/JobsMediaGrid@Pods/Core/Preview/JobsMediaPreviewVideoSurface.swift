//
//  JobsMediaPreviewVideoSurface.swift
//  JobsMediaGrid
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import AVFoundation

final class JobsMediaPreviewVideoSurface: UIView {

    override class var layerClass: AnyClass {
        return AVPlayerLayer.self
    }

    var player: AVPlayer? {
        get {
            return (layer as? AVPlayerLayer)?.player
        }
        set {
            let playerLayer = layer as? AVPlayerLayer
            playerLayer?.videoGravity = .resizeAspect
            playerLayer?.player = newValue
        }
    }
}
