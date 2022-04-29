//
//  DeadTreeOverlayViewController.swift
//  Gromi
//
//  Created by Ivan Apet on 28.09.21.
//

import UIKit

class DeadTreeOverlayViewController: UIViewController {
    
    @IBOutlet weak var toolTipView: UIView!
    @IBOutlet weak var circleView: UIView!
    @IBOutlet weak var tapLbl: UILabel!
    @IBOutlet weak var textLbl: UILabel!
    
    @IBOutlet weak var titleLbl: UILabel!
    
    @IBOutlet weak var topConstraint: NSLayoutConstraint!

    override func viewDidLoad() {
        super.viewDidLoad()
        configure()
        UserDefaults.standard.save(value: true, key: .deadOverlayShowed)
    }
    
    @IBAction func tapAction(_ sender: Any) {
        dismiss(animated: true) {
            let mainVC = UIApplication.topViewController() as? MainViewController
            mainVC?.deadTreeOverlayAction()
        }
    }
    
}

extension DeadTreeOverlayViewController {
    func configure() {
        view.backgroundColor = .black.withAlphaComponent(0.4)
        
        toolTipView.layer.cornerRadius = 14
        toolTipView.backgroundColor = .mainColor
        
        circleView.baseConfig(isRound: true)
        circleView.backgroundColor = UIColor().hex("34C759")

        tapLbl.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        tapLbl.textColor = UIColor().hex("23314B")
        tapLbl.text = "TapToAlive".localized
        
        textLbl.font = UIFont.systemFont(ofSize: 13)
        textLbl.textColor = UIColor().hex("23314B")
        textLbl.text = "TapToAliveText".localized
        
        titleLbl.textColor = .textMainColor
        titleLbl.font = UIFont.systemFont(ofSize: 22, weight: .bold)
     
        titleLbl.text = ""//"Tree_is_dead_one_line".localized
        
        topConstraint.constant = SCREEN_SIZE.height <= 667 ? 120 : 195
        topConstraint.constant = SCREEN_SIZE.height >= 840 ? 166 : topConstraint.constant
    }
}
