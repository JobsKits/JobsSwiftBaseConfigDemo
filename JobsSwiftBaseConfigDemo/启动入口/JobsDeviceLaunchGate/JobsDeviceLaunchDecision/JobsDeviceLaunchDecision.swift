//
//  JobsDeviceLaunchDecision.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年10月27日，星期二.
//

import JobsSwiftDeviceGuard  // 设备与运行环境核验

struct JobsDeviceLaunchDecision {

    let report: JobsDeviceGuardReport
    let isDeviceBlocked: Bool
}
