//
//  JobsMediaGridItem.swift
//  JobsMediaGrid
//
//  Created by Jobs on 2026年12月4日，星期五.
//

import Foundation

public struct JobsMediaGridItem: Identifiable, Equatable, Sendable {
    public enum MediaType: Equatable, Sendable {
        case image
        case animatedImage
        case video
    }

    public enum Kind: Equatable, Sendable {
        case image(Data)
        case animatedImage(Data)
        case video(URL)
        case deferred(MediaType)

        public var mediaType: MediaType {
            switch self {
            case .image:
                return .image
            case .animatedImage:
                return .animatedImage
            case .video:
                return .video
            case .deferred(let mediaType):
                return mediaType
            }
        }
    }

    public let id: UUID
    public let kind: Kind
    private let ownedVideo: JobsMediaGridVideoFile?

    public init(id: UUID = UUID(), kind: Kind) {
        self.id = id
        self.kind = kind
        ownedVideo = nil
    }

    /// 接管一个可删除的临时视频。列表、预览等对象均释放该资源后自动清理。
    public static func takingOwnershipOfVideo(at url: URL, id: UUID = UUID()) -> Self {
        return Self(id: id, ownedVideo: JobsMediaGridVideoFile(takingOwnershipOf: url))
    }

    init(id: UUID = UUID(), ownedVideo: JobsMediaGridVideoFile) {
        self.id = id
        kind = .video(ownedVideo.url)
        self.ownedVideo = ownedVideo
    }

    public static func == (lhs: Self, rhs: Self) -> Bool {
        return lhs.id == rhs.id && lhs.kind == rhs.kind
    }
}

/// 相册和相机的临时视频在选择回调结束后不再有效。
final class JobsMediaGridVideoFile: Sendable {
    let url: URL
    private let removalURL: URL

    init(copying source: URL) throws {
        let directory = FileManager.default.temporaryDirectory
            .appendingPathComponent("JobsMediaGrid-" + UUID().uuidString, isDirectory: true)
        removalURL = directory
        url = directory.appendingPathComponent(source.lastPathComponent, isDirectory: false)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        do {
            try FileManager.default.copyItem(at: source, to: url)
        } catch {
            try? FileManager.default.removeItem(at: directory)
            throw error
        }
    }

    init(takingOwnershipOf url: URL) {
        self.url = url
        removalURL = url
    }

    deinit {
        if removalURL.isFileURL {
            try? FileManager.default.removeItem(at: removalURL)
        }
    }
}
