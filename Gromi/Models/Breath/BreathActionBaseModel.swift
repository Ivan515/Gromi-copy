//
//  BreathActionBaseModel.swift
//  Gromi
//
//  Created by Ivan Apet on 16.03.21.
//

import UIKit

struct BreathActionBaseModel {
    var duration: Int // seconds
    var name: String
    var state: BreathDescriptionView.State
    var xPositionOnDescription: CGFloat
}
