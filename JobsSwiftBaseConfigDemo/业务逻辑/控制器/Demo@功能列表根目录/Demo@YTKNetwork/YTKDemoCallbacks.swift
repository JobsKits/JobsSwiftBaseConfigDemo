//
//  YTKDemoCallbacks.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月12日，星期六.
//

import Foundation
import YTKNetwork  // 原有网络请求管理
public typealias JobsYTKBatchJobsVoidBlock = (_ batch: YTKBatchRequest) -> Void
public typealias JobsYTKJobsVoidBlock = (_ request: YTKBaseRequest) -> Void
public typealias JobsYTKChainSuccess = (_ chain: YTKChainRequest) -> Void
public typealias JobsYTKChainFailure = (_ chain: YTKChainRequest,
    _ failedRequest: YTKBaseRequest) -> Void
public typealias JobsYTKChainStepCallback = (_ chain: YTKChainRequest,
    _ finishedRequest: YTKBaseRequest) -> Void

public typealias JobsYTKProgress = (_ progress: Progress) -> Void
