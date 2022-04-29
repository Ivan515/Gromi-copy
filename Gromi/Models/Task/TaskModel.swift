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
    @objc dynamic var isDead: Bool = false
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
        self.isDead = false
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
        self.isDead = completedTask.isDead
        self.completeDate = completedTask.completeDate
        self.lastCollectDate = completedTask.lastCollectDate
        self.treeModel = completedTask.treeModel
        
        super.init()
    }
    
    init(task: DeadTaskModel) {
        self.id = task.id
        self.affiramtionsRepeatCount = task.affiramtionsRepeatCount
        self.breathRepeatCount = task.breathRepeatCount
        self.seedsRewardCount = task.seedsRewardCount
        self.minimalDaysCount = task.minimalDaysCount
        self.isInProgress = task.isInProgress
        self.isComplete = task.isComplete
        self.isDead = task.isDead
        self.completeDate = task.completeDate
        self.lastCollectDate = task.lastCollectDate
        self.treeModel = task.treeModel
        
        super.init()
    }
    
    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(Int.self, forKey: .id)
        affiramtionsRepeatCount = try container.decode(Int.self, forKey: .affiramtionsRepeatCount)
        breathRepeatCount = try container.decode(Int.self, forKey: .breathRepeatCount)
        seedsRewardCount = try container.decode(Int.self, forKey: .seedsRewardCount)
        treeCost = try container.decode(Int.self, forKey: .treeCost)
        minimalDaysCount = try container.decode(Int.self, forKey: .minimalDaysCount)
        isInProgress = try container.decode(Bool.self, forKey: .isInProgress)
        isComplete = try container.decode(Bool.self, forKey: .isComplete)
        isDead = try container.decode(Bool.self, forKey: .isDead)
//        completeDate = try container.decode(Date.self, forKey: .completeDate)
//        lastCollectDate = try container.decode(Date.self, forKey: .lastCollectDate)
        availableAffirmationsPerDay = try container.decode(Int.self, forKey: .availableAffirmationsPerDay)
        availableBreathPerDay = try container.decode(Int.self, forKey: .availableBreathPerDay)
        treeModel = try container.decode(TreeModel.self, forKey: .treeModel)
        
        
        if let stepForChangeImg = try container.decodeIfPresent([Int].self, forKey: .stepForChangeImg) {
            self.stepForChangeImg.append(objectsIn: stepForChangeImg)
        }
    }
}

// MARK: -
// MARK: - Codable

extension TaskModel: Codable {
    enum CodingKeys: String, CodingKey {
        case id
        case affiramtionsRepeatCount
        case breathRepeatCount
        case seedsRewardCount
        case treeCost
        case minimalDaysCount
        case isInProgress
        case isComplete
        case isDead
        case completeDate
        case lastCollectDate
        case availableAffirmationsPerDay
        case availableBreathPerDay
        case treeModel
        case stepForChangeImg
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(id, forKey: .id)
        try container.encodeIfPresent(affiramtionsRepeatCount, forKey: .affiramtionsRepeatCount)
        try container.encodeIfPresent(breathRepeatCount, forKey: .breathRepeatCount)
        try container.encodeIfPresent(seedsRewardCount, forKey: .seedsRewardCount)
        try container.encodeIfPresent(treeCost, forKey: .treeCost)
        try container.encodeIfPresent(minimalDaysCount, forKey: .minimalDaysCount)
        try container.encodeIfPresent(isInProgress, forKey: .isInProgress)
        try container.encodeIfPresent(isComplete, forKey: .isComplete)
        try container.encodeIfPresent(isDead, forKey: .isDead)
        try container.encodeIfPresent(completeDate, forKey: .completeDate)
        try container.encodeIfPresent(lastCollectDate, forKey: .lastCollectDate)
        try container.encodeIfPresent(availableAffirmationsPerDay, forKey: .availableAffirmationsPerDay)
        try container.encodeIfPresent(availableBreathPerDay, forKey: .availableBreathPerDay)
        try container.encodeIfPresent(treeModel, forKey: .treeModel)
        try container.encodeIfPresent(stepForChangeImg, forKey: .stepForChangeImg)
    }
}


