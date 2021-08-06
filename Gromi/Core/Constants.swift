//
//  Constants.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit

var IS_Production = true


let SCREEN_SIZE = UIScreen.main.bounds

let REALM_SCHEME_NUMBER = 3

let PUSH_SEEDS_COLLECTION_TIME_LAG = IS_Production ? 1440 : 10
let PUSH_NEW_TREE_TIME_LAG =  IS_Production ? 1380 : 23 // 1380 = 23 hours
let PUSH_TREE_REMINDER_TIMELAG = IS_Production ? 1440: 10
let PUSH_TREE_REMINDER_AFTER_TASK_TIMELAG = IS_Production ? 60: 10
let PUSH_FIRST_SEED_COLLECTION = IS_Production ? 180: 5

let MINUTES_TO_UNLOCK_TASKS = IS_Production ? 1440 : 10 // for 24 hours use 1440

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


// Breath

let BreathBalanceModel = BreathBaseModel(name: "Balance", oneSetRepeats: 4, oneSetDuration: 64, image: R.image.breathBalance()!,
                                         soundFileName: "Balance",
                                         actionsArr: [
                                            .init(duration: 4, name: "Inhale", state: .inhale, xPositionOnDescription: 0),
                                            .init(duration: 4, name: "Hold", state: .hold, xPositionOnDescription: 0.3),
                                            .init(duration: 4, name: "Exhale", state: .exhale, xPositionOnDescription: 0.65),
                                            .init(duration: 4, name: "Hold", state: .hold, xPositionOnDescription: 0.93) ])

let BreathConcentrationModel = BreathBaseModel(name: "Concentration", oneSetRepeats: 6, oneSetDuration: 114, image: R.image.breathConcentration()!,
                                               soundFileName: "Concentration",
                                               actionsArr: [
                                                  .init(duration: 4, name: "Inhale", state: .inhale, xPositionOnDescription: 0),
                                                  .init(duration: 7, name: "Hold", state: .hold, xPositionOnDescription: 0.45),
                                                  .init(duration: 8, name: "Exhale", state: .exhale, xPositionOnDescription: 0.93)])

let BreathAwakingModel = BreathBaseModel(name: "Awaking", oneSetRepeats: 5, oneSetDuration: 40, image: R.image.breathAwakening()!,
                                         soundFileName: "Awaking",
                                               actionsArr: [
                                                .init(duration: 6, name: "Inhale", state: .inhale, xPositionOnDescription: 0.3),
                                                .init(duration: 2, name: "Exhale", state: .exhale, xPositionOnDescription: 0.7)])

let BreathRelaxModel = BreathBaseModel(name: "Relax", oneSetRepeats: 6, oneSetDuration: 84, image: R.image.breathRelax()!,
                                       soundFileName: "Relax",
                                               actionsArr: [
                                                .init(duration: 6, name: "Inhale", state: .inhale, xPositionOnDescription: 0.3),
                                                  .init(duration: 8, name: "Exhale", state: .exhale, xPositionOnDescription: 0.7)])

let BreathActivationModel = BreathBaseModel(name: "Activation", oneSetRepeats: 6, oneSetDuration: 72, image: R.image.breathActivation()!,
                                            soundFileName: "Activation",
                                               actionsArr: [
                                                .init(duration: 8, name: "Inhale", state: .inhale, xPositionOnDescription: 0.3),
                                                  .init(duration: 4, name: "Exhale", state: .exhale, xPositionOnDescription: 0.7)])

let BreathCreationModel = BreathBaseModel(name: "Creation", oneSetRepeats: 4, oneSetDuration: 64, image: R.image.breathCreation()!,
                                          soundFileName: "Creation",
                                           actionsArr: [
                                              .init(duration: 5, name: "Inhale", state: .inhale, xPositionOnDescription: 0),
                                              .init(duration: 3, name: "Hold", state: .hold, xPositionOnDescription: 0.3),
                                              .init(duration: 5, name: "Exhale", state: .exhale, xPositionOnDescription: 0.65),
                                              .init(duration: 3, name: "Hold", state: .hold, xPositionOnDescription: 0.93) ])

func GetBreathModels() -> [BreathBaseModel] {
    return [BreathBalanceModel, BreathConcentrationModel, BreathAwakingModel, BreathRelaxModel, BreathActivationModel, BreathCreationModel]
}


