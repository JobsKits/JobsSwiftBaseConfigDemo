//
//  DemoDB.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//  Copyright © 2026 Jobs. All rights reserved.
//

import Foundation
import JobsByUIKit  // UIKit 控件与配置封装

#if canImport(WCDB)
import WCDB         // 数据库读写
final class DemoDB {

    static let shared = DemoDB()
    private let table = "demo_message"
    private lazy var database: Database = {
        let dir = FileManager.default.urls(for: .documentDirectory,
                                           in: .userDomainMask).first!
        let path = dir.appendingPathComponent("demo_wcdb.sqlite").path
        return Database(at: path) // ✅ 修正：withPath -> at
    }()

    var dbPath: String {
        database.path
    }

    private init() {
        do {
            try database.create(table: table,
                                of: DemoMessage.self)
        } catch {
            print("create table error:",
                  error)
        }
    }

    func insert(_ text: String) throws -> DemoMessage {
        let msg = DemoMessage()
        msg.content = text
        msg.createdAt = Date()
        msg.isAutoIncrement = true
        try database.insert(msg,
                            intoTable: table)
        msg.identifier = Int(exactly: msg.lastInsertedRowID)
        return msg
    }

    func fetchLatest(limit: Int = 20) throws -> [DemoMessage] {
        let list: [DemoMessage] = try database.getObjects(on: DemoMessage.Properties.all,
                                                          fromTable: table,
                                                          where: nil,
                                                          orderBy: [DemoMessage.Properties.identifier.asOrder().order(.descending)], // ✅ 修正
                                                          limit: limit,
                                                          offset: nil)
        return list
    }

    func clear() throws {
        try database.delete(fromTable: table)
    }
}
#endif
