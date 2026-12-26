//
//  JobsDatabaseActionArtwork.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月26日，星期四.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftBaseDefines  // 基础常量与系统工具

enum JobsDatabaseActionArtwork {

    case addUser
    case queryUsers

    private static let addBackdrop = backdrop(from: UIColor(hex: 0x124D4B),
                                             to: UIColor(hex: 0x17665F))
    private static let queryBackdrop = backdrop(from: UIColor(hex: 0x173D65),
                                               to: UIColor(hex: 0x215A88))

    func apply(to button: UIButton) {
        let imageName: String
        let image: UIImage?
        switch self {
        case .addUser:
            imageName = "person.badge.plus"
            image = Self.addBackdrop
        case .queryUsers:
            imageName = "magnifyingglass"
            image = Self.queryBackdrop
        }
        button
            .byImage(imageName.sysImg.withTintColor(JobsCor.white, renderingMode: .alwaysOriginal))
            .byTitleColor(JobsCor.white)
            .byConfiguration { configuration in
                configuration
                    .byImagePlacement(.leading)
                    .byImagePadding(6)
                    .byCornerStyle(.fixed)
                    .byBackground(configuration.background
                        .byCornerRadius(10)
                        .byBackgroundColor(UIColor(hex: 0x173D65)))
            }
            .byBackgroundImage(image)
    }

    private static func backdrop(from start: UIColor, to end: UIColor) -> UIImage? {
        let size = CGSize(width: 256, height: 64)
        return JobsGraphics.image(size: size, opaque: true) { context in
            let colors = [start.cgColor,
                          end.cgColor]
            guard let gradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(),
                                            colors: colors as CFArray,
                                            locations: [0,
                                                        1]) else {
                context.setFillColor(start.cgColor)
                context.fill(CGRect(origin: .zero, size: size))
                return
            }
            context.drawLinearGradient(gradient,
                                       start: .zero,
                                       end: CGPoint(x: size.width, y: size.height),
                                       options: [.drawsBeforeStartLocation, .drawsAfterEndLocation])
        }
    }
}
