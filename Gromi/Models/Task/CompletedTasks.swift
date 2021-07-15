//
//  CompletedTasks.swift
//  Gromi
//
//  Created by Ivan Apet on 14.07.21.
//

import UIKit
import RealmSwift

class CompletedTasks: Object {
    
    var arrayOfModels: List<CompletedTaskModel> = List<CompletedTaskModel>()
}
