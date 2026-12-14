//
//  JobsSPMDemoMacrosPlugin.swift
//  JobsSPMDemoMacrosPlugin
//
//  Created by Jobs on 2026年6月21日，星期日.
//

import SwiftSyntaxMacros    // Swift 宏展开接口
import SwiftCompilerPlugin  // Swift 编译器插件入口

@main
struct JobsSPMDemoMacrosPlugin: CompilerPlugin {
    let providingMacros: [Macro.Type] = [
        EquatableByMacro.self
    ]
}
