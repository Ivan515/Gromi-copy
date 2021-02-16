//
//  UserDefaults+Extension.swift
//  Gromi
//
//  Created by Ivan Apet on 15.02.21.
//

import Foundation

enum UserDefaultKeys: String {
    case appLanguage = "appLanguage"
    case selectedVoiceId = "selectedVoiceId"
    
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
}
