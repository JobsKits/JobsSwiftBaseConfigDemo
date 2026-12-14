//
//  JobsAppDoorPalette.swift
//  JobsAppDoor
//
//  Created by Jobs on 2026年7月22日，星期三.
//

import UIKit
import JobsSwiftDSL          // 链式配置扩展
import JobsSwiftBaseDefines  // 基础常量与系统工具

enum JobsAppDoorPalette {

    static let panelBackground = JobsCor.black.withAlphaComponent(0.5984)
    static let cardBackground = JobsCor.black.withAlphaComponent(0.9007)
    static let fieldStroke = JobsCor.white.withAlphaComponent(0.9007)
    static let placeholder = JobsCor.white.withAlphaComponent(0.56)
    static let gold = UIColor(hex: 0xE1CD62)
    static let darkGoldText = UIColor(hex: 0x502600)
}
