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
        switch self {
        case .seedsCollection: return "SeedCollectionTitle".localized
        case .treeReminders, .taskBreak: return "TreeReminderTitle".localized
        case .newTree: return "NewTreePushTitle".localized
        case .deadReminder: return "DeadTreeTitle".localized
        }
    }
    
    var text: String {
        switch self {
        case .seedsCollection: return "SeedsCollectionText".localized
        case .treeReminders, .taskBreak: return "TreeRemindersText".localized
        case .newTree: return "NewTreePushText".localized
        case .deadReminder: return "DeadTreeText".localized
        }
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
}
