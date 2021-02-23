//
//  ProfileViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 22.02.21.
//

import UIKit

class ProfileViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }

}

extension ProfileViewController {
    func configure() {
        view.backgroundColor = .mainColor
        tabBarItem.title = "Profile".localized
    }
}
