//
//  UIButton+Extension.swift
//  Gromi
//
//  Created by Ivan Apet on 8.10.21.
//

import UIKit

extension UIButton {
    func activeConfig(title: String) {
        makeCorners()
        backgroundColor = .activeBtnColor
        setTitle(title, for: .normal)
        setTitleColor(.white, for: .normal)
        titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        layer.borderWidth = 1
        layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
    }
    
    func mainConfig(title: String) {
        baseConfig()
        setTitle(title, for: .normal)
        setTitleColor(.btnTextMainColor, for: .normal)
        titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
    }
}

