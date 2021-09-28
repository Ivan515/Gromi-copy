//
//  TaskModel.swift
//  Gromi
//
//  Created by Ivan Apet on 29.03.21.
//

import Foundation
import RealmSwift

enum TaskMode {
    case affirmation
    case breath
    
    func udLastTaskKey() -> UserDefaultKeys {
        switch self {
        case .affirmation: return .affirmationLastTaskDate
        case .breath: return .breathLastTaskDate
        }
    }
}

class TaskModel: Object {
    @objc dynamic var id: Int = 0
    @objc dynamic var affiramtionsRepeatCount: Int = 0
    @objc dynamic var breathRepeatCount: Int = 0
    @objc dynamic var seedsRewardCount: Int = 0
    @objc dynamic var treeCost: Int = 0
    @objc dynamic var minimalDaysCount: Int = 0
    @objc dynamic var isInProgress: Bool = false
    @objc dynamic var isComplete: Bool = false
    @objc dynamic var completeDate: Date? = nil
    @objc dynamic var lastCollectDate: Date? = nil
    @objc dynamic var availableAffirmationsPerDay: Int = 0
    @objc dynamic var availableBreathPerDay: Int = 0
    @objc dynamic var treeModel: TreeModel? = nil
    var stepForChangeImg: List<Int> = List<Int>()
    
//    override class func primaryKey() -> String? {
//        return "id"
//    }
    
    override init() {
        super.init()
    }
    
    init(id: Int, affiramtionsRepeatCount: Int, breathRepeatCount: Int, seedsRewardCount: Int, treeCost: Int, minimalDaysCount: Int,
         availableAffirmationsPerDay: Int, availableBreathPerDay: Int ,treeModel: TreeModel, stepForChangeImg: [Int]) {
        self.id = id
        self.affiramtionsRepeatCount = affiramtionsRepeatCount
        self.breathRepeatCount = breathRepeatCount
        self.seedsRewardCount = seedsRewardCount
        self.treeCost = treeCost
        self.minimalDaysCount = minimalDaysCount
        self.isInProgress = false
        self.isComplete = false
        self.availableAffirmationsPerDay = availableAffirmationsPerDay
        self.availableBreathPerDay = availableBreathPerDay
        self.treeModel = treeModel
        self.stepForChangeImg.append(objectsIn: stepForChangeImg)
        
        super.init()
    }
    
    init(completedTask: CompletedTaskModel) {
        self.id = completedTask.id
        self.affiramtionsRepeatCount = completedTask.affiramtionsRepeatCount
        self.breathRepeatCount = completedTask.breathRepeatCount
        self.seedsRewardCount = completedTask.seedsRewardCount
        self.minimalDaysCount = completedTask.minimalDaysCount
        self.isInProgress = completedTask.isInProgress
        self.isComplete = completedTask.isComplete
        self.completeDate = completedTask.completeDate
        self.lastCollectDate = completedTask.lastCollectDate
        self.treeModel = completedTask.treeModel
        
        super.init()
    }
}

extension TaskModel {
    func isTreeDead() -> Bool {
        guard let date = UserDefaults.standard.get(key: .lastTaskDate) as? Date else {return false}
        let dif = Calendar.current.dateComponents([.minute], from: date, to: Date())
        // если просто перерыв между заданиями - 24, если между днями 48
        let isBlocked = (checkAfTasksBlocked() && checkBreathTasksBlocked()) ? true : false
        let timeLag = isBlocked ? TIME_TO_DEAD_AFTER_DAYLI_TASK : TIME_TO_DEAD_AFTER_TASK
        print("\n\n\n####\n\(isBlocked)\n\n\n")
        if TIME_TO_TREE_DEAD == 0 {return false}
        if dif.minute ?? 0 < TIME_TO_TREE_DEAD {
            return false
        }
        return true
    }
    
    func isNeedToResetProgressFromAffirmations() -> Bool {
        guard let lastTaskDate = UserDefaults.standard.get(key: .affirmationLastTaskDate) as? Date else {return false}
        let dif = Calendar.current.dateComponents([.minute], from: lastTaskDate, to: Date())
        if dif.minute ?? 0 >= MINUTES_TO_UNLOCK_TASKS {
            return true
        }
        return false
    }
    
    func isNeedToResetProgressFromBreath() -> Bool {
        guard let lastTaskDate = UserDefaults.standard.get(key: .breathLastTaskDate) as? Date else {return false}
        let dif = Calendar.current.dateComponents([.minute], from: lastTaskDate, to: Date())
        if dif.minute ?? 0 >= MINUTES_TO_UNLOCK_TASKS {
            return true
        }
        return false
    }
 
    func getDaysString() -> String {
        var d = ""
        d = minimalDaysCount > 1 ? "Days".localized.lowercased() : "Day".localized.lowercased()
        return "\(minimalDaysCount) \(d)"
    }
    
    func getDifFromLastCollectDate() -> Int {
        guard let colDate = lastCollectDate else {return 0}
        let diffComponents = Calendar.current.dateComponents([.minute], from: colDate, to:Date())
        let minutes = diffComponents.minute ?? 0
        return minutes + 1
    }
    
