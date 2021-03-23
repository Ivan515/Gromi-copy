//
//  CongratulationsViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 23.03.21.
//

import UIKit

class CongratulationsViewController: UIViewController {
    
    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var titleLbl: UILabel!
    @IBOutlet weak var descrLbl: UILabel!
    @IBOutlet weak var daysCountLbl: UILabel!
    @IBOutlet weak var treeImgView: UIImageView!
    @IBOutlet weak var botSeparator: UIView!
    
    
    @IBOutlet weak var topSeparator: UIView!
    
    
    @IBOutlet weak var affirmView: CongratsStatView!
    @IBOutlet weak var breathView: CongratsStatView!
    @IBOutlet weak var seedsView: CongratsStatView!
    
    
    
    @IBOutlet weak var actionBtn: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
    }
    
    @IBAction func closeAction(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }
    
    @IBAction func profileAction(_ sender: Any) {
        dismiss(animated: true) {
            UIApplication.topViewController()?.tabBarController?.selectedIndex = 2
        }
    }

}

extension CongratulationsViewController {
    func configure() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        
        mainView.backgroundColor = .mainColor
        mainView.makeCorners(radius: 18)
        mainView.layer.borderWidth = 1
        mainView.layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        mainView.makeShadow(shadowColor: UIColor().hex("3E4857").withAlphaComponent(0.21))
        
//        topSeparator.makeShadow(shadowColor: UIColor().hex("3E4857"))
        topSeparator.makeSmallShadowOnBottom(shadowColor: UIColor().hex("3E4857"))
        
        titleLbl.configure(config: .viewControllerTitle)
        descrLbl.configure(config: .descr)
        
        treeImgView.makeRound()
        treeImgView.image = R.image.onboardTree3()
        
        botSeparator.backgroundColor = UIColor().hex("3C3C43").withAlphaComponent(0.36)
        
        affirmView.set(mode: .affirm, minsCount: 60)
        breathView.set(mode: .breath, minsCount: 20)
        seedsView.set(mode: .seeds, minsCount: 14)
        
        titleLbl.text = "Congratulations".localized
        descrLbl.text = "You_grew_a_tree".localized
        let d = "Days".localized.lowercased()
        daysCountLbl.text = "\(9) \(d)"
        actionBtn.setTitle("Go_to_profile".localized, for: .normal)
    }
}
