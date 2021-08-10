//
//  TreeModel.swift
//  Gromi
//
//  Created by Ivan Apet on 29.03.21.
//

import UIKit
import RealmSwift

class TreeModel: Object {
    @objc dynamic var name: String = ""
    @objc dynamic var mainImgName: String = ""
    @objc dynamic var completedImgName: String = ""
    @objc dynamic var stageCount: Int = 0
    var growDurations: List<Double> = List<Double>() // длительность ростущих гифок
    var arrOfFiles: List<String> = List<String>()
    
    override init() {
        super.init()
    }
    
    init(name: String, mainImgName: String, completedImgName: String, stageCount: Int, growDurationsArr: [Double], arrOfURLs: [URL]) {
        self.name = name
        self.mainImgName = mainImgName
        self.completedImgName = completedImgName
        self.stageCount = stageCount
        
        for d in growDurationsArr {
            growDurations.append(d)
        }
        
        for m in arrOfURLs {
            arrOfFiles.append(m.absoluteString)
        }
        
        
        super.init()
    }
}
