//
//  AsyncMomentsContent.swift
//  JobsSwiftBaseConfigDemo
//  Created by Jobs on 2026年12月3日，星期四.
//

import Foundation
import JobsMediaGrid  // 媒体网格与预览

enum AsyncMomentMedia {
    case photo(Int)
    case animated(Data)
    case video(URL)
}

struct AsyncMomentPost {
    let id: Int
    let author: String
    let time: String
    let body: String
    let media: [AsyncMomentMedia]
    let originalLikes: Int
    var expanded = false
    var liked = false
    var comments: [String]

    var likes: Int {
        originalLikes + (liked ? 1 : 0)
    }
}

enum AsyncMomentsContent {
    static let pageSize = 16
    static let maximumPosts = 64
    static let animatedSample: Data? = {
        guard let url = Bundle.main.url(forResource: "JobsAsyncMomentsAnimated", withExtension: "gif") else {
            return nil
        }
        return try? Data(contentsOf: url, options: .mappedIfSafe)
    }()

    private static let photos: [Data] = (1...9).map { index in
        guard let url = Bundle.main.url(forResource: "JobsAsyncMoments\(index)", withExtension: "jpg"),
              let data = try? Data(contentsOf: url, options: .mappedIfSafe) else {
            return Data()
        }
        return data
    }

    static func image(at index: Int) -> Data {
        photos[index % photos.count]
    }

    static func gridItems(_ media: [AsyncMomentMedia]) -> [JobsMediaGridItem] {
        return media.map { item in
            switch item {
            case .photo(let index):
                return JobsMediaGridItem(kind: .image(image(at: index)))
            case .animated(let data):
                return JobsMediaGridItem(kind: .animatedImage(data))
            case .video(let url):
                return JobsMediaGridItem(kind: .video(url))
            }
        }
    }

    static func page(startingAt start: Int) -> [AsyncMomentPost] {
        guard start <= maximumPosts else {
            return []
        }
        let authors = ["林晴",
                       "Alex",
                       "🪴 沈亦",
                       "许舟",
                       "陶知"]
        let themes = ["遇见周末的光",
                      "街角刚好开门的咖啡店",
                      "去园子里慢慢散步",
                      "通勤路上看到的天色",
                      "晚饭之后，沿着河走到天黑",]
        return (start...min(start + pageSize - 1, maximumPosts)).map { id in
            let index = (id - 1) % authors.count
            let opening = themes[index]
            let fullBody = """
            \(opening)。想把这一天记下来，回去路上挑了几张照片。我们没急着赶路，沿着岸边看水面上的倒影。
            下次想找个晴天，再带着相机走一遍这条路，顺便记录咖啡馆开门的时间和风吹过窗帘的声音。
            """
            let photoCount = [9,
                              1,
                              3,
                              0,
                              6][index]
            let body: String
            switch index {
            case 3:
                body = "\(opening)。"
            case 4:
                body = ""
            default:
                body = fullBody
            }
            var media = (0..<photoCount).map { AsyncMomentMedia.photo((id - 1 + $0) % 9) }
            if index == 0, let video = JobsAppSplashVideo.url {
                media[1] = .video(video)
            }
            if index == 0, let animatedSample {
                media[2] = .animated(animatedSample)
            }
            let minutes = 10 * 60 + 9 - (id - 1) * 4
            let time = String(format: "%02d:%02d", minutes / 60, minutes % 60)
            return AsyncMomentPost(id: id,
                                   author: authors[index],
                                   time: time,
                                   body: body,
                                   media: media,
                                   originalLikes: (id - 1) % 6,
                                   comments: id % 4 == 1 ? ["沈亦：光线好舒服。"] : [])
        }
    }
}
