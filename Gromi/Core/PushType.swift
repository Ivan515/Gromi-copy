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
    
    var title: String {
        switch self {
        case .seedsCollection: return "SeedCollectionTitle".localized
        case .treeReminders: return "TreeReminderTitle".localized
        case .newTree: return "NewTreePushTitle".localized
        }
    }
    
    var text: String {
        switch self {
        case .seedsCollection: return "SeedsCollectionText".localized
        case .treeReminders: return "TreeRemindersText".localized
        case .newTree: return "NewTreePushText".localized
        }
    }
    
    var id: String {
        switch self {
        case .seedsCollection: return "SeedsCollectionId"
        case .treeReminders: return "TreeReminderId"
        case .newTree: return "NewTreePushId".localized
        }
    }
}
