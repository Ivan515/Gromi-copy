//
//  AffirmationModel.swift
//  Gromi
//
//  Created by Ivan Apet on 15.02.21.
//

import UIKit

struct AffirmationModel {
    var title: AffiramtionsNames
    var image: UIImage
    var fileName: AffiramtionsFileName
    
    func makeFilePath() -> String {
        if let voiceId = UserDefaults.standard.get(key: .selectedVoiceId) as? String {
            let code = voiceId.letters
            return fileName.name.localized(code: code, arguments: [voiceId])
        }
        
        return ""
    }
    
//    fileprivate func makeFileName(_ afName: AffiramtionsNames) -> String {
//        if let voiceId = UserDefaults.standard.get(key: .selectedVoiceId) as? String {
//            let code = voiceId.letters
//            let afHardLocalizationName = afName.name.hardLocalize(code: code)
//            return "af_\(voiceId)_\(afHardLocalizationName)"
//        }
//        
//        guard let appLang = UserDefaults.standard.get(key: .appLanguage) as? String else {return ""}
//        let voiceId = "\(appLang)1"
//        return "af_\(appLang)1_\(voiceId)"
//    }

}


enum Readers: String {
    case Nikosho = "ru1"
    case Sati = "ru2"
    case RusiaShuma = "en3"
    case Glattamama = "en1"
    case Zenprollc = "en2"
    
    var id: String {
        return rawValue
    }
}


enum AffiramtionsNames: String {
    case afSelf = "AfSelf"
    case afSuccess = "AfSuccess"
    case afRelieve = "AfRelieve"
    case afConfidence = "AfConfidence"
    case afFriends = "AfFamily"
    case afMoney = "AfMoney"
    case afPotential = "AfPotential"
    case afCareer = "AfCareer"
    case afMindfulness = "AfMindfulness"
    case afLove = "AfLove"
    case afRelation = "AfRelation"
    case afIHave = "AfIHave"
    case afCreator = "AfCreator"
    case afHealth = "AfHealth"
    case afDaily = "AfDaily"
    case afHappiness = "AfHappiness"
    case afFood = "AfFood"
    case afCommon = "AfCommon"
    
    case mReduceAnexity = "mReduceAnexity"
    case mFeelHappy = "mFeelHappy"
    case mBuildSelf = "mBuildSelf"
    case mBoostMotivation = "mBoostMotivation"
    case mAttractMoney = "mAttractMoney"
    case mRelationships = "mRelationships"
   
    var name: String {
        return rawValue
    }
}


enum AffiramtionsFileName: String {
    case forSelf = "forSelf"
    case success = "fSuccess"
    case relieve = "fRelieve"
    case confidence = "fConfidence"
    case family = "fFamily"
    case money = "fMoney"
    case potential = "fPotential"
    case career = "fCareer"
    case mindfulness = "fMindfulness"
    case love = "fLove"
    case relation = "fRelation"
    case iHave = "fIHave"
    case creator = "fCreator"
    case health = "fHealth"
    case daily = "fDaily"
    case happiness = "fHappiness"
    case food = "fFood"
    case common = "fCommon"
   
    var name: String {
        return rawValue
    }
}
