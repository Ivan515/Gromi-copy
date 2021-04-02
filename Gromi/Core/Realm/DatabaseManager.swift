//
//  DatabaseManager.swift
//  Gromi
//
//  Created by Ivan Apet on 2.04.21.
//

import Foundation
import RealmSwift

class DatabaseManager {
        
    static var shared: DatabaseManager = {
        let instance = DatabaseManager()
        return instance
    }()
    
    private init() {}
    
    private let realm = try! Realm()
}

extension DatabaseManager: NSCopying {

    func copy(with zone: NSZone? = nil) -> Any {
        return self
    }
}



extension DatabaseManager {
    func saveCompletedTask(_ model: TaskModel) {
        try! realm.write {
            realm.add(model, update: .all)
        }
    }
    
    func getAllCompletedTasks() -> [TaskModel] {
        let m = realm.objects(TaskModel.self)
        return Array(m)
    }
}