// MARK: -
// MARK: - HELPERS

extension TaskModel {
    func getAllTaskCount() -> Int {
        return affiramtionsRepeatCount + breathRepeatCount
    }
    
    func isTreeDead() -> Bool {
        if isDead { //сначала проверяется по дате
            return true
        }
        guard let date = UserDefaults.standard.get(key: .lastTaskDate) as? Date else {return false}
        let dif = Calendar.current.dateComponents([.minute], from: date, to: Date())
        print("\n\n#####\nTime to DEAD \(TIME_TO_TREE_DEAD - dif.minute!)\n#####\n\n\n")
        if TIME_TO_TREE_DEAD == 0 {return false}
        if dif.minute ?? 0 < TIME_TO_TREE_DEAD {
            return false
        }
        return true
    }
    
    func getDeadDate() -> Date? {
        guard let lastTaskDate = UserDefaults.standard.get(key: .lastTaskDate) as? Date,
              let deadDate = Calendar.current.date(byAdding: .minute, value: TIME_TO_TREE_DEAD, to: lastTaskDate) else {return nil}
        if deadDate < Date() {
            return nil
        }
        
        return deadDate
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
        let dif = Calendar.current.dateComponents([.minute], from: blockDate, to: Date())
        if dif.minute ?? 0 >= MINUTES_TO_UNLOCK_TASKS {
            UserDefaults.standard.remove(key: .affiramationTaskBlockDate)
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
        let dif = Calendar.current.dateComponents([.minute], from: blockDate, to: Date())
        let res = MINUTES_TO_UNLOCK_TASKS - (dif.minute ?? 0)
        return res
    }
    
    func checkIsBreakTask(mode: TaskMode) -> Bool {
        guard let lastDate = UserDefaults.standard.get(key: mode.udLastTaskKey()) as? Date else {return false}
        let dif = Calendar.current.dateComponents([.minute], from: lastDate, to: Date())
        if dif.minute ?? 0 >= TASK_BREAK_MINUTES {
            return false
        }
        return true
    }
    
    func getBreakTime(mode: TaskMode) -> Int {
        guard let blockDate = UserDefaults.standard.get(key: mode.udLastTaskKey()) as? Date else {
            return 0
        }
        let dif = Calendar.current.dateComponents([.minute], from: blockDate, to: Date())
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
            UserDefaults.standard.remove(key: .breathTaskBlockDate)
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
//        let str = treeModel!.arrOfFiles.first(where: {$0.contains("_0\(stage)")})
//        if str == nil {
            return Bundle.main.url(forResource: "\(treeModel!.name)_0\(stage)", withExtension: ".gif")
//        }
//        return URL(string: str!)
    }
    
    func getIdleGifFor(stage: Int) -> URL? {
//        let str = treeModel!.arrOfFiles.first(where: {$0.contains("idle_0\(stage)")})
//        if str == nil {
            return Bundle.main.url(forResource: "\(treeModel!.name)_idle_0\(stage)", withExtension: ".gif")
//        }
//        return URL(string: str!)
    }
    
    func getLastGrowGif() -> URL? {
        let str = treeModel!.arrOfFiles.first(where: {$0.hasSuffix("0\(treeModel!.stageCount).gif")})
        return URL(string: str!)
    }
    
    func getLastIdleGif() -> URL? {
        return Bundle.main.url(forResource: "\(treeModel!.name)_idle_0\(treeModel!.stageCount)", withExtension: ".gif")
//        let str = treeModel!.arrOfFiles.first(where: {$0.hasSuffix("idle_0\(treeModel!.stageCount).gif")})
//        return URL(string: str!)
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

