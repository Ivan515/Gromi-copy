//
//  PushType.swift
//  Gromi
//
//  Created by Ivan Apet on 19.07.21.
//

import Foundation

enum PushType {
    case seedsCollection
    case seedsCollectionSecond
    case treeReminders
    case newTree
    case taskBreak
    case deadReminder // скоро засохнет
    case deadPush // уже засохло
    case trialRemider
    
    var id: String {
        switch self {
        case .seedsCollection: return "SeedsCollectionId"
        case .seedsCollectionSecond: return "SeedsCollectionSecondID"
        case .treeReminders: return "TreeReminderId"
        case .newTree: return "NewTreePushId"
        case .taskBreak: return "TaskBreak"
        case .deadReminder: return "DeadReminder"
        case .deadPush: return "DeadPush"
        case .trialRemider: return "TrialRemider"
        }
    }
    
    func makeLocalizedText(model: TaskModel) -> (title: String, text: String) {
        let notLocText = makeText()
        var result = ("", "")
        if notLocText.text == "SeedsCollectionText2" {
            result = (notLocText.title.localized,
                      notLocText.text.localized(arguments: ["\(model.treeModel?.name.localized ?? "")",
                                                            "\(model.seedsRewardCount)"]))
        } else if notLocText.text == "TreeRemindersText1" {
            result = (notLocText.title.localized,
                      notLocText.text.localized(arguments: ["\(model.treeModel?.name.localized ?? "")"]))
        } else if notLocText.title == "TreeReminderTitle4" {
            result = (notLocText.title.localized(arguments: ["\(model.treeModel?.name.localized ?? "")"]),
                      notLocText.text.localized)
        } else if notLocText.title == "NewTreePushTitle2" {
            result = (notLocText.title.localized(arguments: ["\(model.treeModel?.name.localized ?? "")"]),
                      notLocText.text.localized)
        } else if notLocText.text == "NewTreePushText3" {
            result = (notLocText.title.localized,
                      notLocText.text.localized(arguments: ["\(model.treeModel?.name.localized ?? "")"]))
        } else if notLocText.text == "DeadTreePushText5" {
            result = (notLocText.title.localized,
                      notLocText.text.localized(arguments: ["\(model.treeModel?.name.localized ?? "")"]))
        } else {
            result = (notLocText.title.localized, notLocText.text.localized)
        }
        
        return result
    }
    
    func makeText() -> (title: String, text: String) {
        switch self {
        case .seedsCollection, .seedsCollectionSecond:
            let arr = [["SeedCollectionTitle1", "SeedsCollectionText1"],
                       ["SeedCollectionTitle2", "SeedsCollectionText2"],
                       ["SeedCollectionTitle3", "SeedsCollectionText3"],
                       ["SeedCollectionTitle4", "SeedsCollectionText4"],
                       ["SeedCollectionTitle5", "SeedsCollectionText5"]]
            var rand = arr.randomElement()!
            while checkIsRepeat(type: .seedsCollection, value: rand.first!) {
                rand = arr.randomElement()!
            }
            return (rand.first!, rand.last!)
        case .treeReminders:
            let arr = [["TreeReminderTitle1", "TreeRemindersText1"],
                       ["TreeReminderTitle2", "TreeRemindersText2"],
                       ["TreeReminderTitle3", "TreeRemindersText3"],
                       ["TreeReminderTitle4", "TreeRemindersText4"],
                       ["TreeReminderTitle5", "TreeRemindersText5"],
                       ["TreeReminderTitle6", "TreeRemindersText6"]]
            var rand = arr.randomElement()!
            while checkIsRepeat(type: .treeReminders, value: rand.first!) {
                rand = arr.randomElement()!
            }
            return (rand.first!, rand.last!)
        case .newTree:
            let arr = [["NewTreePushTitle1", "NewTreePushText1"],
                       ["NewTreePushTitle2", "NewTreePushText2"],
                       ["NewTreePushTitle3", "NewTreePushText3"],
                       ["NewTreePushTitle4", "NewTreePushText4"]]
            var rand = arr.randomElement()!
            while checkIsRepeat(type: .treeReminders, value: rand.first!) {
                rand = arr.randomElement()!
            }
            return (rand.first!, rand.last!)
        case .taskBreak:
            break
        case .deadReminder:
            let arr = [["DeadTreePushTitle1", "DeadTreePushText1"],
                       ["DeadTreePushTitle2", "DeadTreePushText2"],
                       ["DeadTreePushTitle3", "DeadTreePushText3"],
                       ["DeadTreePushTitle4", "DeadTreePushText4"],
                       ["DeadTreePushTitle5", "DeadTreePushText5"]]
            var rand = arr.randomElement()!
            while checkIsRepeat(type: .treeReminders, value: rand.first!) {
                rand = arr.randomElement()!
            }
            return (rand.first!, rand.last!)
        case .deadPush:
            let arr = [["DeadPushTitle1", "DeadPushText1"],
                       ["DeadPushTitle2", "DeadPushText2"]]
            var rand = arr.randomElement()!
            while checkIsRepeat(type: .treeReminders, value: rand.first!) {
                rand = arr.randomElement()!
            }
            return (rand.first!, rand.last!)
        default: return ("", "")
        }
        
        return ("", "")
    }
    
    private func checkIsRepeat(type: PushType, value: String) -> Bool {
        switch type {
        case .seedsCollection:
            if let currentValue1 = UserDefaults.standard.get(key: .seedCollectionPushTitle1) as? String {
                if currentValue1 == value {return true}
            }
            if let currentValue2 = UserDefaults.standard.get(key: .seedCollectionPushTitle2) as? String {
                if currentValue2 == value {return true}
            }
            UserDefaults.standard.save(value: value, key: .seedCollectionPushTitle1)
            return false
        case .seedsCollectionSecond:
            if let currentValue1 = UserDefaults.standard.get(key: .seedCollectionPushTitle1) as? String {
                if currentValue1 == value {return true}
            }
            if let currentValue2 = UserDefaults.standard.get(key: .seedCollectionPushTitle2) as? String {
                if currentValue2 == value {return true}
            }
            UserDefaults.standard.save(value: value, key: .seedCollectionPushTitle2)
            return false
        case .treeReminders:
            if let currentValue1 = UserDefaults.standard.get(key: .treeReminderPushTitle1) as? String {
                if currentValue1 == value {return true}
            }
//            if let currentValue2 = UserDefaults.standard.get(key: .seedCollectionPushTitle2) as? String {
//                if currentValue2 == value {return true}
//            }
            UserDefaults.standard.save(value: value, key: .treeReminderPushTitle1)
            return false
        case .newTree:
            if let currentValue1 = UserDefaults.standard.get(key: .newTreePushTitle1) as? String {
                if currentValue1 == value {return true}
            }
            UserDefaults.standard.save(value: value, key: .newTreePushTitle1)
            return false
        case .taskBreak:
            break
        case .deadReminder:
            if let currentValue1 = UserDefaults.standard.get(key: .deadReminderPushTitle1) as? String {
                if currentValue1 == value {return true}
            }
            UserDefaults.standard.save(value: value, key: .deadReminderPushTitle1)
            return false
        case .deadPush:
            if let currentValue1 = UserDefaults.standard.get(key: .deadPushTitle1) as? String {
                if currentValue1 == value {return true}
            }
            UserDefaults.standard.save(value: value, key: .deadPushTitle1)
            return false
        default: return false
        }
        return true
    }
}
