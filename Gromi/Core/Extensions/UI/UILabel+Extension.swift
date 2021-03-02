//
//  UILabel+Extension.swift
//  Gromi
//
//  Created by Ivan Apet on 1.03.21.
//

import UIKit

extension UILabel {
    enum Config {
        case viewControllerTitle
        case descr
        
        func font() -> UIFont {
            switch self {
            case .viewControllerTitle: return UIFont.systemFont(ofSize: 24, weight: .bold)
            case .descr: return UIFont.systemFont(ofSize: 14, weight: .regular)
            }
        }
        
        func textColor() -> UIColor {
            switch self {
            case .viewControllerTitle: return .titleTextColor
            case .descr: return .textMainColor
            }
        }
    }
    
    
    func configure(config: Config) {
        font = config.font()
        textColor = config.textColor()
    }
}
