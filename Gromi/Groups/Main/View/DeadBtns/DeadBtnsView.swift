//
//  DeadBtnsView.swift
//  Gromi
//
//  Created by Ivan Apet on 14.03.22.
//

import UIKit

protocol DeadBtnsViewDelegate: AnyObject {
    func showAD()
    func openPaywall()
    func makeAlive() //подписка
}

class DeadBtnsView: BaseNibView {

    @IBOutlet weak var topDescriptionLbl: UILabel!
    @IBOutlet weak var botDescriptionLbl: UILabel!
    
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var topViewDescrLbl: UILabel!
    
    @IBOutlet weak var botView: UIView!
    @IBOutlet weak var botViewStack: UIStackView!
    @IBOutlet weak var botStackLbl: UILabel!
    @IBOutlet weak var makeAliveLbl: UILabel!

    var isFirst = true
    
    weak var delegate: DeadBtnsViewDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        configure()
    }
    
    override func draw(_ rect: CGRect) {
        super.draw(rect)
        if isFirst == false {return}
        // если нет подписки
        topView.makeGradientBorder()
        botView.makeGradient(colors: [UIColor().hex("09BDD6").cgColor, UIColor().hex("1D68D9").cgColor], isHorizontal: false)
        isFirst = false
    }
    
    @IBAction func watchAction(_ sender: Any) {
        delegate?.showAD()
    }
    
    @IBAction func botAction(_ sender: Any) {
        //if subbscriber {
        // action1()
        // else action2()
        delegate?.openPaywall()
    }
}

extension DeadBtnsView {
    func configure() {
        topView.backgroundColor = .clear
        
        topViewDescrLbl.font = UIFont.systemFont(ofSize: 13, weight: .bold)
        topViewDescrLbl.textColor = UIColor("3E4857")
        topViewDescrLbl.text = "BackToLifeVideoDescr".localized.uppercased()
        
        botStackLbl.textColor = .white
        botStackLbl.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        botStackLbl.text = "GoPremium".localized
        
        botDescriptionLbl.font = UIFont.systemFont(ofSize: 13)
        botDescriptionLbl.textColor = UIColor("7987A2")
        botDescriptionLbl.text = "OrChooseNew".localized
        
        botView.baseConfig()
        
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
