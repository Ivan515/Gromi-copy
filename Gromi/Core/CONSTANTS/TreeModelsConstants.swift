//
//  TreeModelsConstants.swift
//  Gromi
//
//  Created by Ivan Apet on 9.08.21.
//

import Foundation

//let AllTasksArray: [TaskModel] = [
//    .init(id: 1, affiramtionsRepeatCount: 1, breathRepeatCount: 1, seedsRewardCount: 30, treeCost: 0, minimalDaysCount: 1,
//          availableAffirmationsPerDay: 1, availableBreathPerDay: 1,
//          treeModel:
//            .init(name: "Tindoel", mainImgName: R.image.tindoelNotDone.name, completedImgName: R.image.tindoelCompleted.name, stageCount: 3,
//                  growDurationsArr: [1.24, 1.24, 1.5, 1.8],
//                  arrOfURLs: [R.file.tindoel_01Gif()!, R.file.tindoel_idle_01Gif()!,
//                              R.file.tindoel_02Gif()!, R.file.tindoel_idle_02Gif()!,
//                              R.file.tindoel_03Gif()!, R.file.tindoel_idle_03Gif()!,
//                              R.file.tindoel_finGif()!]),
//          stepForChangeImg: [0,1,2]),
//
//    .init(id: 2, affiramtionsRepeatCount: 5, breathRepeatCount: 5, seedsRewardCount: 30, treeCost: 30, minimalDaysCount: 3,
//          availableAffirmationsPerDay: 3, availableBreathPerDay: 3,
//          treeModel:
//            .init(name: "Pushista", mainImgName: R.image.pushista.name, completedImgName: R.image.pushista_Completed.name, stageCount: 4,
//                  growDurationsArr: [1.0, 1.2, 1.2, 1.4, 2.4],
//                  arrOfURLs: [
//                R.file.pushista_01Gif()!, R.file.pushista_idle_01Gif()!,
//                R.file.pushista_02Gif()!, R.file.pushista_idle_02Gif()!,
//                R.file.pushista_03Gif()!, R.file.pushista_idle_03Gif()!,
//                R.file.pushista_04Gif()!, R.file.pushista_idle_04Gif()!,
//                R.file.pushista_finGif()!
//                  ]),
//          stepForChangeImg: [0,3,6,10]),
//
//    .init(id: 3, affiramtionsRepeatCount: 15, breathRepeatCount: 15, seedsRewardCount: 50, treeCost: 50, minimalDaysCount: 5,
//          availableAffirmationsPerDay: 3, availableBreathPerDay: 3,
//          treeModel:
//            .init(name: "Pushildo", mainImgName: R.image.pushildo.name, completedImgName: R.image.pushildo_completed.name, stageCount: 6,
//                  growDurationsArr: [1.0, 1.0, 1.0, 1.3, 1.3, 1.3, 2.5],
//                  arrOfURLs: [
//                R.file.pushildo_01Gif()!, R.file.pushildo_idle_01Gif()!,
//                R.file.pushildo_02Gif()!, R.file.pushildo_idle_02Gif()!,
//                R.file.pushildo_03Gif()!, R.file.pushildo_idle_03Gif()!,
//                R.file.pushildo_04Gif()!, R.file.pushildo_idle_04Gif()!,
//                R.file.pushildo_05Gif()!, R.file.pushildo_idle_05Gif()!,
//                R.file.pushildo_06Gif()!, R.file.pushildo_idle_06Gif()!,
//                R.file.pushildo_finGif()!
//                  ]),
//            stepForChangeImg: [0,6,12,18,24,30]),
//
//    .init(id: 4, affiramtionsRepeatCount: 50, breathRepeatCount: 50, seedsRewardCount: 50, treeCost: 2000, minimalDaysCount: 2,
//          availableAffirmationsPerDay: 3, availableBreathPerDay: 3,
//          treeModel:
//            .init(name: "Willowost", mainImgName: R.image.willowost.name, completedImgName: R.image.willowostCompleted.name, stageCount: 4,
//                  growDurationsArr: [1.3, 1.3, 1.3, 1.3, 2.5],
//                  arrOfURLs: [
//                R.file.willowost_01Gif()!, R.file.willowost_idle_01Gif()!,
//                R.file.willowost_02Gif()!, R.file.willowost_idle_02Gif()!,
//                R.file.willowost_03Gif()!, R.file.willowost_idle_03Gif()!,
//                R.file.willowost_04Gif()!, R.file.willowost_idle_04Gif()!,
//                R.file.willowost_finGif()!
//            ]),
//          stepForChangeImg: [0,33,66,100]),
//
//    .init(id: 6, affiramtionsRepeatCount: 12, breathRepeatCount: 12, seedsRewardCount: 70, treeCost: 250, minimalDaysCount: 3,
//          availableAffirmationsPerDay: 4, availableBreathPerDay: 4,
//          treeModel:
//            .init(name: "Scalindo", mainImgName: R.image.scalindo.name, completedImgName: R.image.scalindo_completed.name, stageCount: 4,
//                  growDurationsArr: [1.1, 1.3, 1.3, 1.3, 3.6],
//                  arrOfURLs: [
//                R.file.scalindo_01Gif()!, R.file.scalindo_idle_01Gif()!,
//                R.file.scalindo_02Gif()!, R.file.scalindo_idle_02Gif()!,
//                R.file.scalindo_03Gif()!, R.file.scalindo_idle_03Gif()!,
//                R.file.scalindo_04Gif()!, R.file.scalindo_idle_04Gif()!,
//                R.file.scalindo_finGif()!
//                  ]),
//          stepForChangeImg: [0,8,16,24]),
//
//    .init(id: 7, affiramtionsRepeatCount: 20, breathRepeatCount: 20, seedsRewardCount: 90, treeCost: 400, minimalDaysCount: 5,
//          availableAffirmationsPerDay: 2, availableBreathPerDay: 2,
//          treeModel:
//            .init(name: "Skalinara", mainImgName: R.image.skalinara.name, completedImgName: R.image.skalinara_completed.name, stageCount: 6,
//                  growDurationsArr: [1.3, 1.3, 1.3, 1.3, 1.3, 1.3, 3.5],
//                  arrOfURLs: [
//                R.file.skalinara_01Gif()!, R.file.skalinara_idle_01Gif()!,
//                R.file.skalinara_02Gif()!, R.file.skalinara_idle_02Gif()!,
//                R.file.skalinara_03Gif()!, R.file.skalinara_idle_03Gif()!,
//                R.file.skalinara_04Gif()!, R.file.skalinara_idle_04Gif()!,
//                R.file.skalinara_05Gif()!, R.file.skalinara_idle_05Gif()!,
//                R.file.skalinara_06Gif()!, R.file.skalinara_idle_06Gif()!,
//                R.file.skalinara_finGif()!
//            ]),
//          stepForChangeImg: [0,8,16,24,32,40]),
//
//    .init(id: 5, affiramtionsRepeatCount: 30, breathRepeatCount: 30, seedsRewardCount: 100, treeCost: 1000, minimalDaysCount: 5,
//          availableAffirmationsPerDay: 2, availableBreathPerDay: 1,
//          treeModel:
//                .init(name: "Willowa", mainImgName: R.image.willowa.name, completedImgName: R.image.willowaCompleted.name, stageCount: 6,
//                      growDurationsArr: [1.2, 0.8, 0.8, 1.0 , 1.3, 1.3, 2.5],
//                      arrOfURLs: [
//                        R.file.willowa_01Gif()!, R.file.willowa_idle_01Gif()!,
//                        R.file.willowa_02Gif()!, R.file.willowa_idle_02Gif()!,
//                        R.file.willowa_03Gif()!, R.file.willowa_idle_03Gif()!,
//                        R.file.willowa_04Gif()!, R.file.willowa_idle_04Gif()!,
//                        R.file.willowa_05Gif()!, R.file.willowa_idle_05Gif()!,
//                        R.file.willowa_06Gif()!, R.file.willowa_idle_06Gif()!,
//                        R.file.willowa_finGif()!
//                      ]),
//          stepForChangeImg: [0,12,24,36,48,60]),
//
//
//        .init(id: 1000, affiramtionsRepeatCount: 10, breathRepeatCount: 10, seedsRewardCount: 50, treeCost: 0, minimalDaysCount: 5,
//              availableAffirmationsPerDay: 2, availableBreathPerDay: 1,
//              treeModel:
//                    .init(name: "Palmara", mainImgName: R.image.palmiraIc.name, completedImgName: R.image.palmara.name, stageCount: 6,
//                          growDurationsArr: [2.0, 2.0, 1.8, 1.88 , 2.0, 2.6, 3.16],
//                          arrOfURLs: [
//                            R.file.palm_01Gif()!, R.file.palm_01_idle_01Gif()!,
//                            R.file.palm_02Gif()!, R.file.palm_01_idle_02Gif()!,
//                            R.file.palm_03Gif()!, R.file.palm_01_idle_03Gif()!,
//                            R.file.palm_04Gif()!, R.file.palm_01_idle_04Gif()!,
//                            R.file.palm_05Gif()!, R.file.palm_01_idle_05Gif()!,
//                            R.file.palm_06Gif()!, R.file.palm_01_idle_06Gif()!,
//                            R.file.palm_01_finGif()!
//                          ]),
//              stepForChangeImg: [0,4,8,12,16,20]),
//]

let AllTasksArray: [TaskModel] = load("Tasks.json")




func load<T: Decodable>(_ fileName: String) -> T {
     let data: Data
    
    guard let file = Bundle.main.url(forResource: fileName, withExtension: nil)
    else {
        fatalError("Not find \(fileName)")
    }
    
    do {
        data = try Data(contentsOf: file)
    } catch {
        fatalError("Couldn't load \(fileName)\n\(error)")
    }
    
    do {
        let decoder = JSONDecoder()
        return try decoder.decode(T.self, from: data)
    } catch {
        fatalError("Couldn't parse \(fileName) as \(T.self):\n\(error)")
    }
}
