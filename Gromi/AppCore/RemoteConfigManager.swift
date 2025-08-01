//
//  RemoteConfig.swift
//  Gromi
//
//  Created by Ivan Apet on 3.12.21.
//

import Firebase

enum RemoteConfigKeys: String {
    case testBoolValue
    case everyActionSeedReward
    case rectangleMainButtons
    case hardVersion
    case trackerEnabled
    case newOnboarding
    case freeUser
    
    var value: String {
        return self.rawValue
    }
}

class RemoteConfigManager {

    private let remoteConfig = RemoteConfig.remoteConfig()
    static var shared: RemoteConfigManager = {
        let instance = RemoteConfigManager()
        return instance
    }()
    private init() {}
}

extension RemoteConfigManager: NSCopying {
    func copy(with zone: NSZone? = nil) -> Any {
        return self
    }
}

extension RemoteConfigManager {
    func getBoolValue(_ key: RemoteConfigKeys) -> Bool {
        return remoteConfig[key.value].boolValue
    }
    
    func isNeedToHardUpdate() -> Bool {
        if let json = remoteConfig[RemoteConfigKeys.hardVersion.value].jsonValue as? NSDictionary,
           let number = json["number"] as? Int {
            let currentVersion = GET_VERSION()
            if Int(currentVersion.digits) ?? 0 < number {
                return true
            }
        }
        return false
    }
    
    func getLastVersionString() -> String {
        if let json = remoteConfig[RemoteConfigKeys.hardVersion.value].jsonValue as? NSDictionary {
            return json["string"] as? String ?? ""
        }
        return ""
    }
}


