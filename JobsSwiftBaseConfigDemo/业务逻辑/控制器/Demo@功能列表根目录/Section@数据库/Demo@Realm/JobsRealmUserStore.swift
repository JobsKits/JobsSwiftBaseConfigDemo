//
//  JobsRealmUserStore.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月25日，星期三.
//

import Foundation
import Realm  // 本地对象数据存储

final class JobsRealmUserStore: JobsDatabaseUserStore {
    private let realm: RLMRealm

    init(storeURL: URL? = nil) throws {
        let url: URL
        if let storeURL {
            url = storeURL
        } else {
            url = try FileManager.default.url(for: .documentDirectory,
                                              in: .userDomainMask,
                                              appropriateFor: nil,
                                              create: true)
                .appendingPathComponent("realm_demo.realm")
        }
        let configuration = RLMRealmConfiguration.default()
        configuration.fileURL = url
        configuration.objectClasses = [JobsUIKitRealmDemoUser.self]
        realm = try RLMRealm(configuration: configuration)
    }

    func fetchUsers() throws -> [JobsDatabaseUserRecord] {
        let records = JobsUIKitRealmDemoUser.allObjects(in: realm)
            .sortedResults(usingKeyPath: "createdAt", ascending: false)
        return try (0..<records.count).map { index in
            guard let object = records.object(at: index) as? JobsUIKitRealmDemoUser else {
                throw JobsDatabaseUserStoreError.missingUser
            }
            return JobsDatabaseUserRecord(id: object.identifier, name: object.name, age: object.age)
        }
    }

    func saveUser(id: String?, name: String, age: Int) throws {
        try write {
            if let id {
                let user = try existingUser(id: id)
                user.name = name
                user.age = age
                return
            }
            let user = JobsUIKitRealmDemoUser()
            user.identifier = UUID().uuidString
            user.name = name
            user.age = age
            user.createdAt = Date()
            realm.add(user)
        }
    }

    func deleteUser(id: String) throws {
        try write {
            realm.delete(try existingUser(id: id))
        }
    }

    private func existingUser(id: String) throws -> JobsUIKitRealmDemoUser {
        guard let user = JobsUIKitRealmDemoUser.object(in: realm, forPrimaryKey: id) else {
            throw JobsDatabaseUserStoreError.missingUser
        }
        return user
    }

    private func write(_ action: () throws -> Void) throws {
        realm.beginWriteTransaction()
        do {
            try action()
            try realm.commitWriteTransaction()
        } catch {
            if realm.inWriteTransaction {
                realm.cancelWriteTransaction()
            }
            throw error
        }
    }
}
