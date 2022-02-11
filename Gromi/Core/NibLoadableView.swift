//
//  NibLoadableView.swift
//  Gromi
//
//  Created by Ivan Apet on 11.02.21.
//

import UIKit

protocol NibLoadableView: AnyObject {
    static var nibName: String {get}
}

extension NibLoadableView where Self: UIView {
    static var nibName: String {
        return className
    }
}
