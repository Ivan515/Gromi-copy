//
//  GifModel.swift
//  Gromi
//
//  Created by Ivan Apet on 9.08.21.
//

import RealmSwift

class GifModel: Object {
    @objc var filePath: String = ""
    @objc var duration: Double = 0.0
    
    override init() {
        super.init()
    }
}
