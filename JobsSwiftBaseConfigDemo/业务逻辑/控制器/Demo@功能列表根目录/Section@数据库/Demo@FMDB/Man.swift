//
//  Man.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年5月13日，星期三.
//

import Foundation

struct JobsDatabaseUserRecord {
    let id: String
    let name: String
    let age: Int
}

@MainActor
protocol JobsDatabaseUserStore {
    func fetchUsers() throws -> [JobsDatabaseUserRecord]
    func saveUser(id: String?, name: String, age: Int) throws
    func deleteUser(id: String) throws
}

enum JobsDatabaseUserStoreError: Error {
    case cannotOpenDatabase
    case missingUser
}
