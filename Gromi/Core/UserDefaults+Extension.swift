//
//  UserDefaults+Extension.swift
//  Gromi
//
//  Created by Ivan Apet on 15.02.21.
//

import Foundation

enum UserDefaultKeys: String {
    static var allCases: [UserDefaultKeys] {
        return [
            .appLanguage,
            .selectedVoiceId,
            .isOnboardingDone,
            .selectedAffirmationFileName,
            .taskCountAffirmations,
            .taskCountBreath,
            .seedsCount,
            .affirmationsTaskSeconds,
            .breathTaskSeconds,
            .isTooltipDone,
            .seedsCollectionPushDate,
            .treeReminderPushDate,
            .firstCompletedTreeDate,
            .treeReminderPushIsOn,
            .seedsReminderPushIsOn,
            .pushPermissionShowed,
            .pushIsEnabled,
            .availableAffirmationsTaskCount,
            .availableBreathTaskCount,
            .affiramationTaskBlockDate,
            .breathTaskBlockDate,
            .firstCongratulations,
            .fistLaunch,
            .completedAffirmationInDay,
            .completedBreathInDay,
            .profileOverlayShowed,
            .currentGifStage,
            .affirmationLastTaskDate,
            .breathLastTaskDate,
            .lastTaskDate,
            .minutesToDeaadTree,
            .deadOverlayShowed
        ]
    }
    
    case appLanguage = "appLanguage"
    case selectedVoiceId = "selectedVoiceId"
    case isOnboardingDone = "isOnboardingDone"
    case selectedAffirmationFileName = "selectedAffirmationFileName"
    case taskCountAffirmations = "taskCountAffirmations"
    case taskCountBreath = "taskCountBreath"
    case seedsCount = "seedsCount"                                          // количество семян
    case affirmationsTaskSeconds = "affirmationsTaskSeconds"
    case breathTaskSeconds = "breathTaskSeconds"
    case isTooltipDone = "isTooltipDone"
    case seedsCollectionPushDate = "seedsCollectionPushDate"
    case treeReminderPushDate = "treeReminderPushDate"
    case firstCompletedTreeDate = "firstCompletedTreeDate"
    case treeReminderPushIsOn = "treeReminderPushIsOn"
    case seedsReminderPushIsOn = "seedsReminderPushIsOn"
    case pushPermissionShowed = "pushPermissionShowed"
    case pushIsEnabled = "pushIsEnabled"
    case availableAffirmationsTaskCount = "availableAffirmationsTaskCount"
    case availableBreathTaskCount = "availableBreathTaskCount"
    case affiramationTaskBlockDate = "affiramationTaskBlockDate"
    case breathTaskBlockDate = "breathTaskBlockDate"
    case firstCongratulations = "firstCongratulations"
    case fistLaunch = "firstLaunch"
    case completedAffirmationInDay = "completedAffirmationInDay"
    case completedBreathInDay = "completedBreathInDay"
    case profileOverlayShowed = "profileOverlayShowed"
    case currentGifStage = "currentGifStage"
    case affirmationLastTaskDate = "affirmationLastTaskDate"
    case breathLastTaskDate = "breathLastTaskDate"
    case lastTaskDate = "lastTaskDate"                                      // для засыхания
    case lastTaskDateForCounting = "lastTaskDateForCounting"                // для учета дней подряд
    case lastResetTaskDate = "lastResetTaskDate"                            // для учета дней подряд, когда есть вход без действия
    case minutesToDeaadTree = "minutesToDeaadTree"
    case deadOverlayShowed = "deadOverlayShowed"                            // первое открытие окошка
    case currentDayNumber = "currentDayNumber"                              // текущий день подряд
    case recordDayNumber = "recordDayNumber"                                // рекорд дней подряд
    case seedsInDay = "seedsInDay"                                          // семян в день
    case rateUsShowed = "rateUsShowed"                                      // показывался ли RateUs
    
    case isNewOnboard = "isNewOnboard"
    
    case paywallAutoShow = "paywallAutoShow"
    
    case palmOfferMinutes = "palmOfferMinutes"  // оставшиеся минуты предложения
    case closeDate = "closeDate"                // дата закрытия
    
    
    // MARK: -
    // MARK: - ****** Для статистики ******
    case totalAfDone = "totalAfDone"
    case totalBrDone = "totalBrDone"
    case totalAfSeconds = "totalAfSeconds"
    case totalBrSeconds = "totalBrSeconds"
    // MARK: - ****************************
    // MARK: -

    
    case needToUseRemoteConfing = "needToUseRemoteConfing"
    
    case isFreeUser = "isFreeUser" // экспиримент: можно выполнять любые действия для роста дерева
    
    // Дерево: пальма
    case isHavePalm = "isHavePalm"
    
    // Подписка
    case premium = "premium"
    
    // Запущенные тайтлы пушей
    case seedCollectionPushTitle1 = "seedCollectionPushTitle1"
    case seedCollectionPushTitle2 = "seedCollectionPushTitle2"
    case treeReminderPushTitle1 = "treeReminderPushTitle1"
    case newTreePushTitle1 = "newTreePushTitle1"
    case deadReminderPushTitle1 = "deadReminderPushTitle1"
    case deadPushTitle1 = "deadPushTitle1"
    
    
    
    var key: String {
        return rawValue
    }
}

extension UserDefaults {
    func save(value: Any, key: UserDefaultKeys) {
        UserDefaults.standard.set(value, forKey: key.key)
    }
    
    func get(key: UserDefaultKeys) -> Any? {
        return UserDefaults.standard.value(forKey: key.key)
    }
    
    func remove(key: UserDefaultKeys) {
        UserDefaults.standard.removeObject(forKey: key.key)
    }
}