    func seedsReward() -> Int {
        let dif = getDifFromLastCollectDate()
        var multiplier = dif / PUSH_SEEDS_COLLECTION_TIME_LAG
        if multiplier > 0 { multiplier = 1}
        let value = seedsRewardCount * multiplier
        return value
    }
    
//    func afUnlockDate() -> Int {
//        guard let blockDate = UserDefaults.standard.get(key: .affiramationTaskBlockDate) as? Date else {return -1}
//        let dif = Calendar.current.dateComponents([.minute], from: blockDate, to: Date()) //need to use .hour in production
//        if dif.minute ?? 0 > MINUTES_TO_UNLOCK_AFFIRMATIONS_TASKS {
//            return dif.minute ?? 0
//        }
//        return 0
//    }
    
    func checkAfTasksBlocked() -> Bool {
        guard let blockDate = UserDefaults.standard.get(key: .affiramationTaskBlockDate) as? Date else {
//            UserDefaults.standard.save(value: availableAffirmationsPerDay, key: .availableAffirmationsTaskCount)
            return false
        }
        let dif = Calendar.current.dateComponents([.minute], from: blockDate, to: Date()) //need to use .hour in production
        if dif.minute ?? 0 >= MINUTES_TO_UNLOCK_TASKS {
            UserDefaults.standard.removeObject(forKey: "affiramationTaskBlockDate")
            UserDefaults.standard.save(value: availableAffirmationsPerDay, key: .availableAffirmationsTaskCount)
            return false
        }
        UserDefaults.standard.save(value: 0, key: .availableAffirmationsTaskCount)
        return true
    }
    
    func getAfBlockTime() -> Int {
        guard let blockDate = UserDefaults.standard.get(key: .affiramationTaskBlockDate) as? Date else {
            return 0
        }
        let dif = Calendar.current.dateComponents([.minute], from: blockDate, to: Date()) //need to use .hour in production
        let res = MINUTES_TO_UNLOCK_TASKS - (dif.minute ?? 0)
        return res
    }
    
    func checkIsBreakTask(mode: TaskMode) -> Bool {
        guard let lastDate = UserDefaults.standard.get(key: mode.udLastTaskKey()) as? Date else {return false}
        let dif = Calendar.current.dateComponents([.minute], from: lastDate, to: Date()) //need to use .hour in production
        if dif.minute ?? 0 >= TASK_BREAK_MINUTES {
            return false
        }
        return true
    }
    
    func getBreakTime(mode: TaskMode) -> Int {
        guard let blockDate = UserDefaults.standard.get(key: mode.udLastTaskKey()) as? Date else {
            return 0
        }
        let dif = Calendar.current.dateComponents([.minute], from: blockDate, to: Date()) //need to use .hour in production
        let res = TASK_BREAK_MINUTES - (dif.minute ?? 0)
        return res
    }
    
    
    
    func checkBreathTasksBlocked() -> Bool {
        guard let blockDate = UserDefaults.standard.get(key: .breathTaskBlockDate) as? Date else {
//            UserDefaults.standard.save(value: availableAffirmationsPerDay, key: .availableAffirmationsTaskCount)
            return false
        }
        let dif = Calendar.current.dateComponents([.minute], from: blockDate, to: Date()) //need to use .hour in production
        if dif.minute ?? 0 >= MINUTES_TO_UNLOCK_TASKS {
            UserDefaults.standard.removeObject(forKey: "breathTaskBlockDate")
            UserDefaults.standard.save(value: availableBreathPerDay, key: .availableBreathTaskCount)
            return false
        }
        UserDefaults.standard.save(value: 0, key: .availableBreathTaskCount)
        return true
    }
    
    func getBreathBlockTime() -> Int {
        guard let blockDate = UserDefaults.standard.get(key: .breathTaskBlockDate) as? Date else {
            return 0
        }
        let dif = Calendar.current.dateComponents([.minute], from: blockDate, to: Date()) //need to use .hour in production
        let res = MINUTES_TO_UNLOCK_TASKS - (dif.minute ?? 0)
        return res
    }
    
    func daysString() -> String {
        if minimalDaysCount == 1 {
            let d = "Day".localized
            return "\(minimalDaysCount) \(d)"
        }
        if minimalDaysCount > 1, minimalDaysCount < 5 {
            let d = "Dayss".localized
            return "\(minimalDaysCount) \(d)"
        }
        let d = "Days".localized
        return "\(minimalDaysCount) \(d)"
    }
}

// MARK: -
// MARK: - gifs

extension TaskModel {
    func getGrowGifFor(stage: Int) -> URL? {
        let str = treeModel!.arrOfFiles.first(where: {$0.contains("_0\(stage)")})
        return URL(string: str!)
    }
    
    func getIdleGifFor(stage: Int) -> URL? {
        let str = treeModel!.arrOfFiles.first(where: {$0.contains("idle_0\(stage)")})
        return URL(string: str!)
    }
    
    func getLastGrowGif() -> URL? {
        let str = treeModel!.arrOfFiles.first(where: {$0.hasSuffix("0\(treeModel!.stageCount).gif")})
        return URL(string: str!)
    }
    
    func getLastIdleGif() -> URL? {
        let str = treeModel!.arrOfFiles.first(where: {$0.hasSuffix("idle_0\(treeModel!.stageCount).gif")})
        return URL(string: str!)
    }
    
    func getFinGif() -> URL? {
        let str = treeModel!.arrOfFiles.first(where: {$0.hasSuffix("fin.gif")})
        return URL(string: str!)
    }
    
    func getStageCount() -> Int {
        return treeModel?.stageCount ?? 1
    }
    
    func getGrowGifFor2(stage: Int) -> (URL?, Double?) {
        let str = treeModel!.arrOfFiles.first(where: {$0.contains("_0\(stage)")})
        return (URL(string: str!), 1.4)
    }
}

