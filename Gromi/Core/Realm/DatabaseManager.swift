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

// MARK: -
// MARK: - main

extension DatabaseManager {
    func saveCompletedTask(_ model: TaskModel) {
        try! realm.write {
            if realm.objects(CompletedTasks.self).first == nil {
                realm.add(CompletedTasks())
            }
            let completed = realm.objects(CompletedTasks.self).first
            
            model.isComplete = true
            model.isInProgress = false
            model.completeDate = Date()
//            realm.add(model, update: .all)
            completed?.arrayOfModels.append(model)
            realm.add(completed!)
        }
    }
    
    func getAllCompletedTasks() -> [TaskModel] {
        if let a = realm.objects(CompletedTasks.self).first?.arrayOfModels {
            let result: [TaskModel] = Array(a)
            return Array(result)
        }
        return []
//        let m = realm.objects(TaskModel.self).filter({$0.isComplete == true})
        
    }
    
    func updateTask(_ model: TaskModel) {
        try! realm.write {
            realm.add(model, update: .all)
        }
    }
    
    func getInProgressTask() -> TaskModel? {
        return realm.objects(TaskModel.self).first(where: {$0.isInProgress == true})
    }
    
    func saveInpProgress(task: TaskModel) {
        try! realm.write {
            let allTasks = realm.objects(TaskModel.self)
            allTasks.forEach({$0.isInProgress = false})
            realm.add(allTasks, update: .all)
            task.isInProgress = true
            task.completeDate = nil
            task.isComplete = false
            realm.add(task, update: .modified)
        }
    }
    
    func getLastCompletedTask() -> TaskModel? {
        let model = getAllCompletedTasks().sorted(by: {$0.completeDate! > $1.completeDate!}).first
        return model
    }
}
