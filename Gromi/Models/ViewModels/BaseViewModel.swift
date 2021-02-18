//
//  BaseViewModel.swift
//  Gromi
//
//  Created by Ivan Apet on 18.02.21.
//

import UIKit

class BaseViewModel: NSObject {
    var title: String
    var color: UIColor
    
    init(title: String, color: UIColor) {
        self.title = title
        self.color = color
    }
}
