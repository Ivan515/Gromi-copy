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
}


