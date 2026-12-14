//
//  JobsAsyncMediaGridDemoVC.swift
//  JobsSwiftBaseConfigDemo
//  Created by Jobs on 2026年12月4日，星期五.
//

import JobsMediaGrid       // 媒体网格与预览
import JobsAsyncMediaGrid  // 异步媒体网格

final class JobsAsyncMediaGridDemoVC: JobsMediaGridDemoVC {

    override var pageTitle: String {
        return "JobsAsyncUIKit 九宫格"
    }

    override var gridPrefix: String {
        return "jobs.mediaGrid.demo.async"
    }

    override func makeGrid() -> JobsMediaGridView {
        return JobsAsyncMediaGridView()
    }
}
