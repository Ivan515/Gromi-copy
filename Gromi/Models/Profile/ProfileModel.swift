//
//  ProfileModel.swift
//  Gromi
//
//  Created by Ivan Apet on 5.01.22.
//

import RealmSwift

class ProfileModel: Object, Codable {
   
    @objc dynamic var email = ""
    @objc dynamic var seedCount = 0
    @objc dynamic var pushToken = ""
    @objc dynamic var isPushEnabled = false
    @objc dynamic var isTreeReminder = false
    @objc dynamic var isSeedCollection = false
    @objc dynamic var primaryLanguageCode = ""
    //Statistic
    @objc dynamic var grownTrees = 0
    @objc dynamic var deadTrees = 0
    @objc dynamic var affirmationsDuration = 0
    @objc dynamic var affirmationSessions = 0
    @objc dynamic var breathDuration = 0
    @objc dynamic var breathSessions = 0
    
    override init() {
        super.init()
    }
    
    enum CodingKeys: String, CodingKey {
        case email
        case seedCount
        case pushToken
        case isPushEnabled
        case isTreeReminder
        case isSeedCollection
        case primaryLanguageCode
        case grownTrees
        case deadTrees
        case affirmationsDuration
        case affirmationSessions
        case breathDuration
        case breathSessions
    }
    
    required convenience init(from decoder: Decoder) throws {
        self.init()
        let values = try decoder.container(keyedBy: CodingKeys.self)
        
        
        email = try values.decodeIfPresent(String.self, forKey: .email) ?? ""
        seedCount = try values.decodeIfPresent(Int.self, forKey: .seedCount) ?? 0
        pushToken = try values.decodeIfPresent(String.self, forKey: .pushToken) ?? ""
        isPushEnabled = try values.decodeIfPresent(Bool.self, forKey: .isPushEnabled) ?? false
        isTreeReminder = try values.decodeIfPresent(Bool.self, forKey: .isTreeReminder) ?? false
        isSeedCollection = try values.decodeIfPresent(Bool.self, forKey: .isSeedCollection) ?? false
        primaryLanguageCode = try values.decodeIfPresent(String.self, forKey: .primaryLanguageCode) ?? ""
        grownTrees = try values.decodeIfPresent(Int.self, forKey: .grownTrees) ?? 0
        deadTrees = try values.decodeIfPresent(Int.self, forKey: .deadTrees) ?? 0
        affirmationsDuration = try values.decodeIfPresent(Int.self, forKey: .affirmationsDuration) ?? 0
        affirmationSessions = try values.decodeIfPresent(Int.self, forKey: .affirmationSessions) ?? 0
        breathDuration = try values.decodeIfPresent(Int.self, forKey: .breathDuration) ?? 0
        breathSessions = try values.decodeIfPresent(Int.self, forKey: .breathSessions) ?? 0
        
    }
    
    func encode(to encoder: Encoder) throws {
//        var container = encoder.container(keyedBy: CodingKeys.self)
        
//        try container.encode(name, forKey: .name)
//        try container.encode(fullName, forKey: .fullName)
//        try container.encode(phoneNumber, forKey: .phoneNumber)
    }
}



