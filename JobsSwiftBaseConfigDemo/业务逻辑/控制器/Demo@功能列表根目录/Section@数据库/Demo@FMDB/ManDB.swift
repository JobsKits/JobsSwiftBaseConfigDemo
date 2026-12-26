//
//  ManDB.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

import Foundation
import FMDB  // 数据库访问封装

final class ManDB: JobsDatabaseUserStore {
    private let queue: FMDatabaseQueue

    init(storeURL: URL? = nil) throws {
        let url: URL
        if let storeURL {
            url = storeURL
        } else {
            url = try FileManager.default.url(for: .documentDirectory,
                                              in: .userDomainMask,
                                              appropriateFor: nil,
                                              create: true)
                .appendingPathComponent("fmdb_demo.sqlite")
        }
        guard let queue = FMDatabaseQueue(path: url.path) else {
            throw JobsDatabaseUserStoreError.cannotOpenDatabase
        }
        self.queue = queue
        try accessDatabase { db in
            try db.executeUpdate("""
                CREATE TABLE IF NOT EXISTS t_person (
                    id INTEGER PRIMARY KEY AUTOINCREMENT,
                    name TEXT NOT NULL,
                    age INTEGER NOT NULL
                )
                """, values: nil)
        }
    }

    func fetchUsers() throws -> [JobsDatabaseUserRecord] {
        return try accessDatabase { db in
            let result = try db.executeQuery("SELECT id, name, age FROM t_person ORDER BY id DESC", values: nil)
            defer { result.close() }
            var users: [JobsDatabaseUserRecord] = []
            while result.next() {
                users.append(JobsDatabaseUserRecord(id: String(result.longLongInt(forColumn: "id")),
                                                    name: result.string(forColumn: "name") ?? "",
                                                    age: Int(result.longLongInt(forColumn: "age"))))
            }
            if db.hadError() {
                throw db.lastError()
            }
            return users
        }
    }

    func saveUser(id: String?, name: String, age: Int) throws {
        try accessDatabase { db in
            if let id {
                guard let rowID = Int64(id) else {
                    throw JobsDatabaseUserStoreError.missingUser
                }
                try db.executeUpdate("UPDATE t_person SET name = ?, age = ? WHERE id = ?",
                                     values: [name,
                                              age,
                                              rowID])
                if db.changes == 0 {
                    throw JobsDatabaseUserStoreError.missingUser
                }
            } else {
                try db.executeUpdate("INSERT INTO t_person (name, age) VALUES (?, ?)", values: [name,
                                                                                                age])
            }
        }
    }

    func deleteUser(id: String) throws {
        guard let rowID = Int64(id) else {
            throw JobsDatabaseUserStoreError.missingUser
        }
        try accessDatabase { db in
            try db.executeUpdate("DELETE FROM t_person WHERE id = ?", values: [rowID])
            if db.changes == 0 {
                throw JobsDatabaseUserStoreError.missingUser
            }
        }
    }

    private func accessDatabase<Value>(_ action: (FMDatabase) throws -> Value) throws -> Value {
        var result: Result<Value, Error> = .failure(JobsDatabaseUserStoreError.cannotOpenDatabase)
        queue.inDatabase { db in
            result = Result { try action(db) }
        }
        return try result.get()
    }
}
