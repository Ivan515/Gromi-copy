//
//  PushType.swift
//  Gromi
//
//  Created by Ivan Apet on 19.07.21.
//

import Foundation

enum PushType {
    case seedsCollection
    case treeReminders
    case newTree
    case taskBreak
    case deadReminder
    
    var title: String {
//        switch self {
//        case .seedsCollection: return "SeedCollectionTitle".localized
//        case .treeReminders, .taskBreak: return "TreeReminderTitle".localized
//        case .newTree: return "NewTreePushTitle".localized
//        case .deadReminder: return "DeadTreeTitle".localized
//        }
        let newtitle = makeText().title
        return newtitle.localized
    }
    
    var text: String {
//        switch self {
//        case .seedsCollection: return "SeedsCollectionText".localized
//        case .treeReminders, .taskBreak: return "TreeRemindersText".localized
//        case .newTree: return "NewTreePushText".localized
//        case .deadReminder: return "DeadTreeText".localized
//        }
        let newText = makeText().text
        if self == .seedsCollection {
            if newText == "SeedCollectionText2" {
                return newText.localized(arguments: ["",""])
            }
        }
        return newText.localized
    }
    
    var id: String {
        switch self {
        case .seedsCollection: return "SeedsCollectionId"
        case .treeReminders: return "TreeReminderId"
        case .newTree: return "NewTreePushId"
        case .taskBreak: return "TaskBreak"
        case .deadReminder: return "DeadReminder"
        }
    }
    
    func makeLocalizedText(model: TaskModel) -> (title: String, text: String) {
        let notLocText = makeText()
        var result = ("", "")
        if notLocText.text == "SeedCollectionText2" {
            result = (notLocText.title.localized,
                      notLocText.text.localized(arguments: ["\(model.treeModel?.name.localized ?? "")",
                                                            "\(model.seedsRewardCount)"]))
        } else if notLocText.text == "TreeRemindersText1" {
            result = (notLocText.title.localized,
                      notLocText.text.localized(arguments: ["\(model.treeModel?.name.localized ?? "")"]))
        } else if notLocText.text == "TreeReminderTitle4" {
            result = (notLocText.title.localized(arguments: ["\(model.treeModel?.name.localized ?? "")"]),
                      notLocText.text.localized)
        } else if notLocText.text == "" {
            
        } else if notLocText.text == "" {
            
        } else {
            result = (notLocText.title.localized, notLocText.text.localized)
        }
        
        return result
    }
    
    func makeText() -> (title: String, text: String) {
        switch self {
        case .seedsCollection:
            let arr = [["SeedCollectionTitle1", "SeedCollectionText1"],
                       ["SeedCollectionTitle2", "SeedCollectionText2"],
                       ["SeedCollectionTitle3", "SeedCollectionText3"],
                       ["SeedCollectionTitle4", "SeedCollectionText4"],
                       ["SeedCollectionTitle5", "SeedCollectionText5"]]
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
            break
        case .taskBreak:
            break
        case .deadReminder:
            break
        }
        return ("", "")
    }
    
    var newTitles: String {
        switch self {
        case .seedsCollection:
            let arr = ["SeedCollectionTitle1", "SeedCollectionTitle2", "SeedCollectionTitle3", "SeedCollectionTitle4", "SeedCollectionTitle5"]
            var rand = arr.randomElement()!
            while checkIsRepeat(type: .seedsCollection, value: rand) {
                rand = arr.randomElement()!
            }
            return rand
        case .treeReminders:
            break
        case .newTree:
            break
        case .taskBreak:
            break
        case .deadReminder:
            break
        }
        return ""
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
            return false
        case .treeReminders:
            if let currentValue1 = UserDefaults.standard.get(key: .treeReminderPushTitle1) as? String {
                if currentValue1 == value {return true}
            }
//            if let currentValue2 = UserDefaults.standard.get(key: .seedCollectionPushTitle2) as? String {
//                if currentValue2 == value {return true}
//            }
            return false
        case .newTree:
            break
        case .taskBreak:
            break
        case .deadReminder:
            break
        }
        return true
    }
}
