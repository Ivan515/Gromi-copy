//
//  DeadTaskModel.swift
//  Gromi
//
//  Created by Ivan Apet on 24.11.21.
//

import Foundation
import RealmSwift

class DeadTaskModel: Object {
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
    @objc dynamic var treeModel: TreeModel? = nil
    
//    override class func primaryKey() -> String? {
//        return "id"
//    }
    
    override init() {
        super.init()
    }
    
    init(task: TaskModel) {
        self.id = task.id
        self.affiramtionsRepeatCount = task.affiramtionsRepeatCount
        self.breathRepeatCount = task.breathRepeatCount
        self.seedsRewardCount = task.seedsRewardCount
        self.treeCost = task.treeCost
        self.minimalDaysCount = task.minimalDaysCount
        self.isInProgress = false
        self.isComplete = false
        self.isDead = true
        self.completeDate = Date()
        self.lastCollectDate = Date()
        self.treeModel = task.treeModel
        
        super.init()
    }
}

class DeadTreeTasks: Object {
    var arrayOfModels: List<DeadTaskModel> = List<DeadTaskModel>()
}
