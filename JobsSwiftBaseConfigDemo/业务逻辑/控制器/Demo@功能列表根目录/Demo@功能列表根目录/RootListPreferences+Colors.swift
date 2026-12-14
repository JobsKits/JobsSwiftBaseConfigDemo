//
//  RootListPreferences+Colors.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月12日，星期六.
//

import UIKit
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftBaseDefines  // 基础常量与系统工具

extension RootListPreferences {

    static var pageBackgroundColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.systemBackground
        }
        return darkModeEnabled ? color(0x0F1115) : JobsCor.white
    }

    static var settingsPageBackgroundColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.systemGroupedBackground
        }
        return darkModeEnabled ? color(0x0F1115) : color(0xF4F5F8)
    }

    static var navigationBackgroundColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.systemBackground
        }
        return darkModeEnabled ? color(0x15171C) : JobsCor.white
    }

    static var primaryTextColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.label
        }
        return darkModeEnabled ? color(0xF4F5F8) : color(0x3D4A58)
    }

    static var secondaryTextColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.secondaryLabel
        }
        return darkModeEnabled ? color(0xA8AFBC) : color(0x8A93A1)
    }

    static var cardBackgroundColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.secondarySystemGroupedBackground
        }
        return darkModeEnabled ? color(0x191B20) : JobsCor.white
    }

    static var foldCardBackgroundColor: UIColor {
        return JobsThemeCenter.shared.color(.foldCard)
    }

    static var foldPrimaryTextColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.label
        }
        return color(0x202733)
    }

    static var foldSecondaryTextColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.secondaryLabel
        }
        return color(0x8A93A1)
    }

    static var separatorColor: UIColor {
        if #available(iOS 13.0, tvOS 13.0, *) {
            return JobsCor.separator
        }
        return JobsThemeCenter.shared.color(.opaqueSeparator)
    }

    static var selectedTintColor: UIColor {
        return JobsThemeCenter.shared.color(.selectedTab)
    }

    private static func color(_ hex: UInt32) -> UIColor {
        return UIColor(hex: hex)
    }
}
