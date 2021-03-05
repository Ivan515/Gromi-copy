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

fileprivate func makeFileName(_ afName: AffiramtionsNames) -> String {
    if let voiceId = UserDefaults.standard.get(key: .selectedVoiceId) as? String {
        let code = voiceId.letters
        let afHardLocalizationName = afName.name.hardLocalize(code: code)
        return "af_\(voiceId)_\(afHardLocalizationName)"
    }
    
    guard let appLang = UserDefaults.standard.get(key: .appLanguage) as? String else {return ""}
    let voiceId = "\(appLang)1"
    return "af_\(appLang)1_\(voiceId)"
}
