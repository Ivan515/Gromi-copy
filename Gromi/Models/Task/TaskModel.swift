//
//  TaskModel.swift
//  Gromi
//
//  Created by Ivan Apet on 29.03.21.
//

import Foundation
import RealmSwift

class TaskModel: Object {
    @objc dynamic var id: Int = 0
    @objc dynamic var affiramtionsRepeatCount: Int = 0
    @objc dynamic var breathRepeatCount: Int = 0
    @objc dynamic var seedsRewardCount: Int = 0
    @objc dynamic var minimalDaysCount: Int = 0
    @objc dynamic var isInProgress: Bool = false
    @objc dynamic var isComplete: Bool = false
    @objc dynamic var completeDate: Date? = nil
    @objc dynamic var lastCollectDate: Date? = nil
    @objc dynamic var treeModel: TreeModel? = nil
    
//    override class func primaryKey() -> String? {
//        return "id"
//    }
    
    override init() {
        super.init()
    }
    
    init(id: Int, affiramtionsRepeatCount: Int, breathRepeatCount: Int, seedsRewardCount: Int, minimalDaysCount: Int, treeModel: TreeModel) {
        self.id = id
        self.affiramtionsRepeatCount = affiramtionsRepeatCount
        self.breathRepeatCount = breathRepeatCount
        self.seedsRewardCount = seedsRewardCount
        self.minimalDaysCount = minimalDaysCount
        self.isInProgress = false
        self.isComplete = false
        self.treeModel = treeModel
        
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
    func getDaysString() -> String {
        let d = "Days".localized.lowercased()
        return "\(minimalDaysCount) \(d)"
    }
    
    func getDifFromLastCollectDate() -> Int {
        guard let colDate = lastCollectDate else {return 0}
        let diffComponents = Calendar.current.dateComponents([.minute], from: colDate, to:Date())
        let minutes = diffComponents.minute ?? 0
        return minutes
    }
    
    func seedsReward() -> Int {
        let dif = getDifFromLastCollectDate()
        var multiplier = dif / PUSH_SEEDS_COLLECTION_TIME_LAG
        if multiplier > 0 { multiplier = 1}
        let value = seedsRewardCount * multiplier
        return value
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
}

