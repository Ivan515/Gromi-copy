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
        
        let taskPercent = Double(completeTasksCount) / Double(allTasksCount)
        let stageCount = model.getStageCount()
        
        // first - задание выбрано, начиванием выполнение
        if completeTasksCount == 0 {
            return [model.getGrowGifFor(stage: 1), model.getIdleGifFor(stage: 1)]
        }
        
        // last - задание выполенно, показываем 3 гифки
        if completeTasksCount >= allTasksCount {
            return [model.getLastGrowGif(), model.getFinGif(), model.getLastIdleGif()]
        }
        
//        // половина задания выполенна
//        if taskPercent == 0.5 {
//            return [model.getGrowGifFor(stage: stageCount / 2), model.getIdleGifFor(stage: stageCount / 2)]
//        }
        
        // оставшиеся стадии
        var currentStage = Int((Double(stageCount) * taskPercent).rounded())
        if currentStage == 0 { currentStage = 1 }
        if currentStage == 1, taskPercent > 0 {
            currentStage = 2
        }
        if currentStage == stageCount {
            currentStage = stageCount - 1
        }
        return [model.getGrowGifFor(stage: currentStage), model.getIdleGifFor(stage: currentStage)]
        
//        return [model.getLastGrowGif(), model.getLastIdleGif()]
    }
    
    func affrmationLissened() {
        guard let currentTask = DatabaseManager.shared.getInProgressTask() else {return}
        let affirmationsListenedCount = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        if currentTask.affiramtionsRepeatCount > affirmationsListenedCount {
            print("\n\n\n\n Affirmation count UPDATE")
            print(affirmationsListenedCount + 1)
            print("\n\n\n\n")
            UserDefaults.standard.save(value: affirmationsListenedCount + 1, key: .taskCountAffirmations)
        }
    }
    
    func breathTaskDone() {
        guard let currentTask = DatabaseManager.shared.getInProgressTask() else {return}
        let breathDoneCount = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        if currentTask.breathRepeatCount > breathDoneCount {
            print("\n\n\n\n Breath count UPDATE")
            print(breathDoneCount + 1)
            print("\n\n\n\n")
            UserDefaults.standard.save(value: breathDoneCount + 1, key: .taskCountBreath)
        }
    }
}


