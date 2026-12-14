//
//  SDWebImage.swift
//  JobsBy3rdTools
//
//  Created by Jobs on 2026年5月13日，星期三.
//

#if os(OSX)
import AppKit
#elseif os(iOS) || os(tvOS)
import UIKit
#endif

#if canImport(SDWebImage)
import SDWebImage  // 图片加载与动图解码
extension UIImageView {

    @discardableResult
    public func bySDLocalGIF(_ url: URL?,
                             fallback: UIImage? = nil) -> Self {
        guard let url, url.isFileURL else {
            image = fallback
            return self
        }
        sd_setImage(with: url,
                    placeholderImage: fallback)
        return self
    }
}
#endif
