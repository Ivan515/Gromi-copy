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
            print("\n\n#####\n All completed tasks count: \(models.count)\n###")
            return Array(models)
        }
        return []
//        let m = realm.objects(TaskModel.self).filter({$0.isComplete == true})
        
    }
    
    func isHaveSeedsToCollect() -> Bool {
        var s = 0
        for m in getAllCompletedTasks() {
            s += m.seedsReward()
        }
        
        return s > 0
    }
    
    func saveDeadTask(_ model: TaskModel) {
        try! realm.write {
            if realm.objects(DeadTreeTasks.self).first == nil {
                realm.add(DeadTreeTasks())
            }
            let allDead = realm.objects(DeadTreeTasks.self).first
            
//            model.isInProgress = false
            model.isDead = true
            model.completeDate = Date()
            
            let deadModel = DeadTaskModel(task: model)
            
            allDead?.arrayOfModels.append(deadModel)
            realm.add(allDead!)
//            if let progressTask = getInProgressTask() {
//                realm.delete(progressTask)
//            }
        }
    }
    
    func makeTaskAlive(_ model: TaskModel) {
        try! realm.write {
            model.isDead = false
            model.completeDate = nil
        }
    }
    
    func getAllDeadTasks() -> [TaskModel] {
        if let a = realm.objects(DeadTreeTasks.self).first?.arrayOfModels {
            let result: [DeadTaskModel] = Array(a)
            var models: [TaskModel] = []
            for r in result {
                let m = TaskModel(task: r)
                models.append(m)
            }
            print("\n\n\n All dead tasks")
            print(models)
            return Array(models)
        }
        return []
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
            task.isDead = false
            realm.add(task)
        }
    }
    
    func saveInpProgress2(task: TaskModel) {
        let appDel = UIApplication.shared.delegate as! AppDelegate
        appDel.removePendingNotification(type: .newTree)
        try! realm.write {
            let allTasks = realm.objects(TaskModel.self)
            allTasks.forEach({$0.isInProgress = false})
            realm.add(allTasks)
            task.isInProgress = true
            task.completeDate = nil
            task.isComplete = false
            task.isDead = false
            realm.add(task)
        }
    }
    
    func saveIsDead(m: TaskModel) {
        try! realm.write {
            m.isDead = true
            realm.add(m)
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
    
    
    func removeFirstCompletedTree() { //only for testing
        try! realm.write {
            if let t = realm.objects(CompletedTasks.self).first?.arrayOfModels.first {
            realm.delete(t)
            }
        }
    }

}


// MARK: -
// MARK: - Profile

extension DatabaseManager {
    func getProfile() -> ProfileModel? {
        return realm.objects(ProfileModel.self).first
    }
    
    func updateLocalProfile() {
//        var profile: ProfileModel? = nil
//        if let p = realm.objects(ProfileModel.self).first {
//            profile = p
//        } else {
//            profile = ProfileModel()
//        }
        
        let afSessionsCount = UserDefaults.standard.get(key: .totalAfDone) as? Int ?? 0
        let afSeconds = UserDefaults.standard.get(key: .totalAfSeconds) as? Int ?? 0
        
        let brSessionCount = UserDefaults.standard.get(key: .totalBrDone) as? Int ?? 0
        let brSeconds = UserDefaults.standard.get(key: .totalBrSeconds) as? Int ?? 0

        try! realm.write {
            var profile = realm.objects(ProfileModel.self).first ?? ProfileModel()
            if realm.objects(ProfileModel.self).first == nil {
                realm.add(profile)
            }
            if profile.affirmationsDuration < afSeconds {
                profile.affirmationsDuration = afSeconds
            }
            if profile.affirmationSessions < afSessionsCount {
                profile.affirmationSessions = afSessionsCount
            }
            
            if profile.breathDuration < brSeconds {
                profile.breathDuration = brSeconds
            }
            if profile.breathSessions < brSessionCount {
                profile.breathSessions = brSessionCount
            }
        }
    }
}
