//
//  BreathViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 9.03.21.
//

import UIKit

class BreathViewController: UIViewController {
    
    @IBOutlet weak var animationView: BreathAnimationView!
    @IBOutlet weak var infoView: BreathInfoView!

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
}

extension BreathViewController {
    func configure() {
        view.backgroundColor = .mainColor
        animationView.set(startWidth: 68)
    }
}
 
