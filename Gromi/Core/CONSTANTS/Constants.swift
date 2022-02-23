//
//  Constants.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit

var IS_Production = true


let SCREEN_SIZE = UIScreen.main.bounds

let REALM_SCHEME_NUMBER = 6

let PUSH_SEEDS_COLLECTION_TIME_LAG = IS_Production ? 1440 : 9//10
let PUSH_NEW_TREE_TIME_LAG =  IS_Production ? 1380 : 10//10 // 1380 = 23 hours
let PUSH_TREE_REMINDER_TIMELAG = IS_Production ? 1440: 10//10
let PUSH_TREE_REMINDER_AFTER_TASK_TIMELAG = IS_Production ? 1380 : 10//10
//let PUSH_FIRST_SEED_COLLECTION = IS_Production ? 180: 2//10

let MINUTES_TO_UNLOCK_TASKS = IS_Production ? 1440 : 10 // for 24 hours use 1440
let TASK_BREAK_MINUTES = IS_Production ? 60 : 1

let TIME_TO_DEAD_AFTER_TASK = IS_Production ? 2880 : 10 // 24 h
let TIME_TO_DEAD_AFTER_DAYLI_TASK = IS_Production ? 4320 : 20 // 48 hour
var TIME_TO_TREE_DEAD = UserDefaults.standard.get(key: .minutesToDeaadTree) as? Int ?? 0

let PALM_OFFER_TIME = 4320 //mins (3 day)

func BUILD_INFO() -> String {
    let dictionary = Bundle.main.infoDictionary!
    let version = dictionary["CFBundleShortVersionString"] as! String
    let build = dictionary["CFBundleVersion"] as! String
    return "v.\(version) (\(build))"
}

func GET_VERSION() -> String {
    let dictionary = Bundle.main.infoDictionary!
    let version = dictionary["CFBundleShortVersionString"] as! String
    
    return "\(version)"
}


let Affirmations_Array: [AffirmationModel] = [
    .init(title: .afSelf, image: R.image.`self`()!, fileName: .forSelf),
    .init(title: .afSuccess, image: R.image.success()!, fileName: .success),
    .init(title: .afRelieve, image: R.image.releive()!, fileName: .relieve),
    .init(title: .afConfidence, image: R.image.confidence()!, fileName: .confidence),
    .init(title: .afFriends, image: R.image.family()!, fileName: .family),
    .init(title: .afMoney, image: R.image.money()!, fileName: .money),
    .init(title: .afPotential, image: R.image.potential()!, fileName: .potential),
    .init(title: .afCareer, image: R.image.career()!, fileName: .career),
    .init(title: .afMindfulness, image: R.image.mindfulness()!, fileName: .mindfulness),
    .init(title: .afLove, image: R.image.love()!, fileName: .love),
    .init(title: .afRelation, image: R.image.relationships()!, fileName: .relation),
    .init(title: .afIHave, image: R.image.iHaveItAll()!, fileName: .iHave),
    .init(title: .afCreator, image: R.image.creatorOfLife()!, fileName: .creator),
    .init(title: .afHealth, image: R.image.health()!, fileName: .health),
    .init(title: .afDaily, image: R.image.daily()!, fileName: .daily),
    .init(title: .afHappiness, image: R.image.happienes()!, fileName: .happiness),
    .init(title: .afFood, image: R.image.food()!, fileName: .food),
    .init(title: .afCommon, image: R.image.common()!, fileName: .common),
]

let RU_Readers: [ReaderModel] = [
    .init(id: .Nikosho, name: "Nikosho", photo: R.image.nikosho()!),
    .init(id: .Sati, name: "Sati Ethnica", photo: R.image.sati()!)
]

let EN_Readers: [ReaderModel] = [
    .init(id: .Zenprollc, name: "Zenprollc", photo: R.image.zenproic()!),
    .init(id: .Glattamama, name: "Glattamama", photo: R.image.glattamama()!),
    .init(id: .RusiaShuma, name: "Rusia Shuma", photo: R.image.rusiaShuma()!)
]

//let ReadersArr: [ReaderModel] = (UserDefaults.standard.get(key: .selectedVoiceId) as! String).contains("en") ? EN_Readers: RU_Readers
func GetReaders(id: String) -> [ReaderModel] {
    if id.contains("ru") {return RU_Readers}
    return EN_Readers
}

let privacyEnURL = "https://hypnopedia.site/assets/gromi/privacy_policy_en.pdf"
let privacyRuURL = "https://hypnopedia.site/assets/gromi/privacy_policy_ru.pdf"
let termsEnURL = "https://hypnopedia.site/assets/gromi/terms_and_conditions_en.pdf"
let termsRuURL = "https://hypnopedia.site/assets/gromi/terms_and_conditions_ru.pdf"

enum URL_TYPE {
    case privacy
    case terms
}

func GET_DOCS_URL(type: URL_TYPE, lang: String) -> URL {
    switch type {
    case .privacy:
        if lang == "ru" {
            return URL(string: privacyRuURL)!
        }
        return URL(string: privacyEnURL)!
    case .terms:
        if lang == "ru" {
            return URL(string: termsRuURL)!
        }
        return URL(string: termsEnURL)!
    }
}