let AllTasksArray: [TaskModel] = [
    .init(id: 1, affiramtionsRepeatCount: 1, breathRepeatCount: 1, seedsRewardCount: 30, treeCost: 0, minimalDaysCount: 1,
          availableAffirmationsPerDay: 1, availableBreathPerDay: 1,
          treeModel:
            .init(name: "Tindoel", mainImgName: R.image.tindoelNotDone.name, completedImgName: R.image.tindoelCompleted.name, stageCount: 3,
                  arrOfURLs: [R.file.tindoel_01Gif()!, R.file.tindoel_idle_01Gif()!,
                              R.file.tindoel_02Gif()!, R.file.tindoel_idle_02Gif()!,
                              R.file.tindoel_03Gif()!, R.file.tindoel_idle_03Gif()!,
                              R.file.tindoel_finGif()!])),
    .init(id: 2, affiramtionsRepeatCount: 10, breathRepeatCount: 5, seedsRewardCount: 50, treeCost: 500, minimalDaysCount: 5,
          availableAffirmationsPerDay: 2, availableBreathPerDay: 1,
          treeModel:
            .init(name: "Willowa", mainImgName: R.image.willowa.name, completedImgName: R.image.willowaCompleted.name, stageCount: 6, arrOfURLs: [
                R.file.willowa_01Gif()!, R.file.willowa_idle_01Gif()!,
                R.file.willowa_02Gif()!, R.file.willowa_idle_02Gif()!,
                R.file.willowa_03Gif()!, R.file.willowa_idle_03Gif()!,
                R.file.willowa_04Gif()!, R.file.willowa_idle_04Gif()!,
                R.file.willowa_05Gif()!, R.file.willowa_idle_05Gif()!,
                R.file.willowa_06Gif()!, R.file.willowa_idle_06Gif()!,
                R.file.willowa_finGif()!
            ])),
    .init(id: 3, affiramtionsRepeatCount: 2, breathRepeatCount: 2, seedsRewardCount: 30, treeCost: 30, minimalDaysCount: 2,
          availableAffirmationsPerDay: 1, availableBreathPerDay: 1,
          treeModel:
            .init(name: "Pushista", mainImgName: R.image.pushista.name, completedImgName: R.image.pushista_Completed.name, stageCount: 4, arrOfURLs: [
                R.file.pushista_01Gif()!, R.file.pushista_idle_01Gif()!,
                R.file.pushista_02Gif()!, R.file.pushista_idle_02Gif()!,
                R.file.pushista_03Gif()!, R.file.pushista_idle_03Gif()!,
                R.file.pushista_04Gif()!, R.file.pushista_idle_04Gif()!,
                R.file.pushista_finGif()!
            ])),
    .init(id: 4, affiramtionsRepeatCount: 4, breathRepeatCount: 2, seedsRewardCount: 50, treeCost: 200, minimalDaysCount: 2,
          availableAffirmationsPerDay: 2, availableBreathPerDay: 1,
          treeModel:
            .init(name: "Willowost", mainImgName: R.image.willowost.name, completedImgName: R.image.willowostCompleted.name, stageCount: 4, arrOfURLs: [
                R.file.willowost_01Gif()!, R.file.willowost_idle_01Gif()!,
                R.file.willowost_02Gif()!, R.file.willowost_idle_02Gif()!,
                R.file.willowost_03Gif()!, R.file.willowost_idle_03Gif()!,
                R.file.willowost_04Gif()!, R.file.willowost_idle_04Gif()!,
                R.file.willowost_finGif()!
            ])),
    .init(id: 5, affiramtionsRepeatCount: 5, breathRepeatCount: 5, seedsRewardCount: 30, treeCost: 100, minimalDaysCount: 5,
          availableAffirmationsPerDay: 1, availableBreathPerDay: 1,
          treeModel:
            .init(name: "Pushildo", mainImgName: R.image.pushildo.name, completedImgName: R.image.pushildo_completed.name, stageCount: 6, arrOfURLs: [
                R.file.pushildo_01Gif()!, R.file.pushildo_idle_01Gif()!,
                R.file.pushildo_02Gif()!, R.file.pushildo_idle_02Gif()!,
                R.file.pushildo_03Gif()!, R.file.pushildo_idle_03Gif()!,
                R.file.pushildo_04Gif()!, R.file.pushildo_idle_04Gif()!,
                R.file.pushildo_05Gif()!, R.file.pushildo_idle_05Gif()!,
                R.file.pushildo_06Gif()!, R.file.pushildo_idle_06Gif()!,
                R.file.pushildo_finGif()!
            ])),
    .init(id: 6, affiramtionsRepeatCount: 4, breathRepeatCount: 4, seedsRewardCount: 100, treeCost: 1000, minimalDaysCount: 2,
          availableAffirmationsPerDay: 2, availableBreathPerDay: 2,
          treeModel:
            .init(name: "Scalindo", mainImgName: R.image.scalindo.name, completedImgName: R.image.scalindo_completed.name, stageCount: 4, arrOfURLs: [
                R.file.scalindo_01Gif()!, R.file.scalindo_idle_01Gif()!,
                R.file.scalindo_02Gif()!, R.file.scalindo_idle_02Gif()!,
                R.file.scalindo_03Gif()!, R.file.scalindo_idle_03Gif()!,
                R.file.scalindo_04Gif()!, R.file.scalindo_idle_04Gif()!,
                R.file.scalindo_finGif()!
            ])),
    .init(id: 7, affiramtionsRepeatCount: 10, breathRepeatCount: 10, seedsRewardCount: 100, treeCost: 3000, minimalDaysCount: 5,
          availableAffirmationsPerDay: 2, availableBreathPerDay: 2,
          treeModel:
            .init(name: "Skalinara", mainImgName: R.image.skalinara.name, completedImgName: R.image.skalinara_completed.name, stageCount: 6, arrOfURLs: [
                R.file.skalinara_01Gif()!, R.file.skalinara_idle_01Gif()!,
                R.file.skalinara_02Gif()!, R.file.skalinara_idle_02Gif()!,
                R.file.skalinara_03Gif()!, R.file.skalinara_idle_03Gif()!,
                R.file.skalinara_04Gif()!, R.file.skalinara_idle_04Gif()!,
                R.file.skalinara_05Gif()!, R.file.skalinara_idle_05Gif()!,
                R.file.skalinara_06Gif()!, R.file.skalinara_idle_06Gif()!,
                R.file.skalinara_finGif()!
            ]))
]




