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
    
    var title: String {
        switch self {
        case .seedsCollection: return "SeedCollectionTitle".localized
        case .treeReminders: return "TreeReminderTitle".localized
        }
    }
    
    var text: String {
        switch self {
        case .seedsCollection: return "SeedsCollectionText".localized
        case .treeReminders: return "TreeRemindersText".localized
        }
    }
    
    var id: String {
        switch self {
        case .seedsCollection: return "SeedsCollectionId"
        case .treeReminders: return "TreeReminderId"
        }
    }
}
