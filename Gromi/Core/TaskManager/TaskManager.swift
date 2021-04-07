//
//  TaskManager.swift
//  Gromi
//
//  Created by Ivan Apet on 30.03.21.
//

import UIKit

class TaskManager {
    
    static var shared: TaskManager = {
        let instance = TaskManager()
        return instance
    }()
    
    private init() {}
}

extension TaskManager: NSCopying {

    func copy(with zone: NSZone? = nil) -> Any {
        return self
    }
}

extension TaskManager {
    func getGifs(model: TaskModel) -> [URL?] {
        let affirmCurrentValue = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        let breathCurrentValue = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        
        let allTasksCount = model.breathRepeatCount + model.affiramtionsRepeatCount
        
        let completeTasksCount = affirmCurrentValue + breathCurrentValue
        
        if completeTasksCount >= allTasksCount {
            return [model.getLastGrowGif(), model.getFinGif(), model.getLastIdleGif()]
        }
        
        if Double(completeTasksCount) / Double(allTasksCount) == 0.5 {
            return [model.getGrowGifFor(stage: 2), model.getIdleGifFor(stage: 2)]
        }
        
        if completeTasksCount == 0 {
            return [model.getGrowGifFor(stage: 1), model.getIdleGifFor(stage: 1)]
        }
        
        return [model.getLastGrowGif(), model.getLastIdleGif()]
    }
    
    func affrmationLissened() {
        guard let currentTask = DatabaseManager.shared.getInProgressTask() else {return}
        let affirmationsListenedCount = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        if currentTask.affiramtionsRepeatCount > affirmationsListenedCount {
            UserDefaults.standard.save(value: affirmationsListenedCount + 1, key: .taskCountAffirmations)
        }
    }
    
    func breathTaskDone() {
        guard let currentTask = DatabaseManager.shared.getInProgressTask() else {return}
        let breathDoneCount = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        if currentTask.breathRepeatCount > breathDoneCount {
            UserDefaults.standard.save(value: breathDoneCount + 1, key: .taskCountBreath)
        }
    }
}


