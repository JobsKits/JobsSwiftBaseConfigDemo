//
//  JobsAsyncUIKitJobsAsyncUIKitImageLoaderExample.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import UIKit
import JobsByUIKit           // UIKit 控件与配置封装
import JobsSwiftDSL          // 链式配置扩展
import JobsAsyncUIKit        // 异步界面组件
import JobsSwiftBaseDefines  // 基础常量与系统工具

extension JobsAsyncUIKitControlsVC {
    func mountNetworkControls() {
        mount(urlField)
        mount(JobsAsyncUIKitControls.button(type: .system)
            .byConfiguration(UIButton.Configuration.filled().byTitle("下载"))
            .onTap { [weak self] _ in
                self?.loadNetworkImage()
            })
        mount(JobsAsyncUIKitControls.button(type: .system)
            .byConfiguration(UIButton.Configuration.tinted().byTitle("取消下载"))
            .onTap { [weak self] _ in
                guard let self else {
                    return
                }
                revision += 1
                networkLoad?.cancel()
                networkLoad = nil
                showOutput("已取消")
            })
        showOutput("输入图片地址后加载")
    }

    func loadNetworkImage() {
        let address = urlField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        guard let url = URL(string: address), url.scheme == "https", url.host != nil else {
            showOutput("请输入有效的 HTTPS 图片地址")
            return
        }
        urlField.resignFirstResponder()
        revision += 1
        let current = revision
        networkLoad?.cancel()
        specimen.byContent(nil)
        showOutput("正在加载")
        networkLoad = JobsAsyncUIKitImageLoader.shared.load(url) { [weak self] event in
            guard let self, revision == current else {
                return
            }
            switch event {
            case let .progress(fraction):
                showOutput(fraction.formatted(.percent.precision(.fractionLength(0))))
            case let .finished(.success(data)):
                networkLoad = nil
                specimen.byContent(.image(.init(data: data, mode: .aspectFit, allowsUpscaling: false)))
                showOutput("下载完成")
            case .finished(.failure):
                networkLoad = nil
                showOutput("加载失败，请检查地址或网络后重试")
            }
        }
    }
}
