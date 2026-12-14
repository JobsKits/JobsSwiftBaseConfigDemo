//
//  JobsRealmDemoVC.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月25日，星期三.
//

import Foundation

final class JobsRealmDemoVC: JobsDatabaseUsersDemoVC {
    override class var demoTitle: String {
        return "Realm 示例"
    }

    override func openStore() throws -> any JobsDatabaseUserStore {
        return try JobsRealmUserStore()
    }
}
