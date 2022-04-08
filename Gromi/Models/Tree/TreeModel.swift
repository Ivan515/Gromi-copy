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
    
    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        mainImgName = try container.decode(String.self, forKey: .mainImgName)
        completedImgName = try container.decode(String.self, forKey: .completedImgName)
        stageCount = try container.decode(Int.self, forKey: .stageCount)
        
        if let growDurations = try container.decodeIfPresent([Double].self, forKey: .growDurations) {
            self.growDurations.append(objectsIn: growDurations)
        }
        
        if let arrOfFiles = try container.decodeIfPresent([String].self, forKey: .arrOfFiles) {
            let a = arrOfFiles.map({Bundle.main.url(forResource: $0, withExtension: nil)})
            let strs = a.map({$0?.absoluteString ?? ""})
            self.arrOfFiles.append(objectsIn: strs)
        }
        
    }
}

extension TreeModel: Codable {
    enum CodingKeys: String, CodingKey {
        case name
        case mainImgName
        case completedImgName
        case stageCount
        case growDurations
        case arrOfFiles
    }
    
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(name, forKey: .name)
        try container.encodeIfPresent(mainImgName, forKey: .mainImgName)
        try container.encodeIfPresent(completedImgName, forKey: .completedImgName)
        try container.encodeIfPresent(stageCount, forKey: .stageCount)
        try container.encodeIfPresent(growDurations, forKey: .growDurations)
        try container.encodeIfPresent(arrOfFiles, forKey: .arrOfFiles) 
    }
    
    
}
