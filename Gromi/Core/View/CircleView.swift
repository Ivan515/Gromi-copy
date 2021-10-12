//
//  CircleView.swift
//  Gromi
//
//  Created by Ivan Apet on 11.10.21.
//

import UIKit

class CircleView: BaseNibView {

    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    func set(color: UIColor) {
        backgroundColor = color
    }
}

extension CircleView {
    func configure() {
        makeRound()
        layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        layer.borderWidth = 1
    }
}
