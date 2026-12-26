//
//  JobsIncomingCall.swift
//  JobsCallKit
//
//  Created by Jobs on 2026年12月25日，星期五.
//

import Foundation

/// VoIP 推送与前台信令必须共用服务端分配的通话标识。
public struct JobsIncomingCall: Equatable, Sendable {
    public let id: UUID
    public let name: String
    public let video: Bool

    public init(
        id: UUID,
        name: String,
        video: Bool
    ) {
        self.id = id
        self.name = name
        self.video = video
    }
}
