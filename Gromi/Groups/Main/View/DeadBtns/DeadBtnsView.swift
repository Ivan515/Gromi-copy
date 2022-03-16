//
//  DeadBtnsView.swift
//  Gromi
//
//  Created by Ivan Apet on 14.03.22.
//

import UIKit

class DeadBtnsView: BaseNibView {

    @IBOutlet weak var topDescriptionLbl: UILabel!
    @IBOutlet weak var botDescriptionLbl: UILabel!
    
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var topViewDescrLbl: UILabel!
    
    @IBOutlet weak var botView: UIView!
    @IBOutlet weak var botViewStack: UIStackView!
    @IBOutlet weak var botStackLbl: UILabel!
    @IBOutlet weak var makeAliveLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    @IBAction func watchAction(_ sender: Any) {
        
    }
    
    @IBAction func botAction(_ sender: Any) {
        //if subbscriber {
        // action1()
        // else action2()
    }
}

extension DeadBtnsView {
    func configure() {
        topView.backgroundColor = .clear
        topView.makeGradientBorder()
        topViewDescrLbl.font = UIFont.systemFont(ofSize: 13, weight: .bold)
        topViewDescrLbl.textColor = UIColor("3E4857")
        topViewDescrLbl.text = "Посмотри ВИДЕО и верни дерево к жизни".uppercased().localized
        
        botView.baseConfig()
        botView.backgroundColor = .blue
        
        noSubsConfigure()
    }
    
    func subscriberConfigure() {
        topDescriptionLbl.isHidden = false
        botDescriptionLbl.isHidden = true
        topView.isHidden = true
        botViewStack.isHidden = true
        makeAliveLbl.isHidden = false
        
    }
    
    func noSubsConfigure() {
        topDescriptionLbl.isHidden = true
        botDescriptionLbl.isHidden = false
        topView.isHidden = false
        botViewStack.isHidden = false
        makeAliveLbl.isHidden = true
        
    }
}
