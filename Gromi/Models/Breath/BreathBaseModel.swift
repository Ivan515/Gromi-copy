//
//  BreathBaseModel.swift
//  Gromi
//
//  Created by Ivan Apet on 16.03.21.
//

import UIKit

struct BreathBaseModel {
    var name: String
    var oneSetRepeats: Int //seconds
    var oneSetDuration: Int //seconds
    var image: UIImage
    var soundFileName: String
    var actionsArr = [BreathActionBaseModel]()
}

extension BreathBaseModel {
    func makeDurationString(setCount: Int) -> String {
        let newDuration = oneSetDuration * setCount
        return "\(newDuration.secondsToMinutesSeconds().0):\(newDuration.secondsToMinutesSeconds().1)"
    }
    
    func allActionsArray(numberOfSets: Int) -> [BreathActionBaseModel] {
        var newArr = [BreathActionBaseModel]()
        for _ in 1...(numberOfSets * oneSetRepeats) {
            newArr.append(contentsOf: actionsArr)
        }
        return newArr
    }
    
    func getOneSetActionsDuration() -> Int {
        var value = 0
        actionsArr.forEach({value += $0.duration})
        return value
    }
}
