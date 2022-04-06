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
    // - allTasksCount нужен, когда изменяется количество заданий, а есть прогресс таск
    // прогресс таск всегда лежит в базе
    // model - берется статичная модель из констант, только у нее правильные пути к гифкам.
    func getGifs(model: TaskModel, allTasksCount: Int) -> [URL?] {
        let affirmCurrentValue = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        let breathCurrentValue = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        let completeTasksCount = affirmCurrentValue + breathCurrentValue        
        let taskPercent = getPercentOfTask(model: model)
        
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

        
        if currentStage == 0 { currentStage = 1 }

        if currentStage == stageCount {
            currentStage = stageCount - 1
        } 
        
        return currentStage
    }
    
    func affrmationLissened() {
        guard let currentTask = DatabaseManager.shared.getInProgressTask() else {return}
        UserDefaults.standard.save(value: Date(), key: .affirmationLastTaskDate) // для блокировки между заданиями
        UserDefaults.standard.save(value: Date(), key: .lastTaskDate) // для засыхания
        UserDefaults.standard.save(value: Date(), key: .lastTaskDateForCounting) // для дней подряд
//        configureDeadTreeReminder() // пуш про засыхание
        let affirmationsListenedCount = UserDefaults.standard.get(key: .taskCountAffirmations) as? Int ?? 0
        let totalAfCount = UserDefaults.standard.get(key: .totalAfDone) as? Int ?? 0
        let completedAfInDay = UserDefaults.standard.get(key: .completedAffirmationInDay) as? Int ?? 0
        
        let isFreeUserExp = UserDefaults.standard.get(key: .isFreeUser) as? Bool ?? false
        
        // sory for duplicate
        
        if isFreeUserExp {
            print("\n\n\n\n Affirmation count UPDATE")
            print(affirmationsListenedCount + 1)
            print("\n\n\n\n")
            UserDefaults.standard.save(value: totalAfCount + 1, key: .totalAfDone)
            UserDefaults.standard.save(value: affirmationsListenedCount + 1, key: .taskCountAffirmations)
            UserDefaults.standard.save(value: completedAfInDay + 1, key: .completedAffirmationInDay)
            UserDefaults.standard.synchronize()
            configureDeadTreeTime()
            configureTreeReminderPushAfterTask()
            return
        }
        
        if currentTask.affiramtionsRepeatCount > affirmationsListenedCount {
            print("\n\n\n\n Affirmation count UPDATE")
            print(affirmationsListenedCount + 1)
            print("\n\n\n\n")
            UserDefaults.standard.save(value: totalAfCount + 1, key: .totalAfDone)
            UserDefaults.standard.save(value: affirmationsListenedCount + 1, key: .taskCountAffirmations)
            UserDefaults.standard.save(value: completedAfInDay + 1, key: .completedAffirmationInDay)
            UserDefaults.standard.synchronize()
            configureDeadTreeTime()
            configureTreeReminderPushAfterTask()
        }
    }
    
    
    
    func breathTaskDone() {
        guard let currentTask = DatabaseManager.shared.getInProgressTask() else {return}
        UserDefaults.standard.save(value: Date(), key: .breathLastTaskDate) // для блокировки между заданиями
        UserDefaults.standard.save(value: Date(), key: .lastTaskDate) // для засыхания
        UserDefaults.standard.save(value: Date(), key: .lastTaskDateForCounting) // для дней подряд
//        configureDeadTreeReminder() // пуш про засыхание
        let totalBrCount = UserDefaults.standard.get(key: .totalBrDone) as? Int ?? 0
        let completedBrInDay = UserDefaults.standard.get(key: .completedBreathInDay) as? Int ?? 0
        let breathDoneCount = UserDefaults.standard.get(key: .taskCountBreath) as? Int ?? 0
        
        let isFreeUserExp = UserDefaults.standard.get(key: .isFreeUser) as? Bool ?? false
        
        // sory for duplicate
        
        if isFreeUserExp {
            print("\n\n\n\n Breath count UPDATE")
            print(breathDoneCount + 1)
            print("\n\n\n\n")
            UserDefaults.standard.save(value: totalBrCount + 1, key: .totalBrDone)
            UserDefaults.standard.save(value: breathDoneCount + 1, key: .taskCountBreath)
            UserDefaults.standard.save(value: completedBrInDay + 1, key: .completedBreathInDay)
            configureDeadTreeTime()
            configureTreeReminderPushAfterTask()
            return
        }
        
        if currentTask.breathRepeatCount > breathDoneCount {
            print("\n\n\n\n Breath count UPDATE")
            print(breathDoneCount + 1)
            print("\n\n\n\n")
            UserDefaults.standard.save(value: totalBrCount + 1, key: .totalBrDone)
            UserDefaults.standard.save(value: breathDoneCount + 1, key: .taskCountBreath)
            UserDefaults.standard.save(value: completedBrInDay + 1, key: .completedBreathInDay)
            configureDeadTreeTime()
            configureTreeReminderPushAfterTask()
        }
    }
    
    func configureDeadTreeTime() {
        guard let model = DatabaseManager.shared.getInProgressTask() else {return}
        if model.isComplete {
            UserDefaults.standard.remove(key: .lastTaskDate)
            let appDelegate = UIApplication.shared.delegate as! AppDelegate
            appDelegate.removePendingNotification(type: .deadReminder)
            appDelegate.removePendingNotification(type: .deadPush)
            return
        }
        let brDayCount = UserDefaults.standard.get(key: .completedBreathInDay) as? Int ?? 0
        let afDayCount = UserDefaults.standard.get(key: .completedAffirmationInDay) as? Int ?? 0

//        if afDayCount == model.availableAffirmationsPerDay, brDayCount == model.availableBreathPerDay {
//            TIME_TO_TREE_DEAD = TIME_TO_DEAD_AFTER_DAYLI_TASK
//            UserDefaults.standard.save(value: TIME_TO_DEAD_AFTER_DAYLI_TASK, key: .minutesToDeaadTree)
//        } else {
            TIME_TO_TREE_DEAD = TIME_TO_DEAD_AFTER_TASK
            UserDefaults.standard.save(value: TIME_TO_DEAD_AFTER_TASK, key: .minutesToDeaadTree)
        configureDeadTreeReminder(model: model)
//        }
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
//        appDel.configureLocalNotifications(type: .treeReminders, date: date, repeats: false)
        let text = PushType.treeReminders.makeLocalizedText(model: progressTask!)
        appDel.configureLocalNotifications(type: .treeReminders, date: date, repeats: false, title: text.title, text: text.text)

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
    
    func configureBreakPushReminder() { // пуш после перерыва между заданиями
        let appDel = UIApplication.shared.delegate as! AppDelegate
        appDel.removePendingNotification(type: .taskBreak)
        
//        let date = Calendar.current.date(byAdding: .minute, value: TASK_BREAK_MINUTES, to: Date())!
//        appDel.configureLocalNotifications(type: .taskBreak, date: date, repeats: false)
    }
    
    func configureNewTreeReminderPush(model: TaskModel) { //при выборе нового дерева
        guard let date = Calendar.current.date(byAdding: .minute, value: PUSH_TREE_REMINDER_TIMELAG, to: Date()),
              let appDel = UIApplication.shared.delegate as? AppDelegate else {return}
        // Убираем нотификацию при любом раскладе
        appDel.removePendingNotification(type: .deadReminder)
        appDel.removePendingNotification(type: .deadPush)
        appDel.removePendingNotification(type: .newTree)
        appDel.removePendingNotification(type: .taskBreak)
        appDel.removePendingNotification(type: .treeReminders)
        
        let textR = PushType.treeReminders.makeLocalizedText(model: model)
//        appDel.configureLocalNotifications(type: .treeReminders, date: date, repeats: true)
        appDel.configureLocalNotifications(type: .treeReminders, date: date, repeats: true, title: textR.title, text: textR.text)
        
        let textD = PushType.deadReminder.makeLocalizedText(model: model)
        // пуш на засыхание
        let d = Calendar.current.date(byAdding: .minute, value: TIME_TO_DEAD_AFTER_TASK - 180, to: Date())!
//        appDel.configureLocalNotifications(type: .deadReminder, date: d, repeats: false)
        appDel.configureLocalNotifications(type: .deadReminder, date: d, repeats: false, title: textD.title, text: textD.title)
    }
    
//    func configureFirstSeedCollectionPush() { // вызывается на congratulations
//        guard let date = Calendar.current.date(byAdding: .minute, value: PUSH_FIRST_SEED_COLLECTION, to: Date()),
//              let appDel = UIApplication.shared.delegate as? AppDelegate else {return}
//        appDel.removePendingNotification(type: .seedsCollection)
//        appDel.configureLocalNotifications(type: .seedsCollection, date: date, repeats: false)
//    }
    
    func updateSeedCollectionReminder(model: TaskModel) {
        let date = Date()
        let notificationDate = Calendar.current.date(byAdding: .minute, value: PUSH_SEEDS_COLLECTION_TIME_LAG, to: date)!
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        
        let texts = PushType.seedsCollection.makeLocalizedText(model: model)
//        UserDefaults.standard.save(value: texts.title, key: .seedCollectionPushTitle1)
        
        appDelegate.removePendingNotification(type: .seedsCollection)
        appDelegate.configureLocalNotifications(type: .seedsCollection, date: notificationDate, repeats: false, title: texts.title, text: texts.text)
        UserDefaults.standard.remove(key: .seedsCollectionPushDate)
        UserDefaults.standard.save(value: date, key: .seedsCollectionPushDate)
        
        
        let secondDate = Calendar.current.date(byAdding: .hour, value: 3, to: notificationDate)!
        let secondText = PushType.seedsCollection.makeLocalizedText(model: model)
        UserDefaults.standard.save(value: secondText.title, key: .seedCollectionPushTitle2)
        appDelegate.configureLocalNotifications(type: .seedsCollectionSecond, date: secondDate, repeats: false, title: secondText.title, text: secondText.text)
    }
    
    func configureDeadTreeReminder(model: TaskModel) {
        let m = IS_Production ? 1380 : 0 // 23 часа до того как дерево умрет или 25 часов после запуска таймера
        let value = TIME_TO_TREE_DEAD - m
        let date = Calendar.current.date(byAdding: .minute, value: value, to: Date())!
//        date = Calendar.current.date(byAdding: .day, value: 1, to: date)!
        
        let text = PushType.deadReminder.makeLocalizedText(model: model)
        
        let appDelegate = UIApplication.shared.delegate as! AppDelegate
        
        appDelegate.removePendingNotification(type: .deadReminder)
        appDelegate.removePendingNotification(type: .deadPush)
//        appDelegate.configureLocalNotifications(type: .deadReminder, date: date, repeats: false)
        appDelegate.configureLocalNotifications(type: .deadReminder, date: date, repeats: false, title: text.title, text: text.text)
        
        let dateOfDead = Calendar.current.date(byAdding: .minute, value: TIME_TO_TREE_DEAD, to: Date())!
        let newTreeText = PushType.deadPush.makeLocalizedText(model: model)
        appDelegate.configureLocalNotifications(type: .deadPush, date: dateOfDead, repeats: false, title: newTreeText.title, text: newTreeText.text)
    }
}

