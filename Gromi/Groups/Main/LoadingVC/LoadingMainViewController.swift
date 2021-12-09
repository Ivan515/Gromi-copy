//
//  LoadingMainViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 9.12.21.
//

import UIKit

class LoadingMainViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        enableTabbarItems()
    }

}

extension LoadingMainViewController {
    func configure() {
        view.backgroundColor = .mainColor
        disableAllTabbarItems()
    }
}
