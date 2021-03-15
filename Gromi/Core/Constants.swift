//
//  Constants.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit

let SCREEN_SIZE = UIScreen.main.bounds

func BUILD_INFO() -> String {
    let dictionary = Bundle.main.infoDictionary!
    let version = dictionary["CFBundleShortVersionString"] as! String
    let build = dictionary["CFBundleVersion"] as! String
    return "v.\(version) (\(build))"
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
