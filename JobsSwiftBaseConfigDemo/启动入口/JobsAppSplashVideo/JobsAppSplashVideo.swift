//
//  JobsAppSplashVideo.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import Foundation

enum JobsAppSplashVideo {
    nonisolated static let name = "welcome_video"
    nonisolated static let fileExtension = "mp4"
    nonisolated static let url = Bundle.main.url(forResource: name,
                                                withExtension: fileExtension)
}
