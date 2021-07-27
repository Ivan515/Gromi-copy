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
//            realm.add(model, update: .all)
            
            model.isComplete = true
            model.isInProgress = false
            model.completeDate = Date()
            
            let completedModel = CompletedTaskModel(task: model)
            
//            completed?.arrayOfModels.append(model)
            completed?.arrayOfModels.append(completedModel)
            realm.add(completed!)
            if let progressTask = getInProgressTask() {
                realm.delete(progressTask)
            }
        }
    }
    
    func getAllCompletedTasks() -> [TaskModel] {
        if let a = realm.objects(CompletedTasks.self).first?.arrayOfModels {
            let result: [CompletedTaskModel] = Array(a)
            var models: [TaskModel] = []
            for r in result {
                let m = TaskModel(completedTask: r)
                models.append(m)
            }
            print("\n\n\n All completed tasks")
            print(models)
            return Array(models)
        }
        return []
//        let m = realm.objects(TaskModel.self).filter({$0.isComplete == true})
        
    }
    
    func updateTask(_ model: TaskModel) {
        try! realm.write {
            realm.add(model)
        }
    }
    
    func getInProgressTask() -> TaskModel? {
        return realm.objects(TaskModel.self).first(where: {$0.isInProgress == true})
    }
    
    func saveInpProgress(task: TaskModel) {
        let appDel = UIApplication.shared.delegate as! AppDelegate
        appDel.removePendingNotification(type: .newTree)
        try! realm.write {
            let allTasks = realm.objects(TaskModel.self)
            allTasks.forEach({$0.isInProgress = false})
            realm.add(allTasks)
            task.isInProgress = true
            task.completeDate = nil
            task.isComplete = false
            realm.add(task)
        }
    }
    
    func getLastCompletedTask() -> TaskModel? {
        let model = getAllCompletedTasks().sorted(by: {$0.completeDate! > $1.completeDate!}).first
        return model
    }
    
    func getFirstCompletedTask() -> TaskModel? {
        let model = getAllCompletedTasks().sorted(by: {$0.completeDate! < $1.completeDate!}).first
        return model
    }
    
    func updateCollectDate(model: TaskModel) {
        guard let complObj = realm.objects(CompletedTasks.self).first,
              let complDate = model.completeDate else {return}
        
        let m = complObj.arrayOfModels.first(where: {($0.completeDate == complDate && $0.id == model.id)})

        try! realm.write {
            m?.lastCollectDate = Date()
            model.lastCollectDate = Date()
        }
    }
}
