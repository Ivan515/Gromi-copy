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
        
        let taskPercent = getPercentOfTask(model: model)//Double(completeTasksCount) / Double(allTasksCount)
        let stageCount = model.getStageCount()
        
        print("\n*********")
        print("COMPLETED TASK COUNT \(completeTasksCount), ALL TASKS \(allTasksCount)")
        print("*********\n\n\n\n")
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
        print("\n*********")
        print("TASK PERCENT \(taskPercent)")
        print("*********\n")
        let p = (Double(stageCount) * taskPercent)
        var currentStage = Int(p.rounded())
        if currentStage == 0 { currentStage = 1 }
//        if currentStage == 1, taskPercent > 0 {
//            currentStage = 2
//        }
        if currentStage == stageCount {
            currentStage = stageCount - 1
        }
        
        return [model.getGrowGifFor(stage: currentStage), model.getIdleGifFor(stage: currentStage)]
    }
    
    func getGifs2(model: TaskModel) -> [URL?] {
        let affirmCurrentValue = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        let breathCurrentValue = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        let allTasksCount = model.breathRepeatCount + model.affiramtionsRepeatCount
        let completeTasksCount = affirmCurrentValue + breathCurrentValue
        
        let taskPercent = getPercentOfTask(model: model)//Double(completeTasksCount) / Double(allTasksCount)
        let stageCount = model.getStageCount()
        
        print("\n*********")
        print("COMPLETED TASK COUNT \(completeTasksCount), ALL TASKS \(allTasksCount)")
        print("*********\n\n\n\n")
        // first - задание выбрано, начиванием выполнение
        if completeTasksCount == 0 {
            UserDefaults.standard.save(value: 1, key: .currentGifStage)
            return [model.getGrowGifFor(stage: 1), model.getIdleGifFor(stage: 1)]
        }
        
        // last - задание выполенно, показываем 3 гифки
        if completeTasksCount >= allTasksCount {
            UserDefaults.standard.save(value: model.treeModel?.stageCount ?? 0, key: .currentGifStage)
            return [model.getLastGrowGif(), model.getFinGif(), model.getLastIdleGif()]
        }
        
        // оставшиеся стадии
        print("\n*********")
        print("TASK PERCENT \(taskPercent)")
        print("*********\n")
//        let p = (Double(stageCount) * taskPercent)
//        var currentStage = Int(p.rounded())
//        if currentStage == 0 { currentStage = 1 }
//
//        if currentStage == stageCount {
//            currentStage = stageCount - 1
//        }
        let curStage = UserDefaults.standard.get(key: .currentGifStage) as? Int ?? 0
        if let fInd = model.stepForChangeImg.firstIndex(of: completeTasksCount) {
            UserDefaults.standard.save(value: fInd + 1, key: .currentGifStage)
            return [model.getGrowGifFor(stage: fInd + 1), model.getIdleGifFor(stage: fInd + 1)]
        }
        
        return [model.getGrowGifFor(stage: curStage), model.getIdleGifFor(stage: curStage)]
    }
    
    func getPercentOfTask(model: TaskModel) -> Double {
        let affirmCurrentValue = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        let breathCurrentValue = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        
        let allTasksCount = model.breathRepeatCount + model.affiramtionsRepeatCount
        
        let completeTasksCount = affirmCurrentValue + breathCurrentValue
        
        return Double(completeTasksCount) / Double(allTasksCount)
    }
    
    func getCurrentStage(model: TaskModel) -> Int {
        var currentStage = 0
        let affirmCurrentValue = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        let breathCurrentValue = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        
        let allTasksCount = model.breathRepeatCount + model.affiramtionsRepeatCount
        
        let completeTasksCount = affirmCurrentValue + breathCurrentValue
        
        let taskPercent = Double(completeTasksCount) / Double(allTasksCount)
        let stageCount = model.getStageCount()
        
        currentStage = Int((Double(stageCount) * taskPercent).rounded())
//        if currentStage == 0 { currentStage = 1 }
//        if currentStage == 1, taskPercent > 0 {
//            currentStage = 2
//        }
//        if currentStage == stageCount {
//            currentStage = stageCount - 1
//        }
        
        if currentStage == 0 { currentStage = 1 }
//        if currentStage == 1, taskPercent > 0 {
//            currentStage = 2
//        }
        if currentStage == stageCount {
            currentStage = stageCount - 1
        } 
        
        return currentStage
    }
    
    func affrmationLissened() {
        guard let currentTask = DatabaseManager.shared.getInProgressTask() else {return}
        UserDefaults.standard.save(value: Date(), key: .affirmationLastTaskDate)
        let affirmationsListenedCount = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        let completedAfInDay = UserDefaults.standard.get(key: .completedAffirmationInDay) as? Int ?? 0
        if currentTask.affiramtionsRepeatCount > affirmationsListenedCount {
            print("\n\n\n\n Affirmation count UPDATE")
            print(affirmationsListenedCount + 1)
            print("\n\n\n\n")
            UserDefaults.standard.save(value: affirmationsListenedCount + 1, key: .taskCountAffirmations)
            UserDefaults.standard.save(value: completedAfInDay + 1, key: .completedAffirmationInDay)
            UserDefaults.standard.synchronize()
        }
        configureTreeReminderPushAfterTask()
    }
    
    func breathTaskDone() {
        guard let currentTask = DatabaseManager.shared.getInProgressTask() else {return}
        UserDefaults.standard.save(value: Date(), key: .breathLastTaskDate)
        let completedBrInDay = UserDefaults.standard.get(key: .completedBreathInDay) as? Int ?? 0
        let breathDoneCount = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        if currentTask.breathRepeatCount > breathDoneCount {
            print("\n\n\n\n Breath count UPDATE")
            print(breathDoneCount + 1)
            print("\n\n\n\n")
            UserDefaults.standard.save(value: breathDoneCount + 1, key: .taskCountBreath)
            UserDefaults.standard.save(value: completedBrInDay + 1, key: .completedBreathInDay)
            configureTreeReminderPushAfterTask()
        }
    }
    
    func configureTreeReminderPushAfterTask() {
        // 1. при прослушивании афирмации из задания
        // 2. при окончании дыхания из задания
        guard let date = Calendar.current.date(byAdding: .minute, value: PUSH_TREE_REMINDER_AFTER_TASK_TIMELAG, to: Date()),
              let appDel = UIApplication.shared.delegate as? AppDelegate else {return}
        // Убираем нотификацию при любом раскладе
        appDel.removePendingNotification(type: .treeReminders)
        appDel.removePendingNotification(type: .taskBreak)

        // Проверка - если задания на дерево закончились - нотификация не нужна
        let progressTask = DatabaseManager.shared.getInProgressTask()
        let completedAf = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        let completedBreath = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        if completedAf == progressTask?.affiramtionsRepeatCount, completedBreath == progressTask?.breathRepeatCount {
            return
        }
        appDel.configureLocalNotifications(type: .treeReminders, date: date, repeats: false)

        // проверка на количество выполенных в день
        let completedDayAF = UserDefaults.standard.get(key: .completedAffirmationInDay) as? Int ?? 0
        let completedDayBR = UserDefaults.standard.get(key: .completedBreathInDay) as? Int ?? 0
        if completedDayAF == progressTask?.availableAffirmationsPerDay,
           completedDayBR == progressTask?.availableBreathPerDay {
            return
        }
        // пуш через час после задания
        configureBreakPushReminder()
        
    }
    
    func configureBreakPushReminder() {
        let appDel = UIApplication.shared.delegate as! AppDelegate
        appDel.removePendingNotification(type: .taskBreak)
        
        let date = Calendar.current.date(byAdding: .minute, value: TASK_BREAK_MINUTES, to: Date())!
        appDel.configureLocalNotifications(type: .taskBreak, date: date, repeats: false)
    }
    
    func configureNewTreeReminderPush() { //при выборе нового дерева
        guard let date = Calendar.current.date(byAdding: .minute, value: PUSH_TREE_REMINDER_TIMELAG, to: Date()),
              let appDel = UIApplication.shared.delegate as? AppDelegate else {return}
        // Убираем нотификацию при любом раскладе
        appDel.removePendingNotification(type: .treeReminders)
        appDel.configureLocalNotifications(type: .treeReminders, date: date, repeats: true)
    }
    
//    func configureFirstSeedCollectionPush() { // вызывается на congratulations
//        guard let date = Calendar.current.date(byAdding: .minute, value: PUSH_FIRST_SEED_COLLECTION, to: Date()),
//              let appDel = UIApplication.shared.delegate as? AppDelegate else {return}
//        appDel.removePendingNotification(type: .seedsCollection)
//        appDel.configureLocalNotifications(type: .seedsCollection, date: date, repeats: false)
//    }
    
    func updateSeedCollectionReminder() {
        let date = Date()
        let notificationDate = Calendar.current.date(byAdding: .minute, value: PUSH_SEEDS_COLLECTION_TIME_LAG, to: date)!
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        
        appDelegate.removePendingNotification(type: .seedsCollection)
        appDelegate.configureLocalNotifications(type: .seedsCollection, date: notificationDate, repeats: false)
        UserDefaults.standard.remove(key: .seedsCollectionPushDate)
        UserDefaults.standard.save(value: date, key: .seedsCollectionPushDate)
    }
}

